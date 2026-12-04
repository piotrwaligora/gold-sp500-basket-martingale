// Study 3: monthly purchases and lump-sum buy and hold (docs/study3-spec.md).
#property copyright "Copyright (c) 2026 greenLab (Piotr). All rights reserved."
#property version   "1.00"

#include <Trade\Trade.mqh>

input int    InpPlan             = 0;                 // 0 monthly, 1 lump
input int    InpAsset            = 2;                 // 0 gold, 1 index, 2 both
input int    InpLeverageStep     = 0;                 // 1, 2, 3, 5, 10, 20
input double InpMonthlyDeposit   = 400.0;
input int    InpPurchaseDay      = 15;
input string InpGoldSymbol       = "XAUUSD_2";
input string InpIndexSymbol      = "USA_500_Index_2";
input string InpRunTag           = "glfx";
input int    InpMaxQuoteAgeSec   = 10;
input int    InpRolloverBlockMin = 10;
input long   InpMagic            = 260101;
input int    InpDeviationPoints  = 30;
input int    InpMaxRetries       = 3;
input int    InpRetryDelayMs     = 500;
input int    InpRetryCooldownSec = 60;

struct CashFlow
  {
   datetime time;
   double   amount; // positive magnitude of the investor's contribution
  };

CTrade   g_trade;
CashFlow g_flows[];
string   g_symbol[2];
int      g_leverage;
datetime g_start;
int      g_fundedMonth = 0;
int      g_purchaseMonth = 0;
bool     g_pending[2];
bool     g_filled[2];
datetime g_retryAt[2];
datetime g_depositRetryAt = 0;
double   g_deposits = 0.0;   // all cash put in (IRR)
double   g_alloc = 0.0;      // cash the purchase target is built on; reset to equity after a stop-out (spec §2)
long     g_purchases = 0, g_skipped = 0, g_refused = 0, g_stopOuts = 0;
double   g_minMargin = DBL_MAX;
int      g_file = INVALID_HANDLE;
long     g_lastDay = -1;
double   g_irr = 0.0;
int      g_logLines = 0;

bool Selected(const int leg)
  {
   return InpAsset == 2 || InpAsset == leg;
  }

void Log(const string msg)
  {
   if(!MQLInfoInteger(MQL_OPTIMIZATION) && g_logLines < 20000)
     {
      Print("GLFX ", msg);
      g_logLines++;
     }
  }

int Month(const MqlDateTime &dt)
  {
   return dt.year * 100 + dt.mon;
  }

// Session endpoints are seconds from midnight (24:00 may be 86400).
bool SessionOpen(const string sym, const MqlDateTime &dt)
  {
   int seconds = dt.hour * 3600 + dt.min * 60 + dt.sec;
   for(int back = 0; back <= 1; back++)
     {
      ENUM_DAY_OF_WEEK day = (ENUM_DAY_OF_WEEK)((dt.day_of_week + 7 - back) % 7);
      datetime from, until;
      for(uint session = 0; SymbolInfoSessionTrade(sym, day, session, from, until); session++)
        {
         long start = (long)from % 86400;
         long end = (long)until;
         if(end <= start)
            end += 86400;
         long at = seconds + back * 86400;
         if(at >= start && at < end)
            return true;
        }
     }
   return false;
  }

bool CanBuy(const string sym, MqlTick &tick, const MqlDateTime &dt)
  {
   int minute = dt.hour * 60 + dt.min;
   if(minute < InpRolloverBlockMin || minute >= 1440 - InpRolloverBlockMin)
      return false;
   if(!MQLInfoInteger(MQL_TRADE_ALLOWED) || !TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) ||
      !AccountInfoInteger(ACCOUNT_TRADE_ALLOWED) || !AccountInfoInteger(ACCOUNT_TRADE_EXPERT))
      return false;
   long mode = SymbolInfoInteger(sym, SYMBOL_TRADE_MODE);
   return (mode == SYMBOL_TRADE_MODE_FULL || mode == SYMBOL_TRADE_MODE_LONGONLY) &&
          SymbolInfoTick(sym, tick) && tick.bid > 0.0 && tick.ask > 0.0 &&
          TimeCurrent() - tick.time <= InpMaxQuoteAgeSec && SessionOpen(sym, dt);
  }

double PerLotFactor(const string sym)
  {
   double size = SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE);
   return size > 0.0 ? SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_VALUE) / size : 0.0;
  }

// The open price is the fill price (volume-weighted on a netting account).
// Reading only surviving lots also removes the entry basis of any stopped-out lots.
double PositionNotional(const string sym, const double factor, const bool atEntry)
  {
   double total = 0.0;
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(PositionGetTicket(i) == 0 || PositionGetInteger(POSITION_MAGIC) != InpMagic ||
         PositionGetString(POSITION_SYMBOL) != sym || PositionGetInteger(POSITION_TYPE) != POSITION_TYPE_BUY)
         continue;
      double price = PositionGetDouble(atEntry ? POSITION_PRICE_OPEN : POSITION_PRICE_CURRENT);
      total += PositionGetDouble(POSITION_VOLUME) * price * factor;
     }
   return total;
  }

bool HasActiveOrder(const string sym)
  {
   for(int i = OrdersTotal() - 1; i >= 0; i--)
      if(OrderGetTicket(i) > 0 && OrderGetInteger(ORDER_MAGIC) == InpMagic && OrderGetString(ORDER_SYMBOL) == sym)
         return true;
   return false;
  }

// Find the largest admissible whole number of steps. A calculation failure
// defers the purchase, while zero affordable lots completes this month's attempt.
bool FitMargin(const string sym, const double ask, const double step, const long minSteps, long &steps)
  {
   double free = AccountInfoDouble(ACCOUNT_MARGIN_FREE), required;
   if(!OrderCalcMargin(ORDER_TYPE_BUY, sym, NormalizeDouble(steps * step, 8), ask, required))
      return false;
   if(required <= free)
      return true;
   long low = minSteps, high = steps - 1, best = 0;
   while(low <= high)
     {
      long mid = low + (high - low) / 2;
      if(!OrderCalcMargin(ORDER_TYPE_BUY, sym, NormalizeDouble(mid * step, 8), ask, required))
         return false;
      if(required <= free)
        {
         best = mid;
         low = mid + 1;
        }
      else
         high = mid - 1;
     }
   Log(StringFormat("%s free margin %.2f limits %.8f lots to %.8f", sym, free, steps * step, best * step));
   steps = best;
   return true;
  }

bool Retryable(const uint rc)
  {
   return rc == TRADE_RETCODE_REQUOTE || rc == TRADE_RETCODE_PRICE_CHANGED || rc == TRADE_RETCODE_PRICE_OFF ||
          rc == TRADE_RETCODE_TIMEOUT || rc == TRADE_RETCODE_CONNECTION || rc == TRADE_RETCODE_TOO_MANY_REQUESTS;
  }

// Re-read quotes, entry basis and free margin before every chunk and retry.
bool Purchase(const int leg)
  {
   string sym = g_symbol[leg];
   double step = SymbolInfoDouble(sym, SYMBOL_VOLUME_STEP);
   long minSteps = (long)MathCeil(SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN) / step - 1e-10);
   long maxSteps = (long)MathFloor(SymbolInfoDouble(sym, SYMBOL_VOLUME_MAX) / step + 1e-10);
   double target = g_leverage * g_alloc / (InpAsset == 2 ? 2.0 : 1.0);
   int attempt = 0;
   while(!IsStopped())
     {
      MqlDateTime dt;
      TimeCurrent(dt);
      MqlTick tick;
      if((InpPlan == 0 && Month(dt) != g_purchaseMonth) || !CanBuy(sym, tick, dt) || HasActiveOrder(sym))
         return false;
      double factor = PerLotFactor(sym);
      if(factor <= 0.0)
         return false;
      double bought = PositionNotional(sym, factor, true);
      long steps = (long)MathFloor((target - bought) / (tick.ask * factor * step) + 1e-10);
      if(steps < minSteps)
        {
         if(!g_filled[leg] && target > bought)
            g_skipped++;
         return true;
        }
      steps = MathMin(steps, maxSteps);
      long requested = steps;
      if(!FitMargin(sym, tick.ask, step, minSteps, steps))
        {
         Log(StringFormat("margin calculation failed on %s (error %d)", sym, GetLastError()));
         return false;
        }
      if(steps == 0)
         return true;
      double volume = NormalizeDouble(steps * step, 8);
      g_trade.SetTypeFillingBySymbol(sym);
      bool sent = g_trade.Buy(volume, sym, tick.ask, 0.0, 0.0, "GLFX study 3");
      uint rc = g_trade.ResultRetcode();
      double after = PositionNotional(sym, factor, true);
      if(after > bought || (sent && (rc == TRADE_RETCODE_DONE || rc == TRADE_RETCODE_DONE_PARTIAL)))
        {
         g_filled[leg] = true;
         Log(StringFormat("buy %s requested %.8f filled %.8f at %f", sym, volume,
                          g_trade.ResultVolume(), g_trade.ResultPrice()));
         if(after <= bought)
            return false; // allow the reported fill to appear in the position list
         if(steps < requested && g_trade.ResultVolume() >= volume)
            return true;
         attempt = 0;
         continue;
        }
      if(rc == TRADE_RETCODE_PLACED)
         return false;
      g_refused++;
      attempt++;
      Log(StringFormat("buy %.8f %s refused (attempt %d/%d): %u %s", volume, sym, attempt, InpMaxRetries,
                       rc, g_trade.ResultRetcodeDescription()));
      if(attempt >= InpMaxRetries || !Retryable(rc))
         return false;
      if(InpRetryDelayMs > 0)
         Sleep(InpRetryDelayMs);
     }
   return false;
  }

void RecordDeposit(const datetime when, const double amount)
  {
   int n = ArraySize(g_flows);
   ArrayResize(g_flows, n + 1, 32);
   g_flows[n].time = when;
   g_flows[n].amount = amount;
   g_deposits += amount;
   g_alloc += amount;
  }

void RunPlan(const datetime now, const MqlDateTime &dt)
  {
   int month = Month(dt);
   bool initial = ArraySize(g_flows) == 0;
   bool monthly = InpPlan == 0 && month > g_fundedMonth && dt.day >= InpPurchaseDay;
   if(initial || monthly)
     {
      if(now < g_depositRetryAt)
         return;
      MqlTick tick;
      for(int leg = 0; leg < 2; leg++)
         if(Selected(leg) && !CanBuy(g_symbol[leg], tick, dt))
            return;
      if(initial)
         RecordDeposit(g_start, AccountInfoDouble(ACCOUNT_BALANCE));
      if(monthly && MQLInfoInteger(MQL_TESTER))
        {
         if(!TesterDeposit(InpMonthlyDeposit))
           {
            Log(StringFormat("tester deposit failed (error %d)", GetLastError()));
            g_depositRetryAt = now + InpRetryCooldownSec;
            return;
           }
         RecordDeposit(now, InpMonthlyDeposit);
        }
      if(monthly)
         g_fundedMonth = month; // committed before sending either leg
      g_purchaseMonth = month;
      for(int leg = 0; leg < 2; leg++)
        {
         g_pending[leg] = Selected(leg);
         g_filled[leg] = false;
         g_retryAt[leg] = 0;
        }
     }
   if(InpPlan == 0 && month != g_purchaseMonth)
      return;
   for(int leg = 0; leg < 2; leg++)
      if(g_pending[leg] && now >= g_retryAt[leg])
        {
         if(Purchase(leg))
            g_pending[leg] = false;
         else
            g_retryAt[leg] = TimeCurrent() + InpRetryCooldownSec;
        }
  }

void SampleMargin()
  {
   if(AccountInfoDouble(ACCOUNT_MARGIN) > 0.0)
      g_minMargin = MathMin(g_minMargin, AccountInfoDouble(ACCOUNT_MARGIN_LEVEL));
  }

void WriteRecord(const datetime when)
  {
   double balance = AccountInfoDouble(ACCOUNT_BALANCE);
   FileWrite(g_file, TimeToString(when, TIME_DATE), DoubleToString(AccountInfoDouble(ACCOUNT_EQUITY), 2),
             DoubleToString(balance, 2), DoubleToString(ArraySize(g_flows) == 0 ? balance : g_deposits, 2),
             DoubleToString(PositionsTotal() > 0 ? AccountInfoDouble(ACCOUNT_MARGIN_LEVEL) : 0.0, 2),
             DoubleToString(PositionNotional(g_symbol[0], PerLotFactor(g_symbol[0]), false), 2),
             DoubleToString(PositionNotional(g_symbol[1], PerLotFactor(g_symbol[1]), false), 2), g_stopOuts);
   FileFlush(g_file);
  }

double AnnualIRR(const datetime end, const double equity)
  {
   if(equity <= 0.0)
      return -100.0;
   if(end <= g_start || ArraySize(g_flows) == 0)
      return 0.0;
   double low = -0.99, high = 10.0;
   for(int i = 0; i < 80; i++)
     {
      double rate = (low + high) / 2.0, future = 0.0;
      for(int j = 0; j < ArraySize(g_flows); j++)
        {
         double years = (end - g_flows[j].time) / (365.25 * 86400.0);
         future += g_flows[j].amount * MathPow(1.0 + rate, years);
        }
      if(future < equity)
         low = rate;
      else
         high = rate;
     }
   return (low + high) * 50.0;
  }

void Finish()
  {
   if(g_file == INVALID_HANDLE)
      return;
   if(ArraySize(g_flows) == 0)
      RecordDeposit(g_start, AccountInfoDouble(ACCOUNT_BALANCE));
   datetime end = TimeCurrent();
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   SampleMargin();
   WriteRecord(end);
   FileClose(g_file);
   g_file = INVALID_HANDLE;
   g_irr = AnnualIRR(end, equity);
   PrintFormat("GLFX SUMMARY plan=%d asset=%d leverage=%d deposits=%.2f purchases=%I64d skipped_min_volume=%I64d "
               "refused=%I64d stop_outs=%I64d min_margin_level=%.2f equity=%.2f irr_pct=%.6f",
               InpPlan, InpAsset, g_leverage, g_deposits, g_purchases, g_skipped, g_refused, g_stopOuts,
               g_minMargin == DBL_MAX ? 0.0 : g_minMargin, equity, g_irr);
  }

int OnInit()
  {
   int leverage[] = {1, 2, 3, 5, 10, 20};
   if(InpPlan < 0 || InpPlan > 1 || InpAsset < 0 || InpAsset > 2 ||
      InpLeverageStep < 0 || InpLeverageStep >= ArraySize(leverage) || InpMonthlyDeposit <= 0 ||
      InpPurchaseDay < 1 || InpPurchaseDay > 28 || InpGoldSymbol == InpIndexSymbol ||
      InpMaxQuoteAgeSec <= 0 || InpRolloverBlockMin < 0 || InpRolloverBlockMin >= 720 ||
      InpDeviationPoints < 0 || InpMaxRetries < 1 || InpRetryDelayMs < 0 || InpRetryCooldownSec < 0)
      return INIT_PARAMETERS_INCORRECT;
   g_leverage = leverage[InpLeverageStep];
   g_symbol[0] = InpGoldSymbol;
   g_symbol[1] = InpIndexSymbol;
   for(int leg = 0; leg < 2; leg++)
     {
      if(!Selected(leg))
         continue;
      string sym = g_symbol[leg];
      if(sym == "" || !SymbolSelect(sym, true) || SymbolInfoDouble(sym, SYMBOL_VOLUME_STEP) <= 0.0 ||
         SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN) <= 0.0 ||
         SymbolInfoDouble(sym, SYMBOL_VOLUME_MAX) < SymbolInfoDouble(sym, SYMBOL_VOLUME_MIN) ||
         SymbolInfoDouble(sym, SYMBOL_TRADE_TICK_SIZE) <= 0.0 ||
         (SymbolInfoInteger(sym, SYMBOL_ORDER_MODE) & SYMBOL_ORDER_MARKET) == 0)
        {
         Print("GLFX init failed: invalid market contract for ", sym);
         return INIT_FAILED;
        }
     }
   g_trade.SetExpertMagicNumber((ulong)InpMagic);
   g_trade.SetDeviationInPoints((ulong)InpDeviationPoints);
   g_trade.SetAsyncMode(false);
   g_trade.SetMarginMode();
   g_trade.LogLevel(LOG_LEVEL_NO);
   string file = StringFormat("glfx_dca\\%s_%d_%d_%d.csv", InpRunTag, InpPlan, InpAsset, g_leverage);
   g_file = FileOpen(file, FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_COMMON, ',');
   if(g_file == INVALID_HANDLE)
     {
      PrintFormat("GLFX cannot open %s (error %d)", file, GetLastError());
      return INIT_FAILED;
     }
   FileWrite(g_file, "date", "equity", "balance", "cumulative_deposits", "margin_level",
             "gold_notional", "index_notional", "stop_outs");
   FileFlush(g_file);
   MqlDateTime start;
   g_start = TimeCurrent(start);
   g_fundedMonth = Month(start); // the initial balance funds the start month, even if its last day is closed
   PrintFormat("GLFX start plan=%d asset=%d leverage=%d monthly_deposit=%.2f purchase_day=%d file=%s",
               InpPlan, InpAsset, g_leverage, InpMonthlyDeposit, InpPurchaseDay, file);
   return INIT_SUCCEEDED;
  }

void OnTick()
  {
   MqlDateTime dt;
   datetime now = TimeCurrent(dt);
   SampleMargin();
   RunPlan(now, dt);
   SampleMargin();
   long day = (long)now / 86400;
   if(day != g_lastDay)
     {
      WriteRecord(now);
      g_lastDay = day;
     }
  }

void OnTradeTransaction(const MqlTradeTransaction &trans, const MqlTradeRequest &request, const MqlTradeResult &result)
  {
   if(trans.type != TRADE_TRANSACTION_DEAL_ADD || !HistoryDealSelect(trans.deal))
      return;
   string sym = HistoryDealGetString(trans.deal, DEAL_SYMBOL);
   if(!((Selected(0) && sym == g_symbol[0]) || (Selected(1) && sym == g_symbol[1])))
      return;
   long entry = HistoryDealGetInteger(trans.deal, DEAL_ENTRY);
   if(entry == DEAL_ENTRY_IN && HistoryDealGetInteger(trans.deal, DEAL_MAGIC) == InpMagic &&
      HistoryDealGetInteger(trans.deal, DEAL_TYPE) == DEAL_TYPE_BUY)
      g_purchases++;
   if(entry == DEAL_ENTRY_OUT && HistoryDealGetInteger(trans.deal, DEAL_REASON) == DEAL_REASON_SO)
     {
      g_stopOuts++;
      g_alloc = AccountInfoDouble(ACCOUNT_EQUITY); // what is left funds the plan from now on
      MqlDateTime dt;
      TimeToStruct((datetime)HistoryDealGetInteger(trans.deal, DEAL_TIME), dt);
      if(Month(dt) == g_purchaseMonth)
         g_pending[sym == g_symbol[0] ? 0 : 1] = false;
      Log(StringFormat("stop-out deal #%I64u on %s; plan cash reset to equity %.2f", trans.deal, sym, g_alloc));
     }
  }

double OnTester()
  {
   Finish();
   return g_irr;
  }

void OnDeinit(const int reason)
  {
   Finish();
  }
