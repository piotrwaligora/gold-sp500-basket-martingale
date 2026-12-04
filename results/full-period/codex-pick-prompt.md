You are an independent quantitative analyst. Work only from the files in this folder; do not guess numbers, do not
browse, do not modify anything outside this folder. Write your answer to ANSWER.md in this folder (Polish, concise,
tables and numbers). Use Python for the calculations; show the script you used in ANSWER.md's appendix.

STRATEGY (MT5 EA, buy-only basket martingale)
- Basket 50/50 by value: gold (XAUUSD) + S&P 500 (US500), long only, base lot 0.01 gold, no stop-loss.
- Add-on when the basket loses: mode 0 = basket loss of X% of the invested amount since the last entry/add-on,
  mode 1 = average price drop of both legs by X%. X = InpAddTriggerPct.
- Add-on size grows: base volume x InpMultiplier^level (1.0 = equal add-ons, 2.0 = doubling).
- Exit: whole basket closes at InpBasketTPPct % profit of the invested amount, or at leg divergence (one leg >= +D%,
  the other <= -D%, D = InpDivergencePct); with D > 0 there is also a breakeven exit after the first add-on.
  D = 0 switches both off.
- Deposit 10,000 USD, leverage 1:30, real ticks, costs: spread from data + historical financing (swap).

DATA (S1.csv, S2.csv, S3.csv, C4.csv; columns Grid (source map), Pass, five inputs, Custom, Profit, EquityDDpct, Trades)
- Blocks: S1 = 2013-10-16..2014-12-31, S2 = 2016-2018, S3 = 2020-2022 (COVID crash, 2022 bear market),
  C4 = 2026-01-01..2026-10-09 (a year in which the original families reached 50-77% DD from a fresh deposit).
- Grids per block: original 1,320 points (multiplier 1.0-2.0/0.25; mode 0-1; trigger 0.5-3.0/0.25; TP 0.25-1.0/0.25;
  divergence 0/1.5/3), extension 1 (mode 0; multiplier 1.0-2.0; trigger 2.0-4.0; TP 0.5-1.5; divergence 3/4.5/6;
  675 points), extension 2 (mode 0; multiplier 1.0-1.25; trigger 4.0-6.0; TP 0.75-2.0; divergence 6/7.5/9; 324
  points). Points that appear in more than one grid give identical results (verify it).
- Custom (ratio) = net profit / maximal equity drawdown in USD; -100 = stop-out (account closed by the broker),
  -10 = no basket. Buy and hold of the same basket has ratio: S1 0.5285, S2 0.5560, S3 0.3597, C4 0.02957.

PRE-REGISTERED RULE (binding)
1. A point qualifies if it has no stop-out in any of the four blocks and its ratio beats buy and hold in at least
   3 of the 4 blocks.
2. Plateau centre = a qualifying point whose direct grid neighbours (one step up or down in one input; mode only
   within the same mode; a neighbour that was not computed = outside the grid) all qualify too.
3. Families are chosen only from plateau centres.
Success target of the operator (context, not a filter you must apply): beat monthly S&P 500 DCA by >= 4 pp a year
with max DD <= 30%. Frozen per-block criterion used earlier: FAIL = any stop-out, DD > 35%, a loss > 10% of the
deposit in a block, or a non-positive sum over the blocks.

TASK
1. Count: stop-outs per block and anywhere, qualifying points, plateau centres.
2. Show which inputs drive stop-outs and robustness, especially in S3 and C4.
3. Propose and justify your own robustness criteria (worst block, DD, neighbours, distance to stop-outs, trades,
   profit in USD - a tiny profit with a tiny DD gives a high ratio but is useless) and apply them.
4. Pick 1-3 families (concrete values of all five inputs). For each: ratio, DD, profit and trades per block; weakest
   neighbour; why this one; main risk. Say plainly if no point is worth trading.
5. Be honest about limitations (choosing the best of ~2,200 points inflates results, 2026 is now in-sample, etc.).
