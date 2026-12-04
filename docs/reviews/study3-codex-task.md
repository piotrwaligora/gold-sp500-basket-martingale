# Codex task: study #3 EA + checker support for deposits (one run)

Repository (your workdir): this worktree of greenLabFx-gold-sp500-basket-martingale, branch feat/study3.
Second writable folder: C:\Users\pwali\src\research-b (the checker). Do not touch anything else. Do not commit.
No web, no skills, no subagents. Read only the files named here.

Read first: `docs/study3-spec.md` (binding), then `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` for the
house style and the order-sending safeguards (retries, quote age, rollover block, logging, OnTester).

## Part 1: `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (new)

Implement spec §2 and §6 exactly:
- Inputs: InpPlan (0 DCA, 1 lump), InpAsset (0 gold, 1 index, 2 both 50/50), InpLeverageStep (0..5 -> 1,2,3,5,10,20),
  InpMonthlyDeposit = 400.0, InpPurchaseDay = 15, InpGoldSymbol = "XAUUSD_2", InpIndexSymbol = "USA_500_Index_2",
  InpRunTag = "glfx", InpMaxQuoteAgeSec, InpRolloverBlockMin, InpMagic, InpDeviationPoints, InpMaxRetries,
  InpRetryDelayMs, InpRetryCooldownSec (same defaults as the martingale EA).
- Cash allocated per asset: initial deposit (ACCOUNT_BALANCE at the first purchase moment, i.e. the tester deposit)
  plus every monthly deposit, split by InpAsset. DCA: on the first tick of a month at or after day InpPurchaseDay
  (server time) whose quote is fresh and outside the rollover block, call TesterDeposit(InpMonthlyDeposit) once for
  that month (only in the tester; guard with MQLInfoInteger(MQL_TESTER)), then buy. The month of the start gets no
  deposit (the initial cash is that month's money); the first deposit is in the first month whose purchase day comes
  after the start. Never deposit twice for one month, also if a purchase fails and is retried.
- Purchase: target notional = leverage x allocated cash of the asset; bought notional = sum of filled volume x fill
  price x notional-per-lot factor (notional per lot = price / SYMBOL_TRADE_TICK_SIZE * SYMBOL_TRADE_TICK_VALUE, as in
  the martingale EA). Volume = floor((target - bought) / notional per lot at the ask, to SYMBOL_VOLUME_STEP); if
  below SYMBOL_VOLUME_MIN buy nothing (cash waits); cap at SYMBOL_VOLUME_MAX (split into several orders if needed).
  Check margin with OrderCalcMargin; if free margin is short, buy the largest volume that fits (rounded down) and log
  it. A refused order: retry per the safeguards; if still refused, retry at a later tick after the cooldown, same
  month, without a second deposit.
- Lump: buy once at the first valid moment, nothing after.
- Never close positions. Detect stop-outs (deal entry OUT with DEAL_REASON_SO via OnTradeTransaction or history scan)
  and count them; after a stop-out continue the plan (bought notional of the closed positions is removed from
  "bought", so the next purchase rebuilds the target).
- Daily record (spec §6): CSV in FILE_COMMON, folder glfx_dca, file `<InpRunTag>_<plan>_<asset>_<leverage>.csv`
  (plan and asset as digits, leverage as the multiplier, e.g. glfx_0_2_5.csv), header line, then one line per trading
  day at its first tick plus a final line in OnDeinit/OnTester: date (yyyy.mm.dd), equity, balance,
  cumulative_deposits (initial + monthly), margin_level (0 if no position), gold_notional, index_notional (current
  value), stop_outs. Open with FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_COMMON (overwrite at OnInit), flush on each line.
- Journal: a start line and a final `GLFX SUMMARY plan=.. asset=.. leverage=.. deposits=.. purchases=..
  skipped_min_volume=.. refused=.. stop_outs=.. min_margin_level=.. equity=.. irr_pct=..` line.
- OnTester returns the IRR in percent per year: dated cash flows = initial deposit at the start time and each monthly
  deposit at its time (negative), final equity at the end (positive); solve with bisection on [-99%, +1000%], time in
  years = seconds / (365.25*86400). For lump this is the CAGR. Return -100 if equity <= 0.
- Compile it: `"C:\Program Files\Tickmill Europe MT5 Terminal\metaeditor64.exe" /compile:"<abs path of the .mq5>"
  /log:"<abs path>\compile.log"` (run from this worktree; if it needs the terminal's include folder add
  `/inc:"C:\Users\pwali\AppData\Roaming\MetaQuotes\Terminal\857385E4B0F2356AD99AA95CDF40FAE9\MQL5"`). 0 errors and
  0 warnings required. Delete the produced .ex5 and compile.log afterwards (they must not be committed).

## Part 2: checker support for deposits (research-b `tools/check_and_summarize.py`)

Today `deals_problem` rejects any balance operation after the first deposit ("operacje salda w trakcie testu").
Allow them only when the order declares them: new optional order key `"deposits": {"amount": 400, "day": 15}` (validate
in `load_order`: amount > 0 number, day 1-28 integer). With it:
- balance deals after the first one must each equal `amount` exactly and lie on or after day `day` of their month,
  at most one per calendar month; anything else stays UNPROVEN as today;
- trading deals = deals that are not balance deals; the existing count, column-sum and running-balance checks run
  over the whole list as now (deposits included in the running balance);
- the final-balance check becomes final balance - order deposit - sum of deposits == MT5 net;
- the cost variants, the year-by-year table and historical financing use trading deals only (no change in meaning).
Without the key behaviour is unchanged. Add the deposit total to the run's summary output (json + md) when present.
Keep the file's style (Polish messages, Decimal, no tolerance). Run the existing tests if there are any for the
checker (look in research-b/tests or tools/test_*); add a small test for the new path if a test file exists.

## Report

Write `CODEX-REPORT.md` in this worktree: what you changed, the compile result (errors/warnings), test results, and
any spec point you could not implement exactly (do not change the spec).
