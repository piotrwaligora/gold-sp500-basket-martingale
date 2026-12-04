# Study #3: monthly purchases and lump sum, gold / S&P 500 / both, leverage 1-20× (4 December 2026)

Spec: `docs/study3-spec.md` (v1.0 and amendments 1-3, all written before the runs they cover). EA:
`MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (commit `20dee93`; orders pinned to `ad01292`, EA unchanged). Monthly
purchases = 2,000 USD start + 400 USD on the 15th (MT5 `TesterDeposit`); lump = 10,000 USD. Real ticks, USD account
1:30, commission from `tickmill_eu_raw`, tester swap at each period's average rate. Measures: `tools/scratch/study3_metrics.py`
in research-b (IRR, time-weighted return, unit-value drawdown); runs and checks in `experiment-ledger.csv`.

## Answers

1. **Growth without leverage (monthly purchases):** MT5 CFDs 10.2-13.3% a year (IRR), about 0.5 points less with
   historical financing day by day; a daily-reset fund (ETF) 13.2-15.9%, S&P 500 with dividends 14.6-16.2%.
2. **Does leverage wipe the account out:** 10× and 20× always end in a stop-out (from weeks to 6.5 years), on every
   asset and period. 5×: S&P 500 alone is stopped out in March 2020 except the lump from 2013 (DD 86.9%); gold alone
   is stopped out when started in 2013 (gold bear market 2013-15); gold + S&P survives every period and every calendar
   year but with a 66-69% unit-value drawdown, and in 2022 its margin level fell to 97%. 2× and 3×: no stop-out.
3. **Benchmark for the success criterion** (monthly purchases of an S&P 500 fund with dividends): 14.6-15.2% a year
   (2013-2026), 15.6-16.2% (2016-2026), DD 34%. The criterion (+4 points at DD <= 30%) means about 19-20% a year at
   DD <= 30%; nothing in this study meets it. Within DD <= 30% the best is the gold + S&P fund at 1× (14.3-16.0%,
   DD 21-22%); 2× gives 20-25% at DD 38-42%.

Other findings:
- Gold + S&P has a smaller drawdown than either alone at every leverage (2× monthly 2013-2026: 38.6% against 50.7% and
  63.4%). Correlation of gold and S&P returns in this data: 0.08 daily, -0.04 monthly.
- Leverage diversification (equal sleeves of every deposit at 0/1/2/3/5×, no rebalancing; `tools/scratch/study3_sleeves.py`)
  behaves like the average leverage: 0/5 and 2/3 (both 2.5× on average) give 18.87%/44.6% and 18.79%/44.7%
  (monthly, 2013-2026). No diversification bonus.
- MT5 at 1× is 1.7-3.0 points a year behind the fund at 1×: a CFD pays financing on the whole notional (S&P about
  -4.5%, gold about -2.8% a year over 2013-2026); a 1× fund pays only its fee. With leverage a CFD pays on L × notional,
  a fund on (L-1).
- Against study #1 (lump 10,000, 2013-2026): best martingale within DD 30% C 6.82%; plain purchase of gold + S&P in MT5
  8.27% (DD 27.6%); the fund at 1× 10.9-12.2% (DD 23-24%).

## MT5

**Monthly purchases 2013-10-16..2026-10-09, 64,000 deposited** (final equity / IRR / max unit-value DD)

| Asset | 1× | 2× | 3× | 5× | 10× | 20× |
|---|---|---|---|---|---|---|
| gold | 145,394 / 11.60% / 29.6% | 228,417 / 17.63% / 50.7% | 311,773 / 21.73% / 69.8% | stop-out 2015-11 | stop-out 2014-09 | stop-out 2013-11 |
| S&P 500 | 130,907 / 10.17% / 39.3% | 197,914 / 15.73% / 63.4% | 264,845 / 19.58% / 79.7% | stop-out 2020-03 | stop-out 2015-08 | stop-out 2014-10 |
| gold + S&P | 136,608 / 10.75% / 24.5% | 212,308 / 16.67% / 38.6% | 286,369 / 20.61% / 49.9% | 437,680 / 26.16% / 68.8% | stop-out 2015-08 | stop-out 2014-10 |

**Monthly purchases 2016-10-09..2026-10-09, 49,600 deposited** (final equity / IRR / max unit-value DD)

| Asset | 1× | 2× | 3× | 5× | 10× | 20× |
|---|---|---|---|---|---|---|
| gold | 101,497 / 13.32% / 29.7% | 156,368 / 21.09% / 44.1% | 209,853 / 26.36% / 55.2% | 317,699 / 33.80% / 68.1% | stop-out 2016-12 | stop-out 2016-11 |
| S&P 500 | 86,231 / 10.35% / 37.4% | 122,883 / 16.77% / 64.4% | 159,549 / 21.45% / 84.8% | stop-out 2020-03 | stop-out 2018-12 | stop-out 2016-11 |
| gold + S&P | 94,110 / 11.95% / 23.8% | 138,166 / 18.88% / 38.8% | 184,058 / 24.01% / 49.1% | 274,556 / 31.17% / 66.2% | stop-out 2018-12 | stop-out 2018-10 |

**Lump 10,000, 2013-10-16..2026-10-09** (final equity / IRR / max unit-value DD)

| Asset | 1× | 2× | 3× | 5× | 10× | 20× |
|---|---|---|---|---|---|---|
| gold | 25,419 / 7.45% / 30.4% | 43,041 / 11.90% / 52.6% | 60,662 / 14.90% / 75.8% | stop-out 2015-07 | stop-out 2013-12 | stop-out 2013-11 |
| S&P 500 | 32,863 / 9.60% / 43.1% | 55,726 / 14.15% / 62.9% | 78,588 / 17.21% / 74.3% | 124,353 / 21.43% / 86.9% | stop-out 2020-03 | stop-out 2016-01 |
| gold + S&P | 28,038 / 8.27% / 27.6% | 48,279 / 12.90% / 43.9% | 68,520 / 15.98% / 55.0% | 109,002 / 20.21% / 68.9% | stop-out 2015-08 | stop-out 2015-07 |

**Lump 10,000, 2016-10-09..2026-10-09** (final equity / IRR / max unit-value DD)

| Asset | 1× | 2× | 3× | 5× | 10× | 20× |
|---|---|---|---|---|---|---|
| gold | 25,568 / 9.85% / 30.4% | 43,360 / 15.81% / 44.4% | 61,152 / 19.86% / 54.0% | 96,736 / 25.49% / 70.0% | stop-out 2016-12 | stop-out 2016-11 |
| S&P 500 | 26,127 / 10.08% / 39.8% | 42,254 / 15.51% / 63.1% | 58,381 / 19.31% / 78.4% | stop-out 2020-03 | stop-out 2020-03 | stop-out 2016-11 |
| gold + S&P | 24,700 / 9.47% / 25.5% | 41,652 / 15.34% / 39.4% | 58,570 / 19.34% / 50.7% | 92,475 / 24.92% / 65.7% | stop-out 2020-03 | stop-out 2016-11 |

With historical financing day by day (checker) the 1× monthly results are 0.5-0.6 points lower (P13: gold 11.09%,
S&P 9.61%, both 10.22%; P10: 12.83%, 9.82%, 11.44%): most of the money works in the high-rate years 2023-26, while
the tester charges the period's average. Lump results are unchanged (to a cent or two of IRR).

## Daily-reset funds (amendments 1 and 2)

**Monthly purchases 2013-2026** (IRR; S&P: no dividends / 1.3% / 1.8% yield; max unit-value DD at 1.8%)

| Asset | 1× | 2× | 3× |
|---|---|---|---|
| gold | 13.31%, DD 26.6% | 20.22%, DD 50.1% | 24.93%, DD 67.9% |
| S&P 500 | 13.20% / 14.64% / 15.20%, DD 34.1% | 20.17% / 23.22% / 24.42%, DD 59.0% | 23.98% / 28.71% / 30.58%, DD 76.1% |
| gold + S&P | 13.26% / 13.99% / 14.29%, DD 22.0% | 20.19% / 21.81% / 22.49%, DD 41.8% | 24.46% / 26.96% / 28.06%, DD 57.9% |

**Monthly purchases 2016-2026** (IRR; S&P: no dividends / 1.3% / 1.8% yield; max unit-value DD at 1.8%)

| Asset | 1× | 2× | 3× |
|---|---|---|---|
| gold | 15.86%, DD 26.6% | 24.83%, DD 50.1% | 31.30%, DD 67.9% |
| S&P 500 | 14.15% / 15.61% / 16.18%, DD 34.1% | 21.53% / 24.62% / 25.84%, DD 59.0% | 25.56% / 30.30% / 32.18%, DD 76.1% |
| gold + S&P | 15.03% / 15.74% / 16.02%, DD 21.0% | 23.26% / 24.73% / 25.34%, DD 38.2% | 28.66% / 30.81% / 31.75%, DD 53.0% |

**Lump 10,000, 2013-2026** (IRR; S&P: no dividends / 1.3% / 1.8% yield; max unit-value DD at 1.8%)

| Asset | 1× | 2× | 3× |
|---|---|---|---|
| gold | 9.40%, DD 26.6% | 13.56%, DD 50.1% | 15.74%, DD 67.9% |
| S&P 500 | 12.26% / 13.72% / 14.29%, DD 34.1% | 19.37% / 22.51% / 23.74%, DD 59.0% | 23.56% / 28.47% / 30.41%, DD 76.1% |
| gold + S&P | 10.94% / 11.81% / 12.16%, DD 24.2% | 16.89% / 19.01% / 19.90%, DD 48.2% | 20.39% / 23.96% / 25.48%, DD 67.6% |

**Lump 10,000, 2016-2026** (IRR; S&P: no dividends / 1.3% / 1.8% yield; max unit-value DD at 1.8%)

| Asset | 1× | 2× | 3× |
|---|---|---|---|
| gold | 12.62%, DD 26.6% | 19.61%, DD 50.1% | 24.61%, DD 67.9% |
| S&P 500 | 13.59% / 15.07% / 15.65%, DD 34.1% | 21.13% / 24.32% / 25.57%, DD 59.0% | 25.27% / 30.25% / 32.21%, DD 76.1% |
| gold + S&P | 13.11% / 13.91% / 14.22%, DD 22.2% | 20.39% / 22.17% / 22.91%, DD 42.2% | 24.94% / 27.71% / 28.91%, DD 58.3% |

Whole ounces (MT5's minimum gold lot) cost about 0.2 points a year with monthly purchases and 0.6 with a lump (gold
1× 2013-2026: 13.31% -> 13.12%, lump 9.40% -> 8.78%). No fund lost 1/L in a day (worst day at 3×: -32.3%).

## Every calendar year from zero (amendment 3; gold + S&P, monthly purchases)

Return on the money deposited in the year / max unit-value DD / lowest margin level:

| Year | Deposited | 1× | 2× | 3× | 5× |
|---|---|---|---|---|---|
| 2013 | 2,800 | +1.7% / 1.7% / 2138% | +1.6% / 6.3% / 1047% | +1.6% / 11.3% / 687% | +1.4% / 18.2% / 400% |
| 2014 | 6,400 | +0.3% / 6.0% / 1941% | +2.2% / 12.7% / 953% | +3.9% / 18.9% / 616% | +5.7% / 30.0% / 343% |
| 2015 | 6,400 | -3.5% / 8.6% / 1936% | -9.6% / 19.5% / 869% | -15.6% / 30.0% / 530% | -26.2% / 52.0% / 246% |
| 2016 | 6,400 | -1.2% / 6.3% / 2025% | +0.9% / 12.0% / 1015% | +2.2% / 17.9% / 675% | +3.8% / 27.5% / 368% |
| 2017 | 6,400 | +5.5% / 2.4% / 2089% | +12.9% / 5.8% / 1047% | +20.5% / 8.3% / 723% | +34.1% / 14.2% / 418% |
| 2018 | 6,400 | -5.7% / 12.9% / 1971% | -12.5% / 27.7% / 819% | -18.8% / 40.0% / 500% | -32.4% / 62.1% / 216% |
| 2019 | 6,400 | +9.2% / 3.5% / 2124% | +20.7% / 6.6% / 1097% | +32.3% / 9.9% / 701% | +52.5% / 14.7% / 431% |
| 2020 | 6,400 | +10.1% / 17.1% / 1982% | +23.0% / 35.3% / 948% | +34.5% / 53.1% / 439% | +65.9% / 77.6% / 146% |
| 2021 | 6,400 | +6.1% / 4.1% / 2070% | +11.7% / 10.9% / 980% | +20.5% / 12.2% / 682% | +31.3% / 27.4% / 309% |
| 2022 | 6,400 | -5.8% / 17.4% / 1890% | -9.8% / 34.4% / 784% | -18.8% / 55.0% / 387% | -32.2% / 85.1% / 97% |
| 2023 | 6,400 | +5.3% / 8.3% / 2097% | +13.1% / 15.6% / 1038% | +19.1% / 23.8% / 602% | +32.5% / 35.4% / 353% |
| 2024 | 6,400 | +3.2% / 4.7% / 2083% | +16.2% / 10.2% / 1143% | +19.8% / 15.7% / 721% | +38.2% / 22.9% / 398% |
| 2025 | 6,400 | +4.2% / 10.3% / 3768% | +24.8% / 20.5% / 1086% | +50.9% / 25.4% / 705% | +91.6% / 40.3% / 321% |
| 2026 | 5,200 | +2.9% / 5.1% / 3939% | +7.5% / 10.4% / 1064% | -1.6% / 21.2% / 630% | -1.6% / 43.7% / 324% |

No stop-out in any year. Worst years at 5×: 2018 -32.4%, 2022 -32.2%, 2015 -26.2% of the money deposited; at 2× at
most -12.5%. The 1× column is understated: one ounce of gold costs 1,300-4,700 USD, so in the first months of each
year the gold half of the money waits as cash.

## Checks and limitations

- Checker: all runs **ZGODNE** except (a) `P13-LUMP-map`, which kept 6 of 18 passes (MT5 dropped the passes of agents
  killed at low RAM; Factory reported the map complete): the missing passes are covered by `st3-p13-lumpfix`
  (2-5×) and the 1× backtests; (b) optimisation-only orders (lump fix, the 14 years) are NIEPOTWIERDZONE because the
  optimisation log does not show the S&P symbol loading; the EA's daily records show index positions in every pass.
- MT5's tester ends the test at a broker stop-out, before the EA counts it, so spec §2's "the plan goes on after a
  stop-out" never happens: a stop-out in the tables ends the plan in that month.
- MT5 symbols are price indices: no dividends. Funds: constant dividend yield 1.3% / 1.8%, typical fees, not a
  specific product. No taxes, no currency conversion. One market history (2013-2026, a strong period for both
  assets).
