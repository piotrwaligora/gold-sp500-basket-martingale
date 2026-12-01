# Backlog

Ideas that are **not** part of study #1 (docs/spec.md v1.0). They change the hypothesis, so they wait for its
answer and get their own spec, selection blocks and checking blocks.

## Plan after study #1 (decided by Piotr, 1 Dec 2026)

1. Study #1 runs to the end on the current EA and answers H1: do all families eventually wipe the account?
2. **If yes:** add a parametrised **basket stop loss** (% of equity) or a **cap on the number of additions**
   (`InpMaxLevels`, already in the EA, 0 = no cap in study #1) and backtest again under a new spec.
   An earlier single-instrument martingale lost even with limits and a maximum level and was rejected (15 Oct 2026).
   This one may differ because it rests on the assumption that gold and the S&P 500 both rise in the long run and
   are not strongly correlated, so a basket of the two should recover more often than one instrument.
3. **If a family shows an edge** in the checking blocks: consider a **trailing take profit** (once the basket is at
   +X% of the invested notional, the exit trails its best P/L at a distance of Y%).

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
