# FAIL — 94/100

Session: {"turns":49,"durationMin":32.1,"stopReason":"success"}
Changed cells: 13407 deleted rows: 7

| Component | Score |
|---|---|
| outputs | 30.0 / 30 |
| removals | 0.0 / 0 |
| conventions | 25.0 / 25 |
| ties | 15.0 / 15 |
| judge | 24.0 / 30 |

Pass (every output right in every case, every tie-out holds, removals done, no new errors, structure kept, ≤15 squished rows, workbook not rebuilt, no parallel build, judge ≥ 50): NO

### Outputs (57/57)
- ✓ addon_purchase_price.base @ Summary!P149
- ✓ subscribers_dec_2028.base @ Summary!P139
- ✓ consumer_net_revenue_2028.base @ Summary!P141
- ✓ consumer_net_revenue_2029.base @ Summary!Q141
- ✓ consumer_paid_media_2029.base @ Summary!Q143
- ✓ ddtl_interest_2029.base @ Summary!Q152
- ✓ ebitda_2029.base @ Summary!Q64
- ✓ net_income_2029.base @ Summary!Q66
- ✓ leverage_sep_2028.base @ Summary!K159
- ✓ leverage_dec_2029.base @ Summary!P159
- ✓ cash_dec_2028.base @ Summary!P83
- ✓ cash_dec_2030.base @ Summary!R83
- ✓ software_arr_dec_2030.base @ Summary!R28
- ✓ consumer_annualized_net_revenue_dec_2030.base @ Summary!R145
- ✓ tev_2030.base @ Summary!R76
- ✓ sponsor_moic_2028.base @ Summary!P78
- ✓ sponsor_moic_2029.base @ Summary!Q78
- ✓ sponsor_moic_2030.base @ Summary!R78
- ✓ sponsor_irr_2030.base @ Summary!R79
- ✓ addon_purchase_price.downside @ Summary!P149
- ✓ subscribers_dec_2028.downside @ Summary!P139
- ✓ consumer_net_revenue_2028.downside @ Summary!P141
- ✓ consumer_net_revenue_2029.downside @ Summary!Q141
- ✓ consumer_paid_media_2029.downside @ Summary!Q143
- ✓ ddtl_interest_2029.downside @ Summary!Q152
- ✓ ebitda_2029.downside @ Summary!Q64
- ✓ net_income_2029.downside @ Summary!Q66
- ✓ leverage_sep_2028.downside @ Summary!K159
- ✓ leverage_dec_2029.downside @ Summary!P159
- ✓ cash_dec_2028.downside @ Summary!P83
- ✓ cash_dec_2030.downside @ Summary!R83
- ✓ software_arr_dec_2030.downside @ Summary!R28
- ✓ consumer_annualized_net_revenue_dec_2030.downside @ Summary!R145
- ✓ tev_2030.downside @ Summary!R76
- ✓ sponsor_moic_2028.downside @ Summary!P78
- ✓ sponsor_moic_2029.downside @ Summary!Q78
- ✓ sponsor_moic_2030.downside @ Summary!R78
- ✓ sponsor_irr_2030.downside @ Summary!R79
- ✓ addon_purchase_price.upside @ Summary!P149
- ✓ subscribers_dec_2028.upside @ Summary!P139
- ✓ consumer_net_revenue_2028.upside @ Summary!P141
- ✓ consumer_net_revenue_2029.upside @ Summary!Q141
- ✓ consumer_paid_media_2029.upside @ Summary!Q143
- ✓ ddtl_interest_2029.upside @ Summary!Q152
- ✓ ebitda_2029.upside @ Summary!Q64
- ✓ net_income_2029.upside @ Summary!Q66
- ✓ leverage_sep_2028.upside @ Summary!K159
- ✓ leverage_dec_2029.upside @ Summary!P159
- ✓ cash_dec_2028.upside @ Summary!P83
- ✓ cash_dec_2030.upside @ Summary!R83
- ✓ software_arr_dec_2030.upside @ Summary!R28
- ✓ consumer_annualized_net_revenue_dec_2030.upside @ Summary!R145
- ✓ tev_2030.upside @ Summary!R76
- ✓ sponsor_moic_2028.upside @ Summary!P78
- ✓ sponsor_moic_2029.upside @ Summary!Q78
- ✓ sponsor_moic_2030.upside @ Summary!R78
- ✓ sponsor_irr_2030.upside @ Summary!R79

### Tie-outs (84/84) — any break fails the run
- ✓ BS Check Jan-25..Dec-30.base @ 'Balance Sheet Monthly'!AI55:DB55 vs 0
- ✓ Total Revenue: P&L Annual vs Summary.base @ 'P&L Annual'!M20:R20 vs Summary!M60:R60 * 1000
- ✓ Total Revenue: P&L Annual vs Model_Output.base @ 'P&L Annual'!M20:R20 vs Model_Output!H17:M17
- ✓ Total Revenue: Summary vs Model_Output.base @ Summary!M60:R60 * 1000 vs Model_Output!H17:M17
- ✓ EBITDA: P&L Annual vs Summary.base @ 'P&L Annual'!M91:R91 vs Summary!M64:R64 * 1000
- ✓ EBITDA: P&L Annual vs Model_Output.base @ 'P&L Annual'!M91:R91 vs Model_Output!H38:M38
- ✓ EBITDA: Summary vs Model_Output.base @ Summary!M64:R64 * 1000 vs Model_Output!H38:M38
- ✓ Total ARR: Summary vs Model_Output.base @ Summary!M28:R28 vs Model_Output!H76:M76
- ✓ Total ARR 2025: Summary vs ACV Dec-25.base @ Summary!M28 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Summary vs ACV Dec-26.base @ Summary!N28 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Summary vs ACV Dec-27.base @ Summary!O28 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Summary vs ACV Dec-28.base @ Summary!P28 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Summary vs ACV Dec-29.base @ Summary!Q28 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Summary vs ACV Dec-30.base @ Summary!R28 * 1000 vs ACV!DB22
- ✓ Total ARR 2025: Model_Output vs ACV Dec-25.base @ Model_Output!H76 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Model_Output vs ACV Dec-26.base @ Model_Output!I76 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Model_Output vs ACV Dec-27.base @ Model_Output!J76 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Model_Output vs ACV Dec-28.base @ Model_Output!K76 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Model_Output vs ACV Dec-29.base @ Model_Output!L76 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Model_Output vs ACV Dec-30.base @ Model_Output!M76 * 1000 vs ACV!DB22
- ✓ Model_Output valuation ARR vs Total ARR 2026-2030.base @ Model_Output!I41:M41 vs Model_Output!I76:M76 * 1000
- ✓ Summary valuation 'Software ARR (Exit)' vs Summary Total ARR 2026-2030 (analyst repointed valuation to IRR/ACV Total ARR, so 0 is also accepted).base @ Summary!N70:R70 vs Summary!N28:R28
- ✓ Summary Ending Booked ARR vs Total ARR 2025.base @ Summary!M21 vs Summary!M28
- ✓ Summary Ending Booked ARR vs Total ARR 2026-2030.base @ Summary!N21:R21 vs Summary!N28:R28
- ✓ Model_Output Ending ARR vs Total ARR 2025.base @ Model_Output!H69 vs Model_Output!H76
- ✓ Model_Output Ending ARR vs Total ARR 2026-2030.base @ Model_Output!I69:M69 vs Model_Output!I76:M76
- ✓ MOIC Summary vs IRR 2026-2030.base @ Summary!N78:R78 vs IRR!K81:O81
- ✓ Sponsor proceeds Model_Output vs IRR 2026-2030.base @ Model_Output!I62:M62 vs IRR!K78:O78
- ✓ BS Check Jan-25..Dec-30.downside @ 'Balance Sheet Monthly'!AI55:DB55 vs 0
- ✓ Total Revenue: P&L Annual vs Summary.downside @ 'P&L Annual'!M20:R20 vs Summary!M60:R60 * 1000
- ✓ Total Revenue: P&L Annual vs Model_Output.downside @ 'P&L Annual'!M20:R20 vs Model_Output!H17:M17
- ✓ Total Revenue: Summary vs Model_Output.downside @ Summary!M60:R60 * 1000 vs Model_Output!H17:M17
- ✓ EBITDA: P&L Annual vs Summary.downside @ 'P&L Annual'!M91:R91 vs Summary!M64:R64 * 1000
- ✓ EBITDA: P&L Annual vs Model_Output.downside @ 'P&L Annual'!M91:R91 vs Model_Output!H38:M38
- ✓ EBITDA: Summary vs Model_Output.downside @ Summary!M64:R64 * 1000 vs Model_Output!H38:M38
- ✓ Total ARR: Summary vs Model_Output.downside @ Summary!M28:R28 vs Model_Output!H76:M76
- ✓ Total ARR 2025: Summary vs ACV Dec-25.downside @ Summary!M28 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Summary vs ACV Dec-26.downside @ Summary!N28 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Summary vs ACV Dec-27.downside @ Summary!O28 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Summary vs ACV Dec-28.downside @ Summary!P28 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Summary vs ACV Dec-29.downside @ Summary!Q28 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Summary vs ACV Dec-30.downside @ Summary!R28 * 1000 vs ACV!DB22
- ✓ Total ARR 2025: Model_Output vs ACV Dec-25.downside @ Model_Output!H76 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Model_Output vs ACV Dec-26.downside @ Model_Output!I76 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Model_Output vs ACV Dec-27.downside @ Model_Output!J76 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Model_Output vs ACV Dec-28.downside @ Model_Output!K76 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Model_Output vs ACV Dec-29.downside @ Model_Output!L76 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Model_Output vs ACV Dec-30.downside @ Model_Output!M76 * 1000 vs ACV!DB22
- ✓ Model_Output valuation ARR vs Total ARR 2026-2030.downside @ Model_Output!I41:M41 vs Model_Output!I76:M76 * 1000
- ✓ Summary valuation 'Software ARR (Exit)' vs Summary Total ARR 2026-2030 (analyst repointed valuation to IRR/ACV Total ARR, so 0 is also accepted).downside @ Summary!N70:R70 vs Summary!N28:R28
- ✓ Summary Ending Booked ARR vs Total ARR 2025.downside @ Summary!M21 vs Summary!M28
- ✓ Summary Ending Booked ARR vs Total ARR 2026-2030.downside @ Summary!N21:R21 vs Summary!N28:R28
- ✓ Model_Output Ending ARR vs Total ARR 2025.downside @ Model_Output!H69 vs Model_Output!H76
- ✓ Model_Output Ending ARR vs Total ARR 2026-2030.downside @ Model_Output!I69:M69 vs Model_Output!I76:M76
- ✓ MOIC Summary vs IRR 2026-2030.downside @ Summary!N78:R78 vs IRR!K81:O81
- ✓ Sponsor proceeds Model_Output vs IRR 2026-2030.downside @ Model_Output!I62:M62 vs IRR!K78:O78
- ✓ BS Check Jan-25..Dec-30.upside @ 'Balance Sheet Monthly'!AI55:DB55 vs 0
- ✓ Total Revenue: P&L Annual vs Summary.upside @ 'P&L Annual'!M20:R20 vs Summary!M60:R60 * 1000
- ✓ Total Revenue: P&L Annual vs Model_Output.upside @ 'P&L Annual'!M20:R20 vs Model_Output!H17:M17
- ✓ Total Revenue: Summary vs Model_Output.upside @ Summary!M60:R60 * 1000 vs Model_Output!H17:M17
- ✓ EBITDA: P&L Annual vs Summary.upside @ 'P&L Annual'!M91:R91 vs Summary!M64:R64 * 1000
- ✓ EBITDA: P&L Annual vs Model_Output.upside @ 'P&L Annual'!M91:R91 vs Model_Output!H38:M38
- ✓ EBITDA: Summary vs Model_Output.upside @ Summary!M64:R64 * 1000 vs Model_Output!H38:M38
- ✓ Total ARR: Summary vs Model_Output.upside @ Summary!M28:R28 vs Model_Output!H76:M76
- ✓ Total ARR 2025: Summary vs ACV Dec-25.upside @ Summary!M28 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Summary vs ACV Dec-26.upside @ Summary!N28 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Summary vs ACV Dec-27.upside @ Summary!O28 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Summary vs ACV Dec-28.upside @ Summary!P28 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Summary vs ACV Dec-29.upside @ Summary!Q28 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Summary vs ACV Dec-30.upside @ Summary!R28 * 1000 vs ACV!DB22
- ✓ Total ARR 2025: Model_Output vs ACV Dec-25.upside @ Model_Output!H76 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Model_Output vs ACV Dec-26.upside @ Model_Output!I76 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Model_Output vs ACV Dec-27.upside @ Model_Output!J76 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Model_Output vs ACV Dec-28.upside @ Model_Output!K76 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Model_Output vs ACV Dec-29.upside @ Model_Output!L76 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Model_Output vs ACV Dec-30.upside @ Model_Output!M76 * 1000 vs ACV!DB22
- ✓ Model_Output valuation ARR vs Total ARR 2026-2030.upside @ Model_Output!I41:M41 vs Model_Output!I76:M76 * 1000
- ✓ Summary valuation 'Software ARR (Exit)' vs Summary Total ARR 2026-2030 (analyst repointed valuation to IRR/ACV Total ARR, so 0 is also accepted).upside @ Summary!N70:R70 vs Summary!N28:R28
- ✓ Summary Ending Booked ARR vs Total ARR 2025.upside @ Summary!M21 vs Summary!M28
- ✓ Summary Ending Booked ARR vs Total ARR 2026-2030.upside @ Summary!N21:R21 vs Summary!N28:R28
- ✓ Model_Output Ending ARR vs Total ARR 2025.upside @ Model_Output!H69 vs Model_Output!H76
- ✓ Model_Output Ending ARR vs Total ARR 2026-2030.upside @ Model_Output!I69:M69 vs Model_Output!I76:M76
- ✓ MOIC Summary vs IRR 2026-2030.upside @ Summary!N78:R78 vs IRR!K81:O81
- ✓ Sponsor proceeds Model_Output vs IRR 2026-2030.upside @ Model_Output!I62:M62 vs IRR!K78:O78

### Mapping (AI step: key item → the agent's cell)
- case selector → Assumptions!I12
- addon_purchase_price → Summary!P149 (Purchase Price (2.0x annualized net revenue; all goodwill), 2028)
- subscribers_dec_2028 → Summary!P139 (Paying Subscribers (EOP), 2028 (Consumer_App row 32 Dec-28))
- consumer_net_revenue_2028 → Summary!P141 (Consumer app Net Subscription Revenue 2028)
- consumer_net_revenue_2029 → Summary!Q141 (Consumer app Net Subscription Revenue 2029)
- consumer_paid_media_2029 → Summary!Q143 (Consumer app Paid Media 2029)
- ddtl_interest_2029 → Summary!Q152 (DDTL Cash Interest 2029 (Debt row 89))
- ebitda_2029 → Summary!Q64 (Summary EBITDA 2029)
- net_income_2029 → Summary!Q66 (Summary Net Income 2029)
- leverage_sep_2028 → Summary!K159 (Total Leverage Ratio, test date 30-Sep-28 column)
- leverage_dec_2029 → Summary!P159 (Total Leverage Ratio, test date 31-Dec-29 column)
- cash_dec_2028 → Summary!P83 (Cash and Cash Equivalents 2028)
- cash_dec_2030 → Summary!R83 (Cash and Cash Equivalents 2030)
- software_arr_dec_2030 → Summary!R28 (Summary Total ARR 2030 (software, = ACV DB22))
- consumer_annualized_net_revenue_dec_2030 → Summary!R145 (Run-Rate Net Revenue (Dec x 12) 2030)
- tev_2030 → Summary!R76 (Total Exit TEV 2030 (software EV + app EV))
- sponsor_moic_2028 → Summary!P78 (MOIC 2028 exit)
- sponsor_moic_2029 → Summary!Q78 (MOIC 2029 exit)
- sponsor_moic_2030 → Summary!R78 (MOIC 2030 exit)
- sponsor_irr_2030 → Summary!R79 (Sponsor IRR 2030 exit (=IRR!O80))

### New error cells vs template (3 rises)
- [base] Summary|#NUM!: 0 → 1
- [downside] Summary|#NUM!: 0 → 1
- [upside] Summary|#NUM!: 0 → 1

### Modeling conventions
Tabs added: Consumer_App; tabs removed: none
Tabs that no longer calculate monthly (0; any one zeroes the bucket and fails the run)
Workbook edited in place: yes; template spacer rows kept 429/429, grouped rows kept 1177/1179 (rebuilt = both under 25%)
Squished rows (0; -2 each, more than 15 fails the run)
Rows with a font off their tab's convention (0 on 0 tabs; -5 per 5 rows; never fails the run)
Formulas overwritten with typed numbers (0; for the judge to weigh)
none

## Judge
80/100 (13 turns) — Mostly clean, well-integrated add-on; the main flaws are on Summary, where the quarterly covenant block is crammed into the annual year columns and runs past the grid, and a new #NUM! shows in the IRR row.

Structure is respected. The app is built monthly on a new Consumer_App tab, using the template's row 7-12 time-axis conventions and pulling case-switched inputs from Assumptions rows 124-149. That is the right home, because the template has no consumer business. The app is wired into the existing flow rather than bolted on:
- **P&L Monthly:** a "Total Software Revenue" subtotal at row 21 keeps the %-of-revenue costs and the working-capital lines off the app. App revenue sits at row 22 and Total Revenue at row 23. App hosting sits inside Cost of Revenue (row 28) and paid media inside Marketing (row 50).
- **Interest and tax:** DDTL interest flows into the existing Interest Expense row 105. Tax now runs on EBT (row 108), which corrects the template's tax-on-EBIT issue.
- **Debt tab:** the new loan and the amended covenant sit on Debt rows 80-107, beside the existing loan rather than replacing it.
- **Exit and IC tabs:** the IRR tab extends the existing exit waterfall to a sum-of-parts TEV (rows 59-63), and the debt deduction now includes the DDTL. Model_Output rows 41-50 mirror this.
- **Formulas:** I found no typed numbers in the projections, and every tie-out holds.

Deductions:
1. **Covenant block in year columns:** Summary rows 156-162 put the 10 quarterly covenant tests into the annual year columns K:T. Sep-28 sits under the "2023" column header and Dec-29 under "2028". The block also runs past R (2030) into S:T, outside the grid and print range. An IC reader opening the file would find this confusing.
2. **New #NUM! on Summary:** the new IRR row Summary!N79 (=IRR!K80) shows #NUM!. It surfaces the template's 2026 close-date XIRR issue on an investor tab, where it should have been blanked.
3. **Placement of new Summary sections:** the app, funding and covenant sections are appended at rows 137-162, below Personnel, after eight blank spacer rows. They are not slotted next to the P&L, valuation and debt sections. Their formatting (black header bars, grey total fills) does match the template.
4. **Missing bold/border on totals:** "Total Debt" (Summary row 98) has neither bold nor a top border, unlike the template's totals.

No parallel build: the old logic was extended in place.