# Family proposal (Claude's analysis, 3 December 2026)

Input: the three selection maps (S1 2013-10..2014, S2 2016-18, S3 2020-22) and the grid extension, 1,920 parameter
sets per block in all. Piotr analyses the same runs independently; the two choices are compared and Piotr decides
(docs/backlog.md). Nothing here is a checking-block result.

## Step 1: the family rule of spec §7 (unchanged, on the union of both grids)

| | Points |
|---|---|
| Parameter sets | 1,920 |
| Stop-out in at least one block | 362 (every one of them in S3) |
| Qualifying (no stop-out in any block, ratio above buy and hold in ≥ 2 blocks) | 1,555 |
| Plateau centres (every computed neighbour qualifies) | 1,164 |

Buy and hold is a low bar (ratio 0.53 / 0.56 / 0.36), so the rule alone leaves too many candidates to choose from.

## Step 2: robustness filters (analyst's choice, applied after the rule)

A centre is kept if, across all three blocks:

- its worst maximum equity drawdown is ≤ 20%;
- no direct neighbour has a drawdown above 30% (a family must not sit next to a cliff);
- the nearest stop-out (any block, same trigger mode) is at least 2 grid steps away.

**95 centres** remain (`plateau-centres.csv`, column `robust`). They are ranked by the weakest ratio among their
neighbours (worst block), then by their own weakest ratio.

## What the data say

- **S3 decides.** All 362 stop-outs happen in S3 (COVID crash and the 2022 bear market); 339 of the 358 stop-outs of
  the original S3 map were sets that had passed S1 and S2.
- **Small triggers and no divergence cut fail:** in the original S3 map 86% of the sets with a 0.5% trigger and 53%
  of those without a cut stopped out.
- **The robust region is mode 0 (basket loss), trigger 2.0-2.5%, take profit 1.0-1.5%, multiplier 1.5-1.75,
  divergence cut 3%.** Weakest-block ratio around the proposal (trigger 2.25%, cut 3%):

  | Multiplier \ TP | 0.75% | 1.0% | 1.25% | 1.5% |
  |---|---|---|---|---|
  | 1.0 | 0.68 / 31.2% | 0.46 / 31.2% | 0.90 / 31.6% | 0.78 / 31.6% |
  | 1.25 | 1.36 / 15.0% | 0.77 / 14.5% | 1.38 / 11.2% | 1.79 / 8.8% |
  | **1.5** | 0.93 / 22.1% | 1.36 / 21.7% | **2.00 / 15.8%** | 1.78 / 10.8% |
  | 1.75 | 1.28 / 14.2% | 1.31 / 14.5% | 2.29 / 14.1% | 2.30 / 15.2% |
  | 2.0 | 1.25 / 20.7% | 1.18 / 16.5% | 1.96 / 19.0% | 1.73 / 20.8% |

  (weakest ratio of the three blocks / worst maximum equity drawdown)
- **Rejected: the wide-trigger region (≥ 3%).** It has few stop-outs, but its drawdown jumps between neighbours
  (multiplier 1.5, cut 3%: 9.7% at trigger 3.5% / TP 0.5%, 40.6% at TP 1.25%): not a plateau. **Rejected: multiplier
  1.0** at this trigger: worst drawdown about 31%. A larger cut (4.5-6%) helps in S1 and S2 but not in S3.

## Proposal

**Family A (one family):** multiplier **1.5**, trigger mode **0** (basket loss), addition trigger **2.25%**, take
profit **1.25%**, divergence cut **3%**.

| Block | Ratio | Max equity DD | Net profit (MT5) | Trades |
|---|---|---|---|---|
| S1 | 2.94 | 1.7% | 519.06 | 90 |
| S2 | 2.00 | 5.3% | 1,138.99 | 182 |
| S3 | 2.15 | 15.8% | 4,806.16 | 552 |

Why this point: the second-highest weakest-neighbour ratio of the 95 robust centres (1.22 over its 7 computed
neighbours; the highest, 1.24, sits at the edge of the 6% cut with 6 neighbours and a weaker own ratio, 1.15), a high
own weakest-block ratio (2.00), 4 grid steps from the nearest stop-out, worst drawdown 15.8%. Its neighbour with multiplier
1.75 has a higher own ratio (2.29, worst DD 14.1%) but a weaker neighbourhood (1.05, a neighbour at 26% DD) and grows
the position faster; for "safety first" the lower multiplier is preferred. **Sensitivity check (optional):** run the
1.75 neighbour beside Family A in the checking blocks; it costs four short backtests.

## Verification: Family A re-run as single backtests

| Block | Task | Check | Deals | Spread only | + commission | + tester financing | + historical financing | Max equity DD | Matches the map |
|---|---|---|---|---|---|---|---|---|---|
| S1 | 25211281 | ZGODNE (map and re-run, checker) | 90 | 585.42 | 582.06 | 515.70 | 515.75 | 1.68% | yes, by the checker |
| S2 | 094c028f | ZGODNE | 182 | 1,435.40 | 1,428.44 | 1,132.03 | 1,129.72 | 5.26% | yes, by hand: 1,132.03 + 6.96 = 1,138.99 |
| S3 | 1144b176 | ZGODNE | 552 | 5,300.29 | 5,277.37 | 4,783.24 | 4,748.36 | 15.83% | yes, by hand: 4,783.24 + 22.92 = 4,806.16 |

USD, deposit 10,000. With commission and historical financing Family A earned about 4.3% a year in S1, 3.8% in S2
and 15.8% in S3 on the deposit. The S2 and S3 re-runs are separate orders (`glfx-fa2`, `glfx-fa3`) because those
extension maps ran at an older commit of the same EA source; the checker compares a re-run with its map only inside
one order, so the match is by hand (map value = MT5 net = tester-financing variant + profile commission).

## Proposed "no drama" criterion for the checking blocks (Piotr decides)

In each of C1 2015, C2 2019, C3 2023-25 and C4 2026: no stop-out; net result > 0 after commission and historical
financing; maximum equity drawdown ≤ 25% (about 1.5 × the worst selection drawdown, 15.8%); and a ratio above buy and
hold in at least three of the four blocks.

## Limitations

- **Selection bias:** the family is the best of 1,920 sets on the selection years; its selection ratios are
  optimistic by construction. Only the checking blocks, which no map has seen, test it.
- **Evidence:** the S2, S3 and S3-extension map jobs are marked INTERRUPTED by Factory (a few MT5 passes failed once
  and were re-run); the data are complete, MT5 is shown to be deterministic (225 overlap points identical), and the
  family itself is re-run as single backtests below.
- The ratio is net profit / maximum equity drawdown in money; buy and hold trades a single 0.01-lot basket, so
  absolute profits are not comparable, the ratio is.
