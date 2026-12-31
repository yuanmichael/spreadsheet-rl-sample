I've adapted the model to the services business and saved it in `Kestrel LBO Model.xlsx`. The FY24–26 actuals in the model match `Services Business Financials.xlsx` line for line: revenue, both delivery-cost lines, every opex line, and EBITDA of $738k / $669k / $1,155k. All model checks show OK in all three cases.

**Results**

| | Downside | Sponsor | Management |
|---|---|---|---|
| FY31 revenue | $15.5m | $18.9m | $22.4m |
| FY31 Adjusted EBITDA | $1.93m | $2.92m | $4.70m |
| FY31 exit: MOIC / IRR | 1.21x / 3.9% | 2.25x / 17.6% | 4.05x / 32.3% |
| Earnout paid (Dec-28) | No | Yes | Yes |

- **Purchase price:** FY26 Adjusted EBITDA is $1.60m: reported EBITDA plus the founder pay adjustment and the sale process costs. At 12.5x the enterprise value is $19.9m, or 1.72x FY26 revenue.
- **Financing:** the term loan is $5.59m and sponsor equity is $11.4m.
- **Covenants:** none breached in any case. Sponsor senior leverage is about 3.1x at Q1-27 against the 4.75x limit.

**What changed**
- **Revenue:** the software subscription, payments and implementation build is replaced by a monthly retainer build and an annual project build, using your formulas. The three cases are set up on the Assumptions tab with your inputs; utilization steps evenly from 2027 to 2031.
- **Cost of revenue:** now just the two delivery staff lines. Hosting, payment processing, third-party software and hardware are gone, along with the support, onboarding and field-ops staff.
- **Billing:** receivables are 30 days of total revenue through FY26 and project revenue only from FY27. From January 2027 retainer fees invoiced at the start of a quarter sit as deferred revenue until earned.
- **Operating expenses:**
  - Commissions stop at close.
  - Engineering and product staff end in December 2026 and nothing is capitalized afterwards. The existing software runs off to zero by Dec-29.
  - Customer success has no new hires.
  - Contractors and the other percent-of-revenue costs use their plan rates.
- **Deal terms:**
  - Customer relationships are 0.55x FY26 revenue ($6.38m), amortized over 8 years.
  - The covenant is 4.75x for FY27 and 4.50x for FY28, then as already agreed, tested from Q1-27. The covenant on debt to subscription revenue is removed.
  - The earnout tests FY28 revenue against FY26 revenue plus 20%.
- **IC tabs:** the Dashboard now shows retainer and project revenue, recurring share, retainer customers and churn, project clients, utilization, and gross margin % in total and for each stream.
- **Tidied up:** removed the hardware adjustment, the "Management fee (Athena)" row, the equipment loan that wasn't on the balance sheet, the indemnity escrow, new-customer seasonality and the software KPIs. The opening balance sheet is now the 12/31/2023 one you provided.

**Choices you should check**
1. **Marketing programs jumps.** The plan cost per new customer ($2,290 in Sponsor) was set for software customers. Applied to retainer plus project wins, it takes marketing programs from $373k in FY26 to $643k in FY27, against an actual of about $1,490 per new customer. You didn't specify this one, so tell me if you want it rebased.
2. **Plan rates step costs up.** Contractors go from 1.4% to 2.5% of revenue and travel from 0.8% to 1.4%. I did this as you asked, but it costs about $250k of EBITDA in FY27.
3. **Some plan items are carried over from the old business.** These are the founder-pay adjustment, the post-close sales, marketing and G&A hires, and the $85k first-year audit fee in Mar-27. Sales team cost roughly doubles in FY29–30 because of those hires.
4. **Accrued payroll includes delivery staff,** which matches the $520.9k opening balance better.
5. **Historical capex is modeled.** Your files have no capex history, so I used the template's FY24–26 rates.
6. **Impairment test is on revenue.** Goodwill is now tested at year end against revenue times the 1.72x paid at close, instead of subscription revenue.

I also fixed a template bug: depreciation and software amortization never stopped once an asset was fully written off, which would have pushed the software balance negative.

The comment on the Mar-27 audit fee cell is lost every time the workbook recalculates, so I moved that note to the Assumptions tab.
