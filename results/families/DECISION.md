# Families and "no drama" criterion: frozen before any checking block (3 December 2026)

Decided by Piotr on 3 December 2026 after three independent analyses of the selection maps (Piotr's, Claude's in
`README.md` here, and a GPT analysis given the same data without Claude's proposal). Claude and GPT chose the same
first family independently. Written into the repository before C1-C4 are ordered; nothing below may be changed after
a checking-block result is seen.

## Families (spec §7, step 2)

| Family | `InpMultiplier` | `InpAddTriggerMode` | `InpAddTriggerPct` | `InpBasketTPPct` | `InpDivergencePct` | Why |
|---|---|---|---|---|---|---|
| **A** | 1.5 | 0 | 2.25 | 1.25 | 3.0 | first choice of Claude and GPT: weakest-block ratio 2.00, strongest neighbourhood, 4 steps from any stop-out |
| **B** | 1.75 | 0 | 2.5 | 0.75 | 6.0 | different exit (wide cut), ratio 1.30 / 1.77 / 2.34, worst DD 15.0% |
| **C** | 1.5 | 0 | 3.5 | 0.5 | 3.0 | rare additions, lowest drawdown (9.7%), 5 steps from any stop-out; its neighbourhood is less stable |

All other inputs as in §5 and the maps (fixed 0.01 gold lot, no level cap, deposit 10,000 USD, 1:30, real ticks).

## Checking blocks (spec §7, step 3)

C1 2015-01-01..2015-12-31, C2 2019-01-01..2019-12-31, C3 2023-01-01..2025-12-31, C4 2026-01-01..2026-10-09: each
family and buy and hold, one backtest per block, financing at the block's rates (docs/costs.md), each block starting
flat with a fresh deposit. No optimisation, and no parameter is changed on the basis of these results.

## Criterion (proposed by GPT, adopted by Piotr)

Net result = after commission and historical financing. Ratio = net profit / maximum equity drawdown, compared with
buy and hold of the same block.

- **FAIL** (takes precedence): any stop-out; a maximum equity drawdown above 35% in any block; a net loss above 10% of
  the deposit in any block; or a non-positive sum of the four blocks' net results.
- **PASS**: no stop-out; drawdown ≤ 25% in every block; net result > 0 in at least 3 of 4 blocks; ratio ≥ 1 in at
  least 2 blocks; ratio above buy and hold in at least 3 blocks.
- **WARNING**: no FAIL, but not every PASS condition met (e.g. a drawdown of 25-35%, weak profitability). Not for live
  trading.

Also recorded per run, from the EA's summary line: maximum level reached, lowest margin level, maximum exposure and
the longest cycle (days a basket stayed open).
