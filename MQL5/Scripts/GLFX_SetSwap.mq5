//+------------------------------------------------------------------+
//| GLFX_SetSwap.mq5                                                 |
//| Sets the financing (swap) of the study's custom tester symbols   |
//| per docs/costs.md and prints the settings before and after.      |
//| Written by Claude (Anthropic, Claude Code) for greenLabFx.       |
//+------------------------------------------------------------------+
#property copyright "Copyright (c) 2026 greenLab (Piotr). All rights reserved."
#property version   "1.00"
#property script_show_inputs

// ENUM_SYMBOL_SWAP_MODE as numbers: 1 = points, 3 = money in margin currency, 5 = annual interest on the current price
input string InpSymbol1 = "XAUUSD_2";        // Symbol 1 (custom symbols only)
input int    InpMode1   = 5;                 // Symbol 1 swap mode
input double InpLong1   = -2.37;             // Symbol 1 swap long
input double InpShort1  = 0.54;              // Symbol 1 swap short
input string InpSymbol2 = "USA_500_Index_2"; // Symbol 2 (custom symbols only)
input int    InpMode2   = 5;                 // Symbol 2 swap mode
input double InpLong2   = -4.06;             // Symbol 2 swap long
input double InpShort2  = -1.15;             // Symbol 2 swap short
input bool   InpApply   = true;              // false = report only

void Report(const string tag, const string sym)
  {
   PrintFormat("GLFXSWAP %s %s mode=%d long=%.6f short=%.6f rollover3days=%d digits=%d contract=%.4f custom=%d",
               tag, sym, (int)SymbolInfoInteger(sym, SYMBOL_SWAP_MODE), SymbolInfoDouble(sym, SYMBOL_SWAP_LONG),
               SymbolInfoDouble(sym, SYMBOL_SWAP_SHORT), (int)SymbolInfoInteger(sym, SYMBOL_SWAP_ROLLOVER3DAYS),
               (int)SymbolInfoInteger(sym, SYMBOL_DIGITS), SymbolInfoDouble(sym, SYMBOL_TRADE_CONTRACT_SIZE),
               (int)SymbolInfoInteger(sym, SYMBOL_CUSTOM));
  }

bool Apply(const string sym, const int mode, const double lng, const double sht)
  {
   bool custom = false;
   if(!SymbolExist(sym, custom) || !custom)
     {
      PrintFormat("GLFXSWAP error %s: not a custom symbol, nothing changed", sym);
      return false;
     }
   SymbolSelect(sym, true);
   Report("before", sym);
   if(!InpApply)
      return true;
   ResetLastError();
   bool ok = CustomSymbolSetInteger(sym, SYMBOL_SWAP_MODE, mode)
             && CustomSymbolSetDouble(sym, SYMBOL_SWAP_LONG, lng)
             && CustomSymbolSetDouble(sym, SYMBOL_SWAP_SHORT, sht);
   if(!ok)
      PrintFormat("GLFXSWAP error %s: change failed, error %d", sym, GetLastError());
   Report("after", sym);
   bool verified = ((int)SymbolInfoInteger(sym, SYMBOL_SWAP_MODE) == mode
                    && MathAbs(SymbolInfoDouble(sym, SYMBOL_SWAP_LONG) - lng) < 1e-9
                    && MathAbs(SymbolInfoDouble(sym, SYMBOL_SWAP_SHORT) - sht) < 1e-9);
   PrintFormat("GLFXSWAP %s %s", verified ? "verified" : "NOT_VERIFIED", sym);
   return ok && verified;
  }

void OnStart()
  {
   bool a = Apply(InpSymbol1, InpMode1, InpLong1, InpShort1);
   bool b = Apply(InpSymbol2, InpMode2, InpLong2, InpShort2);
   PrintFormat("GLFXSWAP done %s", (a && b) ? "OK" : "FAILED");
  }
//+------------------------------------------------------------------+
