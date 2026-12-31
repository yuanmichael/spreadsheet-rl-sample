I've rebuilt the model for the recipe app and saved it over `Kestrel LBO Model.xlsx`. The FY24–FY26 income statement matches your table on every line to within $1 of rounding, the balance sheet balances every month, and all model checks show OK in the Sponsor case.

**Deal outputs (Sponsor case)**

| | |
|---|---|
| FY26 Adjusted EBITDA | $1.546M ($1,105,180 + $147,000 founder pay above market + $293,660 sale costs) |
| Enterprise value at 12.0x | $18.55M (3.5x subscription ARR of $5.25M at close) |
| Term loan | $5.41M |
| Sponsor equity | $10.50M |
| Management rollover / seller note | $2.9M / $0.8M |
| FY31 exit | 2.76x / 22.5% IRR |

The other two cases also run cleanly:
- **Downside (9.0x exit):** 0.59x by FY31. The fixed-charge covenant is breached in 17 quarters and the revolver is fully drawn.
- **Management (12.5x exit):** 4.87x / 37%, with one quarter breaching the fixed-charge covenant.

**What the IC tabs now show**
- **Revenue build:** free users and paid members by market, built exactly as your brief describes. Subscription ARR is net subscription revenue × 12, and advertising is excluded.
- **Ad network:** its 25% share is a cost of revenue, and the business gets the rest two months after the ads run (a separate receivable on the balance sheet).
- **Fees and marketing:** app-store fees (15%) and card processing (2.9%) are split by billing channel. Marketing is sign-ups × cost per sign-up.
- **Dashboard:** by market it shows free users, paid members, sign-ups, sessions, ads shown, subscription and advertising revenue, the network's share, ARPU and paid-member retention. It also has the yearly ARR bridge, profitability, leverage, returns and headcount.
- **ARR-based deal terms:** customer relationships (1.12x ARR), the earnout hurdle, the debt / ARR covenant and the impairment test all use the new ARR. The customer-relationship life now comes from paid-member churn, which gives about 3.2 years.

**Things worth a look before IC**
1. **Hosting step-up.** Following your brief, I applied the planned hosting share (7.5% in Sponsor) to total revenue. That's well above FY26's actual 5.8%, so it adds about $250k of cost in FY27 and is why FY27 Adjusted EBITDA ($1.537M) comes in slightly below FY26.
2. **Support hiring.** Today it's about 12,800 paid members per agent against the plan's 9,000. The model therefore hires 3 agents in FY27, counting the existing team lead as an agent.
3. **Cash at close.** The brief gives no historical cash, so pre-close cash is derived from the flows and falls to $176k by close. The revolver draws $148k in January 2027 and peaks at $643k of the $700k facility in December 2028, when the $700k earnout pays out (the ARR hurdle is met).
4. **Assumptions I had to make:**
   - The $183.9k owed by the ad network at 12/31/23 is collected 50/50 in January and February 2024, since no monthly split was given.
   - Receivable days stay at 30 in every case, because the plan doesn't change them.
   - The ARR bridge starts in FY25, because the data has no December 2023 ARR.
   - There's no deferred revenue, as none is on the opening balance sheet.
   - No legal company name was given, so the tabs are headed "Project Kestrel – Freemium Recipe App".
5. **Kept from the template:** an $85k March 2027 audit fee that was hard-coded with a deal-team note. I've labelled it on the professional-fees line; delete it if it doesn't apply to this target.

**Tidied up**
- **Software-vendor leftovers removed:** customer segments, payments, implementation fees, hardware and commissions. I also took out 21 sales, onboarding, customer-success and field-operations people from the employee list, and the new-customer seasonality table.
- **Template items that didn't belong:**
  - a $300k escrow receivable that wasn't in your balance sheet;
  - an equipment loan that was never linked to the statements;
  - a $150k/year management fee that isn't in this company's income statement.
- **Fixed in the template:** the fixed-charge covenant had labels but no formulas, so it now actually tests each quarter. I also replaced one hard-coded quarter label and unhid about 160 rows that were hiding parts of the builds.
