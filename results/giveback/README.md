# Giveback test: can a trailing take profit lift B, C or D to CAGR / max DD 0.5? (5 December 2026)

Gate before designing a trailing take profit, set by the stop rule in [docs/backlog.md](../../docs/backlog.md)
("Decision after study #2"): if a trailing exit cannot lift CAGR / max DD of family B (cap 1), C (cap 2) or D (no
protection) to about 0.5, the martingale line closes before money management. No new MT5 runs: everything comes from
study #2's full-period backtests (2013-10-16..2026-10-09, 10,000 USD, 1:30, EA v1.04 `449346e`) and the Dukascopy
ticks the tester used. Scripts: research-b `tools/scratch/giveback_*.py` (deterministic, standard-library Python),
written by Codex (gpt-6.2-astra, high, one run) and reviewed and corrected by Claude.

**Verdict: no.** No family gets near 0.5. Under the rule fixed before the computation (if even the upper bound
"each basket closed at its own maximum profit" stays below 0.5, the line closes) **the martingale line is closed**
and no trailing exit is designed.

| Family | MT5 today: CAGR · DD · CAGR/DD | Upper bound: each basket closed at its MFE | Best realistic trailing (simulator) | Simulator validated |
|---|---|---|---|---|
| B 1.75/0/2.5/0.75/6.0, cap 1 | 5.38% · 19.5% · 0.28 | 6.73% · 16.8% · **0.40** | 5.62% · 16.7% · 0.34 (sim baseline 0.31) | no |
| C 1.5/0/3.5/0.5/3.0, cap 2 | 6.31% · 23.5% · 0.27 | 7.95% · 19.5% · **0.41** | 6.41% · 20.2% · 0.32 (sim baseline 0.27) | no |
| D 1.0/0/4.0/1.0/7.5, none | 5.72% · 16.3% · 0.35 | 6.43% · 15.6% · **0.41** | 5.73% · 15.2% · 0.38 (sim baseline 0.35) | yes |

All values on the official basis of studies #1-#2: net after spread, the gold commission and financing recomputed
day by day at the historical rate (the research-b checker's `historical_swaps`); DD = relative equity drawdown from
the equity curve rebuilt from deals and 10-second prices (it reproduces MT5's: B 19.14% vs 19.07%, C 23.33% vs 23.22%,
D 16.69% vs 16.67%).

## Method

1. **Baskets** from the MT5 deal list and the EA journal (complete: 1,406 / 2,554 / 915 lines, cap 20,000). Cycle
   counts and exit reasons equal the EA's SUMMARY line; the sum of basket results equals the MT5 net to the cent.
2. **Prices:** 10-second bars built from the ticks (bid for valuation, ask for buys), same server clock as the tester;
   the closed holdout data (before 2013-10-16, after 2026-10-09) are never read.
3. **Giveback per basket** (`giveback_<fam>.csv`, per basket `<fam>_measures.csv`): MFE, MAE, realised result;
   for take-profit exits the same positions held after the exit (best value within 5 / 20 / 60 days, and a trailing
   stop of 0.25 / 0.5 / 1 / 2% of the invested notional started at the exit).
4. **Upper bounds** (`ceiling.csv`): each basket closed at its MFE within the holding period (the definition fixed
   in advance), and two hindsight versions (best value up to 20 / 60 days after the real exit).
5. **Offline simulator** of EA v1.04 mode 0 (entry, mode-0 additions, cap, TP / divergence / breakeven exits,
   rollover block, restart delay, sessions, quote age, mode-5 swap with the triple day read from the deals: gold
   Wednesday, index Friday), plus 24 trailing variants per family (`trailing.csv`).

## Validation gate of the simulator (fixed before any trailing result)

Trades within ±5%, net within ±5%, the sign of every full year 2014-2025 equal (years within ±0.5% are ties).

| Family | Trades MT5 / sim | Net MT5 / sim (tester swap) | Max DD MT5 / sim | Year signs | Gate |
|---|---|---|---|---|---|
| B | 972 / 1,112 (+14.4%) | 10,208 / 11,261 (+10.3%) | 19.1% / 18.2% | equal | FAIL |
| C | 1,782 / 1,630 (−8.5%) | 12,451 / 12,809 (+2.9%) | 23.2% / 23.5% | 2015 differs | FAIL |
| D | 686 / 696 (+1.5%) | 10,846 / 10,793 (−0.5%) | 16.7% / 16.8% | equal | PASS |

A first version on one-minute closes failed even on a short window (it missed take-profit crossings inside the
minute); on 10-second bars the short window (Oct 2013 - Mar 2014) matched for all three families. Over the full
period B and C fail because the path is chaotic, not because of a logic error: a few seconds' difference at one exit
changes the next entry price and the whole sequence after it. Example (B): the MT5 basket opened on 24 January 2018
at 21:45 stayed open for 17 months; the simulator's basket opened that day at 10:13 at lower prices and closed at
breakeven three weeks later, so in 2018-2019 it ran about 40 more baskets. B and C trailing results are therefore
**not validated** and not used for the verdict.

## Giveback on the real MT5 baskets

- **Take-profit exits (B 320, C 681, D 228):** nothing is given back while the basket is held: it closes at the first
  touch of the take profit (MFE = realised result within 1 USD). Held on, the same positions would have gained more
  on paper (rising markets): best value within 20 days after the exit, median above the realised result, B +74,
  C +83, D +81 USD (60 days: +122 / +158 / +149). A trailing stop does not capture it: started at the exit on the same
  positions (no displacement of later baskets), the median extra is negative for every distance (0.25%: −3 / −3 / −2
  USD; 0.5%: −5 / −5 / −5; 1%: −11 / −9 / −13; 2%: −13 / −12 / −17), and the 13-year sums are small except at 2%
  (B +8,219, C +13,977, D +5,247 USD), where a handful of long moves carry it and the full simulator shows that holding
  blocks the next baskets and raises the drawdown.
- **Breakeven exits (B 77, C 74, D 46):** median paper profit before the exit 12 / 8 / 21 USD (0.07-0.20% of the
  invested notional), 1,152 / 728 / 1,106 USD in 13 years.
- **Divergence exits (B 6, C 39, D 3):** median paper profit before the exit 17 / 10 / 20 USD; realised losses
  −1,471 / −3,063 / −307 USD.

## Upper bounds (official basis)

| Family | Each basket closed at its MFE (holding period) | Hindsight, best value up to 20 days after the exit | up to 60 days |
|---|---|---|---|
| B | 23,294 · 6.73% · 16.8% · 0.40 | 1.61 | 2.45 |
| C | 26,986 · 7.95% · 19.5% · 0.41 | 2.14 | 2.81 |
| D | 22,459 · 6.43% · 15.6% · 0.41 | 1.25 | 1.74 |

The hindsight bounds are **unreachable**: they assume knowledge of the future and keep every later basket while the
earlier one is still held (double exposure). They only show that the markets rose over these years.

## Realistic trailing (simulator)

After the arming level (the take profit, or 1.5× the take profit) the basket does not close; it closes when its
profit falls X% of the invested notional below its peak (X = 0.25 / 0.5 / 1 / 1.5 / 2 / 3); while armed no
additions, the divergence cut stays on; the breakeven exit either unchanged ("keep") or also trailed ("trail").

- None of the 72 variants reaches 0.5; none passes the plateau rule (≥ 0.5 with an adjacent X also ≥ 0.5).
- Trailing adds no profit (the best final balance is the one without it); the 0.02-0.05 gain in the ratio comes from
  a slightly lower drawdown. Wide distances (1.5-3%) clearly hurt (CAGR/DD 0.15-0.27). No stop-out in any variant.
- Reaching 0.5 would need about 8.2% a year at D's 16% drawdown (today 5.7%), 9.7% for B and 11.7% for C.

## Limitations

- The simulator runs on 10-second bars, not ticks, and does not reproduce the MT5 path for B and C. The verdict does
  not rest on them: it follows from the upper bound on the real MT5 baskets and from D. Confirming B and C in MT5
  would need an EA version with a trailing exit and about 10-20 Factory runs; not done, as every measure points the
  same way.
- The "MFE within holding" bound is not an upper bound for an exit that holds past the take profit; the hindsight
  bounds and the simulator cover that case.
- Fixed 0.01 base lot (additions quantised as in study #2); money management was not tested, as the stop rule closes
  the line before it.

## Files

`gate.csv`, `references.csv` (MT5 and simulator baselines, both bases), `ceiling.csv`, `trailing.csv` (family ×
variant, both bases, plateau flag), `giveback_<fam>.csv` (quartiles and sums by exit reason), `<fam>_measures.csv`
(one row per basket).
