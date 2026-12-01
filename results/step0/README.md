# Step 0: diagnostic runs (1 December 2026)

Purpose (docs/spec.md §7): prove on the deal list that the EA opens both legs, adds, exits and logs as specified,
and measure run time and log size, before any parameter map. Settings: EA v1.02, deposit 10,000 USD, leverage 1:30,
real ticks, 0 ms delay, M1 chart on `XAUUSD_2` with `USA_500_Index_2`, base 0.01 gold lot, multiplier 2, addition
trigger 1% of B0 (small on purpose, so additions fire), take profit 1%, divergence cut 3%. Every run checked by the
research-b checker against its order (`orders/`): all **ZGODNE** (consistent with the order, SHA-256 evidence intact).

| Run | Window | Deals | Spread only | + commission | + tester financing (block rate) | + historical daily financing | Max equity DD | Max level | Lowest margin level |
|---|---|---|---|---|---|---|---|---|---|
| D1 | 15 Jan - 31 Mar 2018 | 6 | −20.02 | −20.26 | −37.99 | −37.89 | 1.83% | 1 | 2,500%+ |
| D2 | Q4 2018 | 16 | 85.62 | 81.72 | 46.04 | 45.66 | 6.91% | 5 | 117% |
| D3 | Feb - Apr 2020 (COVID crash) | 98 | 1,113.30 | 1,103.22 | 1,074.94 | 1,076.02 | 29.39% | 4 | 145% |

USD. These are mechanism checks with a deliberately aggressive trigger, not results of the study.

## What the runs show

- **Mechanism works.** Equal-notional legs (e.g. 0.01 gold @ 1,340.95 and 0.48 US500 @ 2,791.83), additions with
  volume × 2 on both legs, exits by take profit, divergence cut and breakeven, a new cycle after the restart delay,
  and "addition skipped: not enough free margin" once the account cannot double any more.
- **How close it gets.** In Q4 2018 the basket reached level 5 (0.32 gold + 17.12 US500, 16× the balance in notional)
  with a margin level of 117% before a breakeven exit; in the COVID crash four additions took the equity drawdown to
  29%. With a 1% trigger the account survived both windows, but only just in 2018.
- **Financing matters.** The first run with the broker's October 2026 swap charged −94 USD; with the historical model
  (docs/costs.md) the same window cost −18 USD, and the run itself took a different path (one addition instead of two),
  because the EA counts financing in the basket P/L.
- **Market hours.** Quotes exist between 00:00 and 01:00 server time while gold trading is closed; orders in that hour
  are refused with "market closed" and retried after the back-off (logged once), so an exit signalled then fills at
  the open. Accepted; it mirrors the broker.
- **Run time and disk.** 62-84 s per job including terminal start (2.5-3 months each), so about 2-3 minutes per year
  of data on one agent. The busiest log (D3) is 137 KB for 3 months, about 7 MB for the full history: no disk risk.

Summaries per run: `glfx-step0-*.summary.md` (Polish, as written by the checker) and `.summary.json`.
