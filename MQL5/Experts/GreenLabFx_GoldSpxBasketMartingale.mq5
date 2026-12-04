//+------------------------------------------------------------------+
//| GreenLabFx_GoldSpxBasketMartingale.mq5                           |
//| greenLabFx research EA: buy-only 50/50 gold + S&P 500 basket     |
//| martingale, and its buy-and-hold benchmark. Rules: docs/spec.md  |
//|                                                                  |
//| Written by Claude (Anthropic, Claude Code) from Piotr's design;  |
//| independently reviewed by Codex (OpenAI).                        |
//+------------------------------------------------------------------+
#property copyright "Copyright (c) 2026 greenLab (Piotr). All rights reserved."
#property version   "1.04"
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
   GLFX_ADD_BASKET_LOSS = 0, // 0: basket loss, % of the basket's invested notional, since the last fill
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
input double                InpAddTriggerPct             = 5.0;                  // Addition trigger, % (mode 0: of invested notional; mode 1: price) (param4)
input int                   InpMaxLevels                 = 0;                    // Maximum additions, 0 = unlimited
input double                InpBasketCutPct              = 0.0;                  // Basket cut: close the basket at a loss of this % of the equity at its first fill; 0 = off
input int                   InpCutPauseHours             = 24;                   // After a basket cut, no new basket for this many hours
input double                InpBasketTPPct               = 1.0;                  // Basket take profit, % of the basket's invested notional (param3)
input double                InpDivergencePct             = 3.0;                  // Divergence cut per leg, %; 0 = cut and breakeven exit off (param1)
input int                   InpRestartDelaySec           = 10;                   // Wait after a cycle is confirmed closed, s
input bool                  InpIncludeSwap               = true;                 // Count swap in the basket P/L
input double                InpCommissionGoldPerLotSide  = 3.0;                  // Commission per lot per side, gold, account currency (USD here)
input double                InpCommissionIndexPerLotSide = 0.0;                  // Commission per lot per side, index, account currency (USD here)
input int                   InpMaxQuoteAgeSec            = 10;                   // Both quotes must be this fresh to act, s
input int                   InpRolloverBlockMin          = 10;                   // No entries or additions this close to 00:00 server time, min
input long                  InpMagic                     = 260101;               // Magic number
input int                   InpDeviationPoints           = 30;                   // Allowed slippage, points
input int                   InpMaxRetries                = 3;                    // Attempts per order
input int                   InpRetryDelayMs              = 500;                  // Pause between attempts, ms
input int                   InpRetryCooldownSec          = 60;                   // Wait after a failed basket entry, addition or close, s
input int                   InpMaxLogLines               = 20000;                // Hard cap on printed event lines per run
input string                InpRunTag                    = "";                   // Non-empty: OnTester writes a one-line pass summary to Common\Files\glfx_s2\<tag>_<maxlevels>_<cut>.csv

//--- exit reasons
enum ENUM_GLFX_EXIT
  {
   GLFX_EXIT_NONE = 0,
   GLFX_EXIT_TP,
   GLFX_EXIT_DIVERGENCE,
   GLFX_EXIT_BREAKEVEN,
   GLFX_EXIT_STOPOUT,
   GLFX_EXIT_EXTERNAL,
   GLFX_EXIT_INCOMPLETE,
   GLFX_EXIT_CUT,
   GLFX_EXIT_COUNT
  };

//--- basket opening result
enum ENUM_GLFX_OPEN
  {
   GLFX_OPEN_OK = 0,        // both legs filled
   GLFX_OPEN_FAILED,        // nothing left open by this attempt
   GLFX_OPEN_UNBALANCED     // the first leg could not be undone: the basket must be liquidated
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
      case GLFX_EXIT_INCOMPLETE: return "incomplete_basket";
      case GLFX_EXIT_CUT:        return "basket_cut";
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
   double            invested;     // notional at the entry prices of all open positions (what was put in)
   bool              investedValid; // false if any open position could not be valued (thresholds then wait)
  };

//--- state
CTrade   g_trade;
bool     g_inCycle            = false;
bool     g_closing            = false;
bool     g_halted             = false;
bool     g_stopOut            = false;
bool     g_bhDone             = false;
int      g_pendingReason      = GLFX_EXIT_NONE;
int      g_level              = 0;
long     g_cycleId            = 0;
double   g_B0                 = 0.0;
double   g_E0                 = 0.0;
double   g_plAtLastFill       = 0.0;
bool     g_needPlInit         = false;
double   g_lastFillGold       = 0.0;
double   g_lastFillIndex      = 0.0;
datetime g_cycleStart         = 0;
datetime g_flatSince          = 0;
datetime g_cutPauseUntil      = 0;
datetime g_cooldownUntil      = 0;
datetime g_nextEntryCheck     = 0;
datetime g_nextMarginCheck    = 0;
datetime g_nextCloseTry       = 0;
string   g_gvPrefix           = "";

//--- statistics for the summary
long     g_basketsOpened      = 0;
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
bool     g_marginApiLogged    = false;
bool     g_warnMin[2]         = {false, false};
bool     g_warnMax[2]         = {false, false};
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

//--- FNV-1a hash: a short, stable key for the account, magic and symbols
uint Fnv1a32(const string text)
  {
   uint h = 2166136261;
   int  n = StringLen(text);
   for(int i = 0; i < n; i++)
     {
      h ^= (uint)StringGetCharacter(text, i);
      h *= 16777619;
     }
   return h;
  }

int InitFail(const string msg, const int code)
  {
   if(!MQLInfoInteger(MQL_OPTIMIZATION))
      Print("GLFX init failed: ", msg);
   return code;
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

//--- nearest volume step, clamped to min/max; raised and capped volumes reported once per symbol and condition
double RoundVolume(const string sym, const double requested)
  {
   int    idx  = (sym == InpGoldSymbol) ? 0 : 1;
   double step = SymbolInfoDouble(sym, SYMBOL_VOLUME_STEP);
   double vmin = SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN);
   double vmax = SymbolInfoDouble(sym, SYMBOL_VOLUME_MAX);
   if(step <= 0.0)
      return 0.0;
   double v = NormalizeDouble(MathRound(requested / step) * step, VolumeDigits(step));
   if(requested < vmin - 1e-12)
     {
      if(!g_warnMin[idx])
        {
         Log(StringFormat("volume below the minimum on %s: requested %.4f, sent %.4f (exposure above the requested size)",
                          sym, requested, vmin));
         g_warnMin[idx] = true;
        }
      v = vmin;
     }
   if(v < vmin)
      v = vmin;
   if(vmax > 0.0 && v > vmax)
     {
      if(!g_warnMax[idx])
        {
         Log(StringFormat("volume capped at the maximum on %s: requested %.4f, sent %.4f", sym, requested, vmax));
         g_warnMax[idx] = true;
        }
      v = vmax;
     }
   return v;
  }

//--- index volume whose notional matches a gold volume at the chosen weight
double IndexVolumeFor(const double goldVol, const double goldPrice, const double indexAsk)
  {
   double goldNotional = goldVol * NotionalPerLot(InpGoldSymbol, goldPrice);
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

//--- 1 = enough free margin, 0 = not enough, -1 = the margin could not be calculated
int MarginCheck(const double vg, const double vi, const double askG, const double askI)
  {
   double mg = 0.0, mi = 0.0;
   if(!OrderCalcMargin(ORDER_TYPE_BUY, InpGoldSymbol, vg, askG, mg) ||
      !OrderCalcMargin(ORDER_TYPE_BUY, InpIndexSymbol, vi, askI, mi))
     {
      if(!g_marginApiLogged)
        {
         g_marginApiLogged = true;
         Log(StringFormat("margin calculation failed (error %d); the order is not sent", GetLastError()));
        }
      return -1;
     }
   return (mg + mi <= AccountInfoDouble(ACCOUNT_MARGIN_FREE)) ? 1 : 0;
  }

double CommissionRate(const string sym)
  {
   return (sym == InpGoldSymbol) ? InpCommissionGoldPerLotSide : InpCommissionIndexPerLotSide;
  }

//--- the selected position belongs to this EA (magic + one of the two symbols)
bool IsOurPosition(string &sym)
  {
   if(PositionGetInteger(POSITION_MAGIC) != InpMagic)
      return false;
   sym = PositionGetString(POSITION_SYMBOL);
   return (sym == InpGoldSymbol || sym == InpIndexSymbol);
  }

int LevelFromComment(const string comment)
  {
   if(StringFind(comment, "GLFX ") != 0)
      return -1;
   int p = StringFind(comment, " L");
   if(p < 0)
      return -1;
   return (int)StringToInteger(StringSubstr(comment, p + 2));
  }

//+------------------------------------------------------------------+
//| Basket valuation (spec section 1)                                |
//+------------------------------------------------------------------+
void ReadBasket(Basket &b, const double bidGold, const double bidIndex)
  {
   ZeroMemory(b);
   double wGold = 0.0, wIndex = 0.0, investedGold = 0.0, investedIndex = 0.0;
   bool   unvalued = false;
   long newestGoldTime = -1, newestIndexTime = -1;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(PositionGetTicket(i) == 0)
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
      double perLot = NotionalPerLot(sym, open);
      if(perLot <= 0.0)
         unvalued = true;
      if(sym == InpGoldSymbol)
         investedGold  += vol * perLot;
      else
         investedIndex += vol * perLot;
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
   b.invested      = investedGold + investedIndex;
   b.investedValid = (!unvalued && b.invested > 0.0);
   b.notional = b.volGold  * NotionalPerLot(InpGoldSymbol,  bidGold)
              + b.volIndex * NotionalPerLot(InpIndexSymbol, bidIndex);
  }

//--- highest level in the comments of the EA's open positions, -1 if none (used on restart only)
int MaxCommentLevel()
  {
   int best = -1;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(PositionGetTicket(i) == 0)
         continue;
      string sym;
      if(!IsOurPosition(sym))
         continue;
      int lvl = LevelFromComment(PositionGetString(POSITION_COMMENT));
      if(lvl > best)
         best = lvl;
     }
   return best;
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

double OurVolume(const string symbol)
  {
   double v = 0.0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(PositionGetTicket(i) == 0)
         continue;
      string sym;
      if(IsOurPosition(sym) && sym == symbol)
         v += PositionGetDouble(POSITION_VOLUME);
     }
   return v;
  }

//--- newest EA position on a symbol (ticket and open price); false if there is none
bool NewestOurPosition(const string symbol, ulong &ticket, double &price)
  {
   long newest = -1;
   ticket = 0;
   price  = 0.0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      ulong t = PositionGetTicket(i);
      if(t == 0)
         continue;
      string sym;
      if(!IsOurPosition(sym) || sym != symbol)
         continue;
      long tmsc = PositionGetInteger(POSITION_TIME_MSC);
      if(tmsc > newest)
        {
         newest = tmsc;
         ticket = t;
         price  = PositionGetDouble(POSITION_PRICE_OPEN);
        }
     }
   return (ticket != 0);
  }

//+------------------------------------------------------------------+
//| Persistent state in terminal global variables (no files)         |
//| Cycle keys are cleared at the end of each cycle; run keys (FLAT, |
//| CUTP, BH, SO) persist. In the tester every run starts clean.     |
//+------------------------------------------------------------------+
void GvSet(const string key, const double value)
  {
   GlobalVariableSet(g_gvPrefix + key, value);
  }

double GvOr(const string key, const double fallback, bool &found)
  {
   double v = 0.0;
   found = GlobalVariableGet(g_gvPrefix + key, v);
   return found ? v : fallback;
  }

void SaveCycleState()
  {
   GvSet("B0",    g_B0);
   GvSet("E0",    g_E0);
   GvSet("PL",    g_plAtLastFill);
   GvSet("LFG",   g_lastFillGold);
   GvSet("LFI",   g_lastFillIndex);
   GvSet("LVL",   (double)g_level);
   GvSet("CYC",   (double)g_cycleId);
   GvSet("START", (double)g_cycleStart);
   GvSet("CLS",   g_closing ? (double)g_pendingReason : 0.0);
  }

void ClearCycleState()
  {
   string keys[] = {"B0", "E0", "PL", "LFG", "LFI", "LVL", "CYC", "START", "CLS"};
   for(int i = 0; i < ArraySize(keys); i++)
      GlobalVariableDel(g_gvPrefix + keys[i]);
  }

bool StopOutInHistory(const datetime from)
  {
   if(!HistorySelect(from, TimeCurrent()))
      return false;
   int n = HistoryDealsTotal();
   for(int i = 0; i < n; i++)
     {
      ulong deal = HistoryDealGetTicket(i);
      if(deal > 0 && HistoryDealGetInteger(deal, DEAL_REASON) == DEAL_REASON_SO)
         return true;
     }
   return false;
  }

void RestoreState()
  {
   if(MQLInfoInteger(MQL_TESTER))
     {
      GlobalVariablesDeleteAll(g_gvPrefix);   // every tester run and optimisation pass starts clean
      return;
     }
   bool f = false;
   g_flatSince = (datetime)(long)GvOr("FLAT", 0.0, f);
   g_cutPauseUntil = (datetime)(long)GvOr("CUTP", 0.0, f);
   g_bhDone    = (GvOr("BH", 0.0, f) > 0.0);
   g_stopOut   = (GvOr("SO", 0.0, f) > 0.0);
   datetime lastStart = (datetime)(long)GvOr("START", 0.0, f);
   if(!g_stopOut && lastStart > 0 && StopOutInHistory(lastStart))
     {
      g_stopOut = true;
      GvSet("SO", 1.0);
     }
   int cls = (int)GvOr("CLS", 0.0, f);
   if(CountOurPositions() == 0 && cls != GLFX_EXIT_CUT)
     {
      ClearCycleState();
      return;
     }
   Basket b;
   ReadBasket(b, SymbolInfoDouble(InpGoldSymbol, SYMBOL_BID), SymbolInfoDouble(InpIndexSymbol, SYMBOL_BID));
   g_inCycle       = true;
   int savedLevel  = (int)GvOr("LVL", -1.0, f);
   int commentLvl  = MaxCommentLevel();
   g_level         = MathMax(savedLevel, commentLvl);
   if(g_level < 0)
      g_level = MathMax(MathMax(b.nGold, b.nIndex) - 1, 0);
   g_B0            = GvOr("B0", AccountInfoDouble(ACCOUNT_BALANCE), f);
   g_E0            = GvOr("E0", g_B0, f);
   if(!f)
      Log(StringFormat("state restored without first-fill equity (E0), using B0 %.2f", g_B0));
   g_plAtLastFill  = GvOr("PL", 0.0, f);
   g_needPlInit    = !f;
   g_lastFillGold  = GvOr("LFG", b.newestGold,  f);
   g_lastFillIndex = GvOr("LFI", b.newestIndex, f);
   g_cycleId       = (long)GvOr("CYC", 1.0, f);
   g_cycleStart    = (datetime)(long)GvOr("START", (double)TimeCurrent(), f);
   if(cls > GLFX_EXIT_NONE && cls < GLFX_EXIT_COUNT)
     {
      g_closing       = true;
      g_pendingReason = cls;
     }
   if(!g_stopOut && StopOutInHistory(g_cycleStart))
     {
      g_stopOut = true;
      GvSet("SO", 1.0);
     }
   if(InpMode == GLFX_MODE_BUY_HOLD)
      g_bhDone = true;
   if(g_level > g_maxLevel)
      g_maxLevel = g_level;
   Log(StringFormat("state restored: cycle %I64d, level %d, B0 %.2f, gold %.2f lots, index %.2f lots, closing %s, stop-out %s",
                    g_cycleId, g_level, g_B0, b.volGold, b.volIndex, g_closing ? ExitName(g_pendingReason) : "no",
                    g_stopOut ? "yes" : "no"));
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

//--- market buy; after a reported failure the positions are reconciled, so an order that executed anyway counts as filled
bool SendBuy(const string sym, const double vol, const string comment,
             double &fillPrice, double &filledVol, ulong &ticket)
  {
   double before = OurVolume(sym);
   for(int attempt = 1; attempt <= InpMaxRetries; attempt++)
     {
      if(attempt > 1 && OurVolume(sym) > before + 1e-8)
        {
         // the previous attempt executed after it reported a failure
         filledVol = OurVolume(sym) - before;
         NewestOurPosition(sym, ticket, fillPrice);
         Log(StringFormat("buy %.2f %s: a late fill of %.2f was found before the retry; treated as filled", vol, sym, filledVol));
         return true;
        }
      g_trade.SetTypeFillingBySymbol(sym);
      bool ok = g_trade.Buy(vol, sym, 0.0, 0.0, 0.0, comment);
      uint rc = g_trade.ResultRetcode();
      if(ok && (rc == TRADE_RETCODE_DONE || rc == TRADE_RETCODE_DONE_PARTIAL))
        {
         g_lastLoggedRetcode = 0;
         ulong deal = g_trade.ResultDeal();
         filledVol  = g_trade.ResultVolume();
         fillPrice  = g_trade.ResultPrice();
         ticket     = g_trade.ResultOrder();   // hedging: the position ticket is the opening order ticket
         if(deal > 0 && HistoryDealSelect(deal))
           {
            long posId = HistoryDealGetInteger(deal, DEAL_POSITION_ID);
            if(posId > 0)
               ticket = (ulong)posId;
            if(fillPrice <= 0.0)
               fillPrice = HistoryDealGetDouble(deal, DEAL_PRICE);
           }
         if(fillPrice <= 0.0 || !PositionSelectByTicket(ticket))
           {
            double p = 0.0;
            ulong  t = 0;
            if(NewestOurPosition(sym, t, p))
              {
               ticket = t;
               if(fillPrice <= 0.0)
                  fillPrice = p;
              }
           }
         if(rc == TRADE_RETCODE_DONE_PARTIAL)
            Log(StringFormat("partial fill on %s: requested %.2f, filled %.2f", sym, vol, filledVol));
         return true;
        }
      double after = OurVolume(sym);
      if(after > before + 1e-8)
        {
         filledVol = after - before;
         NewestOurPosition(sym, ticket, fillPrice);
         Log(StringFormat("buy %.2f %s reported retcode %u but a fill of %.2f was found; treated as filled",
                          vol, sym, rc, filledVol));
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

//--- opens both legs, gold first; the index leg is sized from the gold volume actually filled
int OpenBasket(const double vg, const int level, const long cycleForComment,
               double &fillGold, double &fillIndex, double &filledGold, double &filledIndex)
  {
   string comment = StringFormat("GLFX c%I64d L%d", cycleForComment, level);
   ulong  tgk = 0, tik = 0;
   int    result = GLFX_OPEN_FAILED;
   if(SendBuy(InpGoldSymbol, vg, comment, fillGold, filledGold, tgk))
     {
      MqlTick ti;
      double vi = 0.0;
      if(SymbolInfoTick(InpIndexSymbol, ti))
         vi = IndexVolumeFor(filledGold, fillGold, ti.ask);
      double mi = 0.0;
      bool funded = (vi > 0.0 && OrderCalcMargin(ORDER_TYPE_BUY, InpIndexSymbol, vi, ti.ask, mi) &&
                     mi <= AccountInfoDouble(ACCOUNT_MARGIN_FREE));
      if(funded && SendBuy(InpIndexSymbol, vi, comment, fillIndex, filledIndex, tik))
        {
         if(filledIndex < vi - 1e-8)
            Log(StringFormat("index leg filled %.2f of %.2f lots; the basket continues with the filled volume",
                             filledIndex, vi));
         result = GLFX_OPEN_OK;
        }
      else
        {
         // undo the gold leg of this attempt; if that fails too, the whole basket is liquidated
         result = ClosePosition(tgk, InpGoldSymbol) ? GLFX_OPEN_FAILED : GLFX_OPEN_UNBALANCED;
        }
     }
   if(result != GLFX_OPEN_OK)
     {
      g_failedBaskets++;
      g_cooldownUntil = TimeCurrent() + InpRetryCooldownSec;
      if(result == GLFX_OPEN_UNBALANCED)
         Log(StringFormat("basket at level %d left unbalanced (gold leg could not be undone); liquidating", level));
      else if(!g_lastBasketFailed)
         Log(StringFormat("basket at level %d not completed; next try after %d s", level, InpRetryCooldownSec));
      g_lastBasketFailed = true;
      return result;
     }
   g_lastBasketFailed = false;
   return result;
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

void ResetCycleFlags()
  {
   g_marginLoggedLevel = -1;
   g_maxLevelLogged    = -1;
   g_closeFailLogged   = false;
   g_oneLegLogged      = false;
   g_nextMarginCheck   = 0;
   g_nextCloseTry      = 0;
  }

void StartClosing(const int reason)
  {
   g_closing       = true;
   g_pendingReason = reason;
   g_nextCloseTry  = 0;
   GvSet("CLS", (double)reason);
  }

//--- reads the basket right after a fill: new P/L baseline and risk sample
void AfterFill()
  {
   MqlTick ng, ni;
   SymbolInfoTick(InpGoldSymbol, ng);
   SymbolInfoTick(InpIndexSymbol, ni);
   Basket nb;
   ReadBasket(nb, ng.bid, ni.bid);
   g_plAtLastFill = nb.pl;
   g_needPlInit   = false;
   UpdateRiskStats(nb);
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
   if(reason == GLFX_EXIT_CUT)
     {
      g_cutPauseUntil = now + (datetime)InpCutPauseHours * 3600;
      GvSet("CUTP", (double)g_cutPauseUntil);
      Log("basket cut: no new basket until " + TimeToString(g_cutPauseUntil, TIME_DATE | TIME_SECONDS));
     }
   ClearCycleState();
   GvSet("FLAT", (double)now);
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
   if(b.investedValid && b.pl >= InpBasketTPPct / 100.0 * b.invested)
      return GLFX_EXIT_TP;
   if(InpDivergencePct > 0.0 && b.avgGold > 0.0 && b.avgIndex > 0.0)
     {
      double mg = (tg.bid - b.avgGold)  / b.avgGold  * 100.0;
      double mi = (ti.bid - b.avgIndex) / b.avgIndex * 100.0;
      if((mg >= InpDivergencePct && mi <= -InpDivergencePct) ||
         (mi >= InpDivergencePct && mg <= -InpDivergencePct))
         return GLFX_EXIT_DIVERGENCE;
     }
   if(InpBasketCutPct > 0.0 && g_E0 > 0.0 && b.pl <= -InpBasketCutPct / 100.0 * g_E0)
      return GLFX_EXIT_CUT;
   if(InpDivergencePct > 0.0 && g_level >= 1 && b.pl >= 0.0)
      return GLFX_EXIT_BREAKEVEN;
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
      trigger = (b.investedValid && b.pl <= g_plAtLastFill - InpAddTriggerPct / 100.0 * b.invested);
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
   int margin = MarginCheck(vg, vi, tg.ask, ti.ask);
   if(margin != 1)
     {
      // rechecked at most once a minute (spec section 2)
      g_nextMarginCheck = now + 60;
      if(margin == 0 && g_marginLoggedLevel != g_level)
        {
         g_marginLoggedLevel = g_level;
         g_skippedAddsMargin++;
         Log(StringFormat("addition to level %d skipped: not enough free margin for gold %.2f + index %.2f (margin level %.1f%%)",
                          next, vg, vi, AccountInfoDouble(ACCOUNT_MARGIN_LEVEL)));
        }
      return;
     }
   double fg = 0.0, fi = 0.0, vgf = 0.0, vif = 0.0;
   int res = OpenBasket(vg, next, g_cycleId, fg, fi, vgf, vif);
   if(res == GLFX_OPEN_FAILED)
      return;
   if(res == GLFX_OPEN_UNBALANCED)
     {
      StartClosing(GLFX_EXIT_INCOMPLETE);
      return;
     }
   g_level         = next;
   g_lastFillGold  = fg;
   g_lastFillIndex = fi;
   g_nextMarginCheck = 0;
   if(g_level > g_maxLevel)
      g_maxLevel = g_level;
   AfterFill();
   SaveCycleState();
   Log(StringFormat("cycle %I64d addition to level %d: gold %.2f @ %.2f, index %.2f @ %.2f, basket P/L %.2f, margin level %.1f%%",
                    g_cycleId, g_level, vgf, fg, vif, fi, g_plAtLastFill, AccountInfoDouble(ACCOUNT_MARGIN_LEVEL)));
  }

void TryEntry(const MqlTick &tg, const MqlTick &ti)
  {
   datetime now = TimeCurrent();
   if(InpMode == GLFX_MODE_BUY_HOLD && g_bhDone)
      return;
   if(now < g_cutPauseUntil)
      return;
   if(now - g_flatSince < InpRestartDelaySec || now < g_cooldownUntil || InRolloverBlock())
      return;
   if(!TradingAllowedNow())
      return;
   double vg = RoundVolume(InpGoldSymbol, InpBaseGoldLots);
   double vi = IndexVolumeFor(vg, tg.ask, ti.ask);
   if(vg <= 0.0 || vi <= 0.0)
      return;
   int margin = MarginCheck(vg, vi, tg.ask, ti.ask);
   if(margin != 1)
     {
      if(margin == 0 && !g_baseMarginLogged)
        {
         Log(StringFormat("cannot open the base basket (gold %.2f + index %.2f): not enough free margin; idle while this lasts",
                          vg, vi));
         g_baseMarginLogged = true;
        }
      g_nextEntryCheck = now + 60;   // rechecked at most once a minute (spec section 2)
      return;
     }
   g_baseMarginLogged = false;
   double b0 = AccountInfoDouble(ACCOUNT_BALANCE);
   double fg = 0.0, fi = 0.0, vgf = 0.0, vif = 0.0;
   int res = OpenBasket(vg, 0, g_cycleId + 1, fg, fi, vgf, vif);
   if(res == GLFX_OPEN_FAILED)
      return;
   g_E0 = (res == GLFX_OPEN_OK) ? AccountInfoDouble(ACCOUNT_EQUITY) : 0.0;
   g_cycleId++;
   g_inCycle       = true;
   g_level         = 0;
   g_B0            = b0;
   g_cycleStart    = now;
   g_lastFillGold  = fg;
   g_lastFillIndex = fi;
   ResetCycleFlags();
   if(res == GLFX_OPEN_UNBALANCED)
     {
      SaveCycleState();
      StartClosing(GLFX_EXIT_INCOMPLETE);
      return;
     }
   g_basketsOpened++;
   if(InpMode == GLFX_MODE_BUY_HOLD)
     {
      g_bhDone = true;
      GvSet("BH", 1.0);
     }
   AfterFill();
   SaveCycleState();
   Log(StringFormat("cycle %I64d start (%s): gold %.2f @ %.2f, index %.2f @ %.2f, B0 %.2f",
                    g_cycleId, InpMode == GLFX_MODE_BUY_HOLD ? "buy and hold" : "martingale",
                    vgf, fg, vif, fi, g_B0));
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
      StartClosing(GLFX_EXIT_STOPOUT);   // a stop-out closed part of the basket: close the rest and stop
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
      StartClosing(reason);
      Log(StringFormat("cycle %I64d exit signal %s at level %d: basket P/L %.2f",
                       g_cycleId, ExitName(reason), g_level, b.pl));
     }
   if(TimeCurrent() < g_nextCloseTry)
      return;
   if(CloseAll())
     {
      EndCycle(g_pendingReason);
      return;
     }
   g_nextCloseTry = TimeCurrent() + MathMax(InpRetryCooldownSec, 5);
   if(!g_closeFailLogged)
     {
      g_closeFailLogged = true;
      Log(StringFormat("cycle %I64d: not every position closed; retrying every %d s", g_cycleId, MathMax(InpRetryCooldownSec, 5)));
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
      !(InpBasketCutPct >= 0.0 && InpBasketCutPct < 100.0) || InpCutPauseHours < 0 ||
      InpDivergencePct < 0.0 || InpRestartDelaySec < 0 || InpCommissionGoldPerLotSide < 0.0 ||
      InpCommissionIndexPerLotSide < 0.0 || InpMaxQuoteAgeSec <= 0 || InpRolloverBlockMin < 0 ||
      InpRolloverBlockMin >= 720 || InpDeviationPoints < 0 || InpMaxRetries < 1 || InpRetryDelayMs < 0 ||
      InpRetryCooldownSec < 0 || InpMaxLogLines < 0)
      return InitFail("an input is out of range (see docs/spec.md section 5)", INIT_PARAMETERS_INCORRECT);
   bool custom = false;
   if(!SymbolExist(InpGoldSymbol, custom) || !SymbolExist(InpIndexSymbol, custom))
      return InitFail("symbol not found: " + InpGoldSymbol + " / " + InpIndexSymbol, INIT_FAILED);
   if(!SymbolSelect(InpGoldSymbol, true) || !SymbolSelect(InpIndexSymbol, true))
      return InitFail("cannot select " + InpGoldSymbol + " / " + InpIndexSymbol + " in Market Watch", INIT_FAILED);
   string syms[] = {InpGoldSymbol, InpIndexSymbol};
   for(int i = 0; i < 2; i++)
     {
      if(SymbolInfoDouble(syms[i], SYMBOL_VOLUME_STEP) <= 0.0 || SymbolInfoDouble(syms[i], SYMBOL_TRADE_TICK_SIZE) <= 0.0)
         return InitFail("invalid contract specification (volume step or tick size) on " + syms[i], INIT_FAILED);
      if(!SymbolBuyable(syms[i]))
         return InitFail("buying is not allowed on " + syms[i], INIT_FAILED);
      if((SymbolInfoInteger(syms[i], SYMBOL_ORDER_MODE) & SYMBOL_ORDER_MARKET) == 0)
         return InitFail("market orders are not allowed on " + syms[i], INIT_FAILED);
     }
   if((ENUM_ACCOUNT_MARGIN_MODE)AccountInfoInteger(ACCOUNT_MARGIN_MODE) != ACCOUNT_MARGIN_MODE_RETAIL_HEDGING)
      return InitFail("a retail hedging account is required (netting and exchange accounts are not supported)", INIT_FAILED);
   if(AccountInfoInteger(ACCOUNT_FIFO_CLOSE))
      return InitFail("FIFO-close accounts are not supported (an addition could not be undone)", INIT_FAILED);
   if(!AccountInfoInteger(ACCOUNT_TRADE_ALLOWED) || !AccountInfoInteger(ACCOUNT_TRADE_EXPERT))
      return InitFail("trading by Expert Advisors is not allowed on this account", INIT_FAILED);
   if(!TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) || !MQLInfoInteger(MQL_TRADE_ALLOWED))
      return InitFail("algorithmic trading is switched off in the terminal or for this EA", INIT_FAILED);

   g_trade.SetExpertMagicNumber((ulong)InpMagic);
   g_trade.SetDeviationInPoints((ulong)InpDeviationPoints);
   g_trade.SetAsyncMode(false);
   g_trade.SetMarginMode();
   g_trade.LogLevel(LOG_LEVEL_NO);   // CTrade prints nothing; the EA logs its own bounded events

   ArrayInitialize(g_exitCount, 0);
   string identity = AccountInfoString(ACCOUNT_SERVER) + "|" + IntegerToString(AccountInfoInteger(ACCOUNT_LOGIN)) + "|" +
                     IntegerToString(InpMagic) + "|" + InpGoldSymbol + "|" + InpIndexSymbol;
   g_gvPrefix = StringFormat("GLFX.%08X.", Fnv1a32(identity));   // 14 characters, far below the 63-character limit
   RestoreState();

   Log(StringFormat("start v1.04: mode %d, %s + %s, gold weight %.1f%%, base %.2f lots, multiplier %.2f, trigger mode %d at %.2f%%, "
                    "TP %.2f%%, divergence %.2f%%, max levels %d, basket cut %.2f%%, cut pause %d hours, run tag '%s'",
                    (int)InpMode, InpGoldSymbol, InpIndexSymbol, InpGoldWeightPct, InpBaseGoldLots, InpMultiplier,
                    (int)InpAddTriggerMode, InpAddTriggerPct, InpBasketTPPct, InpDivergencePct, InpMaxLevels,
                    InpBasketCutPct, InpCutPauseHours, InpRunTag));
   return INIT_SUCCEEDED;
  }

//--- summary for single runs (MT5 does not print from optimisation passes; there OnTester carries the answer)
void OnDeinit(const int reason)
  {
   double testerMinMargin = MQLInfoInteger(MQL_TESTER) ? TesterStatistics(STAT_MIN_MARGINLEVEL) : 0.0;
   PrintFormat("GLFX SUMMARY mode=%d baskets=%I64d cycles=%I64d take_profit=%I64d divergence_cut=%I64d breakeven=%I64d "
               "stop_out=%I64d closed_externally=%I64d incomplete_basket=%I64d basket_cut=%I64d max_level=%d max_exposure=%.2fx "
               "min_margin_level=%.1f%% tester_min_margin_level=%.1f%% skipped_adds_margin=%I64d failed_baskets=%I64d "
               "longest_cycle_days=%.1f stop_out_seen=%s halted=%s open_cycle=%s balance=%.2f log_lines=%d",
               (int)InpMode, g_basketsOpened, g_cyclesDone, g_exitCount[GLFX_EXIT_TP], g_exitCount[GLFX_EXIT_DIVERGENCE],
               g_exitCount[GLFX_EXIT_BREAKEVEN], g_exitCount[GLFX_EXIT_STOPOUT], g_exitCount[GLFX_EXIT_EXTERNAL],
               g_exitCount[GLFX_EXIT_INCOMPLETE], g_exitCount[GLFX_EXIT_CUT], g_maxLevel, g_maxExposure, g_minMarginLevel, testerMinMargin,
               g_skippedAddsMargin, g_failedBaskets, g_longestCycleSec / 86400.0, g_stopOut ? "yes" : "no",
               g_halted ? "yes" : "no", g_inCycle ? "yes" : "no", AccountInfoDouble(ACCOUNT_BALANCE), g_logLines);
  }

void OnTick()
  {
   if(g_halted)
      return;
   if(g_stopOut && !g_inCycle)
     {
      g_halted = true;
      Log("stop-out recorded while flat: the EA stops trading for the rest of the run");
      return;
     }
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
      GvSet("SO", 1.0);
      Log(StringFormat("stop-out deal #%I64u on %s", trans.deal, HistoryDealGetString(trans.deal, DEAL_SYMBOL)));
     }
  }

void WritePassSummary(const bool stopOut)
  {
   string path = StringFormat("glfx_s2\\%s_%d_%.0f.csv", InpRunTag, InpMaxLevels, InpBasketCutPct);
   int file = FileOpen(path, FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_COMMON, ',');
   if(file == INVALID_HANDLE)
     {
      Log(StringFormat("cannot open pass summary %s (error %d)", path, GetLastError()));
      return;
     }
   if(FileWrite(file, "max_levels", "cut_pct", "baskets", "cycles", "take_profit", "divergence_cut", "breakeven",
                "stop_out", "closed_externally", "incomplete_basket", "basket_cut", "max_level", "min_margin_level",
                "stop_out_seen", "net", "equity_dd_rel_pct", "equity_dd_pct", "equity_dd_money", "trades", "balance") == 0 ||
      FileWrite(file, InpMaxLevels, InpBasketCutPct, g_basketsOpened, g_cyclesDone, g_exitCount[GLFX_EXIT_TP],
                g_exitCount[GLFX_EXIT_DIVERGENCE], g_exitCount[GLFX_EXIT_BREAKEVEN], g_exitCount[GLFX_EXIT_STOPOUT],
                g_exitCount[GLFX_EXIT_EXTERNAL], g_exitCount[GLFX_EXIT_INCOMPLETE], g_exitCount[GLFX_EXIT_CUT],
                g_maxLevel, g_minMarginLevel, (int)stopOut, TesterStatistics(STAT_PROFIT),
                TesterStatistics(STAT_EQUITY_DDREL_PERCENT), TesterStatistics(STAT_EQUITYDD_PERCENT),
                TesterStatistics(STAT_EQUITY_DD), (long)TesterStatistics(STAT_TRADES), AccountInfoDouble(ACCOUNT_BALANCE)) == 0)
      Log(StringFormat("cannot write pass summary %s (error %d)", path, GetLastError()));
   FileClose(file);
  }

//--- -100 if any stop-out happened; -10 if no basket was ever opened; otherwise net profit / maximum equity drawdown
double OnTester()
  {
   bool stopOut = g_stopOut || StopOutInHistory(0);
   if(InpRunTag != "")
      WritePassSummary(stopOut);
   if(stopOut)
      return -100.0;
   if(g_basketsOpened == 0)
      return -10.0;
   double net = TesterStatistics(STAT_PROFIT);
   double dd  = TesterStatistics(STAT_EQUITY_DD);
   if(dd <= 0.0)
      return 0.0;
   return net / dd;
  }
//+------------------------------------------------------------------+
