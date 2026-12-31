We're evaluating a Services business and want to use our existing model (`Kestrel LBO Model.xlsx`) as the template. Please adapt it to this business, carried through the whole model. Its financial history is in `Services Business Financials.xlsx`: the P&L for FY24-FY26 and the balance sheet at 12/31/2023.

The business has two revenue streams: **project work**, billed by the hour, and **managed-services retainers**, a fixed monthly fee per retainer customer.

## Project work

- Revenue = Average project clients x Billable hours per client x Utilization x Price per hour
- Average clients = (beginning clients + ending clients) / 2
- Ending clients = beginning clients + new clients - churned clients; churned clients = beginning clients x churn rate (not rounded)
- Delivery cost = Average project clients x Billable hours per client x Cost per hour (project staff are paid for all their hours, whether or not they are utilized)

Project drivers are annual, and revenue and costs are earned evenly through each year.

| Driver                                            | 2024 | 2025 | 2026 |
| ------------------------------------------------- | ---- | ---- | ---- |
| Ending project clients (119 at the start of 2024) | 129  | 143  | 153  |
| Billable hours per client                         | 250  | 265  | 280  |
| Utilization                                       | 82%  | 80%  | 83%  |
| Price per hour                                    | $165 | $170 | $176 |
| Cost per hour                                     | $74  | $77  | $79  |

Projections (2027-2031), by case. Ramps start at the first value in 2027 and step evenly each year to the second in 2031.

| Driver                                     | Downside | Sponsor   | Management |
| ------------------------------------------ | -------- | --------- | ---------- |
| New project clients per year               | 22       | 26        | 29         |
| Churn (% of beginning clients)             | 9%       | 8%        | 7%         |
| Billable hours per client growth, per year | 0%       | 1.0%      | 2.0%       |
| Utilization                                | 82% flat | 83% → 85% | 85% → 87%  |
| Price per hour growth, per year            | 2.0%     | 2.5%      | 3.5%       |
| Cost per hour growth, per year             | 3.0%     | 3.0%      | 2.5%       |

## Managed-services retainers

- Ending retainer customers = beginning + new - churned
- Revenue for a month = average retainer customers in the month x the monthly fee, where average = (beginning + ending) / 2
- Delivery cost for a month = average retainer customers in the month x the monthly delivery cost per customer

Historical actuals: new and churned customers are annual totals, spread evenly through each year; the fee and delivery cost are per customer per month.

| Driver                                                 | 2024  | 2025  | 2026  |
| ------------------------------------------------------ | ----- | ----- | ----- |
| New retainer customers                                 | 225   | 246   | 240   |
| Churned retainer customers                             | 140   | 144   | 155   |
| Ending retainer customers (1,020 at the start of 2024) | 1,105 | 1,207 | 1,292 |
| Monthly fee                                            | $330  | $350  | $370  |
| Monthly delivery cost per customer                     | $170  | $180  | $190  |

Projections (2027-2031), by case. New customers are signed evenly through each year. The fee and the delivery cost change once a year, in January.

| Driver                                              | Downside | Sponsor | Management |
| --------------------------------------------------- | -------- | ------- | ---------- |
| New retainer customers per year                     | 220      | 255     | 280        |
| Churn, monthly (% of beginning-of-month customers)  | 1.2%     | 1.0%    | 0.9%       |
| Monthly fee growth, per year                        | 3.0%     | 3.5%    | 4.0%       |
| Monthly delivery cost per customer growth, per year | 3.0%     | 3.0%    | 2.5%       |

## Billing and collections

- Project work is billed monthly in arrears. In 2027-2031 project receivables run at 45 / 38 / 35 days of project revenue (Downside / Sponsor / Management).
- Until the end of 2026, retainers were billed monthly in arrears along with project work. From January 2027, each quarter's retainer fees are invoiced at the start of the quarter and paid on invoice.

## The rest of the business

**Operating expenses.** From close the business pays no sales commissions. The product and engineering team is being wound down at close: none of those roles exist after December 2026 and no software is capitalized after that; the software already on the balance sheet keeps amortizing. Outside contractors stay; they and the other costs we budget as a % of revenue keep their plan rates.

**IC outputs.** The IC tabs should show recurring (retainer) and project revenue, retainer customers, project clients and utilization, and gross margin %.

Tidy up anything that no longer applies.

**What changes in the deal for this business.**

- Customer relationships are valued at 0.55x FY26 revenue and amortized straight-line over 8 years.
- The lender tests senior debt against LTM Adjusted EBITDA from the first quarter after close: at most 4.75x in FY27 and 4.50x in FY28, then as already agreed.
- The sellers' earnout pays in December 2028 if FY28 revenue is at least 20% above FY26 revenue.
- The customer success team stays at its current size.

Otherwise keep the purchase multiple, the exit multiples and the financing terms.

Save your work in the same file.

Edit the provided workbook template in place, the way you would in Excel; don't rebuild the file with a script.

There is no Excel on this machine. After each command that changes the workbook, it is recalculated and saved automatically (about 30 seconds), so values you read afterwards are current.
