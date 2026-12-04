# Backlog

The roadmap after study #1 and ideas that are **not** part of it (docs/spec.md v1.0). They change the hypothesis, so they wait for its
answer and get their own spec, selection blocks and checking blocks.

## Success criterion for any EA (decided by Piotr, 3 Dec 2026)

Real money will go either into a monthly S&P 500 purchase plan, gold + S&P 500, or an EA - and an EA only if it has
a real edge. An EA is worth running (VPS, maintenance, the risk of a frozen terminal) only if, on the same years and
costs, it beats **monthly S&P 500 purchases by at least 4 percentage points a year** with a **maximum drawdown of at
most 30%**. If nothing reaches that, the answer is the monthly S&P 500 plan and forex is dropped - an acceptable
result. Study #3's monthly-purchase backtest is therefore the benchmark and is run early.

## Roadmap (decided by Piotr, 1 and 3 Dec 2026)

### Study #1 (this repository, docs/spec.md v1.0 + amendment 1)

1. Selection maps S1-S3 and the grid extension (amendment 1).
2. **Family choice, done twice and compared:** Claude ranks and proposes the best families from the maps; Piotr
   analyses the same runs on his own and chooses; the two choices are compared and Piotr decides. The families and a
   "no drama" criterion are written into this repository before any checking block is run.
3. Checking blocks C1-C4 (H2) and the families on the full period. The full-history map (spec step 4) is dropped
   (Piotr, 3 Dec 2026): 40-60 h of MT5 for an answer the blocks already give (stop-outs 27% in S3, 16-27% in 2026).

### Conclusion of study #1 (4 December 2026)

Best variant within a 30% drawdown: 6.8% a year (family C, full history); none beats buy and hold of the whole
deposit in dollars (8.98%). Reasons: with a fixed 0.01 lot the EA uses a small fraction of the capital most of the
time (1.1-1.4 entries per basket on average) and closes baskets at a small profit, so strong trends are left to buy
and hold. Per unit of risk, families D, E and G are better than buy and hold (net/max DD 3.0-3.4 against 2.6), so
money management at equal drawdown may reverse the comparison, and a trailing exit may catch trends; both are tested
in the steps below. The benchmark for the success criterion is now the monthly purchase of a real S&P 500 fund with
dividends (study #3).

### Study #2: the same basket martingale with protections (after study #1, whatever its answer)

A new EA version and a new spec with two parametrised protections, then the whole backtest flow again on the same
selection and checking blocks as study #1 (S1-S3, C1-C4), with families and criterion frozen before any checking
block:

- **Maximum number of additions** as a parameter (`InpMaxLevels`, already in the EA; 0 = no cap in study #1).
- **Account stop:** close the basket when the account is down x% (x a parameter) - the exact reference (from the
  deposit, the balance at basket entry or the equity peak) is fixed in the new spec.

Question: does the martingale have an edge once its tail is cut? An earlier martingale family lost even with limits
and a maximum level and was rejected (15 Oct 2026); this one rests on gold and the S&P 500 both rising in the long run
without strong correlation, so a basket of the two may recover where the earlier one did not.

### Step after study #2: trailing take profit (decided by Piotr, 3 Dec 2026)

1. **Measure first:** a diagnostic EA change logs, per basket, its best floating profit and its profit at the close.
   If baskets regularly give back a large part of their best profit (as some MT5 equity curves suggest), a trailing
   exit is worth testing; if not, it is dropped.
2. **Design discussed with Piotr before any code** (activation level, trailing distance, how it interacts with the
   basket take profit and the breakeven exit).
3. Then the same flow: selection maps, families, checking blocks, full period.

### Step after that: money management, for the finalist only

- The base lot grows with the account (e.g. a lot per 10,000 USD of equity, a parameter).
- Compared with buy and hold of the whole deposit **at equal maximum drawdown**, plus an order-of-events check (a bad
  year at the start or at the equity peak).
- Common table for every variant (buy and hold, study #1 and #2 families, with trailing, with money management):
  annual return, maximum drawdown, return / drawdown, worst year, time under water, stop-outs.
- Finally a demo forward test of the finalist: the only data nobody has seen.

### Study #3: monthly purchases, a separate EA for comparison

- Start with 2,000 USD; for 10 years, on the 15th of every month, deposit and buy (MT5 `TesterDeposit`):
  gold only for 400 USD, the S&P 500 only for 400 USD, or both for 200 USD each (three variants).
- Then **leverage as a parameter**, from the smallest to the largest the broker allows, on the same backtests.
- Questions: (1) how many percent a year does the account grow with gold / S&P 500 / both; (2) does leverage on gold /
  S&P 500 / both wipe the account out over the long run.
- To fix in its spec: how leverage changes the position (e.g. buying notional = cash × leverage, since a fixed
  400 USD purchase is not changed by the account leverage alone), the 10-year window within the data (2013-10 to
  2026-10), and long-term financing costs, which decide question (2).

## Considered, low priority

- **Both-legs profit exit** (close when each leg is up at least Y%): a stricter form of the basket take profit. It
  gives up the offset between the two legs, keeps baskets open longer (more financing, more additions) and so works
  against "safety first". At most a cheap control variant.
- Splitting `InpDivergencePct` into a separate divergence cut and breakeven switch: discussed on 1 Dec 2026 and
  rejected; param1 stays as specified.

## Evidence so far

S1 map: the take profit barely changes the profit/drawdown ratio (medians 1.03-1.14 across its four values); the
multiplier and the addition trigger drive both the result and every stop-out. Exit tuning is therefore expected to
matter less than limiting the tail.
