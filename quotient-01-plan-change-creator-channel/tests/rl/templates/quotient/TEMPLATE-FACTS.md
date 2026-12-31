# Project Quotient template — structure facts

Saved with **Scenarios!D5 = 1 (Base)** and the circularity breaker **Scenarios!D7 = 1 (on)**.

## 1. Overview

**Project Quotient** is a consumer meditation and fitness app: free ad-supported tier, three subscription plans, in-app purchases. It raises a **$40M Series C at a $220M pre-money on 6/30/2026**, alongside a $15M venture debt facility. This is a **growth-equity minority round, not a buyout**: there is no acquisition debt and no purchase accounting. Returns come from a preferred-stock waterfall at an IPO/strategic exit on an EV / **NTM** (next fiscal year) net revenue multiple (§10b C2).

The model is **monthly**: Jan-24 … Dec-30, actuals through Jun-26, calendar fiscal year. Units are **$000s and users in 000s**; prices, CPMs and unit costs are in $. No error cells. **Two circular loops** (§9), iterative calculation on (100 iterations, max change 0.001).

## 2. Grid

**Monthly tabs** (Funnel, Users, Revenue, Unit Economics, Opex, P&L, Balance Sheet, Cash Flow, Venture Debt): labels in **B**, data **E = Jan-24 … CJ = Dec-30**; actuals E:AH, forecast **AI = Jul-26** onward. Row 4 month-end date (`P&L!E4` typed, then `EOMONTH`; other tabs link to it), 5 fiscal year, 6 month of year (seasonality index), 7 A/F (date ≤ `Cap Table!D6`). Data from row 9. Opening balances (Dec-23) sit in column **D** on Users and Balance Sheet.

**Annual tabs**: Assumptions and Dashboard use E = FY24 … K = FY30. Exit Returns uses E:G for FY28-FY30 exits.

## 3. Tabs

| Tab                      | Purpose                                                                                                                                                         |
| ------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Dashboard                | Annual members (with a paid subscriber bridge), revenue by segment, profitability, cash, unit economics; checks (row 56+, status in E2); two charts             |
| Scenarios                | **Scenario manager**: selector D5 (1 Base, 2 Bear, 3 Bull), circularity breaker D7, one multiplier per lever (rows 11-19, Base / Bear / Bull in D:F, live in G) |
| Assumptions              | One base-case annual path per driver (rows 10-113), plus monthly seasonality (rows 118-119, Jan..Dec in E:P)                                                    |
| Funnel                   | User acquisition by channel: Paid Social, Cold Outbound, TV & Streaming, Partnerships, Organic & Referral                                                       |
| Users                    | Free and three paid plans: beginning, new, upgrades, churn, ending; MAU / DAU / WAU, IAP payers, retention                                                      |
| Revenue                  | Ads, subscription MRR bridges by plan, IAP, gross to net (refunds), subscription revenue retention                                                              |
| Unit Economics           | Blended LTV, CAC, LTV/CAC, payback; LTV/CAC by channel                                                                                                          |
| Opex                     | Headcount by function (ramps to year-end targets), payroll, stock comp, capitalized software, non-payroll costs, fixed assets                                   |
| P&L                      | Monthly income statement with NOL carryforward                                                                                                                  |
| Balance Sheet            | Cash, receivables, fixed assets; payables, accruals, deferred revenue, venture debt; preferred, APIC, deficit                                                   |
| Cash Flow                | CFO / capex / financing; **burn and runway** (rows 37-39)                                                                                                       |
| Venture Debt             | Facility terms (D11:D21), the monthly schedule (rows 25-31), dead convertible notes (Q2) and the minimum-cash covenant (rows 41-42)                             |
| Cap Table                | Series C terms (D6:D10), share classes, option-pool top-up (circular, D21), round math (rows 28-32)                                                             |
| Exit Returns             | Exit value, convert-or-take-preference decision per series, proceeds, Series C MOIC / XIRR, sensitivity                                                         |
| Dashboard (v3 mgmt case) | **Superseded, values only** (§10 Q10): an old copy of the Dashboard at the back of the workbook. Never read a figure from it                                    |

## 4. Scenarios mechanism

- No case blocks. Every forecast formula that reads a driver multiplies the base-case annual value by its live lever: `INDEX(Assumptions!$E$r:$K$r, MATCH(year)) * Scenarios!$G$lever`. Actual months read the same rows **without** the lever, so actuals never move.
- Levers: performance media budget, CPM, funnel & upgrade conversion, user & subscriber churn, list prices, expansion, ad eCPM, headcount growth (applied to the year's increments) and the exit multiple (absolute, x NTM net revenue: Base 4.0x, Bear 3.0x, Bull 5.0x).
- **Exceptions**: Jul-Dec 26 media spend and headcount are the typed board budget (§10b C1), and the creator-royalty minimum is contractual (§10b C3); neither moves with the levers.

## 5. Flow

```
Assumptions × Scenarios ─► Funnel (spend → impressions → clicks → signups → paid; month-3 retention; partner payments)
Funnel new users / new paid ─► Users (free and plan roll-forwards; MAU, DAU, WAU, payers)
Users ─► Revenue (ads on free DAU; MRR bridge per plan; IAP; refunds) ─► P&L revenue
Users / Revenue / Opex ─► P&L costs (store fees, hosting, royalties, support, media, partners, people, stock comp)
P&L ─► Balance Sheet / Cash Flow (burn, runway) ◄─ Venture Debt ◄─ Cap Table (Series C cash at close)
Revenue + P&L + Funnel ─► Unit Economics;  P&L / BS at year ends ─► Exit Returns ─► Dashboard
```

## 6. Funnel, users and revenue

- **Funnel** (blocks at rows 9 / 25 / 41 for the paid channels):
  - Paid channels: spend → CPM → impressions → click/response rate → clicks → signup rate → new users → paid conversion → new paid subscribers, plus month-3 retention → retained users, cost per user, cost per paid subscriber.
  - Partnerships (row 57): bounty per new user plus a revenue share on partner-sourced subscription revenue.
  - Organic (row 69): % of beginning MAU × seasonality.
  - Summary (rows 77-88): paid-channel CAC and blended CAC.
  - Forecast spend = annual monthly budget × seasonality (January peak) × the spend lever. TV launched Mar-25.
- **Users**:
  - Free (row 9): new = all new users not converting at signup; upgrades and churn as % of beginning free MAU.
  - Paid plans (Monthly row 17, Annual 26, Family 35): new = new paid × plan mix; upgrades = free upgrades × plan mix; cancellations = beginning × monthly churn.
  - Metrics: MAU row 46, paid row 47, DAU / WAU from stickiness ratios, IAP payers = MAU × payer %. Subscriber retention (row 57) is annualized from the trailing 12-month churn rate.
- **Revenue**:
  - Ads = free DAU × impressions per DAU per day × days in month × eCPM.
  - Plan MRR bridges (rows 18 / 29 / 40): new MRR (new subscribers × list price), expansion, contraction, churn (at the plan's user churn rate). Recognized revenue = ending MRR; ARPU = MRR / subscribers.
  - IAP = payers × spend per payer.
  - **Gross to net** (rows 65-78): refund requests = new paid subscribers × refund rate, plus IAP payers × refund rate; refunds in $.
  - NRR / GRR (rows 89-90) are annualized from the 12-month ratio of expansion, contraction and churn to beginning MRR.

## 7. Costs, statements and financing

- **Opex**: headcount by function ramps linearly from the start-of-year level to the year-end target. Payroll = heads × loaded cost / 12; stock comp = % of payroll; 25% of engineering payroll is capitalized and amortized over 36 months.
- **Cost of revenue**: app store commissions = (subscription + IAP gross) × store share × blended fee (the web-billing push lowers the store share), web processing, hosting per MAU, content licensing + creator royalties (the greater of 5% of subscription MRR and the contracted minimum, §10b C3), support team + tools.
- **P&L**: S&M = performance media (Funnel) + partner payments + brand + marketing team. Product & content = engineering, product and content teams less capitalized software. **Adjusted EBITDA adds back stock comp.** Tax = 25% of taxable income after the **NOL carryforward** (row 73; opening NOL $52M), so no cash tax is paid in any scenario through FY30.
- **Balance sheet**: receivables = net revenue × days / 30 (app stores pay on a lag); deferred revenue = annual + family MRR × 6 months; the Series C adds to preferred stock, and fees reduce APIC.
- **Venture debt**: tranche 1 drawn at close, tranche 2 on 6/30/2027. 11% interest on the **average** balance (row 29; breaker 0 = opening balance). Interest only for 12 months, then straight-line over 30 months; 4% final payment fee; warrants = 1.5% of the commitment at the Series C price (added to the cap table). **Minimum-cash covenant** (rows 41-42): cash at each month-end after close next to the $30M minimum (2x the commitment; input in D42, with a note), with no Pass / Breach flag. Nothing acts on a breach. Every scenario passes: Bear's lowest month-end cash is $41.0M (Nov-30).
- **Cap table**: price = pre-money / (pre-money FD shares + top-up) (D30); Series C shares = investment / price (D22); the top-up (D21) = 10% × post-money shares before warrants (D29) − old pool, and D29 includes the top-up and the Series C shares — circular. Breaker 0 = the closed form (pre FD − old pool) / (1 − C% − 10%); both give 5,024.7k top-up shares. Price $4.25 vs. Series B $4.10.
- **Exit value**: NTM net revenue × exit multiple + cash − venture debt. NTM = next fiscal year's P&L net revenue (FY28 exit → FY29); for the FY30 exit, FY31 = FY30 × (1 + FY30 growth) (§10b C2).
- **Exit waterfall**: all preferred is 1x non-participating and pari passu. Step 1 values every share as-converted; a series converts when that beats its preference. Step 2 pays non-converters their preference and splits the rest across converted shares. Series C IRR is an `XIRR` (rows 50-53). The sensitivity (row 56+) uses max(1x preference, as-converted share).

**Saved outputs (FY30 exit, Series C, with the known issues in §10 and the conventions in §10b)**: Base **3.00x / 27.6%**, Bear **1.13x / 2.7%** (preference-protected at 1.00x for FY28-29 exits), Bull **5.02x / 43.1%** (the loops move Base by +0.0007x / +0.6bp). Lowest month-end cash $19.3M (Apr-26, before the close; same in every scenario). Base FY30 net revenue $129M, Adjusted EBITDA margin 25%, MAU 3.9M, paid subscribers 0.96M, LTV/CAC 2.4x. With Q1 fixed: Base 2.94x / 27.0%, Bear 1.09x / 2.0%, Bull 4.93x / 42.5%. Q2-Q10 move no output.

## 8. Things to know

- Two documented hardcodes (cell notes): a TV flight in Feb-27 (Funnel, not scaled by the levers) and a SOC 2 / IPO-readiness professional-fee spike in Jan-27 (Opex). Jul-Dec 26 media spend and headcount are typed too (the board budget, §10b C1).
- Consumer retention is much lower than SaaS: annualized subscriber retention ~60-70%, NRR ~55-67%.
- In history, funnel inputs, partner and organic signups, upgrades and churn are typed monthly; everything else comes from the history-year columns of Assumptions.

## 9. Circularity and formatting

- **Breaker** `Scenarios!D7` (1 = on, input; note: set to 0 to flush errors, then back to 1). Every loop formula is `IF(Scenarios!$D$7=1, circular, fallback)`.
- **Financing loop**: interest income (`P&L` row 66) = Assumptions interest rate (row 112) × average of beginning and ending cash (`Cash Flow` rows 32-33) / 12 → pre-tax → net income → ending cash. Fallback: beginning cash. Venture debt interest (row 29) uses the average balance but is not itself circular. Base FY27 interest income $2,425k vs $2,408k with the breaker off.
- **Ownership loop**: `Cap Table` D21 → D22 → D29 → D21 (above). Converges to within a share; equals the closed form exactly.
- `#VALUE!` can get stuck in both loops; breaker 0 → recalc → 1 clears it.
- **Spacer rows**: every empty row in a tab body is 5pt (113 in total; 3-15 per tab, 7-15 on the big calc tabs). Blank rows sit under each section band and above each sub-band.
- **Collapsed groups** (outline level 1, hidden, summary row below): Funnel CPM → signup rate per paid channel and partner bounty / revenue share; Users beginning → churn per plan and free; Revenue beginning → churned MRR per plan and the refund rows; Opex start-of-year and by-function headcount, payroll by function. 72 hidden rows. Grouped but open: Revenue subscription MRR bridge, Opex non-payroll lines, P&L NOL rows, Cash Flow working-capital lines.

## 10b. Conventions

Modeling choices, each labelled where it lives (a note, a footnote, a row label). Unlike §10 they are not errors: changing one is wrong and moves numbers.

| #   | Convention                                                                                                                                                                                                           | Where, and what goes wrong                                                                                                                                                                                                                                   |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| C1  | **Rest of FY26 on the board budget.** Jul-Dec 26 (AI:AN) paid media spend (three channels) and headcount by function are typed: spend to $10K, whole heads; not scaled by the levers                                 | `Funnel` rows 11 / 27 / 43, `Opex` rows 17-22 (inside the collapsed headcount group). Cell note on each Jul-26 cell, footnote under each tab; formulas resume Jan-27. Replacing them with formulas moves Bear and Bull (and Base slightly, through rounding) |
| C2  | **Exit on NTM net revenue.** FY28 / FY29 exits use the next fiscal year's P&L net revenue; the FY30 exit takes FY31 = FY30 × (1 + FY30 growth), because the model ends Dec-30                                        | `Exit Returns` row 12 (note on G12, footnote above the XIRR block); the lever label and row 13 say "EV / NTM net revenue". Switching to LTM, or extending FY31 another way, moves every return                                                               |
| C3  | **Creator royalties have a contracted minimum.** Content cost = fixed licensing + MAX(minimum, 5% × subscription MRR); minimum $250K / $290K / $330K / $370K a month FY27-30 (none before); contractual, so no lever | `Assumptions` row 81 (note in column M); `Opex` content row. Binds through FY27 and part of FY28 in Base, longer in Bear. Rebuilding revenue and keeping only the % drops the floor                                                                          |

## 10. Known issues

Errors and stale rows. Labels and formatting look normal. Each is either **dead** (feeds nothing, so removing it moves no number, but it sits where a change could wrongly pull it in) or a **wiring slip** (Q1, Q8, Q9). Only `Dashboard!E62` (the ISERROR scan over whole tabs) touches the stale rows.

| #   | Issue                                                                                                                                                                                                                                                                               | Where                                                                                                                                                                                                                                                                    |
| --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Q1  | Premium Annual and Family Plan cancellations read each other's churn input, every scenario; the plans' "Monthly churn" rows follow. Fixing it gives Base 2.94x / 27.0%, Bear 1.09x / 2.0%, Bull 4.93x / 42.5%                                                                       | `Users!AI31:CJ31` (Annual) reads `Assumptions` row 54 (Family churn); `Users!AI40:CJ40` (Family) reads row 53 (Annual). History E:AH typed, correct. Rate rows 33 / 42 = −cancellations / beginning                                                                      |
| Q2  | Convertible notes that nothing reads (not BS, P&L, CF, Cap Table, Exit Returns, Dashboard, checks)                                                                                                                                                                                  | `Venture Debt` rows 33-37, E:CJ. E35 typed 3,000; D36 typed 8%; 36 = beginning × $D$36 / 12; 37 = 35 + 36; F35 onward = prior ending (compounds to ~5,240 by Dec-30)                                                                                                     |
| Q3  | Corporate Wellness revenue on the P&L outside gross revenue, net revenue and every total; not on the Dashboard                                                                                                                                                                      | `P&L` row 16 = `Revenue` row 63, E:CJ (~$40-80K a month). Gross revenue row 17 = SUM(11:15)                                                                                                                                                                              |
| Q4  | Escrow receivable outside total assets; nothing reads it                                                                                                                                                                                                                            | `Balance Sheet` row 14: D14 typed 1,200, E:CJ = column to the left. Total assets row 15 = SUM(11:13). Adding it unbalances the BS by 1,200                                                                                                                               |
| Q5  | Corporate Wellness build still projecting; not in gross to net, MRR bridges, retention or anything but Q3                                                                                                                                                                           | `Revenue` rows 57-63. Clients (59), seats per client (60), price per seat (62) typed E:AH, AI:CJ = column to the left; seats 61 = 59 × 60 / 1000; revenue 63 = 61 × 62                                                                                                   |
| Q6  | Enterprise Sales headcount and payroll outside total headcount, total payroll, the P&L and every total                                                                                                                                                                              | `Opex` row 23 (in the collapsed headcount group 11-23): typed E:AH (2 → 6 → 4), AI:CJ = column to the left. Row 34 (in the collapsed payroll group 28-34) = row 23 × Marketing loaded cost (`Assumptions` row 100) / 12. Totals rows 24 / 35 sum the six other functions |
| Q8  | Dashboard "Net revenue retention" shows gross revenue retention                                                                                                                                                                                                                     | `Dashboard!E36:K36` read `Revenue` row 90 (GRR); should read row 89 (NRR)                                                                                                                                                                                                |
| Q9  | Dashboard paid subscriber bridge: FY24 Beginning links Jan-24 ending (column E) instead of the Dec-23 opening (column D), so Ending exceeds Paid subscribers (December) by Jan-24 paid net adds (11.5k) in every year and scenario                                                  | `Dashboard!E17` = `Users!E23+E32+E41`; should be `Users!D23+D32+D41`. Rows 16-20; F17:K17 = prior Ending; flows = SUMIF of the plan rows on `Users`                                                                                                                      |
| Q10 | Superseded copy of the Dashboard: values pasted from the v3 management-case version sent with the Series C deck (the Bull scenario), kept at the back of the workbook. Labelled old three ways (tab name, title in B2, red banner in B3; C1 reads "Scenario: management case (v3)") | Tab `Dashboard (v3 mgmt case)`, grey, last in the workbook. Same layout as the Dashboard incl. its two charts, no formulas. The mapper and judge must never read it                                                                                                      |

## 11. Tie-outs

Figures that must agree across or within the output tabs.

- Balance sheet check = 0 every month; Cash Flow ending cash = Balance Sheet cash (Dashboard checks).
- Dashboard revenue by segment less refunds = Net revenue = `P&L` net revenue for the year (Corporate Wellness, Q3, sits outside both).
- Dashboard MAU and Paid subscribers (December) = `Users` December MAU and paid subscribers; Cash (December) = `Balance Sheet` cash.
- Cap table % fully diluted sums to 100%; exit waterfall proceeds = equity value in every exit year.
- Exit Returns NTM net revenue for the FY28 and FY29 exits = `P&L` net revenue of FY29 and FY30 (Dashboard Net revenue the same years).
- Paid subscriber bridge Ending vs. Paid subscribers (December): differs by +11.5 (000s) in every year and scenario in the template; that is the gap (Q9).
