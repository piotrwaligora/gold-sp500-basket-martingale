# Backlog

The roadmap after study #1 and ideas that are **not** part of it (docs/spec.md v1.0). They change the hypothesis, so they wait for its
answer and get their own spec, selection blocks and checking blocks.

## Roadmap (decided by Piotr, 1 and 3 Dec 2026)

### Study #1 (this repository, docs/spec.md v1.0 + amendment 1)

1. Selection maps S1-S3 and the grid extension (amendment 1).
2. **Family choice, done twice and compared:** Claude ranks and proposes the best families from the maps; Piotr
   analyses the same runs on his own and chooses; the two choices are compared and Piotr decides. The families and a
   "no drama" criterion are written into this repository before any checking block is run.
3. Checking blocks C1-C4 (H2), then the full-history map and the families on the full period (H1).

### Study #2: the same basket martingale with protections (after study #1, whatever its answer)

A new EA version and a new spec with two parametrised protections, then the whole backtest flow again (selection
maps, family choice, checking blocks, full history):

- **Maximum number of additions** as a parameter (`InpMaxLevels`, already in the EA; 0 = no cap in study #1).
- **Account stop:** close the basket when the account is down x% (x a parameter) - the exact reference (from the
  deposit, the balance at basket entry or the equity peak) is fixed in the new spec.

Question: does the martingale have an edge once its tail is cut? An earlier martingale family lost even with limits
and a maximum level and was rejected (15 Oct 2026); this one rests on gold and the S&P 500 both rising in the long run
without strong correlation, so a basket of the two may recover where the earlier one did not.

### Study #3: monthly purchases, a separate EA for comparison

- Start with 2,000 USD; for 10 years, on the 15th of every month, deposit and buy (MT5 `TesterDeposit`):
  gold only for 400 USD, the S&P 500 only for 400 USD, or both for 200 USD each (three variants).
- Then **leverage as a parameter**, from the smallest to the largest the broker allows, on the same backtests.
- Questions: (1) how many percent a year does the account grow with gold / S&P 500 / both; (2) does leverage on gold /
  S&P 500 / both wipe the account out over the long run.
- To fix in its spec: how leverage changes the position (e.g. buying notional = cash × leverage, since a fixed
  400 USD purchase is not changed by the account leverage alone), the 10-year window within the data (2013-10 to
  2026-10), and long-term financing costs, which decide question (2).

### Later, only if an edge is confirmed

- **Trailing take profit** (once the basket is at +X% of the invested notional, the exit trails its best P/L at a
  distance of Y%).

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
