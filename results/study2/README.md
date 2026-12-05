# Study #2: cap on additions and basket cut for families A-G (4-5 December 2026)

Spec: `docs/study2-spec.md` v1.1, written and merged before any run. EA v1.04 (`449346e`, PR #30): `InpMaxLevels`
(cap on additions, 0 = none), new `InpBasketCutPct` (close the basket at a loss of x% of the equity at its first
fill, 0 = off) and `InpCutPauseHours` = 24. Implemented by Codex (gpt-6.2-astra, high, one run), reviewed by Claude.
Full period 2013-10-16..2026-10-09, 10,000 USD, 1:30, real ticks, study #1's full-period rates; net = after spread,
commission and historical financing day by day (research-b checker). Every backtest is **ZGODNE**; the 35 map
optimisations are NIEPOTWIERDZONE only because an optimisation-only log cannot show the second symbol being loaded
(as in study #1), and every map has all of its 35 points. Runs in `experiment-ledger.csv` (92 rows).

## Controls (spec section 4)

1. **Off = study #1: PASS for A-G.** The pass cap none / cut off reproduces runs F-A26..F-G26 to the cent in the MT5
   net and the trade count (A 17,397.82 / 1,468; B 17,962.45 / 1,664; C 13,802.93 / 1,864; D 10,846.17 / 686;
   E 11,098.63 / 830; F 8,471.76 / 398; G 9,981.34 / 758).
2. **Cap above the deepest basket = no cap: PASS.** For B-G cap 4 / cut off equals the off pass to the cent; for A it
   differs (17,038.79 / 1,456: A reached 5 additions).
3. **The cut works: PASS.** Smoke backtest (family A, cut 1%, 2026): 65 cuts, each at -1% of the first-fill equity,
   and every one followed by at least 24.0 hours without a new basket (`glfx-s2-smoke.summary.md`).

## Choice and verdict (spec section 5)

Per family a map of cap {1, 2, 3, 4, none} × cut {5, 10, ..., 30, off} (35 passes, `maps/s2-map.csv`,
`maps/s2-select.md`). Rule applied by `tools/scratch/s2_select.py` in research-b (committed before the first map):
candidates = no stop-out and max relative equity DD ≤ 25%; score = the worst net/DD of the pass and its adjacent steps
on each input (cap 1-2-3-4-none, cut 5-...-30-off); ties go to the gentler protection. Verdict: PASS if the chosen
pass's full-period net/DD is at least 90% of the family's study #1 value.

| Family | Protection (cap / cut) | 10,000 → | CAGR | Max DD | Net/DD | Cuts | Stop-outs | Study #1: 10,000 → · CAGR · DD · Net/DD | Net/DD vs #1 | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|
| A 1.5/0/2.25/1.25/3.0 | 1 / 5% | 16,071 | 3.72% | 18.5% | 2.64 | 18 | 0 | 27,037 · 7.96% · 42.4% · 1.59 | 166% | PASS |
| B 1.75/0/2.5/0.75/6.0 | 1 / off | 19,751 | 5.38% | 19.1% | 2.60 | 0 | 0 | 27,562 · 8.12% · 50.9% · 1.33 | 195% | PASS |
| C 1.5/0/3.5/0.5/3.0 | 2 / off | 22,124 | 6.31% | 23.2% | 2.43 | 0 | 0 | 23,541 · 6.82% · 28.1% · 2.19 | 111% | PASS |
| D 1.0/0/4.0/1.0/7.5 | none / off | 20,588 | 5.72% | 16.7% | 3.44 | 0 | 0 | 20,588 · 5.72% · 16.7% · 3.44 | 100% | PASS |
| E 1.25/0/4.5/0.75/7.5 | none / off | 20,812 | 5.81% | 21.6% | 3.03 | 0 | 0 | 20,812 · 5.81% · 21.6% · 3.03 | 100% | PASS |
| F 1.0/0/5.0/1.5/6.0 | none / off | 18,099 | 4.68% | 19.6% | 2.64 | 0 | 0 | 18,099 · 4.68% · 19.6% · 2.64 | 100% | PASS |
| G 1.0/0/4.5/0.75/7.5 | none / off | 19,609 | 5.32% | 18.9% | 3.29 | 0 | 0 | 19,609 · 5.32% · 18.9% · 3.29 | 100% | PASS |

Net/DD = net after historical financing / maximal equity drawdown in money; Max DD = MT5 relative equity drawdown.
Worst full year (closed trades): A 2022 -1,117 (-9.0%), B 2023 -274 (-2.0%), C 2016 -753 (-7.2%); D-G as study #1.
Longest time without a new balance high: A 1,841 days, B 805, C 1,828 (study #1: 847, 118, 1,469); D-G unchanged.

## Blocks from a fresh 10,000 (report only, spec section 3)

Each family with its chosen protection, started from zero on each of study #1's blocks with the block's own rates
(cell: final balance · max relative equity DD · basket cuts; "#1 DD" = the same family without protection in study #1's
checking runs).


| Block | A | B | C | D | E | F | G |
|---|---|---|---|---|---|---|---|
| S1 2013-10-16..2014-12-31 | 10,516 · 1.7% | 10,488 · 3.2% | 10,437 · 4.1% | 10,264 · 2.8% | 10,218 · 2.7% | 10,171 · 2.7% | 10,218 · 2.7% |
| S2 2016..2018 | 10,279 · 6.9% · 1✂ | 9,917 · 10.2% | 10,791 · 4.5% | 10,604 · 3.0% | 10,640 · 2.9% | 10,396 · 3.7% | 10,640 · 2.9% |
| S3 2020..2022 | 10,779 · 18.0% · 7✂ | 10,682 · 21.1% | 12,885 · 17.0% | 12,447 · 18.3% | 12,504 · 24.3% | 11,610 · 21.2% | 11,305 · 19.5% |
| C1 2015 | 9,524 · 6.7% · 1✂ (#1 DD 9.8%) | 9,657 · 5.7% (#1 DD 10.3%) | 10,057 · 3.4% (#1 DD 3.4%) | 9,949 · 4.7% | 9,996 · 5.0% | 10,004 · 3.8% | 9,961 · 4.5% |
| C2 2019 | 10,596 · 1.0% (#1 DD 1.0%) | 10,653 · 1.5% (#1 DD 1.5%) | 10,523 · 1.0% (#1 DD 1.0%) | 10,473 · 1.0% | 10,469 · 1.0% | 10,471 · 1.0% | 10,469 · 1.0% |
| C3 2023..2025 | 13,343 · 9.3% · 5✂ (#1 DD 22.3%) | 14,608 · 12.5% (#1 DD 20.7%) | 14,516 · 13.4% (#1 DD 13.4%) | 14,200 · 8.7% | 14,096 · 9.0% | 13,820 · 7.2% | 14,202 · 8.6% |
| C4 2026-01-01..10-09 | 8,616 · 29.9% · 12✂ (#1 DD 75.7%) | 13,055 · 30.4% (#1 DD 77.0%) | 13,082 · 41.1% (#1 DD 51.5%) | 12,621 · 26.5% | 12,777 · 29.4% | 11,561 · 22.4% | 12,199 · 25.3% |

**No stop-out in any of the 49 blocks.** In 2026 (C4) the cap brings A and B from 76-77% to 30% DD and C from 52% to
41%; started on 1 January 2026, C still has a 41% drawdown.

## Amendment 1: a fixed 30% catastrophe cut (5 Dec 2026, report only)

On the full period a 30% cut never fires for any family's chosen cap (identical to no cut). Started on 1 January 2026
(block C4, fresh 10,000, both ZGODNE, `glfx-s2-bc4cut.summary.md`):

| Family | No cut | Cut 30% |
|---|---|---|
| B cap 1 | 13,055 (+30.6%), DD 30.4% | 10,405 (+4.1%), DD 33.3%, 1 cut |
| C cap 2 | 13,082 (+30.8%), DD 41.1% | 10,561 (+5.6%), DD 34.3%, 1 cut (23 Mar 2026, basket at level 2, -3,661 USD) |

The cut fires once, in the March 2026 fall, and costs about 2,500 USD in both: the baskets it closed recovered later.
It lowers C's drawdown (41% to 34%) but raises B's (30% to 33%: the loss is realised and the account falls further).
A 30% fuse is therefore not free once the position is large relative to the account, as it will be under money
management (lot growing with the account): there it has to be tested again, not assumed.

## Conclusions

- Every family passes. For A, B and C the rule chooses a **cap on additions** (A 1, B 1, C 2) and the basket cut only
  for A (5%): the maximum DD falls from 42-51% to 18-23% (C 28% to 23%), and the yearly return falls by 4.2 (A),
  2.7 (B) and 0.5 (C) points. Net/DD rises (A 1.59 -> 2.64, B 1.33 -> 2.60, C 2.19 -> 2.43) because the drawdown
  falls more than the profit.
- For D, E, F and G (multiplier 1.0-1.25) **no protection** is chosen: every capped or cut pass has a lower net/DD
  or a worse neighbourhood, so they stay as in study #1 (DD 17-22%).
- The basket cut is rarely useful: on the full period a cut of 20-30% fires 0-4 times, 10-15% 0-11 times, 5% 8-22
  times. A 5% cut lowers the net in every family and at every cap (by 1,700-12,300 USD against the same cap without
  a cut): the cut baskets would mostly have recovered.
- The maps are rough: neighbouring passes often differ by a factor of two in net/DD (e.g. E cap 1 / cut 15: 3.32 at
  DD 13%, while cap 2 / cut 15 gives 1.91). The plateau rule exists for this reason; single best passes are not robust.
- Returns stay at 3.7-6.3% a year, far below the gold + S&P fund from study #3 (lump sum at 1×: about 12% a year,
  DD 24%), and below buy and hold of the basket in MT5 (8.98%, DD 31.5%).

## Limitations

- Choice on the full period is in-sample; the closed data of spec section 6 (2011-09-19..2013-10-15 and after
  2026-10-09) were not touched.
- The maps ran as 5 optimisations of 7 passes per family (cap fixed in each) instead of one of 35, to keep at most 7
  tester agents in RAM (about 1.15 GB each); the passes are the same. A full-period pass takes about 30 minutes of
  CPU, so the study took about 21 hours instead of the estimated 8-9.
- The reading of "adjacent steps" (a cross, with "none" and "off" next to the loosest values) is Claude's, fixed in
  the script before the maps were seen.
- Block results come from 7 start dates, not every possible one.
