The new retention plan is in the model and the file is saved in place. I checked the cohort calculations against a separate recalculation in all three cases and they match. On both Summary and Model_Output, the ARR bridge now ends at Total ARR, and every customer is counted once.

## IC figures

| | Base | Downside | Upside |
|---|---|---|---|
| **ARR Dec-27 ($000)**: Enterprise / Mid-Market / CP-Ent / CP-MM | 218.3 / 542.6 / 124.1 / 1,196.2 | 189.7 / 488.8 / 100.2 / 1,060.3 | 242.4 / 579.7 / 160.1 / 1,318.7 |
| **Total ARR Dec-27** | **2,081.2** | **1,839.0** | **2,300.8** |
| **ARR Dec-30 ($000)**: Enterprise / Mid-Market / CP-Ent / CP-MM | 309.0 / 735.9 / 195.7 / 1,664.0 | 238.7 / 599.5 / 135.6 / 1,319.9 | 410.6 / 918.2 / 308.9 / 2,173.7 |
| **Total ARR Dec-30** | **2,904.5** | **2,293.7** | **3,811.4** |
| Customers Dec-27: Ent / MM / CP-Ent / CP-MM = total | 13.45 / 24.30 / 11.62 / 32.36 = **81.73** | 11.84 / 22.50 / 9.53 / 29.47 = **73.34** | 15.15 / 26.28 / 15.48 / 36.31 = **93.22** |
| Customers Dec-30: Ent / MM / CP-Ent / CP-MM = total | 12.87 / 21.57 / 13.48 / 30.11 = **78.02** | 10.11 / 18.35 / 9.29 / 24.70 = **62.45** | 17.48 / 27.09 / 22.19 / 40.16 = **106.92** |
| Customers leaving in 2028 | 7.39 | 7.08 | 7.16 |
| ARR at Dec-30 from customers signed in 2030 | $103,260 | $50,530 | $211,052 |
| EBITDA 2030 | $496,069 | $51,592 | $1,227,502 |
| Leverage Dec-28 (Debt / ARR) | 1.61x | 1.89x | 1.37x |
| Cash Dec-30 | $1,912,795 | $1,108,919 | $3,383,692 |
| Sponsor MOIC, 2028 exit | 1.75x | 0.72x | 2.19x |
| Sponsor MOIC, 2030 exit | 2.56x | 0.97x | 3.71x |
| Sponsor IRR, 2030 exit | 26.4% | −0.9% | 38.8% |

- **Fractional customers:** customer counts are fractional because the plan signs customers in fractions (for example 0.5 a quarter).
- **Leverage:** this is debt of $3.74m over ARR at Dec-28, the term loan's covenant measure. The Liquidity tab's net debt / EBITDA for 2028 is 48.4x in Base, 6.8x in Upside, and not meaningful in Downside because 2028 EBITDA there is negative.

## What changed in the workbook

- **Inputs (Assumptions tab, from row 125):** the leaving and revenue-change rates for each case, switched by the existing case selector. Also the 70/18/12 split of the 31-Dec-26 base, with start dates of 1 July. I added a note at row 30 that the old segment rates no longer apply from 2027.
- **New Cohorts tab:** tracks customers and revenue separately for each start group (2024-or-earlier, 2025, 2026, then each month's signings from Jan-27 to Dec-30) in each segment. Each group moves from first year to second year to mature as it ages. It includes zero checks that tie customers and ARR back to the ACV tab.
- **ACV tab, Jan-27 onward:** churned revenue, customers leaving and expansion now come from the Cohorts tab, and contraction is zero. New customers and their pricing, the equity terms and the term loan are untouched.
- **Fixes on the IC tabs:**
  - Each year's opening ARR now equals the prior year-end Total ARR, so the bridge ties.
  - Summary's "Other Logos" row was a second copy of Channel Partner – Mid-Market and has been removed.
  - Model_Output's customer section was missing Mid-Market and Channel Partner – Enterprise; it now shows all four segments plus a total.
  - Two ARR-per-account ratios on Summary were dividing by the wrong segment's customer count and are corrected.

## To note

- **2023–2025 bridges still don't tie:** the gaps are −3, +50 and −161 ($000). They come from the actual-period figures, where some months' opening revenue doesn't equal the previous month's close. I left those actuals as they were; 2026–2030 tie exactly.
- **Case selector:** the case selector is back on Upside (3), as you had it.
- **Error cells:** the 663 error cells in the file (#REF in NWC, Pre_Cap and Closing_BS; #N/A in Sales_Team and Dev_Team) were already there before my changes. None are new and none feed the figures above.
