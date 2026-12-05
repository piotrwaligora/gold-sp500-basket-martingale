# Study #2: the basket martingale with protections, families A-G

Version 1.1, 4 December 2026 (1.1: the full-period backtests of the chosen combinations). Written by Claude from Piotr's design (4 Dec 2026, 23:20-23:35). **Status: written,
not started** - no EA change, order or run until Piotr says go. Fixed before any run of this study; later changes only
as dated amendments written before the runs they cover.

## 1. Question and role

Does a cap on additions and a basket cut make families A-G safe enough for the next steps (trailing exit, money
management) at an acceptable cost in profit? For A-C (multiplier 1.5-1.75) the protections are a condition of going
on at all; for D-G (multiplier 1.0-1.25) they are a safety limit before a growing lot multiplies the risk
(`docs/backlog.md`, conclusion of study #1). The protections are expected to **lower the drawdown and cost some
profit**; a protection that raises the profit a lot is treated as suspect and examined, not celebrated.

## 2. Protections (EA v1.04)

| Input | Values | Meaning |
|---|---|---|
| `InpMaxLevels` (exists) | 0, 1, 2, 3, 4 | maximum additions per basket; **0 = no cap** (study #1). Levels count additions: 0 = the first entry only, so 1 allows one addition |
| `InpBasketCutPct` (new) | 0, 5, 10, 15, 20, 25, 30 | close the basket when its floating P/L (both legs, with swap and commission as the basket P/L is already computed) reaches **-x% of the account equity at the moment the basket's first entry was filled**; **0 = off** |
| `InpCutPauseHours` (new) | 24 (fixed) | after a cut, no new basket for 24 hours (Piotr: wait one day, so the EA does not re-enter the same move at once) |

Why these values: in study #1's full-period runs the deepest basket reached 5 additions (A) or 4 (B-G)
(`max_level` in the EA's summary line), so a cap of 5 or more would equal "no cap" and add nothing. Family drawdowns
were 17-51% (full period), so cuts of 5-30% cover the useful range; the step is 5 to start, refined only by an
amendment written after this map is seen (as study #1's grid extensions).

Implementation rules (for the EA change, done by Codex HIGH in one run and reviewed by Claude):
- The cut is checked on every tick, before additions and after the take-profit and divergence checks; a cut closes
  both legs with the existing close-and-retry path; its exit reason is `basket_cut`, counted in the summary line and
  recognised when the EA reconstructs its state from position comments after a restart.
- The equity at the first fill is stored with the cycle state, so it survives a restart.
- The pause starts when the cut is confirmed closed; `InpRestartDelaySec` still applies after other exits.
- With both new inputs at their off values the EA must behave exactly as v1.03 (no new code path taken).

## 3. Runs

- In all: 7 optimisations (245 passes) and 57 backtests (1 cut smoke test, 7 full-period, 49 blocks), about 8-9
  hours of MT5.
- Period: study #1's full period, 2013-10-16 .. 2026-10-09, 10,000 USD, 1:30, real ticks, M1 on XAUUSD_2 with
  USA_500_Index_2, cost profile `tickmill_eu_raw`, tester swap at the period's average rate (gold -2.83 / +1.01, index
  -4.52 / -0.68 %/yr) and, in the checker, historical financing day by day.
- One optimisation per family A-G (parameters as in `docs/backlog.md`, study #1 table) over `InpMaxLevels` 0-4 ×
  `InpBasketCutPct` 0-30 step 5 = 35 passes; 245 passes in all (about 12 minutes each; 5-6 hours on 8-10 agents).
- Then one full-period backtest per family with its chosen combination (§5): 7 backtests, needed for the checker's
  net after historical financing day by day and for MT5's HTML report with charts; the verdict uses these nets.
- Then, for the combination chosen per family (§5), report-only backtests from a fresh 10,000 on each of study #1's
  blocks S1, S2, S3, C1, C2, C3, C4: does the protected family survive a start at a bad moment (A-C reached 52-77%
  drawdown in C4 2026 without protections). These do not change the choice.

## 4. Controls (pass or the study stops)

1. **Off = study #1.** The pass `InpMaxLevels` 0, `InpBasketCutPct` 0 of every family reproduces its study #1
   full-period run (`results/full-period`, runs F-A26 .. F-G26) to the cent in the MT5 net and trade count.
2. **Cap above the deepest basket = no cap.** For B-G, `InpMaxLevels` 4 with the cut off equals the off pass to the
   cent (they never went beyond 4 additions); for A it must differ (A reached 5).
3. **The cut works.** A short smoke backtest with a deliberately small cut (e.g. 1%) shows cuts in the journal, each
   followed by at least 24 hours without a new basket.

## 5. Choice and verdict (fixed now)

Measures per pass (checker): net after commission and historical financing, CAGR, maximum relative equity drawdown,
net / maximum drawdown, stop-outs, number of cuts, worst full year, longest time without a new balance high.

- **Choice per family:** among passes without a stop-out and with a maximum drawdown <= 25%, the pass whose
  neighbourhood (itself and the adjacent steps of both inputs) has the best **worst** net / drawdown - a plateau, not
  the single best pass. Ties: the gentler protection (higher cap, then larger cut).
- **Verdict per family:** PASS = a chosen pass exists and its net / drawdown is at least 90% of the family's study #1
  value (the protection must not cost most of the edge); FAIL = no pass meets the conditions. PASS families go on to
  the trailing exit and money management with their protection on.

## 6. Data kept untouched until the final stage

To limit the effect of choosing the best of many variants several times over (families from 2,236 points, now
protections, later the trailing exit), two stretches of data are closed from now on: **2011-09-19 .. 2013-10-15**
(in the local tick files before study #1's start; data quality not yet checked) and **everything after
2026-10-09** (e.g. Tickmill ticks of the following months). No run, chart or statistic touches them in any study
before the final stage; there the 1-3 finalists are run on them once, with no change afterwards, next to a demo
forward test.

## 7. Limitations (accepted)

- Choosing on the full period is still in-sample; §6 and the final stage are the out-of-sample check.
- One broker's symbols and costs; MT5 CFDs pay financing on the whole notional and get no dividends (study #3:
  2-4 points a year below a fund on the same assets).
- A cut followed by a 24-hour pause may still re-enter a continuing move; the number of cuts is reported.

## Amendment 1 (5 December 2026, 21:01, before the runs it covers): a fixed 30% catastrophe cut

After the study, Piotr and Claude discussed a fixed basket cut of 30% as a catastrophe fuse (not an optimised
parameter) for every family in the next steps. On the full period it changes nothing: for every family's chosen cap,
the passes with cut 25% and 30% equal the pass without a cut to the cent (0 cuts; `results/study2/maps/s2-map.csv`).
The only place it might fire is a start on 1 January 2026, where B (cap 1) reached 30.4% and C (cap 2) 41.1% drawdown.
Two report-only backtests check this: block C4 (2026-01-01..2026-10-09, C4 rates, fresh 10,000) for B cap 1 / cut 30%
and C cap 2 / cut 30% (order `glfx-s2-bc4cut`). They do not change the choice or the verdict of section 5.
