I've built the acquisition and the new loan into `Orion Model External (10.8).xlsx` and saved it. The balance sheet and cash-flow checks are zero in every projected month, and the app numbers match a separate recalculation in all three cases.

**The template issue.** Two things in the template would have given wrong numbers once the app was added. Both are fixed:
- **Software costs and working capital were driven off total revenue.** Every "% of revenue" cost line, plus receivables, other current assets and deferred revenue, scaled with total revenue. Adding the app's revenue would have inflated the software business's costs and given the app receivables and deferred revenue, which the terms rule out. Those lines now run off software revenue only. Software costs are unchanged from your original model.
- **State tax was 8% of operating profit, not pre-tax income.** It ignored interest, so the new loan's interest wouldn't have reduced tax. It now taxes pre-tax income, with the new loan's interest booked as interest expense. Before the acquisition the two are the same, so earlier periods don't change.

**What I added.**
- **Inputs:** a new block at the bottom of Assumptions with the deal terms and the plan by case.
- **App build:** a new monthly "Consumer App" tab with subscribers, revenue, app-store fees, hosting, paid media, the purchase price and goodwill.
- **New loan and covenant:** a section on Debt for the new loan and the amended Section 7.1 ratio, tested at each quarter-end. The existing ARR leverage rows now use the amended definition.
- **Statements and returns:**
  - The app's revenue has its own revenue line.
  - Its hosting and paid media are added to the existing "Hosting & infrastructure" and "Paid media & advertising" lines rather than shown separately.
  - Goodwill and the purchase are on the balance sheet and cash flow, and the new loan has its own balance-sheet line.
  - Exit value is software ARR × multiple plus the app at 3.0x run-rate, and the new loan is subtracted at exit.
- **IC tabs:** I added an add-on and covenant block to Summary (from row 120) and to Model_Output (from row 104), and pointed their revenue, value and debt lines at the new figures.

**IC numbers** ($000s unless noted). The purchase price is $855.6k in every case: $750k from the new loan and $105.6k from cash.

| | Base | Downside | Upside |
|---|---:|---:|---:|
| Paying subscribers, Dec-28 (#) | 6,161 | 5,070 | 7,155 |
| App net revenue 2028 / 2029 | 216.9 / 447.6 | 196.3 / 318.1 | 235.2 / 574.4 |
| App paid media 2029 | 144.0 | 108.0 | 176.4 |
| New loan interest 2029 | 71.0 | 71.3 | 71.3 |
| Company EBITDA 2029 | 631.0 | 178.5 | 838.8 |
| Net income 2029 | 515.2 | 98.7 | 706.1 |
| Leverage ratio Sep-28 / Dec-29 (limit 2.00x) | 1.62x / 1.43x | 1.88x / 1.85x | 1.54x / 1.29x |
| Cash Dec-28 / Dec-30 | 1,295.2 / 2,586.5 | 1,148.7 / 1,440.2 | 1,474.0 / 3,289.8 |
| Software ARR, Dec-30 | 3,075.2 | 2,392.9 | 3,331.6 |
| App run-rate net revenue, Dec-30 | 463.1 | 248.4 | 706.0 |
| Exit TEV 2030 | 18,302.8 | 9,120.3 | 20,441.8 |
| MOIC, 2028 / 2029 / 2030 exit | 1.92x / 2.50x / 2.97x | 0.81x / 0.96x / 1.09x | 2.09x / 2.81x / 3.47x |
| IRR, 2030 exit | 31.2% | 2.1% | 36.4% |

All ten quarterly leverage tests pass in every case. Ratios for each quarter-end test:
- **Base:** 1.62, 1.58, 1.54, 1.50, 1.47, 1.43, 1.39, 1.36, 1.32, 1.29
- **Downside:** 1.88, 1.89, 1.88, 1.87, 1.86, 1.85, 1.82, 1.79, 1.76, 1.73
- **Upside:** 1.54, 1.48, 1.43, 1.38, 1.33, 1.29, 1.25, 1.21, 1.17, 1.13

Downside comes closest to the limit, at 1.89x in Dec-28.

**Things to know:**
- **The file is set to the Upside case**, as you sent it, so the IC tabs currently show Upside. Change the case selector (Assumptions I12) to show Base or Downside.
- **The new loan's SOFR** comes from the model's own rate row for the selected case. Only Base has a year-by-year forward curve; Downside and Upside are flat at 3.5%.
- **The existing loan is untouched:** its cash interest still isn't booked, and its PIK still shows as a cash inflow. As a result, Summary's "Interest Paid" line, which was zero before, now shows only the new loan's interest.
- **The Summary valuation section now ties to the returns tab.** It previously multiplied a different ARR figure (booked ARR) and didn't match the TEV used for returns.
- **Problems already in the file that I left alone:**
  - The annual cash-flow statement's cash differs from the balance-sheet cash from 2025 on.
  - The monthly cash-flow check is off in historical months.
  - There are 663 existing #REF!-type errors in tabs like NWC and Closing_BS; I added no new ones.
- **The automatic save removed a few items each time it ran.** These were the dropdown on PF_Cap I7 and some Capital IQ named ranges. No formulas or values were affected; re-add the dropdown in Excel if you use it.
