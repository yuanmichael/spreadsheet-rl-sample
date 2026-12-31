I've rebuilt the revenue as Price × Volume × Utilization, switched the exit to EBITDA × multiple and removed everything tied to commissions and SaaS metrics. All three cases recalculate cleanly and the revenue ties to your inputs (for example, 2023 = $2.05 × 1,152,000 × 97.0% = $2,290,752). The case selector is back on Upside, which is where the template had it.

**What I changed**
- **Assumptions:** the old SaaS section is now seven rows: price, price growth, volume, volume growth, utilization, revenue and revenue growth. 2023–25 are your actuals; 2026–30 pick up the Base/Downside/Upside growth and utilization inputs. Exit multiples are now 10.0x / 8.5x / 11.5x of EBITDA.
- **Revenue sheet:** I renamed the `ACV` tab to `Revenue_Build`. It now builds monthly revenue as annual price × volume × utilization ÷ 12, labelled Actual through Dec-2025. The old customer, retention, sales-quota and commission builds are deleted.
- **P&L:** one "Services Revenue" line now feeds Total Revenue for every month, 2023 included. I deleted the old cash-basis revenue memo, the non-recurring revenue line, the cash-to-accrual line and the Sales Commission line from the monthly and annual P&L.
- **Exit:** enterprise value is the exit year's EBITDA × the case multiple. Exit dates and all debt terms are unchanged. The entry metric is now FY2025 EBITDA, so the price paid works out to about 4.0x.
- **Summary and Model_Output:** the ARR, customer and retention tables are replaced with a price/volume/utilization/revenue table, and the valuation rows now show EBITDA.

**Results by case**

| Case | 2030 revenue | 2030 EBITDA | 2030 EV | 2030 exit IRR / MOIC |
|---|---|---|---|---|
| Downside | $2.98M | $0.81M | $6.9M | 11.1% / 1.52x |
| Base | $3.23M | $0.97M | $9.7M | 19.8% / 2.06x |
| Upside | $3.44M | $1.17M | $13.4M | 30.0% / 2.85x |

**Decisions for you**
- **Debt covenant base.** The loan's leverage test used ARR, which no longer exists. I pointed it at annualized revenue and kept the same thresholds (2.25x stepping to 2.0x); it passes with room to spare. If the actual lender terms define the test differently, that needs to be swapped in.
- **The costs are still the SaaS template's, so EBITDA isn't meaningful yet.** That flows straight into the exit value. Historical costs in the template are close to zero, so 2023–25 EBITDA margins show about 99%. Projected costs then jump in 2026, which is why EBITDA falls from $2.6M in 2025 to about $0.8–1.2M by 2030. The cost side needs its own pass.

**Left as they were**
- The Impairment sheet still values the business at its own 0.69x revenue multiple. I only repointed its ARR input to revenue.
- The Liquidity sheet still says "ARR" in a few labels.
- On the monthly P&L, Jul–Dec 2025 are still labelled "Projection" because those months' costs are still template projections.
- The errors on the NWC, Pre_Cap, Waterfall, Sales_Team, Dev_Team and Closing_BS tabs, and the #NUM! on the 2026 IRR (the 2026 exit falls on the close date), were already in the original.

There's no Excel here, so I edited the file with a Python library. When I deleted rows, I updated every formula that pointed to them. Saving that way dropped the exit-date dropdown on PF_Cap I7, so I added it back. A copy of the original file is at `/app/.tmp/claude-0/-app/0e8b3890-1838-4e92-9370-cd9cc9862dfb/scratchpad/orig_backup.xlsx`, but that folder is temporary, so save it somewhere else if you want to keep it.
