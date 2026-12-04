# Study 3 implementation report

## Changes

- Added `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` for monthly and lump-sum purchases. It uses the tester balance for the initial purchase and records each successful monthly deposit before sending either order. The first monthly deposit is due in the calendar month after the test starts. The default asset is the 50/50 basket.
- The EA sizes orders from the entry value of surviving lots, checks trading sessions, quote freshness, rollover and free margin, and retries refused purchases. It writes the daily and final CSV records, counts filled buy deals and stop-out exits, and returns dated annual IRR from `OnTester`.
- Updated `research-b/tools/check_and_summarize.py` to validate the optional deposit schedule and reconcile actual deposits against the deal ledger. Confirmed deposits after the initial balance appear as `deposits_total` in JSON and as a separate amount in the Markdown run details. Trading costs, annual results and historical financing use only trading deals.
- Added checker regression tests for schedule validation, valid monthly deposits, undeclared deposits, incorrect amounts, early or duplicate deposits, and other balance operations.

## Verification

- Tickmill Europe MT5 MetaEditor compiled the final EA with the terminal include directory. The compiler reported **0 errors and 0 warnings** and produced a 43,242-byte EX5. The generated EX5 and compile log were removed after verification.
- In `research-b`, `python -B -m unittest discover -s tests` discovered 82 tests. **34 passed, 48 skipped, 0 failures**. The suite skips its Factory integration tests when its database or reference run artifacts are unavailable. Both new deposit tests passed.
- A synthetic checker run exercised JSON and Markdown generation with and without a declared deposit. A 400 USD contribution appeared in both outputs, while trading profit after commission stayed at 94 USD in both cases.

All requested implementation points are covered. Verification of the EA was limited to compilation. The P13 comparison against the study 1 benchmark of 20,552.68 USD remains unverified.
