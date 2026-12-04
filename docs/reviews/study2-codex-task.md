# Codex task: study #2 EA v1.04 - basket cut and pause (one run)

Repository (your workdir): this worktree of greenLabFx-gold-sp500-basket-martingale, branch feat/study2-ea.
Do not touch anything outside this worktree. Do not commit. No web, no skills, no subagents.
Read only: `docs/study2-spec.md` (binding, section 2), `docs/spec.md` (sections 5-6),
`MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (the file you change).

## Change `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` to v1.04

1. `#property version "1.04"`, the start log line says v1.04 and also prints the new inputs.
2. New inputs, placed right after `InpMaxLevels`:
   - `input double InpBasketCutPct = 0.0; // Basket cut: close the basket at a loss of this % of the equity at its first fill; 0 = off`
   - `input int InpCutPauseHours = 24; // After a basket cut, no new basket for this many hours`
   - At the END of the input list: `input string InpRunTag = ""; // Non-empty: OnTester writes a one-line pass summary to Common\Files\glfx_s2\<tag>_<maxlevels>_<cut>.csv`
   OnInit validation: `0 <= InpBasketCutPct < 100`, `InpCutPauseHours >= 0`.
3. New exit reason `GLFX_EXIT_CUT` inserted **before** `GLFX_EXIT_COUNT` (after `GLFX_EXIT_INCOMPLETE`, so the
   numeric values of the existing reasons do not change), `ExitName` returns `"basket_cut"`. It is counted in
   `g_exitCount` like the others and printed in the `GLFX SUMMARY` line as `basket_cut=<n>` (insert it right after
   `incomplete_basket=`).
4. Equity at the first fill: in `TryEntry`, right after `OpenBasket` returned OK (both legs filled) for a new cycle,
   store `g_E0 = AccountInfoDouble(ACCOUNT_EQUITY)`. Save it with the cycle state (GV key `"E0"` in
   `SaveCycleState`, delete it in `ClearCycleState`), restore it in `RestoreState` (fallback if missing: `g_B0`, and
   log that the fallback was used). For the UNBALANCED path there is no cut (the basket is already closing).
5. The cut check: in `CheckExit`, after the take-profit and divergence checks and before the breakeven check:
   `if(InpBasketCutPct > 0.0 && g_E0 > 0.0 && b.pl <= -InpBasketCutPct / 100.0 * g_E0) return GLFX_EXIT_CUT;`
   (b.pl = the existing basket P/L with swap and commission). It then closes through the existing
   `StartClosing` / `CloseAll` retry path. `CheckExit` runs before `TryAddition`, so a cut tick never adds.
6. The pause: in `EndCycle`, when `reason == GLFX_EXIT_CUT`, set
   `g_cutPauseUntil = now + (datetime)InpCutPauseHours * 3600` (now = the moment the close is confirmed, which is
   when `EndCycle` runs), persist it as a run key `"CUTP"` (NOT cleared by `ClearCycleState`; restored in
   `RestoreState` like `FLAT`), and log `basket cut: no new basket until <time>`. `TryEntry` returns early while
   `TimeCurrent() < g_cutPauseUntil`. `InpRestartDelaySec` still applies as before after every exit.
   A cut that ends because every position vanished (ManageCycle's `b.nGold + b.nIndex == 0` branch while
   `g_closing` with pending reason CUT) also starts the pause - it already calls `EndCycle(g_pendingReason)`.
7. Restart: since the pending reason is stored in `"CLS"` and restored when `cls < GLFX_EXIT_COUNT`, a restart in the
   middle of a cut close resumes it as `basket_cut`; check that this holds with the new enum value.
8. OnTester: unchanged return value. Additionally, only when `InpRunTag != ""`, write (overwrite) the file
   `glfx_s2\<InpRunTag>_<InpMaxLevels>_<cut as integer>.csv` with `FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_COMMON`,
   a header and one line: `max_levels,cut_pct,baskets,cycles,take_profit,divergence_cut,breakeven,stop_out,
   closed_externally,incomplete_basket,basket_cut,max_level,min_margin_level,stop_out_seen,net,equity_dd_rel_pct,
   equity_dd_pct,equity_dd_money,trades,balance` (net = TesterStatistics(STAT_PROFIT), equity_dd_rel_pct =
   STAT_EQUITY_DDREL_PERCENT, equity_dd_pct = STAT_EQUITYDD_PERCENT, equity_dd_money = STAT_EQUITY_DD, trades =
   STAT_TRADES; stop_out_seen 1/0 from g_stopOut || StopOutInHistory(0)). Write it before the return.
   Note: the stop-out exit in OnTester returns -100 early today - write the file before that early return too.
9. **Identity rule:** with `InpBasketCutPct = 0` and `InpRunTag = ""` the EA must trade exactly as v1.03: no new
   branch changes any order, timing or state used for trading (g_E0 is only stored; the pause can only be set by a
   cut). Do not reorder or reformat existing code beyond what the change needs.
10. Update `docs/spec.md`: version line to v1.04, the inputs table (three new rows), the exit reasons list
    (`basket_cut`), a short paragraph on the cut and the pause (refer to docs/study2-spec.md section 2).

## Compile

`"C:\Program Files\Tickmill Europe MT5 Terminal\metaeditor64.exe" /compile:"<abs path of the .mq5>" /log:"<abs path>\compile.log"`
(if includes are missing add `/inc:"C:\Users\pwali\AppData\Roaming\MetaQuotes\Terminal\857385E4B0F2356AD99AA95CDF40FAE9\MQL5"`).
0 errors and 0 warnings required. Delete the produced .ex5 and compile.log afterwards.

## Report

Write `CODEX-REPORT.md` in this folder: what changed (by function), the compile result, any decision you took on an
edge case, and anything in this task you think is wrong. Keep it short.
