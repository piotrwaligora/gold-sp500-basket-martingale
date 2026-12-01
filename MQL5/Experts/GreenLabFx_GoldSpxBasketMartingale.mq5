//+------------------------------------------------------------------+
//| GreenLabFx_GoldSpxBasketMartingale.mq5                           |
//| greenLabFx research EA: buy-only 50/50 gold + S&P 500 basket     |
//| martingale, and its buy-and-hold benchmark. Rules: docs/spec.md  |
//|                                                                  |
//| Written by Claude (Anthropic, Claude Code) from Piotr's design;  |
//| independently reviewed by Codex (OpenAI).                        |
//+------------------------------------------------------------------+
#property copyright "Copyright (c) 2026 greenLab (Piotr). All rights reserved."
#property version   "1.00"
#property description "Buy-only gold + S&P 500 basket martingale (research EA). Rules: docs/spec.md"

#include <Trade\Trade.mqh>

//--- enums live in the main file (spec section 5); always set numerically in test orders
enum ENUM_GLFX_MODE
  {
   GLFX_MODE_MARTINGALE = 0, // 0: martingale
   GLFX_MODE_BUY_HOLD   = 1  // 1: buy and hold benchmark
  };

enum ENUM_GLFX_ADD_TRIGGER
  {
   GLFX_ADD_BASKET_LOSS = 0, // 0: basket loss, % of B0, since the last fill
   GLFX_ADD_PRICE_DROP  = 1  // 1: average price drop of both legs, %, since the last fill
  };

//--- inputs (spec section 5)
input ENUM_GLFX_MODE        InpMode                      = GLFX_MODE_MARTINGALE; // Mode
input string                InpGoldSymbol                = "XAUUSD_2";           // Gold symbol
input string                InpIndexSymbol               = "USA_500_Index_2";    // S&P 500 index symbol
input double                InpGoldWeightPct             = 50.0;                 // Gold share of the basket by value, %
input double                InpBaseGoldLots              = 0.01;                 // Gold base volume, lots
input double                InpMultiplier                = 2.0;                  // Volume multiplier per addition (param2)
input ENUM_GLFX_ADD_TRIGGER InpAddTriggerMode            = GLFX_ADD_BASKET_LOSS; // Addition trigger mode (param4)
input double                InpAddTriggerPct             = 5.0;                  // Addition trigger, % (param4)
input int                   InpMaxLevels                 = 0;                    // Maximum additions, 0 = unlimited
input double                InpBasketTPPct               = 1.0;                  // Basket take profit, % of B0 (param3)
input double                InpDivergencePct             = 3.0;                  // Divergence cut per leg, %; 0 = cut and breakeven exit off (param1)
input int                   InpRestartDelaySec           = 10;                   // Wait after a cycle is confirmed closed, s
input bool                  InpIncludeSwap               = true;                 // Count swap in the basket P/L
input double                InpCommissionGoldPerLotSide  = 3.0;                  // Commission per lot per side, gold, account currency
input double                InpCommissionIndexPerLotSide = 0.0;                  // Commission per lot per side, index, account currency
input int                   InpMaxQuoteAgeSec            = 10;                   // Both quotes must be this fresh to act, s
input int                   InpRolloverBlockMin          = 10;                   // No entries or additions this close to 00:00 server time, min
input long                  InpMagic                     = 260101;               // Magic number
input int                   InpDeviationPoints           = 30;                   // Allowed slippage, points
input int                   InpMaxRetries                = 3;                    // Attempts per order
input int                   InpRetryDelayMs              = 500;                  // Pause between attempts, ms
input int                   InpRetryCooldownSec          = 60;                   // Wait after a failed basket entry or addition, s
input int                   InpMaxLogLines               = 20000;                // Hard cap on printed event lines per run

//--- exit reasons
enum ENUM_GLFX_EXIT
  {
   GLFX_EXIT_NONE = 0,
   GLFX_EXIT_TP,
   GLFX_EXIT_DIVERGENCE,
   GLFX_EXIT_BREAKEVEN,
   GLFX_EXIT_STOPOUT,
   GLFX_EXIT_EXTERNAL,
   GLFX_EXIT_COUNT
  };

string ExitName(const int reason)
  {
   switch(reason)
     {
      case GLFX_EXIT_TP:         return "take_profit";
      case GLFX_EXIT_DIVERGENCE: return "divergence_cut";
      case GLFX_EXIT_BREAKEVEN:  return "breakeven";
      case GLFX_EXIT_STOPOUT:    return "stop_out";
      case GLFX_EXIT_EXTERNAL:   return "closed_externally";
     }
   return "none";
  }

//--- snapshot of the basket
struct Basket
  {
   int               nGold;
   int               nIndex;
   double            volGold;
   double            volIndex;
   double            avgGold;
   double            avgIndex;
   double            newestGold;   // open price of the newest gold position
   double            newestIndex;  // open price of the newest index position
   double            profit;
   double            swap;
   double            commission;
   double            pl;           // basket P/L used for every decision
   double            notional;     // current notional of both legs, account currency
  };

//--- state
CTrade   g_trade;
bool     g_isNetting          = false;
bool     g_inCycle            = false;
bool     g_closing            = false;
bool     g_halted             = false;
bool     g_stopOut            = false;
int      g_pendingReason      = GLFX_EXIT_NONE;
int      g_level              = 0;
long     g_cycleId            = 0;
double   g_B0                 = 0.0;
double   g_plAtLastFill       = 0.0;
bool     g_needPlInit         = false;
double   g_lastFillGold       = 0.0;
double   g_lastFillIndex      = 0.0;
datetime g_cycleStart         = 0;
datetime g_flatSince          = 0;
datetime g_cooldownUntil      = 0;
datetime g_nextEntryCheck     = 0;
datetime g_nextMarginCheck    = 0;
string   g_gvPrefix           = "";

//--- statistics for the summary
long     g_cyclesDone         = 0;
long     g_exitCount[GLFX_EXIT_COUNT];
int      g_maxLevel           = 0;
double   g_maxExposure        = 0.0;   // notional / balance
double   g_minMarginLevel     = 0.0;   // %, 0 = never measured
long     g_skippedAddsMargin  = 0;
long     g_failedBaskets      = 0;
long     g_longestCycleSec    = 0;

//--- bounded logging state (spec section 6, disk safety)
int      g_logLines           = 0;
bool     g_logCapNotified     = false;
int      g_marginLoggedLevel  = -1;
int      g_maxLevelLogged     = -1;
bool     g_baseMarginLogged   = false;
bool     g_volumeWarned       = false;
bool     g_closeFailLogged    = false;
bool     g_lastBasketFailed   = false;
bool     g_oneLegLogged       = false;
uint     g_lastLoggedRetcode  = 0;

//+------------------------------------------------------------------+
//| Event log: never per tick, silent in optimisation, hard line cap |
//+------------------------------------------------------------------+
void Log(const string msg)
  {
   if(MQLInfoInteger(MQL_OPTIMIZATION))
      return;
   if(g_logLines >= InpMaxLogLines)
     {
      if(!g_logCapNotified && InpMaxLogLines > 0)
        {
         Print("GLFX log limit reached (", InpMaxLogLines, " lines); silent until the summary");
         g_logCapNotified = true;
        }
      return;
     }
   g_logLines++;
   Print("GLFX ", msg);
  }

//+------------------------------------------------------------------+
//| Symbol helpers                                                   |
//+------------------------------------------------------------------+
double NotionalPerLot(const string sym, const double price)
  {
   double tickSize  = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE);
   double tickValue = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_VALUE);
   if(tickSize <= 0.0 || tickValue <= 0.0 || price <= 0.0)
      return 0.0;
   return price / tickSize * tickValue;
  }

int VolumeDigits(const double step)
  {
   int d = 0;
   while(d < 8)
     {
      double scaled = step * MathPow(10.0, d);
      if(MathAbs(scaled - MathRound(scaled)) < 1e-9)
         break;
      d++;
     }
   return d;
  }

//--- nearest volume step, clamped to min/max; a raised or capped volume is reported once per run
double RoundVolume(const string sym, const double requested)
  {
   double step = SymbolInfoDouble(sym, SYMBOL_VOLUME_STEP);
   double vmin = SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN);
   double vmax = SymbolInfoDouble(sym, SYMBOL_VOLUME_MAX);
   if(step <= 0.0)
      return 0.0;
   double v = MathRound(requested / step) * step;
   v = NormalizeDouble(v, VolumeDigits(step));
   if(v < vmin)
     {
      if(!g_volumeWarned)
        {
         Log(StringFormat("volume raised to the minimum on %s: requested %.4f, sent %.4f (exposure above the requested size)",
                          sym, requested, vmin));
         g_volumeWarned = true;
        }
      v = vmin;
     }
   if(vmax > 0.0 && v > vmax)
     {
      if(!g_volumeWarned)
        {
         Log(StringFormat("volume capped at the maximum on %s: requested %.4f, sent %.4f", sym, requested, vmax));
         g_volumeWarned = true;
        }
      v = vmax;
     }
   return v;
  }

//--- index volume with the notional matching the gold leg at the chosen weight
double IndexVolumeFor(const double goldVol, const double goldAsk, const double indexAsk)
  {
   double goldNotional = goldVol * NotionalPerLot(InpGoldSymbol, goldAsk);
   double perLot       = NotionalPerLot(InpIndexSymbol, indexAsk);
   if(goldNotional <= 0.0 || perLot <= 0.0)
      return 0.0;
   double target = goldNotional * (100.0 - InpGoldWeightPct) / InpGoldWeightPct;
   return RoundVolume(InpIndexSymbol, target / perLot);
  }

bool QuotesFresh(MqlTick &tg, MqlTick &ti)
  {
   if(!SymbolInfoTick(InpGoldSymbol, tg) || !SymbolInfoTick(InpIndexSymbol, ti))
      return false;
   if(tg.bid <= 0.0 || tg.ask <= 0.0 || ti.bid <= 0.0 || ti.ask <= 0.0)
      return false;
   datetime now = TimeCurrent();
   if(now - tg.time > InpMaxQuoteAgeSec || now - ti.time > InpMaxQuoteAgeSec)
      return false;
   return true;
  }

bool InRolloverBlock()
  {
   if(InpRolloverBlockMin <= 0)
      return false;
   MqlDateTime dt;
   TimeToStruct(TimeCurrent(), dt);
   int m = dt.hour * 60 + dt.min;
   return (m < InpRolloverBlockMin || m >= 1440 - InpRolloverBlockMin);
  }

bool SymbolBuyable(const string sym)
  {
   long mode = SymbolInfoInteger(sym, SYMBOL_TRADE_MODE);
   return (mode == SYMBOL_TRADE_MODE_FULL || mode == SYMBOL_TRADE_MODE_LONGONLY);
  }

bool TradingAllowedNow()
  {
   if(!MQLInfoInteger(MQL_TRADE_ALLOWED) || !TerminalInfoInteger(TERMINAL_TRADE_ALLOWED))
      return false;
   if(!AccountInfoInteger(ACCOUNT_TRADE_ALLOWED) || !AccountInfoInteger(ACCOUNT_TRADE_EXPERT))
      return false;
   return (SymbolBuyable(InpGoldSymbol) && SymbolBuyable(InpIndexSymbol));
  }

bool MarginOk(const double vg, const double vi, const double askG, const double askI)
  {
   double mg = 0.0, mi = 0.0;
   if(!OrderCalcMargin(ORDER_TYPE_BUY, InpGoldSymbol, vg, askG, mg))
      return false;
   if(!OrderCalcMargin(ORDER_TYPE_BUY, InpIndexSymbol, vi, askI, mi))
      return false;
   return (mg + mi <= AccountInfoDouble(ACCOUNT_MARGIN_FREE));
  }

double CommissionRate(const string sym)
  {
   return (sym == InpGoldSymbol) ? InpCommissionGoldPerLotSide : InpCommissionIndexPerLotSide;
  }

bool IsOurPosition(string &sym)
  {
   if(PositionGetInteger(POSITION_MAGIC) != InpMagic)
      return false;
   sym = PositionGetString(POSITION_SYMBOL);
   return (sym == InpGoldSymbol || sym == InpIndexSymbol);
  }

//+------------------------------------------------------------------+
//| Basket valuation (spec section 1)                                |
//+------------------------------------------------------------------+
void ReadBasket(Basket &b, const double bidGold, const double bidIndex)
  {
   ZeroMemory(b);
   double wGold = 0.0, wIndex = 0.0;
   long newestGoldTime = -1, newestIndexTime = -1;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
         continue;
      string sym;
      if(!IsOurPosition(sym))
         continue;
      double vol  = PositionGetDouble(POSITION_VOLUME);
      double open = PositionGetDouble(POSITION_PRICE_OPEN);
      long   tmsc = PositionGetInteger(POSITION_TIME_MSC);
      b.profit     += PositionGetDouble(POSITION_PROFIT);
      b.swap       += PositionGetDouble(POSITION_SWAP);
      b.commission += vol * CommissionRate(sym) * 2.0;
      if(sym == InpGoldSymbol)
        {
         b.nGold++;
         b.volGold += vol;
         wGold     += vol * open;
         if(tmsc > newestGoldTime)
           {
            newestGoldTime = tmsc;
            b.newestGold   = open;
           }
        }
      else
        {
         b.nIndex++;
         b.volIndex += vol;
         wIndex     += vol * open;
         if(tmsc > newestIndexTime)
           {
            newestIndexTime = tmsc;
            b.newestIndex   = open;
           }
        }
     }
   b.avgGold  = (b.volGold  > 0.0) ? wGold  / b.volGold  : 0.0;
   b.avgIndex = (b.volIndex > 0.0) ? wIndex / b.volIndex : 0.0;
   b.pl       = b.profit + (InpIncludeSwap ? b.swap : 0.0) - b.commission;
   b.notional = b.volGold  * NotionalPerLot(InpGoldSymbol,  bidGold)
              + b.volIndex * NotionalPerLot(InpIndexSymbol, bidIndex);
  }

int CountOurPositions()
  {
   int n = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(PositionGetTicket(i) == 0)
         continue;
      string sym;
      if(IsOurPosition(sym))
         n++;
     }
   return n;
  }

//+------------------------------------------------------------------+
//| Persistent state in terminal global variables (no files)         |
//+------------------------------------------------------------------+
void SaveState()
  {
   GlobalVariableSet(g_gvPrefix + "B0",    g_B0);
   GlobalVariableSet(g_gvPrefix + "PL",    g_plAtLastFill);
   GlobalVariableSet(g_gvPrefix + "LFG",   g_lastFillGold);
   GlobalVariableSet(g_gvPrefix + "LFI",   g_lastFillIndex);
   GlobalVariableSet(g_gvPrefix + "LVL",   (double)g_level);
   GlobalVariableSet(g_gvPrefix + "CYC",   (double)g_cycleId);
   GlobalVariableSet(g_gvPrefix + "START", (double)g_cycleStart);
  }

void ClearState()
  {
   GlobalVariablesDeleteAll(g_gvPrefix);
  }

double GvOr(const string key, const double fallback, bool &found)
  {
   double v = 0.0;
   found = GlobalVariableGet(g_gvPrefix + key, v);
   return found ? v : fallback;
  }

void RestoreState()
  {
   if(CountOurPositions() == 0)
     {
      ClearState();
      return;
     }
   Basket b;
   ReadBasket(b, SymbolInfoDouble(InpGoldSymbol, SYMBOL_BID), SymbolInfoDouble(InpIndexSymbol, SYMBOL_BID));
   bool f = false;
   int levelGuess = g_isNetting ? 0 : MathMax(MathMax(b.nGold, b.nIndex) - 1, 0);
   g_inCycle       = true;
   g_level         = (int)GvOr("LVL", levelGuess, f);
   g_B0            = GvOr("B0", AccountInfoDouble(ACCOUNT_BALANCE), f);
   g_plAtLastFill  = GvOr("PL", 0.0, f);
   g_needPlInit    = !f;
   g_lastFillGold  = GvOr("LFG", g_isNetting ? b.avgGold  : b.newestGold,  f);
   g_lastFillIndex = GvOr("LFI", g_isNetting ? b.avgIndex : b.newestIndex, f);
   g_cycleId       = (long)GvOr("CYC", 1.0, f);
   g_cycleStart    = (datetime)(long)GvOr("START", (double)TimeCurrent(), f);
   Log(StringFormat("state restored: cycle %I64d, level %d, B0 %.2f, gold %.2f lots, index %.2f lots",
                    g_cycleId, g_level, g_B0, b.volGold, b.volIndex));
  }

//+------------------------------------------------------------------+
//| Orders with bounded retries; refusals logged once per state      |
//+------------------------------------------------------------------+
bool IsRetryable(const uint rc)
  {
   return (rc == TRADE_RETCODE_REQUOTE || rc == TRADE_RETCODE_PRICE_CHANGED ||
           rc == TRADE_RETCODE_PRICE_OFF || rc == TRADE_RETCODE_TIMEOUT ||
           rc == TRADE_RETCODE_CONNECTION || rc == TRADE_RETCODE_TOO_MANY_REQUESTS);
  }

void LogRefusal(const string what, const uint rc, const int attempt)
  {
   if(rc == g_lastLoggedRetcode)
      return;
   g_lastLoggedRetcode = rc;
   Log(StringFormat("%s refused (attempt %d/%d): retcode %u %s",
                    what, attempt, InpMaxRetries, rc, g_trade.ResultRetcodeDescription()));
  }

bool SendBuy(const string sym, const double vol, const string comment,
             double &fillPrice, double &filledVol, ulong &orderTicket)
  {
   for(int attempt = 1; attempt <= InpMaxRetries; attempt++)
     {
      g_trade.SetTypeFillingBySymbol(sym);
      bool ok = g_trade.Buy(vol, sym, 0.0, 0.0, 0.0, comment);
      uint rc = g_trade.ResultRetcode();
      if(ok && (rc == TRADE_RETCODE_DONE || rc == TRADE_RETCODE_DONE_PARTIAL))
        {
         g_lastLoggedRetcode = 0;
         orderTicket = g_trade.ResultOrder();
         filledVol   = g_trade.ResultVolume();
         fillPrice   = g_trade.ResultPrice();
         if(fillPrice <= 0.0 && HistoryDealSelect(g_trade.ResultDeal()))
            fillPrice = HistoryDealGetDouble(g_trade.ResultDeal(), DEAL_PRICE);
         if(fillPrice <= 0.0)
            fillPrice = SymbolInfoDouble(sym, SYMBOL_ASK);
         if(rc == TRADE_RETCODE_DONE_PARTIAL)
            Log(StringFormat("partial fill on %s: requested %.2f, filled %.2f", sym, vol, filledVol));
         return true;
        }
      LogRefusal(StringFormat("buy %.2f %s", vol, sym), rc, attempt);
      if(!IsRetryable(rc))
         break;
      if(attempt < InpMaxRetries && InpRetryDelayMs > 0)
         Sleep(InpRetryDelayMs);
     }
   return false;
  }

bool ClosePosition(const ulong ticket, const string sym)
  {
   for(int attempt = 1; attempt <= InpMaxRetries; attempt++)
     {
      if(!PositionSelectByTicket(ticket))
         return true;
      g_trade.SetTypeFillingBySymbol(sym);
      g_trade.PositionClose(ticket, (ulong)InpDeviationPoints);
      uint rc = g_trade.ResultRetcode();
      if(!PositionSelectByTicket(ticket))
        {
         g_lastLoggedRetcode = 0;
         return true;
        }
      if(rc == TRADE_RETCODE_DONE || rc == TRADE_RETCODE_DONE_PARTIAL)
         continue;   // partially closed: close the rest
      LogRefusal(StringFormat("close #%I64u %s", ticket, sym), rc, attempt);
      if(!IsRetryable(rc))
         break;
      if(attempt < InpMaxRetries && InpRetryDelayMs > 0)
         Sleep(InpRetryDelayMs);
     }
   return !PositionSelectByTicket(ticket);
  }

//--- closes every EA position; true when none is left
bool CloseAll()
  {
   ulong  tickets[];
   string syms[];
   int n = 0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong ticket = PositionGetTicket(i);
      if(ticket == 0)
         continue;
      string sym;
      if(!IsOurPosition(sym))
         continue;
      ArrayResize(tickets, n + 1);
      ArrayResize(syms, n + 1);
      tickets[n] = ticket;
      syms[n]    = sym;
      n++;
     }
   for(int k = 0; k < n; k++)
      ClosePosition(tickets[k], syms[k]);
   return (CountOurPositions() == 0);
  }

//--- undo the first leg of a basket whose second leg failed
void RollbackLeg(const string sym, const double vol, const ulong orderTicket)
  {
   bool done = false;
   if(!g_isNetting)
     {
      // hedging: the position ticket equals the ticket of the order that opened it
      done = ClosePosition(orderTicket, sym);
     }
   else if(PositionSelect(sym))
     {
      ulong ticket = (ulong)PositionGetInteger(POSITION_TICKET);
      g_trade.SetTypeFillingBySymbol(sym);
      if(PositionGetDouble(POSITION_VOLUME) <= vol + 1e-8)
         done = ClosePosition(ticket, sym);
      else
         done = g_trade.PositionClosePartial(ticket, vol, (ulong)InpDeviationPoints);
     }
   if(!done)
      Log(StringFormat("rollback of %.2f %s failed; the basket stays unbalanced until its next exit", vol, sym));
  }

//--- opens both legs (gold first); on a second-leg failure the first leg is closed again
bool OpenBasket(const double vg, const double vi, const int level, const long cycleForComment,
                double &fillGold, double &fillIndex)
  {
   string comment = StringFormat("GLFX c%I64d L%d", cycleForComment, level);
   double fvg = 0.0, fvi = 0.0;
   ulong  og = 0, oi = 0;
   bool ok = SendBuy(InpGoldSymbol, vg, comment, fillGold, fvg, og);
   if(ok)
     {
      ok = SendBuy(InpIndexSymbol, vi, comment, fillIndex, fvi, oi);
      if(!ok)
         RollbackLeg(InpGoldSymbol, fvg, og);
     }
   if(!ok)
     {
      g_failedBaskets++;
      g_cooldownUntil = TimeCurrent() + InpRetryCooldownSec;
      if(!g_lastBasketFailed)
         Log(StringFormat("basket at level %d not completed; next try after %d s", level, InpRetryCooldownSec));
      g_lastBasketFailed = true;
      return false;
     }
   g_lastBasketFailed = false;
   return true;
  }

//+------------------------------------------------------------------+
//| Cycle management (spec section 2)                                |
//+------------------------------------------------------------------+
void UpdateRiskStats(const Basket &b)
  {
   double balance = AccountInfoDouble(ACCOUNT_BALANCE);
   if(balance > 0.0 && b.notional / balance > g_maxExposure)
      g_maxExposure = b.notional / balance;
   if(AccountInfoDouble(ACCOUNT_MARGIN) > 0.0)
     {
      double ml = AccountInfoDouble(ACCOUNT_MARGIN_LEVEL);
      if(ml > 0.0 && (g_minMarginLevel == 0.0 || ml < g_minMarginLevel))
         g_minMarginLevel = ml;
     }
  }

void ResetCycleLogFlags()
  {
   g_marginLoggedLevel = -1;
   g_maxLevelLogged    = -1;
   g_closeFailLogged   = false;
   g_oneLegLogged      = false;
  }

void EndCycle(const int reason)
  {
   datetime now = TimeCurrent();
   double balance = AccountInfoDouble(ACCOUNT_BALANCE);
   g_inCycle = false;
   g_closing = false;
   g_pendingReason = GLFX_EXIT_NONE;
   g_cyclesDone++;
   if(reason > GLFX_EXIT_NONE && reason < GLFX_EXIT_COUNT)
      g_exitCount[reason]++;
   long dur = (long)(now - g_cycleStart);
   if(dur > g_longestCycleSec)
      g_longestCycleSec = dur;
   g_flatSince = now;
   ClearState();
   Log(StringFormat("cycle %I64d end: %s at level %d, result %.2f, balance %.2f",
                    g_cycleId, ExitName(reason), g_level, balance - g_B0, balance));
   if(reason == GLFX_EXIT_STOPOUT || g_stopOut)
     {
      g_halted = true;
      Log("stop-out: the EA stops trading for the rest of the run");
     }
  }

int CheckExit(const Basket &b, const MqlTick &tg, const MqlTick &ti)
  {
   if(b.pl >= InpBasketTPPct / 100.0 * g_B0)
      return GLFX_EXIT_TP;
   if(InpDivergencePct > 0.0 && b.avgGold > 0.0 && b.avgIndex > 0.0)
     {
      double mg = (tg.bid - b.avgGold)  / b.avgGold  * 100.0;
      double mi = (ti.bid - b.avgIndex) / b.avgIndex * 100.0;
      if((mg >= InpDivergencePct && mi <= -InpDivergencePct) ||
         (mi >= InpDivergencePct && mg <= -InpDivergencePct))
         return GLFX_EXIT_DIVERGENCE;
      if(g_level >= 1 && b.pl >= 0.0)
         return GLFX_EXIT_BREAKEVEN;
     }
   return GLFX_EXIT_NONE;
  }

void TryAddition(const Basket &b, const MqlTick &tg, const MqlTick &ti)
  {
   datetime now = TimeCurrent();
   if(now < g_cooldownUntil || now < g_nextMarginCheck || InRolloverBlock())
      return;
   if(InpMaxLevels > 0 && g_level >= InpMaxLevels)
     {
      if(g_maxLevelLogged != g_level)
        {
         g_maxLevelLogged = g_level;
         Log(StringFormat("maximum level %d reached; no further additions in cycle %I64d", g_level, g_cycleId));
        }
      return;
     }
   bool trigger = false;
   if(InpAddTriggerMode == GLFX_ADD_BASKET_LOSS)
      trigger = (b.pl <= g_plAtLastFill - InpAddTriggerPct / 100.0 * g_B0);
   else if(g_lastFillGold > 0.0 && g_lastFillIndex > 0.0)
     {
      double dg = (tg.bid - g_lastFillGold)  / g_lastFillGold  * 100.0;
      double di = (ti.bid - g_lastFillIndex) / g_lastFillIndex * 100.0;
      trigger = ((dg + di) / 2.0 <= -InpAddTriggerPct);
     }
   if(!trigger || !TradingAllowedNow())
      return;

   int    next = g_level + 1;
   double vg   = RoundVolume(InpGoldSymbol, InpBaseGoldLots * MathPow(InpMultiplier, next));
   double vi   = IndexVolumeFor(vg, tg.ask, ti.ask);
   if(vg <= 0.0 || vi <= 0.0)
      return;
   if(!MarginOk(vg, vi, tg.ask, ti.ask))
     {
      g_nextMarginCheck = now + 60;
      if(g_marginLoggedLevel != g_level)
        {
         g_marginLoggedLevel = g_level;
         g_skippedAddsMargin++;
         Log(StringFormat("addition to level %d skipped: not enough free margin for gold %.2f + index %.2f (margin level %.1f%%)",
                          next, vg, vi, AccountInfoDouble(ACCOUNT_MARGIN_LEVEL)));
        }
      return;
     }
   double fg = 0.0, fi = 0.0;
   if(!OpenBasket(vg, vi, next, g_cycleId, fg, fi))
      return;
   g_level         = next;
   g_lastFillGold  = fg;
   g_lastFillIndex = fi;
   if(g_level > g_maxLevel)
      g_maxLevel = g_level;
   MqlTick ng, ni;
   SymbolInfoTick(InpGoldSymbol, ng);
   SymbolInfoTick(InpIndexSymbol, ni);
   Basket nb;
   ReadBasket(nb, ng.bid, ni.bid);
   g_plAtLastFill = nb.pl;
   SaveState();
   Log(StringFormat("cycle %I64d addition to level %d: gold %.2f @ %.2f, index %.2f @ %.2f, basket P/L %.2f, margin level %.1f%%",
                    g_cycleId, g_level, vg, fg, vi, fi, nb.pl, AccountInfoDouble(ACCOUNT_MARGIN_LEVEL)));
  }

void TryEntry(const MqlTick &tg, const MqlTick &ti)
  {
   datetime now = TimeCurrent();
   if(now - g_flatSince < InpRestartDelaySec || now < g_cooldownUntil || InRolloverBlock())
      return;
   if(!TradingAllowedNow())
      return;
   double vg = RoundVolume(InpGoldSymbol, InpBaseGoldLots);
   double vi = IndexVolumeFor(vg, tg.ask, ti.ask);
   if(vg <= 0.0 || vi <= 0.0)
      return;
   if(!MarginOk(vg, vi, tg.ask, ti.ask))
     {
      if(!g_baseMarginLogged)
        {
         Log(StringFormat("cannot open the base basket (gold %.2f + index %.2f): not enough free margin; idle while this lasts",
                          vg, vi));
         g_baseMarginLogged = true;
        }
      g_nextEntryCheck = now + 60;
      return;
     }
   g_baseMarginLogged = false;
   double b0 = AccountInfoDouble(ACCOUNT_BALANCE);
   double fg = 0.0, fi = 0.0;
   if(!OpenBasket(vg, vi, 0, g_cycleId + 1, fg, fi))
      return;
   g_cycleId++;
   g_inCycle       = true;
   g_level         = 0;
   g_B0            = b0;
   g_cycleStart    = now;
   g_lastFillGold  = fg;
   g_lastFillIndex = fi;
   ResetCycleLogFlags();
   MqlTick ng, ni;
   SymbolInfoTick(InpGoldSymbol, ng);
   SymbolInfoTick(InpIndexSymbol, ni);
   Basket nb;
   ReadBasket(nb, ng.bid, ni.bid);
   g_plAtLastFill = nb.pl;
   g_needPlInit   = false;
   SaveState();
   Log(StringFormat("cycle %I64d start (%s): gold %.2f @ %.2f, index %.2f @ %.2f, B0 %.2f",
                    g_cycleId, InpMode == GLFX_MODE_BUY_HOLD ? "buy and hold" : "martingale",
                    vg, fg, vi, fi, g_B0));
  }

void ManageCycle(const MqlTick &tg, const MqlTick &ti)
  {
   Basket b;
   ReadBasket(b, tg.bid, ti.bid);
   if(b.nGold + b.nIndex == 0)
     {
      // every position is gone: our own close finished, or the broker / a person closed them
      EndCycle(g_closing ? g_pendingReason : (g_stopOut ? GLFX_EXIT_STOPOUT : GLFX_EXIT_EXTERNAL));
      return;
     }
   if(g_needPlInit)
     {
      g_plAtLastFill = b.pl;
      g_needPlInit   = false;
     }
   UpdateRiskStats(b);
   if(g_stopOut && !g_closing)
     {
      // a stop-out closed part of the basket: close the rest and stop
      g_closing       = true;
      g_pendingReason = GLFX_EXIT_STOPOUT;
     }
   if(!g_closing)
     {
      if(InpMode == GLFX_MODE_BUY_HOLD)
         return;
      if((b.nGold == 0 || b.nIndex == 0) && !g_oneLegLogged)
        {
         g_oneLegLogged = true;
         Log(StringFormat("cycle %I64d has only one leg left (closed outside the EA); managing what remains", g_cycleId));
        }
      int reason = CheckExit(b, tg, ti);
      if(reason == GLFX_EXIT_NONE)
        {
         TryAddition(b, tg, ti);
         return;
        }
      g_closing       = true;
      g_pendingReason = reason;
      Log(StringFormat("cycle %I64d exit signal %s at level %d: basket P/L %.2f",
                       g_cycleId, ExitName(reason), g_level, b.pl));
     }
   if(CloseAll())
      EndCycle(g_pendingReason);
   else if(!g_closeFailLogged)
     {
      g_closeFailLogged = true;
      Log(StringFormat("cycle %I64d: not every position closed yet; retrying on the next ticks", g_cycleId));
     }
  }

//+------------------------------------------------------------------+
//| Expert events                                                    |
//+------------------------------------------------------------------+
int OnInit()
  {
   if(InpGoldSymbol == "" || InpIndexSymbol == "" || InpGoldSymbol == InpIndexSymbol ||
      InpGoldWeightPct <= 0.0 || InpGoldWeightPct >= 100.0 || InpBaseGoldLots <= 0.0 ||
      InpMultiplier < 1.0 || InpAddTriggerPct <= 0.0 || InpMaxLevels < 0 || InpBasketTPPct <= 0.0 ||
      InpDivergencePct < 0.0 || InpRestartDelaySec < 0 || InpCommissionGoldPerLotSide < 0.0 ||
      InpCommissionIndexPerLotSide < 0.0 || InpMaxQuoteAgeSec <= 0 || InpRolloverBlockMin < 0 ||
      InpRolloverBlockMin >= 720 || InpDeviationPoints < 0 || InpMaxRetries < 1 || InpRetryDelayMs < 0 ||
      InpRetryCooldownSec < 0 || InpMaxLogLines < 0)
     {
      Print("GLFX init failed: an input is out of range (see docs/spec.md section 5)");
      return INIT_PARAMETERS_INCORRECT;
     }
   bool custom = false;
   if(!SymbolExist(InpGoldSymbol, custom) || !SymbolExist(InpIndexSymbol, custom))
     {
      Print("GLFX init failed: symbol not found: ", InpGoldSymbol, " / ", InpIndexSymbol);
      return INIT_FAILED;
     }
   if(!SymbolSelect(InpGoldSymbol, true) || !SymbolSelect(InpIndexSymbol, true))
     {
      Print("GLFX init failed: cannot select ", InpGoldSymbol, " / ", InpIndexSymbol, " in Market Watch");
      return INIT_FAILED;
     }
   if(SymbolInfoDouble(InpGoldSymbol, SYMBOL_VOLUME_STEP) <= 0.0 || SymbolInfoDouble(InpIndexSymbol, SYMBOL_VOLUME_STEP) <= 0.0 ||
      SymbolInfoDouble(InpGoldSymbol, SYMBOL_TRADE_TICK_SIZE) <= 0.0 || SymbolInfoDouble(InpIndexSymbol, SYMBOL_TRADE_TICK_SIZE) <= 0.0)
     {
      Print("GLFX init failed: invalid contract specification (volume step or tick size) on ", InpGoldSymbol, " / ", InpIndexSymbol);
      return INIT_FAILED;
     }
   ENUM_ACCOUNT_MARGIN_MODE mm = (ENUM_ACCOUNT_MARGIN_MODE)AccountInfoInteger(ACCOUNT_MARGIN_MODE);
   if(mm == ACCOUNT_MARGIN_MODE_EXCHANGE)
     {
      Print("GLFX init failed: exchange accounts are not supported; use a retail hedging or netting account");
      return INIT_FAILED;
     }
   if(!AccountInfoInteger(ACCOUNT_TRADE_ALLOWED) || !AccountInfoInteger(ACCOUNT_TRADE_EXPERT))
     {
      Print("GLFX init failed: trading by Expert Advisors is not allowed on this account");
      return INIT_FAILED;
     }
   if(!TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) || !MQLInfoInteger(MQL_TRADE_ALLOWED))
      Print("GLFX warning: algorithmic trading is switched off in the terminal; the EA will not trade until it is on");

   g_isNetting = (mm == ACCOUNT_MARGIN_MODE_RETAIL_NETTING);
   g_trade.SetExpertMagicNumber((ulong)InpMagic);
   g_trade.SetDeviationInPoints((ulong)InpDeviationPoints);
   g_trade.SetAsyncMode(false);
   g_trade.SetMarginMode();
   g_trade.LogLevel(LOG_LEVEL_NO);   // CTrade prints nothing; the EA logs its own bounded events

   ArrayInitialize(g_exitCount, 0);
   g_gvPrefix = "GLFX." + IntegerToString(InpMagic) + ".";
   RestoreState();

   Log(StringFormat("start: mode %d, %s + %s, gold weight %.1f%%, base %.2f lots, multiplier %.2f, trigger mode %d at %.2f%%, "
                    "TP %.2f%%, divergence %.2f%%, max levels %d, %s account",
                    (int)InpMode, InpGoldSymbol, InpIndexSymbol, InpGoldWeightPct, InpBaseGoldLots, InpMultiplier,
                    (int)InpAddTriggerMode, InpAddTriggerPct, InpBasketTPPct, InpDivergencePct, InpMaxLevels,
                    g_isNetting ? "netting" : "hedging"));
   return INIT_SUCCEEDED;
  }

void OnDeinit(const int reason)
  {
   PrintFormat("GLFX SUMMARY mode=%d cycles=%I64d take_profit=%I64d divergence_cut=%I64d breakeven=%I64d stop_out=%I64d "
               "closed_externally=%I64d max_level=%d max_exposure=%.2fx min_margin_level=%.1f%% skipped_adds_margin=%I64d "
               "failed_baskets=%I64d longest_cycle_days=%.1f stop_out_seen=%s halted=%s open_cycle=%s balance=%.2f log_lines=%d",
               (int)InpMode, g_cyclesDone, g_exitCount[GLFX_EXIT_TP], g_exitCount[GLFX_EXIT_DIVERGENCE],
               g_exitCount[GLFX_EXIT_BREAKEVEN], g_exitCount[GLFX_EXIT_STOPOUT], g_exitCount[GLFX_EXIT_EXTERNAL],
               g_maxLevel, g_maxExposure, g_minMarginLevel, g_skippedAddsMargin, g_failedBaskets,
               g_longestCycleSec / 86400.0, g_stopOut ? "yes" : "no", g_halted ? "yes" : "no",
               g_inCycle ? "yes" : "no", AccountInfoDouble(ACCOUNT_BALANCE), g_logLines);
  }

void OnTick()
  {
   if(g_halted)
      return;
   if(!g_inCycle && TimeCurrent() < g_nextEntryCheck)
      return;
   MqlTick tg, ti;
   if(!QuotesFresh(tg, ti))
      return;
   if(g_inCycle)
      ManageCycle(tg, ti);
   else
      TryEntry(tg, ti);
  }

void OnTradeTransaction(const MqlTradeTransaction &trans, const MqlTradeRequest &request, const MqlTradeResult &result)
  {
   if(trans.type != TRADE_TRANSACTION_DEAL_ADD || trans.deal == 0)
      return;
   if(!HistoryDealSelect(trans.deal))
      return;
   if(HistoryDealGetInteger(trans.deal, DEAL_REASON) == DEAL_REASON_SO && !g_stopOut)
     {
      g_stopOut = true;
      Log(StringFormat("stop-out deal #%I64u on %s", trans.deal, HistoryDealGetString(trans.deal, DEAL_SYMBOL)));
     }
  }

//--- net profit / maximum equity drawdown; -100 if any stop-out happened (spec section 6)
double OnTester()
  {
   bool stopOut = g_stopOut;
   if(!stopOut && HistorySelect(0, TimeCurrent()))
     {
      int n = HistoryDealsTotal();
      for(int i = 0; i < n && !stopOut; i++)
        {
         ulong deal = HistoryDealGetTicket(i);
         if(deal > 0 && HistoryDealGetInteger(deal, DEAL_REASON) == DEAL_REASON_SO)
            stopOut = true;
        }
     }
   if(stopOut)
      return -100.0;
   double net = TesterStatistics(STAT_PROFIT);
   double dd  = TesterStatistics(STAT_EQUITY_DD);
   if(dd <= 0.0)
      return 0.0;
   return net / dd;
  }
//+------------------------------------------------------------------+
