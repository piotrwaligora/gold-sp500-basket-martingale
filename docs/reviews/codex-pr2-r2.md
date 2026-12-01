# Codex review of PR #2, round 2 (EA v1.01)

Reviewer: Codex (`gpt-6.2-astra`, high), read-only, scoped to the round-1 fixes and new defects.
Verdict: CHANGES REQUESTED. Piotr's instruction for this project: no endless review rounds; edge cases are decided by
the author and documented. Round 2 is the last review round for v1.0x; the next check is the diagnostic run in MT5.

## Disposition (author: Claude; fixes in v1.02)

| Item | Disposition |
|---|---|
| R1-2 rollback confirmation | Kept: on a hedging account a ticket that cannot be selected is closed; documented |
| R1-4 late fills | Partly fixed: positions reconciled before every retry. Late fill after the last check: known limitation |
| R1-6 offline stop-out while flat | Fixed: restart checks history since the last cycle start |
| R1-7 restart mid-operation | Known limitation (spec §6) |
| R1-8 server in the key | Fixed: key = FNV-1a hash of server, login, magic and both symbols |
| R1-11 per-ticket refusal latch | Known limitation, bounded by back-off and line cap |
| R1-13 checks between retries | Known limitation |
| R1-15 global-variable expiry | Known limitation (live only) |
| R1-16, R1-18 spec wording | Fixed |
| R1-19 sample after rollback | Known limitation |
| New 1 restored level lowered | Fixed: restored level = max(saved level, comment level) |
| New 2 final index volume margin | Fixed: margin of the final index volume checked after the gold fill; rollback otherwise |
| New 3 benchmark restore mid-liquidation | Known limitation (live restart only) |
| New 4 key length | Fixed: 14-character prefix |
| New 5 comment parsing per tick | Fixed: comments parsed on restart only |
| New 6 empty benchmark in the family rule | Fixed in the spec: a block counts only with a valid benchmark run |

## Raw review

| Finding # | Status | Note |
|---|---|---|
| 1 | resolved | `OnInit` rejects netting accounts at EA line 999. The netting rollback path has been removed. |
| 2 | not resolved | A confirmed rollback refusal starts whole-basket liquidation. But `ClosePosition` returns success when it cannot select the supplied ticket (line 617). `OpenBasket` then declares rollback complete without confirming that gold volume returned to its pre-attempt value (line 686). |
| 3 | resolved | The index request uses the actual gold fill volume and price. A partial index fill is logged, and the level advances with the filled volume, as the disposition specifies (lines 675–681, 849–857). |
| 4 | not resolved | `SendBuy` checks positions immediately after a failure, then sleeps and resends without another check. A fill arriving during the sleep can produce a duplicate buy. A `PLACED` index order with no position visible yet can still trigger gold rollback. Synchronous `OrderSend` permits execution after the response. [MetaQuotes order-execution reference](https://www.mql5.com/en/docs/trading/ordersend) |
| 5 | resolved | The hedging-only gate removes the netting ownership conflict. |
| 6 | not resolved | A recorded stop-out halts a flat EA before entry. On restart, however, `RestoreState` returns at line 502 before checking history at line 522. If an offline stop-out closed the last position, the EA can start another basket. |
| 7 | not resolved | Closing intent and a recorded flat time survive restart. After an addition fills just before a restart, lines 507–513 can combine the new level with the previous level’s saved fill prices and P/L. An interrupted two-leg opening has no saved intent, and the retry deadlines are never restored. |
| 8 | not resolved | The prefix now includes login, magic and both symbols, and tester state is cleared on startup. It omits the account server (line 1015), so identical logins on different servers in the same terminal can share state, including the stop-out flag. |
| 9 | resolved | On the supported hedging account, successive additions create separate tickets. The oversized aggregate net position from round 1 cannot arise. |
| 10 | resolved | `OnInit` checks `SYMBOL_ORDER_MARKET` on both symbols before enabling trading (line 996), covering the reported library-print scenario. |
| 11 | not resolved | Failed liquidation now backs off by at least five seconds. Refusal logging still shares one retcode across all tickets (line 548). Two tickets with different persistent errors therefore print both errors again on every close pass. |
| 12 | resolved | The accepted 60-second margin recheck is implemented. The addition deadline resets at cycle start and after an addition. A calculation failure is logged separately and does not increment the insufficient-margin counter. |
| 13 | not resolved | Initialisation enforces the required permissions and symbol modes, and `MARKET_CLOSED` ends the retry loop. `SendBuy` still skips freshness, rollover and permission checks before a retry and before the index send (lines 560–563, 676). A retry delay can carry the order into the rollover window. |
| 14 | resolved | The two-average guard covers only divergence. With divergence enabled, a surviving leg at level one or higher can trigger breakeven (line 790). |
| 15 | not resolved | The ordinary close-and-restart case honours `BH`. For a long-held benchmark, the flag is written once at line 910 and can expire after four weeks without access. If the positions subsequently close and the EA restarts flat, it can buy again. [MetaQuotes global-variable lifetime](https://www.mql5.com/en/docs/globals/globalvariableset) |
| 16 | resolved | Initialisation messages are guarded during optimisation, and `OnTester` supplies the accepted per-pass result. Spec line 127 still promises a printed optimisation summary and conflicts with the correct description at line 132. |
| 17 | resolved | The minimum check uses the original request, so 0.006 lots on a 0.01 minimum produces a warning. Minimum and maximum warnings have separate latches for each symbol. |
| 18 | not resolved | The EA and spec §1 use account currency. The input definitions in `docs/spec.md:101–102` still specify USD. On a non-USD demo account, following that table gives the wrong commission estimate. |
| 19 | not resolved | Completed baskets are sampled immediately, restored levels initialise `g_maxLevel`, and the summary includes `STAT_MIN_MARGINLEVEL`. A gold fill followed by index failure and successful rollback receives no exposure sample. Between fills, sampling still depends on both quotes being fresh. |
| 20 | resolved | `OnInit` explicitly rejects `ACCOUNT_FIFO_CLOSE` at line 1001. |
| 21 | resolved | The documented decision retains the per-tick scan and defers timing to diagnostics. Commit `2b6bd5d` contains no measured runtime or evidence of a fixed ticket-count bound. |
| 22 | resolved | `OnTester` gives stop-out precedence, returns `-10` when no basket opened, and otherwise computes the ordinary score. The candidate qualification rule requires a score above `-10`. |
| 23 | not resolved | Explicitly deferred to step 0. This was a read-only source review. The commit contains no submitted test order, elapsed pass time, or before-and-after tester-folder measurements. |

**New defects introduced in v1.01**

1. **MUST FIX — Restart can lower a completed martingale level.** `GreenLabFx_GoldSpxBasketMartingale.mq5:507`. If both level-one tickets close externally while level zero remains, restart restores level zero despite a saved completed level of one. This disables breakeven and permits the EA to repeat the level-one addition. Reconcile the saved completed level with confirmed two-leg fills for the current cycle. Removing tickets must not decrement that level.
2. **SHOULD FIX — The recalculated index volume can bypass its margin check.** `GreenLabFx_GoldSpxBasketMartingale.mq5:675`. The margin check uses the pre-entry index estimate. If the gold fill price or updated index ask moves the rounded index request up one volume step, the EA sends that larger order without checking the remaining free margin. Check the final index volume against current free margin after the gold fill, and use the existing rollback path if it cannot be funded.
3. **SHOULD FIX — Restoring an incomplete benchmark can suppress its first successful entry.** `GreenLabFx_GoldSpxBasketMartingale.mq5:527`. If the EA restarts while its first, gold-only benchmark attempt is pending liquidation, the remaining position sets `g_bhDone`. After liquidation, line 864 blocks the benchmark for the rest of the session despite neither leg pair ever having completed. Set `g_bhDone` from a confirmed two-leg benchmark entry and preserve the pending liquidation independently.
4. **SHOULD FIX — Valid inputs can exceed MT5’s global-variable name limit.** `GreenLabFx_GoldSpxBasketMartingale.mq5:1015`. With the default symbols, a ten-digit login and a valid nineteen-digit magic produce a 64-character `CLS` key and a 66-character `START` key. MT5’s limit is 63, and `GvSet` ignores write failure. Use a bounded key derived from the full account and symbol identity, and check persistence errors. [MetaQuotes global-variable naming limit](https://www.mql5.com/en/docs/globals/globalvariableset)
5. **SHOULD FIX — Restart-only comment parsing now runs on every managed tick.** `GreenLabFx_GoldSpxBasketMartingale.mq5:349`. Every basket valuation fetches and parses every ticket’s comment, although only `RestoreState` consumes `b.maxLevel`. This adds string processing throughout all 2,400 planned optimisation passes. Collect comment levels during restoration and keep the existing per-tick valuation scan.
6. **SHOULD FIX — An empty benchmark score can enter the family comparison.** `docs/spec.md:167`. The rule validates each candidate’s score but compares it with the independently run benchmark without validating that benchmark. An empty benchmark now scores `-10`, so a losing candidate scoring `-0.5` can count as a block win. Require a completed benchmark basket and a valid return/drawdown ratio before counting the comparison. Treat a missing benchmark result as a diagnostic failure for that block.

VERDICT: CHANGES REQUESTED