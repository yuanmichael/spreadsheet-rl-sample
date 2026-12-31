I've updated `Kestrel LBO Model.xlsx` in place for the new target. All model checks show OK in all three cases, there are no error cells, and the case selector is set back to Sponsor.

| Case | FY31 revenue | FY31 ARR | FY31 Adj. EBITDA | Sponsor MOIC | IRR |
|---|---|---|---|---|---|
| Sponsor | $15.0m | $14.1m | $3.77m | 2.42x | 19.3% |
| Downside | $11.5m | $10.8m | $2.27m | 1.16x | 3.1% |
| Management | $17.3m | $16.0m | $5.03m | 3.58x | 29.0% |

At close (Sponsor case), FY26 Adjusted EBITDA is $1.83m. That gives an enterprise value of $22.9m at 12.5x, a $6.42m term loan and $15.2m of sponsor equity.

**Before you rely on the price: the cost history is still Kestrel's.** The data file has no cost or P&L history, so FY24–26 costs and the QoE add-backs (founder pay, legal settlement, sale costs) are Kestrel's numbers set against the target's revenue. FY26 Adjusted EBITDA sets the price and the term loan, so it needs the target's own financials and QoE.

**What changed**
- **Segments:** the model now has Residential and Commercial. All monthly history, the payments and implementation data, and the 12/31/2023 balance sheet come from the target's file. The three unused segments are deleted from every sheet, and all references were adjusted.
- **New customers:** signings happen only in Mar, Jun, Sep and Dec. Projections use the average per quarter over the 12 months to close (Residential 32.75, Commercial 2.25). Seats per new customer are 6.50 and 27.11. These are formulas, the same in all three cases.
- **Retention:** your FY27 and FY31 rates are inputs, and the years in between step evenly.
- **Payments and implementation fees:** our plan's yearly changes are applied to the target's FY26 figures.
  - Attach rate and take rate change by the plan's points each year.
  - Payment volume and implementation fees grow by the plan's percentage.
  - To get the FY27 change, I put Kestrel's FY26 actuals beside the plan levels.
  - I used the old SMB fee plan for Residential and the Mid-Market plan for Commercial. Both are about 3% a year.
- **Price increases, costs, people, working capital, deal and debt terms:** unchanged.

**Removed**
- Kestrel's hardware revenue, hardware costs and the matching QoE adjustment.
- The indemnity escrow line, which isn't on the target's balance sheet.
- The "Management fee (Athena)" row, which wasn't included in any total.
- The hardcoded extra Mid-Market signings in Mar-27.
- The monthly signing-seasonality table. Its check now confirms new customers fall only in quarter-end months.

**Fixed:** two Dashboard errors. FY24 beginning ARR was a typed-in Kestrel number, and logo retention was pointing at net seat retention.

**Decisions for you**
- **Company name:** the cover and sheet headers still say Kestrel Field Software. I didn't have the target's name.
- **Audit fee:** I kept the $85k first-year audit fee hardcoded in Mar-27, treating it as part of our post-close cost plan.
- **Depreciation:** PP&E depreciation keeps charging capex after its 48-month life. That was in the template already and I didn't change it.

I edited the workbook directly with a Python spreadsheet library (openpyxl) and used my own helper to shift formula references when deleting rows. The original is saved at `/app/.tmp/claude-0/-app/246fcb77-fd5c-4ae8-9627-fb3a4b21fe67/scratchpad/original.xlsx`, but that folder may be cleared, so copy it somewhere permanent if you want to keep it.
