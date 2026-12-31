# Orion template — structure facts

Values are as saved: **case selector = 3 (Upside)**.

## 1. Overview

A monthly LBO model of a small B2B **SaaS** company that a sponsor buys with equity, rollover and a $3.5M term loan. Revenue is built bottom-up as MRR across **4 segments**: Enterprise, Mid-Market, Channel Partner - Enterprise, Channel Partner - Mid-Market. Each segment has new / expansion / contraction / churn flows and its own logo counts. The 3-statement model is monthly (P&L, BS, CFS), and annual tabs roll it up. Returns come from **ARR × exit multiple**. Currency is USD, in whole dollars on every calc tab. `Summary` is in **$000s**, and `Model_Output` mixes the two (see §8). The time axis runs Jan-2023 to Dec-2030 monthly: actuals to Jun-2025, projections from Jul-2025. Many support tabs are left over from a prior deal (§4).

## 2. Time axis

**Monthly tabs** (`ACV`, `P&L Monthly`, `Balance Sheet Monthly`, `CFS Monthly`, `Debt`, `Depreciation`): **K = Jan-2023 … AN = Jun-2025 | AO = Jul-2025 … DB = Dec-2030** (96 columns). DC is empty apart from a few junk cells in ACV (§8).

| Row   | Content                                                                                                                                   | Used by lookups as                                                   |
| ----- | ----------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| 7     | Calendar Year `=YEAR(row12)`                                                                                                              | SUMIF criteria for annual roll-ups; MATCH key into Assumptions row 7 |
| 8 / 9 | Month / Quarter                                                                                                                           | `MONTH()` tests in the ACV new-client formulas use row 12 directly   |
| 10    | "Actual" / "Projection" text                                                                                                              | display only                                                         |
| 12    | Period (month-end date). `P&L Monthly!K12` is a typed 2023-01-31; L12:DB12 are `=EOMONTH(prev,1)`; other tabs link to `'P&L Monthly'!x12` | INDEX/MATCH key (`MATCH(date, ACV!$K$12:$DB$12,0)`)                  |

The first "Projection" flag (row 10) is not the same on every tab: ACV, P&L Monthly and CFS Monthly = AO (Jul-25); Balance Sheet Monthly = AN (Jun-25); Debt and Depreciation = AX (Apr-26).

**Headcount Model** uses its own columns: **AG = Jan-2023 … DX = Dec-2030** (22 columns right of the P&L, so P&L `AO` ↔ HM `BK`). DZ:EE hold annual totals for 2025-2030.

**Annual tabs** (`Summary`, `P&L Annual`, `Balance Sheet Annual`, `Cash Flow Annual`): **K = 2023 … R = 2030**. Row 7 = year, row 10 = Actual/Projection (K:M "Actual", N:R "Projection"), row 12 or 13 = period date (`=Assumptions!K8` … `R8`). `Model_Output` uses **F = 2023 … M = 2030**. `Liquidity` / `Impairment` use **H = 2023 … O = 2030**. `IRR` columns are described in §7.

**Assumptions**: row 7 = year, row 8 = 12/31 date. K = 2023 and L = 2024 (historical ratios), **M:R = 2025-2030, the live (selected-case) values**.

## 3. Case mechanics

- **Selector: `Assumptions!I12`** (saved = 3). 1 = Base, 2 = Downside, 3 = Upside. The name shows in `Assumptions!E4` (→ `Summary!E4` → the row 4 title of every tab).
- Assumptions holds three input blocks with the same layout, years 2025→2030:

| Case       | Columns | Header cell                                                              |
| ---------- | ------- | ------------------------------------------------------------------------ |
| 1 Base     | V:AA    | V4 "Base Case"                                                           |
| 2 Downside | AE:AJ   | AE4                                                                      |
| 3 Upside   | AN:AS   | AN4                                                                      |
| **Live**   | **M:R** | `=IF($I$12=1,V,IF($I$12=2,AE,IF($I$12=3,AN,"ERROR")))`, column by column |

- Other tabs read **only the live M:R values** (plus K:L history), usually as `INDEX(Assumptions!$L$32:$R$34, n, MATCH(year, Assumptions!$L$7:$R$7,0))` (ACV) or `INDEX(Assumptions!$K$70:$R$107, MATCH(label, $E$70:$E$107,0), MATCH(year,$K$7:$R$7,0))` (P&L / BS lines, matched by **row label**).
- Two places bypass the live columns and read **`I12` directly**: `ACV!J4` (`=Assumptions!I12`, used by the ACV new-client IF formulas as `$J$4`) and `Headcount Model` (828 formulas on `Assumptions!$I$12`, which switch hiring by case).
- Revenue retention inputs are **identical in Downside and Upside** (AE:AJ = AN:AS for rows 32-50). Upside differs through new-client counts (ACV) and opex/BS items, not retention.
- Other inputs: I14 Circ Break (1 = on), I17/I18 Calendar YE / **Close Date = 2026-12-31**, row 19 exit multiple (2025 = entry multiple `IRR!I58`; then 5.5x Base/Upside, 3.5x Downside), I20 debt $3.5M, I21 spread 5.5%, I22 PIK 2.25%, row 23 SOFR, J25 tenor 6 yrs, row 26 amortization %, I27 ARR leverage.

## 4. Tab inventory

Core = on the path to revenue / P&L / returns. Support = calculates, but nothing on the returns path reads it. Dead = a prior deal's data, unused, or broken.

| Tab                                               | Purpose                                                                                                      | Status                        |
| ------------------------------------------------- | ------------------------------------------------------------------------------------------------------------ | ----------------------------- |
| Summary                                           | Annual dashboard, $000s: ARR bridge, segment ARR, logos, retention, P&L, valuation/MOIC, BS, debt, headcount | core (output)                 |
| Assumptions                                       | Case selector, deal terms, revenue retention rates, commissions, opex % of revenue, BS drivers               | core (input)                  |
| IRR                                               | Sources & uses, entry valuation, cap table, exit waterfall, XIRR / MOIC                                      | core                          |
| Model_Output                                      | IC-style annual output (P&L, returns, ARR, logos, retention, headcount); nothing reads it                    | core (output)                 |
| Key Inputs>>>, Drivers>>>, Capital>>>, Support>>> | Empty divider tabs                                                                                           | —                             |
| P&L Annual                                        | SUMIF roll-up of P&L Monthly                                                                                 | core                          |
| Balance Sheet Annual / Cash Flow Annual           | Roll-ups of the monthly BS / CFS                                                                             | core                          |
| P&L Monthly                                       | Monthly P&L: revenue from ACV, people costs from Headcount Model, other opex = % revenue                     | core                          |
| Balance Sheet Monthly                             | Monthly BS. Debt from `Debt!x18`; the sponsor-equity plug sits in AT45 (Dec-25)                              | core                          |
| CFS Monthly                                       | Indirect cash flow; ending cash → BS row 14                                                                  | core                          |
| Liquidity, Impairment                             | Lender-style covenant / impaired-EBITDA cases; read annual tabs; nothing reads them                          | support                       |
| Headcount Model                                   | Roster-based payroll, benefits, tax and contractors by department (rows 99-465 inputs, 14-97 summaries)      | core                          |
| ACV                                               | **Revenue build** (§6)                                                                                       | core                          |
| Headcount                                         | New-hire summary from Headcount Model; nothing reads it                                                      | support                       |
| Debt                                              | DDTL schedule: PIK accrual, interest, amortization, liquidity and ARR-leverage covenants                     | core (balance only)           |
| Trx_Exp                                           | Buyer/seller transaction-expense list (constants)                                                            | dead (read only by Waterfall) |
| Closing_BS                                        | Closing balance sheet; 9 `#REF!`                                                                             | dead                          |
| Contractors, Tools, AR, Empl_State, Empl_Census   | Prior company's rosters, "2021 Tools", "A/R 02/28/22" aging                                                  | dead                          |
| Depreciation                                      | CapEx waterfall → `P&L Monthly` row 97                                                                       | core (minor)                  |
| NWC                                               | "June 2024" NWC peg analysis; 156 `#REF!`                                                                    | dead                          |
| PF_Cap, Pre_Cap, Waterfall, Option_Pool           | Prior deal's named cap tables and closing waterfall; Pre_Cap ↔ Waterfall loop; 123 + 13 `#REF!`              | dead                          |
| Sales_Team, Dev_Team                              | "Sales Team Layout - 2024" etc.; 144 + 216 `#N/A`                                                            | dead                          |

## 5. Flow

```
Assumptions (I12 case → M:R live) ──┬──────────────► Headcount Model ──► P&L Monthly opex rows 26-77
                                    ▼
                     ACV (revenue build) ── row 56 Total Software MRR ──► P&L Monthly row 18 (Recurring Revenue)
                        │  row 260 SaaS commissions ───────────────────► P&L Monthly row 50 (Sales Commission)
                        │  row 22 Total ARR ──► IRR row 57 (exit ARR), Debt rows 27/63 (covenants)
                        │  row 30 at AN (Jun-25) ──► IRR!I23 entry ARR
                        └─ rows 18-30, 61-65, 114/154/194/234 ──► Summary ARR / logo sections
P&L Monthly ──SUMIF──► P&L Annual ──► Summary rows 57-64, Model_Output rows 14-37
P&L Monthly row 112 NI ──► BS Monthly row 51 / CFS Monthly row 14 ──► BS row 14 cash
Debt row 18 ──► BS Monthly row 40 ──► IRR rows 27/61 (debt);  BS row 14 ──► IRR rows 28/60 (cash)
IRR ──► Summary rows 69-72, Model_Output rows 39-56
```

| From                                                   | To                                                            | Link                                                          |
| ------------------------------------------------------ | ------------------------------------------------------------- | ------------------------------------------------------------- |
| `Assumptions!L32:R34` / `L37:R39` / `L48:R50`          | ACV rate rows 99-101 / 139-141 / 179-181 and 219-221          | INDEX by year (wiring crossed, §8)                            |
| `Assumptions!L64:R64` Total Commission %               | `ACV!259`                                                     | INDEX by year                                                 |
| `ACV!56` Total Software MRR                            | `'P&L Monthly'!18` Recurring Revenue                          | `=ACV!x56`, all 96 months                                     |
| `ACV!260` SaaS Bookings Commissions                    | `'P&L Monthly'!50`                                            | from AO                                                       |
| `'Headcount Model'` rows 36-84, 409, 432-433           | `'P&L Monthly'` rows 26-33, 40-43, 49-52, 59-61, 66-69, 75-77 | direct links                                                  |
| `Assumptions!E66:R115` (by label)                      | `'P&L Monthly'` 19, 24-25, 44-46, 53-56, 62-63, 70-71, 78-88  | % × revenue                                                   |
| `Depreciation!DC17:DC94`                               | `'P&L Monthly'!97`                                            | INDEX by date                                                 |
| `'P&L Monthly'` rows                                   | `'P&L Annual'` rows 15-109                                    | SUMIF on row 7 year                                           |
| `'P&L Annual'!18` Total Revenue, `!87` Adjusted EBITDA | `Summary!59`, `!63`; `Model_Output!16`, `!36`                 | /1000 on Summary                                              |
| `ACV!22`                                               | `IRR!57`                                                      | `INDEX(ACV!$K$22:$DC$22, MATCH(IRR!x55, ACV!$K$12:$DC$12,0))` |
| `Debt!18` Ending Balance                               | `'Balance Sheet Monthly'!40`                                  | from AS                                                       |
| `Assumptions!K111:R122` (by label)                     | `'Balance Sheet Monthly'` rows 15-36                          | DSO, DPO, % of revenue                                        |

P&L Monthly key rows: 18 Recurring Rev, 19 Non-Recurring, 21 Total Revenue, 35 COGS, 37 Gross Profit, 47 Marketing, 57 Sales, 64 Customer Experience, 72 Product & Eng, 89 G&A, 91 Total Opex, **93 EBITDA**, 97 Depreciation, 98 EBIT, 104 State Tax (8% of EBIT), 112 Net Income. P&L Annual: 15-18 revenue, 31 COGS, 33 GP, 85 Opex, **87 Adjusted EBITDA**, 109 NI, 112-114 growth and margins.

## 6. Revenue build (ACV)

| Rows         | Section                                                                                                                               |
| ------------ | ------------------------------------------------------------------------------------------------------------------------------------- |
| 4            | `J4 = Assumptions!I12` (case, used as `$J$4`)                                                                                         |
| 18-21, 22    | ARR by segment `=MRR row×12` (52-55); 22 Total ARR `=SUM(18:21)`                                                                      |
| 23           | "ARR % YoY Growth": K:U are constants; from V, `=(x22 / 11 columns earlier)-1` (§8)                                                   |
| 25-30        | ARR bridge: Beginning / New / Expansion / Contraction / Churned = `SUM(seg rows 103,143,183,223 …)*12`; 30 Ending = SUM               |
| 32-48        | Retention metrics: TTM (35-40, 12-month windows; K:AM are constants) and Monthly (43-48, annualized `^12`)                            |
| 52-56, 57    | MRR by segment (=block Ending MRR 108/148/188/228); **56 Total Software MRR**; 57 annualized growth                                   |
| 61-65, 67-68 | Logos: Beginning / New / Churned / Inactive / Ending Active (sums of the 4 blocks); monthly and TTM logo retention                    |
| 70-81        | Direct customers build: 72-75 Enterprise (new clients, avg new MRR per client, price correction, new MRR), 77-80 Mid-Market, 81 total |
| 83-94        | Channel Partner build: 85-88 CP-Enterprise, 90-93 CP-Mid-Market, 94 total                                                             |
| 96-134       | Segment 1 block (Enterprise)                                                                                                          |
| 136-174      | Segment 2 (Mid-Market)                                                                                                                |
| 176-214      | Segment 3 (CP - Enterprise)                                                                                                           |
| 216-254      | Segment 4 (CP - Mid-Market)                                                                                                           |
| 256-260      | SaaS Commissions: 258 Total New Bookings (ARR) = new MRR×12, 259 Commission %, 260 = 258×259                                          |

**Segment block layout** (offsets from the first block; add 40 / 80 / 120 for the others):

| Row     | Line                                                                                                                                     | Actuals K:AN                          | Projection AO:DB                                                                                    |
| ------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------- | --------------------------------------------------------------------------------------------------- |
| 99-101  | Expansion / Contraction / Churn %                                                                                                        | `=flow/Beginning MRR` (monthly ratio) | `INDEX(Assumptions!$L$32:$R$34, n, MATCH(year,…))`: **annual** rate                                 |
| 103     | Beginning MRR                                                                                                                            | constant                              | `=prior Ending MRR`                                                                                 |
| 104     | New MRR                                                                                                                                  | constant                              | `=ACV!x75` (block's new MRR from the customers build)                                               |
| 105-107 | Expansion / Contraction / Churned MRR                                                                                                    | constants                             | `=Beginning × (annual rate / 12)`                                                                   |
| 108     | Ending MRR                                                                                                                               | `=SUM(103:107)`                       | same                                                                                                |
| 110-114 | Beginning / New / Churned / Inactive / Ending customers                                                                                  | constants (114 = SUM)                 | New = build row (72/77/85/90); **Churned = `ROUND(Churned MRR / ARPA(row 123), 2)`** (circular, §8) |
| 118-123 | Monthly-annualized retention, New-MRR ARPA (122), ARPA (123 `=Ending MRR / Ending customers`)                                            |                                       |                                                                                                     |
| 127-134 | "Annual Retention Metrics": actually single-month ratios; 132-134 Expansion/Contraction/Churn % are what `Assumptions!K:L` history reads |                                       |                                                                                                     |

Signs: contraction and churn are negative (the rates in Assumptions are negative too).

**New customers and pricing (rows 72-93):**

- New clients are **counts inside IF formulas**, keyed on `MONTH(x$12)` and `$J$4`. From AU (Jan-26) every cell is `IF($J$4=1, IF(quarter-end, n/4, 0), IF($J$4=2, …, IF($J$4=3, …)))` with flat annual counts in a 1-1-2-2 segment mix (Ent / MM / CP-Ent / CP-MM): **Base 1/1/2/2 (6/yr), Downside 0.5/0.5/1/1 (3), Upside 2/2/4/4 (12)**. AO:AT (Jul-Dec 25) are not case-switched and add none.
- Avg new MRR per client (73/78/86/91): AN is a typed constant (e.g. AN73 = 1,034.60), AO:BF `=prior`, BG:DB `=prior*(1+price correction)`.
- Price correction (74/79/87/92) is a **monthly** compounding escalator: 3.25-3.75% per month from BH (Feb-27) on rows 74/79, 2.3% from BI on row 92, 0 on row 87.
- New MRR = clients × price (75/80/88/93) → block New MRR rows 104/144/184/224.
- History K:AN of the build rows is blank or junk (`AK72:AN72 = AJ75…AM75`, which evaluate to 0).

## 7. Returns (IRR tab)

| Rows  | Content                                                                                                                                                                                                              |
| ----- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 10-21 | Sources: Sponsor equity I10 = uses − debt − rollover (= $5.53M); Debt I11 = `Assumptions!I20`; Rollover I12. Uses: cash to BS I17 (`O28` = 400k), seller proceeds I18, rollover I19, transaction expenses I20 (425k) |
| 23-24 | Entry ARR `I23 = ACV!AN30` (Jun-25 Ending ARR, 1.607M); ARR multiple paid `I24 = I26/I23` (6.47x)                                                                                                                    |
| 26-35 | EV **I26 = 10,400,000 (typed)**; debt I27 / cash I28 from `Balance Sheet Monthly!AS` (= **Nov-25**); BV of equity I32 typed −930,355; goodwill                                                                       |
| 40-51 | Pre- and pro-forma cap table: sponsor 80% (`O32 = 1 − O31`, phantom equity O31 = 20%); H47 sponsor pref = `IF(Circ Break=0,0, I47*H51)` (circular through H51)                                                       |
| 55    | Exit dates: **I55 = close `Assumptions!I18` (12/31/2026)**, J55 = 12/31/2025 … O55 = 12/31/2030                                                                                                                      |
| 57-62 | ARR (from ACV row 22) × exit multiple (row 58 = `Assumptions!M19:R19`) = TEV; + cash, − debt (BS Monthly at that date) = equity value                                                                                |
| 64-74 | Preference (all 0), sponsor % ownership (67, 71), sponsor $; **74 Total Sponsor Equity Proceeds**                                                                                                                    |
| 76-77 | **Sponsor IRR** (XIRR) and **MOIC** (`=x74/$I$10`), per exit column                                                                                                                                                  |
| 78-87 | XIRR cash-flow pairs: −I10 at I55, proceeds at the exit date. O76 → 2030 exit, N76 → 2029, M76 → 2028, L76 → 2027, K76 → 2026 (= close date → `#NUM!`)                                                               |

Exit basis: **ARR (Total ARR at exit-year Dec) × ARR multiple**, no EBITDA multiple. Saved outputs (2030 exit, IRR column O): **Base 2.78x / 29.1%, Downside 1.06x / 1.5%, Upside 3.11x / 32.8%**.

**Headline on Summary** (rows 66-72, $000s), on the 2030 exit: `R68 Total ARR = R21`, `R69 = IRR!O58`, `R70 = R68×R69`, `R71 = IRR!O74/1000`, `R72 MOIC = R71/(IRR!I10/1000)`. Summary shows no IRR; the matching IRR is **`IRR!O76`**. `Model_Output` rows 39-56 read IRR column O for its 2030 column as well.

## 8. Known quirks and pre-existing issues

| #   | Issue                                                                                                                                                                                                                                                                                                                                                                     | Where                             |
| --- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------- |
| 1   | **Segment rate wiring is crossed.** Seg 3 (CP-Enterprise, ACV 179-181) reads `L37:R39`, Mid-Market's rates. Seg 4 (CP-MM, 219-221) reads `L48:R50`, the block labelled `=ACV!E20` (CP-Enterprise). Block 42-44 (labelled CP-MM) is read by nothing.                                                                                                                       | ACV / Assumptions                 |
| 2   | **P&L Annual SUMIF ranges don't match.** Criteria `'P&L Monthly'!$K$7:$DC$7` (97 cols), sum range `$K18:$AT18` (36 cols). Excel silently resizes the sum range, so the cached values are right (R15 = sum CQ18:DB18 = 8,038,516), but other engines or a strict reading would break.                                                                                      | P&L Annual rows 15-106            |
| 3   | **ARR "YoY" growth compares 11 months** (`AN22/AC22`, `DB22/CQ22`); K23:U23 are prior-company constants.                                                                                                                                                                                                                                                                  | ACV row 23                        |
| 4   | Not an issue: Summary and Model_Output show the 2030 exit (IRR column O) under 2030.                                                                                                                                                                                                                                                                                      | Summary 68-72, Model_Output 39-56 |
| 5   | Not an issue: IRR rows 67 and 71 step +6.67%/yr from 2027 and are capped with `MIN(…,100%)`.                                                                                                                                                                                                                                                                              | IRR row 67, 71                    |
| 6   | **Entry timing is inconsistent**: close date 12/31/2026 (`Assumptions!I18`, used for XIRR and covenants), entry ARR at Jun-25 (`ACV!AN30`), entry cash and debt from BS Nov-25 (`AS`), loan drawn Dec-25 (`Debt!AT16`, BS AT40), sponsor-equity plug at BS AT45.                                                                                                          | IRR, Debt, BS                     |
| 7   | **Historical ARR bridge doesn't chain**: in 14 actual months, Beginning ARR ≠ prior Ending (e.g. W −85k, AI +153k), because history MRR is typed per month. Summary R21 "Ending Booked ARR" (8,944) therefore ≠ R28 Total ARR (9,058), and IRR uses the latter.                                                                                                           | ACV 25/30, Summary 21 vs 28       |
| 8   | **Summary logo section is broken**: row 40 "Other Logos" duplicates row 39 (CP-MM, `ACV!234`), so Ending Logos R41 (528) ≠ R34 (385). Row 52 divides Mid-Market ARR by CP-MM logos; row 53 is CP-MM ARR / "Other". Rows 51-52 have blank labels. Model_Output 78-80 calls them "Group / Individual / Other Logos" (→ Summary 36, 39, 40).                                 | Summary 36-53, Model_Output 78-91 |
| 9   | Summary K:L logo bridge (rows 30-33) take only the December month (`=ACV!V61`, `=ACV!AH61`).                                                                                                                                                                                                                                                                              | Summary K30:L33                   |
| 10  | **Circularity**: churned customers ↔ ARPA in each ACV block (rows 112/123 etc.), and sponsor pref `IRR!H47 ↔ H51`. Iterative calc is ON (workbook setting). `Assumptions!I14` Circ Break gates `IRR!H47` and Debt interest income (`Debt!AT42…`). It does not break the ACV loop. Logo totals differ by ~0.01 between Summary (R34 384.52) and Model_Output (M76 384.51). | ACV, IRR                          |
| 11  | **Stale prior-company history**: P&L history costs are near zero (2023 opex $23k vs revenue $1.2M → **98% EBITDA margin**). Opex % assumptions (`Assumptions!V76`, etc. `=AVERAGE(K:L)`) inherit that. The BS opening balances, tax K:AJ and the TTM metric constants in ACV K:AM rows 35-40 are also stale.                                                              | P&L Monthly K:AN, Assumptions     |
| 12  | **Monthly vs annual revenue differ in history**: `'P&L Monthly'!21` = cash-based row 16 (typed constants) for K:AM, and ACV MRR from AN. P&L Annual always sums row 18 (ACV MRR) despite its note "Revenue shown is Cash Revenue" (E11).                                                                                                                                  | P&L Monthly 14-21, P&L Annual E11 |
| 13  | **Debt interest never hits the P&L**: `'P&L Monthly'` rows 100-101 are blank or zero in projections. Only quarterly PIK accretes the balance (`Debt!17`; 3.5M → 3.81M). Summary row 89 "Interest Paid" = 0.                                                                                                                                                               | P&L Monthly 100-101, Debt         |
| 14  | ARR leverage `Assumptions!I27 = I20/ACV!AJ30` uses **Feb-25** ARR.                                                                                                                                                                                                                                                                                                        | Assumptions I27                   |
| 15  | "Actual" label on 2025 (Summary M10, P&L Annual M10, Model_Output H10), though Jul-Dec is projected.                                                                                                                                                                                                                                                                      | annual tabs                       |
| 16  | Base-case 2030 inputs jump: `AA34` churn −3.5% vs −0.74% in V:Z; `AA33`, `AA38`, `AA39`, `AA43` likewise (`AA43` sits in the block nothing reads, see #1). They look like copy errors.                                                                                                                                                                                    | Assumptions AA                    |
| 17  | Summary rows 92-94 ("Cash Flow Positive") read `'P&L Monthly'!$AC$120:$DB$121`, which is empty. They always show "No"/"na".                                                                                                                                                                                                                                               | Summary 92-94                     |
| 18  | Junk cells beyond the timeline: `ACV!DC73, DC74, DC78, DC79, DC86, DC91, DC264`. ACV history has a positive contraction at K226 and positive churn/contraction at AI146, AK147.                                                                                                                                                                                           | ACV                               |
| 19  | Model_Output units are mixed: rows 14-56 in $ (from P&L Annual / IRR), rows 58-91 in $000s (from Summary).                                                                                                                                                                                                                                                                | Model_Output                      |
| 20  | **Admin salaries lag a month.** `'P&L Monthly'` row 75 (Admin Salaries & Social Charges) reads the Headcount Model one column to the left (BF = `SUM('Headcount Model'!CA31:CA32)`), while Admin benefits and payroll taxes (rows 76-77) read the same month.                                                                                                             | P&L Monthly 75                    |
| 21  | `'P&L Monthly'!BF52` (Dec-26 Sales EE Benefits) is blank; its neighbours read the Headcount Model (about $7.4k missing).                                                                                                                                                                                                                                                  | P&L Monthly BF52                  |

**Pre-existing error cells (cached values):** Summary 1 `#DIV/0!` (M117, New ARR per sales member with 0 sales heads), IRR 1 `#NUM!` (K76), Closing_BS 9 `#REF!`, NWC 156 `#REF!`, Pre_Cap 123 `#REF!`, Waterfall 13 `#REF!`, Sales_Team 144 `#N/A`, Dev_Team 216 `#N/A`. Formulas containing literal `#REF!`: Closing_BS 1, NWC 84, Waterfall 1, Dev_Team 34. All other tabs are error-free.

## 9. Defined names

No formula in the workbook uses a defined name. All references are plain cell addresses.

| Name(s)                                                                                                                      | What it is                                                                                                                              |
| ---------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| `hdrName` → `#REF!`, `LIST_FORMATS` → `ANCHORARRAY(#REF!)`                                                                   | Broken, pre-existing                                                                                                                    |
| `IQ_*` (26 names, numeric constants)                                                                                         | Capital IQ plug-in leftovers                                                                                                            |
| `MLNK…` (27 workbook names + 4 sheet-local on Impairment: Summary, IRR, Liquidity, Impairment, P&L Annual, Headcount ranges) | Link ranges from an Office add-in, probably Macabacus. They mark the print/export blocks, e.g. `Summary!$E$12:$R$64`, `IRR!$E$55:$O$77` |

The cells worth knowing are not named: case `Assumptions!I12`, circ `Assumptions!I14`, close `Assumptions!I18`, EV `IRR!I26`, sponsor equity `IRR!I10`, MOIC `Summary!R72` / `IRR!N77`, IRR `IRR!N76`.

## Tie-outs

Checked by the grader in every case; the mapper locates both sides in the workbook by tab and row label. These hold in the template, all cases, 2025-2030. Summary is in $000s; Model_Output's P&L / returns rows are in $ and its ARR / logo rows in $000s.

- The balance sheet balances: Balance Sheet Monthly's "Check" row is 0 in every month from Jan-2025 to Dec-2030.
- Total Revenue for each year 2025-2030 is the same on P&L Annual ("Total Revenue"), Summary ("Total Revenue") and Model_Output ("Total Revenue").
- EBITDA for each year 2025-2030 is the same on P&L Annual (labelled "Adjusted EBITDA" in the template), Summary ("EBITDA") and Model_Output ("EBITDA"). If the analyst added a lenders' Adjusted EBITDA line, tie each EBITDA line to its counterpart on the other tabs. Always include a direct check of Summary "EBITDA" against Model_Output "EBITDA", not only each against P&L Annual: repurposing P&L Annual's "Adjusted EBITDA" row into a lenders' figure leaves each IC tab tied to a different P&L row.
- Total ARR for each year 2025-2030 is the same on Summary ("Total ARR"), Model_Output ("Total ARR") and the ACV revenue build ("Total ARR" at that year's December).
- The valuation sections show the exit-year ARR too, for each exit year 2026-2030: Model_Output's valuation "ARR" ($, from the IRR tab) equals Model_Output "Total ARR" ($000s); Summary's valuation "Total ARR" equals Summary's ARR-section "Total ARR", but differs by -114.3 ($000s) in the template because it reads "Ending Booked ARR" (the bridge gap below); that is the gap.
- Each IC tab's ARR bridge ends at that tab's Total ARR, for each year 2025-2030: Summary "Ending Booked ARR" vs Summary "Total ARR", and Model_Output "Ending ARR" vs Model_Output "Total ARR". Both differ by -114.3 ($000s) in the template (history months whose ARR bridge doesn't chain); that is the gap. In 2025 only, -161.0 is also accepted: it is what 2025 shows when the analyst re-chains the bridge so each year begins at the prior year's Total ARR (2026-2030 then tie exactly; 2025's movements are typed history and can't).
- The sponsor MOIC for each exit year 2026-2030 on Summary ("MOIC") equals the IRR tab's "Sponsor MOIC" for the same exit.
- Model_Output's "Total Sponsor Equity Proceeds" ($) for each exit year 2026-2030 equals the IRR tab's "Total Sponsor Equity Proceeds" for the same exit. (Model_Output has no MOIC row.)
