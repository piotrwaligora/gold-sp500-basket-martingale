# Study #2 EA v1.04

MetaEditor compiled the EA with **0 errors and 0 warnings**. The generated EX5 and compile log were removed. Source checks covered exit priority, restart paths, the 20 CSV columns and all tester returns. Trading equivalence to v1.03 and pause timing still need MT5 backtests.

- `OnInit` validates the cut percentage and pause duration and logs all three new inputs. `ExitName` and `OnDeinit` report `basket_cut`. Existing exit reason numbers are preserved.
- `TryEntry` records equity after both opening legs fill. `SaveCycleState`, `ClearCycleState` and `RestoreState` manage that value. An older open cycle uses its saved B0 when E0 is missing and logs the fallback. An unbalanced opening goes straight to the existing liquidation path.
- `CheckExit` checks the inclusive loss threshold after take profit and divergence and before breakeven, including when divergence is disabled. A cut uses the existing close retries.
- `EndCycle` persists the pause deadline when closure is confirmed. `TryEntry` observes both the pause and the usual restart delay. If the last position disappears during a restart, `RestoreState` retains a pending cut so `ManageCycle` can confirm closure and start the pause.
- `OnTester` calls `WritePassSummary` for tagged passes before any scoring return, including stop-outs. The requested integer filename rounds fractional cuts, so two such passes can overwrite the same file when their tag and level cap match. The specified study grid uses whole percentages.
- `docs/spec.md` documents the inputs, exit order, pause and CSV exception to the former rule against file output.
