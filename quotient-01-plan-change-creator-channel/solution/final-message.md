The creator channel is built into `Project Quotient Model.xlsx` and saved in place. In the Base case it adds about $0.7M of net media spend in FY27 and lifts FY30 net revenue from $128.6M to $141.8M.

**One problem to know about first:** the automatic recalculate-and-save step after my edit removed the two Dashboard charts (revenue by segment; MAU and paid subscribers), the same two charts on the old v3 tab, and every cell comment (the "Board-approved FY26 budget" notes, the loan covenant note and others). My own edit kept them; they disappeared when the file was re-saved. All formulas and values are intact. If you need the charts and notes, they'll have to be put back from the original in Excel.

**What changed**
- **Assumptions:** a new "Creator Partnerships" block, placed before Partnerships, with the six Base-plan drivers and a "Funded from Paid Social" rate of 60%. The channel is zero before January 2027.
- **Funnel:** a new channel section works like the other paid media channels. Fees buy views, which turn into responses, signups and paid subscribers, with month-3 retention, cost per new user and cost per paid subscriber. Fees follow the same monthly seasonality as other media.
- **Paid Social:** from January 2027 its monthly budget is reduced by 60% of creator fees each year. In every scenario the cut equals exactly 60% of what is spent on creators.
- **Totals:** the Funnel totals now include the channel in new users, new subscribers, performance media spend, retained users and paid-channel cost per subscriber. From there it flows into Users, Revenue, the P&L, cash and the Dashboard.
- **Unit Economics:** creator cost per subscriber and LTV/CAC now sit beside the other channels. The Dashboard only shows totals for spend, new users and cost per subscriber, so it now shows totals that include creators.

**Bear and Bull**

| Driver | Moves with |
|---|---|
| Creator fees | Performance media budget lever |
| Cost per 1,000 views | Media cost lever |
| Response, signup and paid conversion rates | Funnel conversion lever |
| Month-3 retention, 60% funding rate | Nothing; same in every scenario, like the other channels' retention |

The business plan, round terms and the old v3 Dashboard tab are untouched.

**Checks**
- With creator fees set to zero, every number in the new workbook matches the original exactly (28,854 cells), so nothing else was disturbed.
- Base: all Dashboard checks read OK, and the numbers tie out (FY27 media is up $672k: $1,680k on creators less $1,008k taken from Paid Social).
- Bear and Bull: I could only test these in LibreOffice. With the model's circularity breaker on, its iteration shows balance-sheet errors, and the original model shows the same errors, so that comes from the tool. With the breaker off, both pass every check. They still need confirming in Excel.

**Base results**

| | FY27 | FY28 | FY29 | FY30 |
|---|---|---|---|---|
| Creator fees ($000) | 1,680 | 3,120 | 4,080 | 4,800 |
| Creator new users (000s) | 443 | 792 | 995 | 1,125 |
| Creator cost per paid subscriber ($) | 65 | 66 | 66 | 68 |
| Paid-channel cost per subscriber, December ($) (was) | 103 (108) | 103 (111) | 104 (114) | 108 (117) |

FY30 Adjusted EBITDA goes from $32.1M to $40.6M, and Series C MOIC goes from 1.91–3.00x to 2.06–3.37x across the three exit years.

Two existing issues I noticed and left alone: P&L gross revenue leaves out the Corporate Wellness line, and Opex total headcount and payroll leave out Enterprise Sales.
