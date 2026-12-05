# Study #4 results: gold + S&P 500, daily-reset funds 1×/2×/3×, 1971-2026

Spec: `docs/study4-spec.md` (v1.0, fixed before any number was computed). Pure Python on daily data (research-b
`tools/scratch/study4_*.py`, written by Codex gpt-6.2-astra, reviewed by Claude). A historical simulation with
simplified rules, not investment or tax advice.

Defaults below unless stated: monthly purchases (2,000 USD + 400 USD a month, half/half), daily-reset ETFs, financing
3-month T-bill + 0.5 points, TER as study #3, S&P 500 dividends (Shiller) × 0.85 (15% US withholding in a UCITS
fund), no tax (= IKE), no rebalancing. IRR = money-weighted annual return; DD = maximum drawdown of the unit value.
Segment A = 1971-08-23 .. 2011-09-16, segment B = 2013-10-16 .. 2026-10-09 (closed data excluded).

## Validation

- **Study #3 reproduced:** all 84 rows (gold, S&P, half/half × 1-3× × both plans × P13/P10 × dividend 0/1.3/1.8%)
  with study #3's settings; largest difference 0.000001 points of IRR, 0.00004 points of DD (`validation.md`).
- **Bridge:** this study's assumptions alone (T-bill + spread instead of Fed funds, Shiller dividends × 0.85) move
  study #3's half/half 2× (P13, monthly) from 21.81% to 21.34% (s = 0.5) or 20.77% (s = 1.0); DD unchanged (41.6%).
- **Independent re-implementation** (Claude, 30 lines) of half/half 2× monthly 1981-1990: same final value to the
  cent (70,262.37 USD, IRR 6.6060%). One PIT19 tax path (loss carry, 50% cap) checked by hand year by year.
- **Data check** (`data-check.md`): daily-return correlations between sources are 0.68-0.85, below the spec's 0.95.
  Explained by the time of day of each quote (London PM fixing 15:00 vs Dukascopy price at midnight GMT+2; Frankfurt
  fixing midday): correlation rises to 0.94-0.98 on 5-day and 0.98-0.99 on 21-day returns, the next-day lag carries
  the rest, annualised returns agree within 0.13 points and annualised daily volatility within 0.25 points (gold
  14.67 vs 14.62%, S&P 13.02 vs 13.28%, Frankfurt vs London 21.21 vs 21.46%), so the volatility drag of the funds is
  the same. Not a data error; no change to the model.

## Decades from zero (half/half, monthly purchases; IRR · max DD · final value)

No rebalancing:

| Window | Paid in | 1× | 2× | 3× |
|---|---|---|---|---|
| D70 1971-08..1980 | 46,800 | 23.67% · 38% · 156k | 34.38% · 71% · 272k | 36.91% · 89% · 309k |
| D80 1981-1990 | 49,600 | 8.16% · 35% · 76k | 6.61% · 67% · 70k | 2.38% · 83% · 56k |
| D90 1991-2000 | 49,600 | 9.22% · 16% · 81k | 15.04% · 34% · 111k | 20.76% · 52% · 153k |
| D00 2001-2010 | 49,600 | 13.60% · 32% · 103k | 23.24% · 55% · 176k | 31.26% · 73% · 275k |
| P13a 2013-10..2023-10 | 49,600 | 8.45% · 22% · 78k | 11.79% · 42% · 93k | 12.59% · 58% · 98k |
| P10 2016-10..2026-10 | 49,600 | 15.72% · 21% · 116k | 24.12% · 38% · 185k | 29.57% · 54% · 251k |
| L40 1971-08..2011-09 | 194,400 | 8.87% · 54% · 1.70M | 8.76% · 91% · 1.65M | 7.67% · 99% · 1.23M |

Yearly rebalancing to 50/50:

| Window | 1× | 2× | 3× |
|---|---|---|---|
| D70 | 23.38% · 30% | 38.33% · 56% | 54.70% · 73% |
| D80 | 6.86% · 35% | 2.66% · 67% | −2.88% · 84% |
| D90 | 6.50% · 14% | 6.28% · 29% | 5.83% · 44% |
| D00 | 12.07% · 34% | 17.72% · 59% | 20.78% · 75% |
| P13a | 8.52% · 20% | 12.42% · 36% | 14.96% · 49% |
| P10 | 16.23% · 20% | 26.45% · 36% | 35.48% · 49% |
| L40 | 9.58% · 39% · 2.07M | 11.35% · 76% · 3.42M | 12.18% · 91% · 4.33M |

- 2× beats 1× in D70, D90, D00 and every 2013-2026 window, loses in D80 (gold 590 → 386 USD over the decade, T-bills 5-17%); with
  yearly rebalancing it also loses D90.
- Over L40 every half/half variant has its worst fall in 1980-1982 (gold peak 21 Jan 1980 to June 1982): 2× half/half −91%
  without rebalancing, −76% with it; time under a previous high up to 16-17 years (L40).
- Over 40 years rebalancing decides: without it a leveraged leg that decays (gold 1980-2001) drags the whole
  portfolio, 2× ends level with 1× (8.76 vs 8.87%) and 3× below; with yearly rebalancing 2× gives 11.35% and 3×
  12.18% against 9.58% (lump 10,000: 1× 609k, 2× 1.57M, 3× 2.75M; without rebalancing 363k, 211k, 37k).

Single assets (monthly, no rebalancing; IRR · DD):

| Window | S&P 1× | S&P 2× | gold 1× | gold 2× |
|---|---|---|---|---|
| D70 | 10.25% · 46% | 10.00% · 76% | 31.50% · 48% | 45.00% · 77% |
| D80 | 13.89% · 33% | 15.17% · 61% | −0.51% · 53% | −11.34% · 92% |
| D90 | 16.68% · 19% | 25.48% · 37% | −4.26% · 39% | −15.34% · 80% |
| D00 | 3.65% · 56% | −0.06% · 85% | 19.88% · 30% | 32.96% · 55% |
| P13a | 10.84% · 34% | 15.80% · 59% | 5.66% · 25% | 6.54% · 46% |
| P10 | 15.58% · 34% | 23.98% · 59% | 15.86% · 27% | 24.25% · 50% |
| L40 | 9.60% · 56% | 9.52% · 88% | 7.96% · 71% | 7.78% · 99% |

Half/half always falls less than the worse of the two assets, and less than both in D70, D90 and every 2013-2026
window; in D80 the S&P alone and in D00 gold alone fell less.

## Rolling 10-year windows (monthly purchases, half/half)

| | Windows | Median IRR | 10th pct | Worst | Median DD | Worst DD | 2× beats 1× |
|---|---|---|---|---|---|---|---|
| A 1×, no rebalancing | 362 | 9.40% | 5.58% | 2.03% | 28% | 52% | |
| A 2×, no rebalancing | 362 | 9.96% | 4.63% | −2.98% | 55% | 90% | 63% |
| A 3×, no rebalancing | 362 | 8.88% | −0.23% | −13.34% | 73% | 98% | (3× > 1×: 49%) |
| A 1×, yearly | 362 | 8.10% | 5.36% | 2.21% | 22% | 39% | |
| A 2×, yearly | 362 | 8.24% | 3.34% | −2.02% | 48% | 77% | 49% |
| B 1×, no rebalancing | 37 | 12.99% | 9.85% | 8.25% | 21% | 22% | |
| B 2×, no rebalancing | 37 | 19.77% | 14.46% | 11.23% | 40% | 42% | 100% |
| B 3×, no rebalancing | 37 | 24.40% | 16.59% | 11.68% | 55% | 58% | 100% |

In segment A, 3% of the 2× windows and 11% of the 3× windows end below the money paid in (1×: none). Threshold
rebalancing (40/60) behaves like yearly. Full table: `rolling-summary.csv`; 2× vs 1× for every group:
`compare-2x-1x.csv`.

## Polish taxes (monthly purchases; IRR · DD)

Half/half 2× ETF + ETF, IKE (no tax) vs PIT 19%:

| Window | IKE, no reb. | PIT19, no reb. | IKE, yearly | PIT19, yearly |
|---|---|---|---|---|
| D70 | 34.38% | 31.06% | 38.33% | 33.89% |
| D80 | 6.61% | 5.53% | 2.66% | 2.18% |
| D90 | 15.04% | 13.02% | 6.28% | 5.19% |
| D00 | 23.24% | 20.61% | 17.72% | 15.14% |
| P13 | 21.34% | 19.21% | 23.03% | 20.41% |
| L40 | 8.76% | 8.09% | 11.35% | 9.71% |

Physical gold 1× (dealer spread 4% round trip, storage 0.3% a year) + S&P 500 ETF, no rebalancing, against ETF + ETF
1× under the same S&P tax:

| Window | ETF+ETF 1× PIT19 | Phys. + S&P 1× PIT19 | ETF+ETF 1× IKE | Phys. + S&P 1× IKE | Phys. + S&P 2× IKE |
|---|---|---|---|---|---|
| D70 | 20.92% | 22.57% | 23.67% | 22.96% | 22.89% · 40% |
| D80 | 6.88% | 6.55% | 8.16% | 7.89% | 8.80% · 50% |
| D90 | 7.81% | 7.35% | 9.22% | 9.01% | 16.18% · 32% |
| D00 | 11.71% | 12.78% | 13.60% | 12.96% | 11.96% · 42% |
| P13 | 12.31% | 12.78% | 14.03% | 13.70% | 18.70% · 41% |
| L40 | 8.20% | 8.34% | 8.87% | 8.76% | 8.71% · 78% |

- PIT19 costs 0.5-4.4 points a year at 2×; rebalancing realises gains early and so costs more tax. IKE avoids it.
- Physical gold's tax exemption pays when gold rises (D70, D00, 2013-2026: +0.5-1.7 points over ETF + ETF taxed);
  a dealer spread of 2% → 6% costs only 0.2-0.6 points a year with monthly purchases; storage 0.3% about 0.1-0.3.
- Physical gold + S&P 2× (only the S&P half leveraged) helps when the S&P leads (D90 16.18%, 2013-2026 18.70%) and
  trails even 1× ETF + ETF when gold leads (D70, D00).

## Piotr's criterion (+4 points over monthly S&P 500 1× with dividends, max DD ≤ 30%)

No 2× or 3× variant meets it in any decade or in any rolling window (their drawdown is always above 30%). 1× half/half
with yearly rebalancing meets it only in D70 (23.38% vs 14.25% needed, DD 29.9%) and in 5-7% of rolling windows.

## Limitations

Funds that did not exist (gold ETFs 2004, daily-reset funds 2006, IKE 2004; US private gold ownership 1975) are
simulated as if they had; tax in USD (no PLN currency effect), paid in January; no broker/FX fees; IKE yearly limit
ignored (a 10,000 lump exceeds it); the physical-gold 6-month boundary uses "6 calendar months after the last day of
the purchase month" (1-3 days off the statutory end-of-month count for short months; negligible here); gold
1971-1978 from the Frankfurt fixing converted to USD; S&P 500 price series of Yahoo origin.
