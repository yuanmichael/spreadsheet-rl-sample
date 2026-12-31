I've built the new pricing and the acquisition into the model and saved it in the same file. The checks I ran come out clean in all three cases: the balance sheet balances, the projected cash flow ties to it, and the annualized-revenue bridge ties every month from January 2027. The file is left on the Upside case, which is how it came to me.

## IC outputs ($; customer counts are fractional because the plan signs fractional customers)

| | Base | Downside | Upside |
|---|---|---|---|
| Platform-fee revenue 2027 / 2030 | 948,465 / 1,561,225 | 878,090 / 1,351,743 | 1,023,825 / 1,857,122 |
| Usage revenue 2027 / 2030 | 1,100,504 / 2,099,780 | 959,801 / 1,140,394 | 1,187,053 / 2,669,605 |
| **Annualized revenue Dec-27** | **2,150,125** | **1,841,410** | **2,391,166** |
|  Enterprise / Mid-Market | 220,469 / 545,429 | 183,194 / 475,062 | 245,501 / 585,060 |
|  CP-Enterprise / CP-Mid-Market | 123,390 / 1,260,837 | 98,340 / 1,084,815 | 162,187 / 1,398,417 |
| **Annualized revenue Dec-30** | **3,804,227** | **2,483,814** | **4,794,650** |
|  Enterprise / Mid-Market | 308,495 / 744,723 | 178,126 / 453,946 | 412,445 / 927,579 |
|  CP-Enterprise / CP-Mid-Market | 905,846 / 1,845,162 | 743,535 / 1,108,207 | 1,045,579 / 2,409,047 |
| Customers Dec-28 / Dec-30 | 165.1 / 167.5 | 151.7 / 144.0 | 183.2 / 200.4 |
| Lenders' Adjusted EBITDA 2028 | 77,692 | (249,937) | 390,341 |
| Total sweep through Dec-30 | 363,701 | 0 | 206,795 |
| Incremental loan balance Dec-30 | 2,426,299 | 2,790,000 | 2,583,205 |
| Hosting 2030 / gross margin 2030 | 253,383 / 93.1% | 131,950 / 94.7% | 324,661 / 92.8% |
| Sales commissions 2028 | 4,944 | 2,472 | 9,888 |
| EBITDA 2030 | 827,937 | (91,009) | 1,586,205 |
| Leverage Dec-27 (term loan / annualized revenue) | 1.70x | 1.99x | 1.53x |
| Cash Dec-30 | 1,335,530 | 127,637 | 3,004,384 |
| MOIC 2028 exit / 2030 exit | 1.69x / 2.57x | 1.15x / 1.08x | 2.12x / 3.72x |
| IRR 2030 exit | 26.5% | 1.9% | 38.9% |

The purchase price is $2,790,000 in every case: 75 customers × ($600 fee + $175 of usage at 35,000 transactions) × 12 × 4.0. I priced it on the acquired customers' own 35,000 average, not on the blended segment average after closing.

## What I changed
- **Inputs:** new pricing, usage, customer-loss, acquisition and loan inputs sit on Assumptions rows 124–173, with Base / Downside / Upside columns.
- **Exit multiple:** now 5.0x in all three cases. This removes the Downside case's previous 3.5x haircut, so tell me if you meant to keep it.
- **Revenue build:** a new monthly calculation by segment is on the ACV tab (rows 286–389). From January 2027 it drives revenue, customers, hosting, commissions and annualized revenue, which replaces ARR in the IC tabs, the leverage covenant and the exit value.
- **Bridges:** the bridges on Summary and Model_Output gained two lines, Repricing and Acquired, and now end at annualized revenue every year from 2026. Each year now starts from the prior December's reported ARR, which stops gaps in the 2023–25 actuals carrying into later years.
- **P&L:**
  - Acquired-business costs are a new G&A line.
  - Integration costs are their own line inside EBITDA, and are added back in a new Lenders' Adjusted EBITDA build on P&L Annual (rows 116–118).
  - I renamed "Adjusted EBITDA" to "EBITDA", since it now includes the integration costs.
  - Incremental-loan interest is booked as interest expense, and tax is now charged on pre-tax profit after interest, so the interest is deductible.
- **Goodwill, loan and cash:** the price adds to goodwill and runs through investing cash flow. The incremental loan replaces the empty SBA/PPP line on the balance sheet. The loan schedule and quarterly sweep test are on the Debt tab (rows 80–101). The returns now deduct the incremental loan at exit.

## Things to raise before IC
1. **Covenant breach in Jan–Feb 2027 in every case.** Under your definition, annualized revenue looks back three months, and November and December 2026 had no usage revenue. That drops it to about 1.3m in January (Upside), and the existing term loan tests at 2.7x against a 2.0x limit. It recovers by March. The Downside also breaches in April–June 2028. Consider asking the lender to annualize the months available during the transition.
2. **Downside cash gets thin:** it falls to about $128k by Dec-30, against a $300k minimum-liquidity test. The sweep never triggers in the Downside.
3. **Things in the original model I didn't change:**
   - The existing term loan's cash interest (Debt row 36) never reaches the P&L or cash.
   - The Summary "Other Logos" row double-counts Channel Partner - Mid-Market, so its Ending Logos total is overstated. The bridge total (row 34) is correct.
   - The 2026 churn and expansion assumptions for the two Channel Partner segments point at the wrong segments' inputs.
   - The cash-flow statement doesn't tie to the balance sheet in the 2023–25 actuals, and the 2027 cash on Cash Flow Annual is off by about $117k.
4. **SOFR:** the incremental loan uses each case's SOFR curve, the same one the existing loan uses. Downside and Upside are a flat 3.5% there. Tell me if you meant the Base forward curve for every case.
