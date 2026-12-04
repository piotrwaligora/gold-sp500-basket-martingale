# Study #3: monthly purchases and lump-sum buy and hold (benchmark)

Version 1.0, 4 December 2026. Written by Claude from Piotr's design (docs/backlog.md, Study #3; changed by Piotr on
4 Dec 2026: two periods - the last 10 years and study #1's full period - and a lump-sum comparison). EA:
`MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5`. Fixed before any run of this study.

## 1. Questions

1. How many percent a year does the account grow with monthly purchases of gold, of the S&P 500, or of both?
2. Does leverage on gold, the S&P 500 or both wipe the account out over the long run?
3. The benchmark for Piotr's success criterion (docs/backlog.md): an EA is worth running only if it beats monthly
   S&P 500 purchases by at least 4 percentage points a year at a maximum drawdown of at most 30%.

## 2. Plans

| Plan | Cash | Purchase |
|---|---|---|
| **DCA** (monthly purchases) | start 2,000 USD; then on the 15th of every month (the first trading moment on or after the 15th) a deposit of 400 USD (MT5 `TesterDeposit`) | right after each deposit, and at the start with the initial 2,000 |
| **Lump** (one purchase) | 10,000 USD at the start, nothing added | once, at the start; held to the end |

Assets (`InpAsset`): 0 = gold only, 1 = S&P 500 only, 2 = both, half of every amount to each (200 + 200 USD a month).

**Leverage** (`InpLeverageStep` 0-5 = 1, 2, 3, 5, 10, 20): the target notional of an asset = leverage × all cash
allocated to it so far (initial cash plus every deposit, split by asset). At each purchase moment the EA buys the
volume that brings the notional bought so far (sum of volume × price at entry) up to the target, rounded **down** to
the volume step; if that is below the minimum volume, nothing is bought and the cash waits for the next month.
Leverage 1 = fully paid purchases. The account leverage stays 1:30 (as in study #1); the broker's stop-out applies.
Positions are never closed by the EA; it only buys.

Known consequence: one minimum gold lot (0.01 = 1 oz) costs 1,300-4,200 USD over the data, so with 200-400 USD a
month gold is bought every few months, not monthly. This is how the plan would work at this broker; it is reported,
not corrected.

**After a stop-out** (leverage ≥ 2) the plan goes on with what is left: the cash the target is built on is reset to
the account equity right after the stop-out (split by asset), deposits continue and add to it, and the EA keeps buying
from the next purchase moment, as a person keeping up a savings plan would (without the reset it would keep buying
leverage × money that is already lost). Every stop-out is counted and reported; the IRR still counts every deposit.

## 3. Periods and costs

| Period | Dates | Financing (average Fed funds + markup, docs/costs.md) |
|---|---|---|
| **P10** last 10 years | 2016-10-09 .. 2026-10-09 | average 2.4441%: gold −3.35 / +1.53, index −5.04 / −0.16 %/yr (long/short) |
| **P13** study #1's full period | 2013-10-16 .. 2026-10-09 | average 1.9236%: gold −2.83 / +1.01, index −4.52 / −0.68 %/yr |

Real ticks, M1 chart on XAUUSD_2 (both symbols in one run, as in study #1), commission from the cost profile
`tickmill_eu_raw` (added by the checker from the deal list), tester swap at the period's rate and, in the checker,
historical financing day by day. DCA deposit = 2,000 USD in the tester; lump = 10,000 USD.

## 4. Runs

Per period one optimisation per plan over `InpAsset` 0-2 × `InpLeverageStep` 0-5 = 18 passes (4 maps, 72 passes),
plus a backtest of every leverage-1 variant (12 backtests: HTML reports with charts, checked by the checker, and the
lump basket at P13 must reproduce study #1's buy and hold of the whole deposit, F-BH10k, net 20,552.68 USD in the
tester, as an end-to-end check of the new EA).

## 5. Measures (computed from the EA's daily record, §6)

- **IRR** (money-weighted annual return): the annual rate at which the dated deposits, compounded to the end, equal
  the final equity - the rate of a savings account receiving the same payments on the same days. For lump it equals
  the CAGR.
  This is the number compared with study #1's annual returns.
- **Time-weighted annual return** and **maximum drawdown of the unit value**: a unit worth 1 at the start, changed
  each day by the equity change excluding that day's deposit (as a fund's unit price). The plain MT5 equity drawdown
  is not used for DCA: every deposit lifts the equity and hides part of a fall.
- Final equity, total deposited, worst calendar year (unit value), longest time below a previous unit-value high,
  lowest margin level, number of stop-outs.
- From the checker for the backtests: net after commission and historical financing; the difference to the tester's
  swap is reported.

## 6. EA (`GreenLabFx_MonthlyPurchase.mq5`)

Inputs: `InpPlan` (0 DCA, 1 lump), `InpAsset`, `InpLeverageStep`, `InpMonthlyDeposit` (400), `InpPurchaseDay` (15),
`InpGoldSymbol`, `InpIndexSymbol`, `InpRunTag` (file name prefix), plus the order-sending safeguards of study #1's EA
(retries, quote age, rollover block). Purchases only during trading on the symbol, outside the rollover window;
a refused purchase is retried at the next tick after a cooldown, the month is not skipped.

Daily record: once per trading day (first tick of the day) and at the end of the test, one CSV line - date, equity,
balance, cumulative deposits, margin level, notional per asset - written to
`<Common>\Files\glfx_dca\<InpRunTag>_<plan>_<asset>_<leverage>.csv` (`FILE_COMMON`; tester agents share the common
folder). The final line also goes to the journal as `GLFX SUMMARY ...`. `OnTester` returns the IRR in percent.

## 7. Comparison with study #1

Study #1's annual returns are lump-sum CAGRs on 10,000 USD; they are compared with the lump plans directly and with
DCA through the IRR (both % a year). Drawdowns are compared on the unit value (lump: identical to the equity
drawdown). Matching study #1's martingale to the DCA cash flows would need a lot that grows with the account (money
management, a later step of the roadmap) and is not part of this study.

## 8. Limitations (accepted)

- One broker's symbols and costs; the minimum gold lot makes small gold purchases lumpy (§2).
- Deposits on the 15th only; another day gives a slightly different result.
- No taxes, no currency conversion (USD account).
- The leverage model buys notional = leverage × cash; the account's 1:30 is the only margin rule; stop-out level as
  set in the tester for this account.

## Amendment 1: daily-reset leveraged ETFs (4 December 2026, Piotr; written before any of these numbers was computed)

Piotr asked how a leveraged ETF (e.g. Xtrackers S&P 500 2x Leveraged Daily Swap, Xetra DBPG) would have done. Such a
fund resets its leverage every day, so it is computed outside MT5 from daily data, on the same periods, plans
(DCA 2,000 + 400 on the 15th; lump 10,000) and assets (gold, S&P 500, both 50/50 of every amount, no rebalancing):

- Daily closes: bid of the first tick at or after 00:00 of the next day in the Dukascopy tick files of XAUUSD and
  USA_500_Index (the source of the tester's symbols), weekdays only.
- Fund value per day: `NAV_t = NAV_{t-1} × (1 + L × r_t − (L − 1) × FedFunds_{t-1} × d/360 − TER × d/365)`, r_t the
  index's daily return, d the calendar days since the previous close, Fed funds from `data/fred/DFF.csv`.
- L = 1, 2 and 3. Assumed annual costs (TER): S&P 500 0.07% (1×), 0.60% (2×), 0.75% (3×); gold 0.15% (1×),
  0.98% (2× and 3×) - typical published costs of such products, not a specific fund's.
- Purchases at the day's close, fractional units allowed, no commission, no taxes, USD.
- Dividends are left out, as in the MT5 runs (price index): a real S&P 500 fund would add roughly 1.3-1.8 points a
  year at 1× (and about L times that, less financing, in a leveraged fund). Stated next to every result.
- Same measures as §5 (IRR, time-weighted return, unit-value drawdown, worst year, longest time below a high). A fund
  cannot go below zero and has no stop-out; a fall of 1/L in one day would wipe it out (none expected in this data,
  checked and reported).

## Amendment 2: S&P 500 dividends in the ETF variants (4 December 2026, Piotr; before computing)

The MT5 symbol is a price index and the tester credits no dividend adjustment, and Amendment 1 left dividends out
too. For Piotr's real choice (an EA or a real S&P 500 fund) the benchmark must include them. No dividend history is in
the repository, so the S&P 500 ETF variants are also computed with a constant dividend yield of **1.3% and 1.8% a
year** (a range around the yields of 2013-2026), accrued daily (`+ yield × L × d/365` on the fund's daily return,
reinvested). Gold pays none. The MT5 results stay as they are (comparable with study #1, which had the same
handicap); the report names the ETF with dividends as the benchmark for the success criterion.

## Amendment 3: every calendar year from zero (4 December 2026, Piotr; before any run)

Does the plan survive if it starts at a bad moment? For every calendar year 2014-2025 (1 January to 30 December), and
the partial years 2013 (from 16 October) and 2026 (to 9 October), one optimisation from a fresh account: monthly
purchases (DCA plan, 2,000 USD + 400 USD on the 15th), gold + S&P 500 (`InpAsset` 2), `InpLeverageStep` 0-3 =
1×, 2×, 3×, 5× (Piotr asked for 2×, 3×, 5×; 1× is the reference). Financing at each year's own rate (average Fed funds
of the year + markup, as study #1's blocks). Measures as §5, per year; the report shows, per leverage, in how many
years the account was stopped out and the worst year's unit-value drawdown.
