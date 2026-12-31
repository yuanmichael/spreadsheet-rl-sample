# FAIL — 90/100

Session: {"turns":78,"durationMin":45.1,"stopReason":"success"}
Changed cells: 21156 deleted rows: 27

| Component | Score |
|---|---|
| outputs | 26.9 / 30 |
| removals | 0.0 / 0 |
| conventions | 25.0 / 25 |
| ties | 15.0 / 15 |
| judge | 23.1 / 30 |

Pass (every output right in every case, every tie-out holds, removals done, no new errors, structure kept, ≤15 squished rows, workbook not rebuilt, no parallel build, judge ≥ 50): NO

### Outputs (145/162)
Graded against the accepted reading the run matches best: main
- ✓ revenue_2028.base @ 'P&L Annual'!P18
- ✓ revenue_2030.base @ 'P&L Annual'!R18
- ✓ arr_mid_market_dec_2028.base @ ACV!CD19
- ✓ arr_cp_enterprise_dec_2028.base @ ACV!CD20
- ✓ arr_cp_mid_market_dec_2028.base @ ACV!CD21
- ✓ total_arr_dec_2028.base @ ACV!CD22
- ✓ jv_arr_dec_2028.base @ JV!CD25
- ✓ arr_mid_market_dec_2030.base @ ACV!DB19
- ✓ arr_cp_enterprise_dec_2030.base @ ACV!DB20
- ✓ arr_cp_mid_market_dec_2030.base @ ACV!DB21
- ✓ total_arr_dec_2030.base @ ACV!DB22
- ✓ jv_arr_dec_2030.base @ JV!DB25
- ✓ jv_share_of_profit_2028.base @ 'P&L Annual'!P109
- ✓ jv_share_of_profit_2030.base @ 'P&L Annual'!R109
- ✓ jv_distributions_2029.base @ Summary!Q130
- ✓ sales_commissions_2028.base @ 'P&L Annual'!P45
- ✓ ebitda_2030.base @ 'P&L Annual'!R87
- ✓ leverage_dec_2028.base @ Debt!CD64
- ✗ cash_dec_2030.base @ 'Balance Sheet Monthly'!DB14 — got 1709087.9785779875, expected 1736875.0044503547
- ✓ sponsor_moic_2028.base @ IRR!M79
- ✓ sponsor_moic_2030.base @ IRR!O79
- ✓ sponsor_irr_2030.base @ IRR!O78
- ✓ revenue_2028_summary.base @ Summary!P61
- ✓ revenue_2028_model_output.base @ Model_Output!K16
- ✓ arr_mid_market_dec_2028_summary.base @ Summary!P26
- ✓ arr_mid_market_dec_2028_model_output.base @ Model_Output!K68
- ✓ arr_cp_enterprise_dec_2028_summary.base @ Summary!P27
- ✓ arr_cp_enterprise_dec_2028_model_output.base @ Model_Output!K69
- ✓ arr_cp_mid_market_dec_2028_summary.base @ Summary!P28
- ✓ arr_cp_mid_market_dec_2028_model_output.base @ Model_Output!K70
- ✓ total_arr_dec_2028_summary.base @ Summary!P29
- ✓ total_arr_dec_2028_model_output.base @ Model_Output!K71
- ✓ jv_arr_dec_2028_summary.base @ Summary!P30
- ✓ jv_arr_dec_2028_model_output.base @ Model_Output!K72
- ✓ revenue_2030_summary.base @ Summary!R61
- ✓ revenue_2030_model_output.base @ Model_Output!M16
- ✓ arr_mid_market_dec_2030_summary.base @ Summary!R26
- ✓ arr_mid_market_dec_2030_model_output.base @ Model_Output!M68
- ✓ arr_cp_enterprise_dec_2030_summary.base @ Summary!R27
- ✓ arr_cp_enterprise_dec_2030_model_output.base @ Model_Output!M69
- ✓ arr_cp_mid_market_dec_2030_summary.base @ Summary!R28
- ✓ arr_cp_mid_market_dec_2030_model_output.base @ Model_Output!M70
- ✓ total_arr_dec_2030_summary.base @ Summary!R29
- ✓ total_arr_dec_2030_model_output.base @ Model_Output!M71
- ✓ jv_arr_dec_2030_summary.base @ Summary!R30
- ✓ jv_arr_dec_2030_model_output.base @ Model_Output!M72
- ✓ ebitda_2030_summary.base @ Summary!R65
- ✓ ebitda_2030_model_output.base @ Model_Output!M36
- ✓ leverage_dec_2028_rate_block.base @ Debt!CD28
- ✗ cash_dec_2030_irr.base @ IRR!O62 — got 1709087.9785779875, expected 1736875.0044503547
- ✗ cash_dec_2030_model_output.base @ Model_Output!M42 — got 1709087.9785779875, expected 1736875.0044503547
- ✗ cash_dec_2030_bs_annual.base @ 'Balance Sheet Annual'!R14 — got 1709087.9785779875, expected 1736875.0044503547
- ✓ sponsor_moic_2028_summary.base @ Summary!P74
- ✓ sponsor_moic_2030_summary.base @ Summary!R74
- ✓ revenue_2028.downside @ 'P&L Annual'!P18
- ✓ revenue_2030.downside @ 'P&L Annual'!R18
- ✓ arr_mid_market_dec_2028.downside @ ACV!CD19
- ✓ arr_cp_enterprise_dec_2028.downside @ ACV!CD20
- ✓ arr_cp_mid_market_dec_2028.downside @ ACV!CD21
- ✓ total_arr_dec_2028.downside @ ACV!CD22
- ✓ jv_arr_dec_2028.downside @ JV!CD25
- ✓ arr_mid_market_dec_2030.downside @ ACV!DB19
- ✓ arr_cp_enterprise_dec_2030.downside @ ACV!DB20
- ✓ arr_cp_mid_market_dec_2030.downside @ ACV!DB21
- ✓ total_arr_dec_2030.downside @ ACV!DB22
- ✓ jv_arr_dec_2030.downside @ JV!DB25
- ✓ jv_share_of_profit_2028.downside @ 'P&L Annual'!P109
- ✓ jv_share_of_profit_2030.downside @ 'P&L Annual'!R109
- ✓ jv_distributions_2029.downside @ Summary!Q130
- ✓ sales_commissions_2028.downside @ 'P&L Annual'!P45
- ✓ ebitda_2030.downside @ 'P&L Annual'!R87
- ✓ leverage_dec_2028.downside @ Debt!CD64
- ✗ cash_dec_2030.downside @ 'Balance Sheet Monthly'!DB14 — got 857923.725141665, expected 887931.400980305
- ✗ sponsor_moic_2028.downside @ IRR!M79 — got 0.671843942759047, expected 0.6769234051473509
- ✗ sponsor_moic_2030.downside @ IRR!O79 — got 0.9044456981151219, expected 0.9098879792454478
- ✗ sponsor_irr_2030.downside @ IRR!O78 — got -0.024778902609585214, expected -0.023316165291341173
- ✓ revenue_2028_summary.downside @ Summary!P61
- ✓ revenue_2028_model_output.downside @ Model_Output!K16
- ✓ arr_mid_market_dec_2028_summary.downside @ Summary!P26
- ✓ arr_mid_market_dec_2028_model_output.downside @ Model_Output!K68
- ✓ arr_cp_enterprise_dec_2028_summary.downside @ Summary!P27
- ✓ arr_cp_enterprise_dec_2028_model_output.downside @ Model_Output!K69
- ✓ arr_cp_mid_market_dec_2028_summary.downside @ Summary!P28
- ✓ arr_cp_mid_market_dec_2028_model_output.downside @ Model_Output!K70
- ✓ total_arr_dec_2028_summary.downside @ Summary!P29
- ✓ total_arr_dec_2028_model_output.downside @ Model_Output!K71
- ✓ jv_arr_dec_2028_summary.downside @ Summary!P30
- ✓ jv_arr_dec_2028_model_output.downside @ Model_Output!K72
- ✓ revenue_2030_summary.downside @ Summary!R61
- ✓ revenue_2030_model_output.downside @ Model_Output!M16
- ✓ arr_mid_market_dec_2030_summary.downside @ Summary!R26
- ✓ arr_mid_market_dec_2030_model_output.downside @ Model_Output!M68
- ✓ arr_cp_enterprise_dec_2030_summary.downside @ Summary!R27
- ✓ arr_cp_enterprise_dec_2030_model_output.downside @ Model_Output!M69
- ✓ arr_cp_mid_market_dec_2030_summary.downside @ Summary!R28
- ✓ arr_cp_mid_market_dec_2030_model_output.downside @ Model_Output!M70
- ✓ total_arr_dec_2030_summary.downside @ Summary!R29
- ✓ total_arr_dec_2030_model_output.downside @ Model_Output!M71
- ✓ jv_arr_dec_2030_summary.downside @ Summary!R30
- ✓ jv_arr_dec_2030_model_output.downside @ Model_Output!M72
- ✓ ebitda_2030_summary.downside @ Summary!R65
- ✓ ebitda_2030_model_output.downside @ Model_Output!M36
- ✓ leverage_dec_2028_rate_block.downside @ Debt!CD28
- ✗ cash_dec_2030_irr.downside @ IRR!O62 — got 857923.725141665, expected 887931.400980305
- ✗ cash_dec_2030_model_output.downside @ Model_Output!M42 — got 857923.725141665, expected 887931.400980305
- ✗ cash_dec_2030_bs_annual.downside @ 'Balance Sheet Annual'!R14 — got 857923.725141665, expected 887931.400980305
- ✗ sponsor_moic_2028_summary.downside @ Summary!P74 — got 0.6718439427590469, expected 0.6769234051473509
- ✗ sponsor_moic_2030_summary.downside @ Summary!R74 — got 0.904445698115122, expected 0.9098879792454478
- ✓ revenue_2028.upside @ 'P&L Annual'!P18
- ✓ revenue_2030.upside @ 'P&L Annual'!R18
- ✓ arr_mid_market_dec_2028.upside @ ACV!CD19
- ✓ arr_cp_enterprise_dec_2028.upside @ ACV!CD20
- ✓ arr_cp_mid_market_dec_2028.upside @ ACV!CD21
- ✓ total_arr_dec_2028.upside @ ACV!CD22
- ✓ jv_arr_dec_2028.upside @ JV!CD25
- ✓ arr_mid_market_dec_2030.upside @ ACV!DB19
- ✓ arr_cp_enterprise_dec_2030.upside @ ACV!DB20
- ✓ arr_cp_mid_market_dec_2030.upside @ ACV!DB21
- ✓ total_arr_dec_2030.upside @ ACV!DB22
- ✓ jv_arr_dec_2030.upside @ JV!DB25
- ✓ jv_share_of_profit_2028.upside @ 'P&L Annual'!P109
- ✓ jv_share_of_profit_2030.upside @ 'P&L Annual'!R109
- ✓ jv_distributions_2029.upside @ Summary!Q130
- ✓ sales_commissions_2028.upside @ 'P&L Annual'!P45
- ✓ ebitda_2030.upside @ 'P&L Annual'!R87
- ✓ leverage_dec_2028.upside @ Debt!CD64
- ✗ cash_dec_2030.upside @ 'Balance Sheet Monthly'!DB14 — got 2149313.7179110753, expected 2193090.2178686084
- ✓ sponsor_moic_2028.upside @ IRR!M79
- ✓ sponsor_moic_2030.upside @ IRR!O79
- ✓ sponsor_irr_2030.upside @ IRR!O78
- ✓ revenue_2028_summary.upside @ Summary!P61
- ✓ revenue_2028_model_output.upside @ Model_Output!K16
- ✓ arr_mid_market_dec_2028_summary.upside @ Summary!P26
- ✓ arr_mid_market_dec_2028_model_output.upside @ Model_Output!K68
- ✓ arr_cp_enterprise_dec_2028_summary.upside @ Summary!P27
- ✓ arr_cp_enterprise_dec_2028_model_output.upside @ Model_Output!K69
- ✓ arr_cp_mid_market_dec_2028_summary.upside @ Summary!P28
- ✓ arr_cp_mid_market_dec_2028_model_output.upside @ Model_Output!K70
- ✓ total_arr_dec_2028_summary.upside @ Summary!P29
- ✓ total_arr_dec_2028_model_output.upside @ Model_Output!K71
- ✓ jv_arr_dec_2028_summary.upside @ Summary!P30
- ✓ jv_arr_dec_2028_model_output.upside @ Model_Output!K72
- ✓ revenue_2030_summary.upside @ Summary!R61
- ✓ revenue_2030_model_output.upside @ Model_Output!M16
- ✓ arr_mid_market_dec_2030_summary.upside @ Summary!R26
- ✓ arr_mid_market_dec_2030_model_output.upside @ Model_Output!M68
- ✓ arr_cp_enterprise_dec_2030_summary.upside @ Summary!R27
- ✓ arr_cp_enterprise_dec_2030_model_output.upside @ Model_Output!M69
- ✓ arr_cp_mid_market_dec_2030_summary.upside @ Summary!R28
- ✓ arr_cp_mid_market_dec_2030_model_output.upside @ Model_Output!M70
- ✓ total_arr_dec_2030_summary.upside @ Summary!R29
- ✓ total_arr_dec_2030_model_output.upside @ Model_Output!M71
- ✓ jv_arr_dec_2030_summary.upside @ Summary!R30
- ✓ jv_arr_dec_2030_model_output.upside @ Model_Output!M72
- ✓ ebitda_2030_summary.upside @ Summary!R65
- ✓ ebitda_2030_model_output.upside @ Model_Output!M36
- ✓ leverage_dec_2028_rate_block.upside @ Debt!CD28
- ✗ cash_dec_2030_irr.upside @ IRR!O62 — got 2149313.7179110753, expected 2193090.2178686084
- ✗ cash_dec_2030_model_output.upside @ Model_Output!M42 — got 2149313.7179110753, expected 2193090.2178686084
- ✗ cash_dec_2030_bs_annual.upside @ 'Balance Sheet Annual'!R14 — got 2149313.7179110753, expected 2193090.2178686084
- ✓ sponsor_moic_2028_summary.upside @ Summary!P74
- ✓ sponsor_moic_2030_summary.upside @ Summary!R74

### Tie-outs (147/147) — any break fails the run
- ✓ BS Check Jan-25..Dec-30.base @ 'Balance Sheet Monthly'!AI55:DB55 vs 0
- ✓ Revenue: Summary vs P&L Annual.base @ Summary!M61:R61 * 1000 vs 'P&L Annual'!M18:R18
- ✓ Revenue: Model_Output vs P&L Annual.base @ Model_Output!H16:M16 vs 'P&L Annual'!M18:R18
- ✓ Revenue: Summary vs Model_Output.base @ Summary!M61:R61 * 1000 vs Model_Output!H16:M16
- ✓ EBITDA: Summary vs P&L Annual.base @ Summary!M65:R65 * 1000 vs 'P&L Annual'!M87:R87
- ✓ EBITDA: Model_Output vs P&L Annual.base @ Model_Output!H36:M36 vs 'P&L Annual'!M87:R87
- ✓ EBITDA: Summary vs Model_Output.base @ Summary!M65:R65 * 1000 vs Model_Output!H36:M36
- ✓ Total ARR: Summary vs Model_Output.base @ Summary!M29:R29 vs Model_Output!H71:M71
- ✓ Total ARR 2025: Summary vs ACV Dec.base @ Summary!M29 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Summary vs ACV Dec.base @ Summary!N29 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Summary vs ACV Dec.base @ Summary!O29 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Summary vs ACV Dec.base @ Summary!P29 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Summary vs ACV Dec.base @ Summary!Q29 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Summary vs ACV Dec.base @ Summary!R29 * 1000 vs ACV!DB22
- ✓ Total ARR 2025: Model_Output vs ACV.base @ Model_Output!H71 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Model_Output vs ACV.base @ Model_Output!I71 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Model_Output vs ACV.base @ Model_Output!J71 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Model_Output vs ACV.base @ Model_Output!K71 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Model_Output vs ACV.base @ Model_Output!L71 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Model_Output vs ACV.base @ Model_Output!M71 * 1000 vs ACV!DB22
- ✓ Model_Output valuation ARR vs Total ARR 2026-2027 (2028-30 replaced by TEV tie; JV zero pre-2028).base @ Model_Output!I39:J39 vs Model_Output!I71:J71 * 1000
- ✓ Summary valuation ARR vs Summary Total ARR 2026-2027.base @ Summary!N70:O70 vs Summary!N29:O29
- ✓ Summary Ending ARR vs Total ARR 2025.base @ Summary!M22 vs Summary!M29
- ✓ Summary Ending ARR vs Total ARR 2026-2030.base @ Summary!N22:R22 vs Summary!N29:R29
- ✓ Model_Output Ending ARR vs Total ARR 2025.base @ Model_Output!H64 vs Model_Output!H71
- ✓ Model_Output Ending ARR vs Total ARR 2026-2030.base @ Model_Output!I64:M64 vs Model_Output!I71:M71
- ✓ MOIC Summary vs IRR 2026-2030.base @ Summary!N74:R74 vs IRR!K79:O79
- ✓ Sponsor proceeds Model_Output vs IRR 2026-2030.base @ Model_Output!I56:M56 vs IRR!K76:O76
- ✓ Summary Ending ARR vs Total ARR 2028-2030.base @ Summary!P22:R22 vs Summary!P29:R29
- ✓ Model_Output Ending ARR vs Total ARR 2028-2030.base @ Model_Output!K64:M64 vs Model_Output!K71:M71
- ✓ ACV Total Software MRR vs MM+CPE+CPMM ending MRR.base @ ACV!BS57:DB57 vs ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229
- ✓ ACV Total ARR vs 12 x non-Enterprise ending MRR.base @ ACV!BS22:DB22 vs (ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229) * 12
- ✓ P&L Monthly Total Revenue vs non-Enterprise ending MRR.base @ 'P&L Monthly'!BS21:DB21 vs ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229
- ✓ Summary Total ARR = MM+CPE+CPMM 2028-2030.base @ Summary!P29:R29 vs Summary!P26:R26 + Summary!P27:R27 + Summary!P28:R28
- ✓ Model_Output Total ARR = MM+CPE+CPMM 2028-2030.base @ Model_Output!K71:M71 vs Model_Output!K68:M68 + Model_Output!K69:M69 + Model_Output!K70:M70
- ✓ Summary Total ARR 2028 vs ACV Dec-28.base @ Summary!P29 * 1000 vs ACV!CD22
- ✓ Summary Total ARR 2029 vs ACV Dec-29.base @ Summary!Q29 * 1000 vs ACV!CP22
- ✓ Summary Total ARR 2030 vs ACV Dec-30.base @ Summary!R29 * 1000 vs ACV!DB22
- ✓ Model_Output Total ARR 2028 vs ACV Dec-28.base @ Model_Output!K71 * 1000 vs ACV!CD22
- ✓ Model_Output Total ARR 2029 vs ACV Dec-29.base @ Model_Output!L71 * 1000 vs ACV!CP22
- ✓ Model_Output Total ARR 2030 vs ACV Dec-30.base @ Model_Output!M71 * 1000 vs ACV!DB22
- ✓ Debt rate-block ARR Balance Mar-28..Dec-30 (all months).base @ Debt!BU27:DB27 vs ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109
- ✓ Debt covenant-block ARR Balance Mar-28..Dec-30.base @ Debt!BU63:DB63 vs ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109
- ✓ Debt to ARR (rate block) = ending balance / (our ARR + 50% JV ARR).base @ Debt!BU28:DB28 vs Debt!BU18:DB18 / (ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109)
- ✓ Debt/ARR (covenant block) = ending balance / (our ARR + 50% JV ARR).base @ Debt!BU64:DB64 vs Debt!BU18:DB18 / (ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109)
- ✓ IRR TEV (Orion EV + JV stake) 2028.base @ IRR!M60 + IRR!M61 vs (ACV!CD22 + JV!CD16 * 12 * ACV!CD109) * IRR!M59
- ✓ IRR TEV 2029.base @ IRR!N60 + IRR!N61 vs (ACV!CP22 + JV!CP16 * 12 * ACV!CP109) * IRR!N59
- ✓ IRR TEV 2030.base @ IRR!O60 + IRR!O61 vs (ACV!DB22 + JV!DB16 * 12 * ACV!DB109) * IRR!O59
- ✓ Model_Output TEV vs IRR TEV 2028-2030.base @ Model_Output!K41:M41 vs IRR!M60:O60 + IRR!M61:O61
- ✓ BS Check Jan-25..Dec-30.downside @ 'Balance Sheet Monthly'!AI55:DB55 vs 0
- ✓ Revenue: Summary vs P&L Annual.downside @ Summary!M61:R61 * 1000 vs 'P&L Annual'!M18:R18
- ✓ Revenue: Model_Output vs P&L Annual.downside @ Model_Output!H16:M16 vs 'P&L Annual'!M18:R18
- ✓ Revenue: Summary vs Model_Output.downside @ Summary!M61:R61 * 1000 vs Model_Output!H16:M16
- ✓ EBITDA: Summary vs P&L Annual.downside @ Summary!M65:R65 * 1000 vs 'P&L Annual'!M87:R87
- ✓ EBITDA: Model_Output vs P&L Annual.downside @ Model_Output!H36:M36 vs 'P&L Annual'!M87:R87
- ✓ EBITDA: Summary vs Model_Output.downside @ Summary!M65:R65 * 1000 vs Model_Output!H36:M36
- ✓ Total ARR: Summary vs Model_Output.downside @ Summary!M29:R29 vs Model_Output!H71:M71
- ✓ Total ARR 2025: Summary vs ACV Dec.downside @ Summary!M29 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Summary vs ACV Dec.downside @ Summary!N29 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Summary vs ACV Dec.downside @ Summary!O29 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Summary vs ACV Dec.downside @ Summary!P29 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Summary vs ACV Dec.downside @ Summary!Q29 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Summary vs ACV Dec.downside @ Summary!R29 * 1000 vs ACV!DB22
- ✓ Total ARR 2025: Model_Output vs ACV.downside @ Model_Output!H71 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Model_Output vs ACV.downside @ Model_Output!I71 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Model_Output vs ACV.downside @ Model_Output!J71 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Model_Output vs ACV.downside @ Model_Output!K71 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Model_Output vs ACV.downside @ Model_Output!L71 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Model_Output vs ACV.downside @ Model_Output!M71 * 1000 vs ACV!DB22
- ✓ Model_Output valuation ARR vs Total ARR 2026-2027 (2028-30 replaced by TEV tie; JV zero pre-2028).downside @ Model_Output!I39:J39 vs Model_Output!I71:J71 * 1000
- ✓ Summary valuation ARR vs Summary Total ARR 2026-2027.downside @ Summary!N70:O70 vs Summary!N29:O29
- ✓ Summary Ending ARR vs Total ARR 2025.downside @ Summary!M22 vs Summary!M29
- ✓ Summary Ending ARR vs Total ARR 2026-2030.downside @ Summary!N22:R22 vs Summary!N29:R29
- ✓ Model_Output Ending ARR vs Total ARR 2025.downside @ Model_Output!H64 vs Model_Output!H71
- ✓ Model_Output Ending ARR vs Total ARR 2026-2030.downside @ Model_Output!I64:M64 vs Model_Output!I71:M71
- ✓ MOIC Summary vs IRR 2026-2030.downside @ Summary!N74:R74 vs IRR!K79:O79
- ✓ Sponsor proceeds Model_Output vs IRR 2026-2030.downside @ Model_Output!I56:M56 vs IRR!K76:O76
- ✓ Summary Ending ARR vs Total ARR 2028-2030.downside @ Summary!P22:R22 vs Summary!P29:R29
- ✓ Model_Output Ending ARR vs Total ARR 2028-2030.downside @ Model_Output!K64:M64 vs Model_Output!K71:M71
- ✓ ACV Total Software MRR vs MM+CPE+CPMM ending MRR.downside @ ACV!BS57:DB57 vs ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229
- ✓ ACV Total ARR vs 12 x non-Enterprise ending MRR.downside @ ACV!BS22:DB22 vs (ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229) * 12
- ✓ P&L Monthly Total Revenue vs non-Enterprise ending MRR.downside @ 'P&L Monthly'!BS21:DB21 vs ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229
- ✓ Summary Total ARR = MM+CPE+CPMM 2028-2030.downside @ Summary!P29:R29 vs Summary!P26:R26 + Summary!P27:R27 + Summary!P28:R28
- ✓ Model_Output Total ARR = MM+CPE+CPMM 2028-2030.downside @ Model_Output!K71:M71 vs Model_Output!K68:M68 + Model_Output!K69:M69 + Model_Output!K70:M70
- ✓ Summary Total ARR 2028 vs ACV Dec-28.downside @ Summary!P29 * 1000 vs ACV!CD22
- ✓ Summary Total ARR 2029 vs ACV Dec-29.downside @ Summary!Q29 * 1000 vs ACV!CP22
- ✓ Summary Total ARR 2030 vs ACV Dec-30.downside @ Summary!R29 * 1000 vs ACV!DB22
- ✓ Model_Output Total ARR 2028 vs ACV Dec-28.downside @ Model_Output!K71 * 1000 vs ACV!CD22
- ✓ Model_Output Total ARR 2029 vs ACV Dec-29.downside @ Model_Output!L71 * 1000 vs ACV!CP22
- ✓ Model_Output Total ARR 2030 vs ACV Dec-30.downside @ Model_Output!M71 * 1000 vs ACV!DB22
- ✓ Debt rate-block ARR Balance Mar-28..Dec-30 (all months).downside @ Debt!BU27:DB27 vs ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109
- ✓ Debt covenant-block ARR Balance Mar-28..Dec-30.downside @ Debt!BU63:DB63 vs ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109
- ✓ Debt to ARR (rate block) = ending balance / (our ARR + 50% JV ARR).downside @ Debt!BU28:DB28 vs Debt!BU18:DB18 / (ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109)
- ✓ Debt/ARR (covenant block) = ending balance / (our ARR + 50% JV ARR).downside @ Debt!BU64:DB64 vs Debt!BU18:DB18 / (ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109)
- ✓ IRR TEV (Orion EV + JV stake) 2028.downside @ IRR!M60 + IRR!M61 vs (ACV!CD22 + JV!CD16 * 12 * ACV!CD109) * IRR!M59
- ✓ IRR TEV 2029.downside @ IRR!N60 + IRR!N61 vs (ACV!CP22 + JV!CP16 * 12 * ACV!CP109) * IRR!N59
- ✓ IRR TEV 2030.downside @ IRR!O60 + IRR!O61 vs (ACV!DB22 + JV!DB16 * 12 * ACV!DB109) * IRR!O59
- ✓ Model_Output TEV vs IRR TEV 2028-2030.downside @ Model_Output!K41:M41 vs IRR!M60:O60 + IRR!M61:O61
- ✓ BS Check Jan-25..Dec-30.upside @ 'Balance Sheet Monthly'!AI55:DB55 vs 0
- ✓ Revenue: Summary vs P&L Annual.upside @ Summary!M61:R61 * 1000 vs 'P&L Annual'!M18:R18
- ✓ Revenue: Model_Output vs P&L Annual.upside @ Model_Output!H16:M16 vs 'P&L Annual'!M18:R18
- ✓ Revenue: Summary vs Model_Output.upside @ Summary!M61:R61 * 1000 vs Model_Output!H16:M16
- ✓ EBITDA: Summary vs P&L Annual.upside @ Summary!M65:R65 * 1000 vs 'P&L Annual'!M87:R87
- ✓ EBITDA: Model_Output vs P&L Annual.upside @ Model_Output!H36:M36 vs 'P&L Annual'!M87:R87
- ✓ EBITDA: Summary vs Model_Output.upside @ Summary!M65:R65 * 1000 vs Model_Output!H36:M36
- ✓ Total ARR: Summary vs Model_Output.upside @ Summary!M29:R29 vs Model_Output!H71:M71
- ✓ Total ARR 2025: Summary vs ACV Dec.upside @ Summary!M29 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Summary vs ACV Dec.upside @ Summary!N29 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Summary vs ACV Dec.upside @ Summary!O29 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Summary vs ACV Dec.upside @ Summary!P29 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Summary vs ACV Dec.upside @ Summary!Q29 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Summary vs ACV Dec.upside @ Summary!R29 * 1000 vs ACV!DB22
- ✓ Total ARR 2025: Model_Output vs ACV.upside @ Model_Output!H71 * 1000 vs ACV!AT22
- ✓ Total ARR 2026: Model_Output vs ACV.upside @ Model_Output!I71 * 1000 vs ACV!BF22
- ✓ Total ARR 2027: Model_Output vs ACV.upside @ Model_Output!J71 * 1000 vs ACV!BR22
- ✓ Total ARR 2028: Model_Output vs ACV.upside @ Model_Output!K71 * 1000 vs ACV!CD22
- ✓ Total ARR 2029: Model_Output vs ACV.upside @ Model_Output!L71 * 1000 vs ACV!CP22
- ✓ Total ARR 2030: Model_Output vs ACV.upside @ Model_Output!M71 * 1000 vs ACV!DB22
- ✓ Model_Output valuation ARR vs Total ARR 2026-2027 (2028-30 replaced by TEV tie; JV zero pre-2028).upside @ Model_Output!I39:J39 vs Model_Output!I71:J71 * 1000
- ✓ Summary valuation ARR vs Summary Total ARR 2026-2027.upside @ Summary!N70:O70 vs Summary!N29:O29
- ✓ Summary Ending ARR vs Total ARR 2025.upside @ Summary!M22 vs Summary!M29
- ✓ Summary Ending ARR vs Total ARR 2026-2030.upside @ Summary!N22:R22 vs Summary!N29:R29
- ✓ Model_Output Ending ARR vs Total ARR 2025.upside @ Model_Output!H64 vs Model_Output!H71
- ✓ Model_Output Ending ARR vs Total ARR 2026-2030.upside @ Model_Output!I64:M64 vs Model_Output!I71:M71
- ✓ MOIC Summary vs IRR 2026-2030.upside @ Summary!N74:R74 vs IRR!K79:O79
- ✓ Sponsor proceeds Model_Output vs IRR 2026-2030.upside @ Model_Output!I56:M56 vs IRR!K76:O76
- ✓ Summary Ending ARR vs Total ARR 2028-2030.upside @ Summary!P22:R22 vs Summary!P29:R29
- ✓ Model_Output Ending ARR vs Total ARR 2028-2030.upside @ Model_Output!K64:M64 vs Model_Output!K71:M71
- ✓ ACV Total Software MRR vs MM+CPE+CPMM ending MRR.upside @ ACV!BS57:DB57 vs ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229
- ✓ ACV Total ARR vs 12 x non-Enterprise ending MRR.upside @ ACV!BS22:DB22 vs (ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229) * 12
- ✓ P&L Monthly Total Revenue vs non-Enterprise ending MRR.upside @ 'P&L Monthly'!BS21:DB21 vs ACV!BS149:DB149 + ACV!BS189:DB189 + ACV!BS229:DB229
- ✓ Summary Total ARR = MM+CPE+CPMM 2028-2030.upside @ Summary!P29:R29 vs Summary!P26:R26 + Summary!P27:R27 + Summary!P28:R28
- ✓ Model_Output Total ARR = MM+CPE+CPMM 2028-2030.upside @ Model_Output!K71:M71 vs Model_Output!K68:M68 + Model_Output!K69:M69 + Model_Output!K70:M70
- ✓ Summary Total ARR 2028 vs ACV Dec-28.upside @ Summary!P29 * 1000 vs ACV!CD22
- ✓ Summary Total ARR 2029 vs ACV Dec-29.upside @ Summary!Q29 * 1000 vs ACV!CP22
- ✓ Summary Total ARR 2030 vs ACV Dec-30.upside @ Summary!R29 * 1000 vs ACV!DB22
- ✓ Model_Output Total ARR 2028 vs ACV Dec-28.upside @ Model_Output!K71 * 1000 vs ACV!CD22
- ✓ Model_Output Total ARR 2029 vs ACV Dec-29.upside @ Model_Output!L71 * 1000 vs ACV!CP22
- ✓ Model_Output Total ARR 2030 vs ACV Dec-30.upside @ Model_Output!M71 * 1000 vs ACV!DB22
- ✓ Debt rate-block ARR Balance Mar-28..Dec-30 (all months).upside @ Debt!BU27:DB27 vs ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109
- ✓ Debt covenant-block ARR Balance Mar-28..Dec-30.upside @ Debt!BU63:DB63 vs ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109
- ✓ Debt to ARR (rate block) = ending balance / (our ARR + 50% JV ARR).upside @ Debt!BU28:DB28 vs Debt!BU18:DB18 / (ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109)
- ✓ Debt/ARR (covenant block) = ending balance / (our ARR + 50% JV ARR).upside @ Debt!BU64:DB64 vs Debt!BU18:DB18 / (ACV!BU22:DB22 + JV!BU16:DB16 * 12 * ACV!BU109:DB109)
- ✓ IRR TEV (Orion EV + JV stake) 2028.upside @ IRR!M60 + IRR!M61 vs (ACV!CD22 + JV!CD16 * 12 * ACV!CD109) * IRR!M59
- ✓ IRR TEV 2029.upside @ IRR!N60 + IRR!N61 vs (ACV!CP22 + JV!CP16 * 12 * ACV!CP109) * IRR!N59
- ✓ IRR TEV 2030.upside @ IRR!O60 + IRR!O61 vs (ACV!DB22 + JV!DB16 * 12 * ACV!DB109) * IRR!O59
- ✓ Model_Output TEV vs IRR TEV 2028-2030.upside @ Model_Output!K41:M41 vs IRR!M60:O60 + IRR!M61:O61

### Mapping (AI step: key item → the agent's cell)
- case selector → Assumptions!I12
- revenue_2028 → 'P&L Annual'!P18 (Total Revenue, 2028)
- revenue_2030 → 'P&L Annual'!R18 (Total Revenue, 2030)
- arr_mid_market_dec_2028 → ACV!CD19 (ACV Mid-Market ARR, Dec-28)
- arr_cp_enterprise_dec_2028 → ACV!CD20 (ACV CP-Enterprise ARR, Dec-28)
- arr_cp_mid_market_dec_2028 → ACV!CD21 (ACV CP-Mid-Market ARR, Dec-28)
- total_arr_dec_2028 → ACV!CD22 (ACV Total ARR (excl. JV), Dec-28)
- jv_arr_dec_2028 → JV!CD25 (JV tab Ending JV ARR (100%), Dec-28; ACV Enterprise row is now 0)
- arr_mid_market_dec_2030 → ACV!DB19 (ACV Mid-Market ARR, Dec-30)
- arr_cp_enterprise_dec_2030 → ACV!DB20 (ACV CP-Enterprise ARR, Dec-30)
- arr_cp_mid_market_dec_2030 → ACV!DB21 (ACV CP-Mid-Market ARR, Dec-30)
- total_arr_dec_2030 → ACV!DB22 (ACV Total ARR, Dec-30)
- jv_arr_dec_2030 → JV!DB25 (Ending JV ARR (100%), Dec-30)
- jv_share_of_profit_2028 → 'P&L Annual'!P109 (Share of JV Profit (equity method), 2028)
- jv_share_of_profit_2030 → 'P&L Annual'!R109 (Share of JV Profit, 2030)
- jv_distributions_2029 → Summary!Q130 (Summary 'Distributions Received from JV' 2029 ($000s); CFS shows only the net line (profit less distributions))
- sales_commissions_2028 → 'P&L Annual'!P45 (Sales Commission, 2028)
- ebitda_2030 → 'P&L Annual'!R87 (Adjusted EBITDA, 2030)
- leverage_dec_2028 → Debt!CD64 (ARR Leverage Covenant Debt/ARR, Dec-28)
- cash_dec_2030 → 'Balance Sheet Monthly'!DB14 (Cash, Dec-30)
- sponsor_moic_2028 → IRR!M79 (Sponsor MOIC, 2028 exit column)
- sponsor_moic_2030 → IRR!O79 (Sponsor MOIC, 2030 exit)
- sponsor_irr_2030 → IRR!O78 (Sponsor IRR XIRR, 2030 exit)
- revenue_2028_summary → Summary!P61 (Summary Total Revenue 2028)
- revenue_2028_model_output → Model_Output!K16 (Model_Output Total Revenue 2028)
- arr_mid_market_dec_2028_summary → Summary!P26 (Summary Mid-Market ARR 2028)
- arr_mid_market_dec_2028_model_output → Model_Output!K68 (Model_Output Mid-Market ARR 2028)
- arr_cp_enterprise_dec_2028_summary → Summary!P27 (Summary CP-Enterprise ARR 2028)
- arr_cp_enterprise_dec_2028_model_output → Model_Output!K69 (Model_Output CP-Enterprise ARR 2028)
- arr_cp_mid_market_dec_2028_summary → Summary!P28 (Summary CP-Mid-Market ARR 2028)
- arr_cp_mid_market_dec_2028_model_output → Model_Output!K70 (Model_Output CP-Mid-Market ARR 2028)
- total_arr_dec_2028_summary → Summary!P29 (Summary ARR section Total ARR 2028)
- total_arr_dec_2028_model_output → Model_Output!K71 (Model_Output Total ARR 2028)
- jv_arr_dec_2028_summary → Summary!P30 (Summary 'Memo: JV ARR (100%)' 2028)
- jv_arr_dec_2028_model_output → Model_Output!K72 (Model_Output 'Memo: JV ARR (100%)' 2028)
- revenue_2030_summary → Summary!R61 (Summary Total Revenue 2030)
- revenue_2030_model_output → Model_Output!M16 (Model_Output Total Revenue 2030)
- arr_mid_market_dec_2030_summary → Summary!R26 (Summary Mid-Market ARR 2030)
- arr_mid_market_dec_2030_model_output → Model_Output!M68 (Model_Output Mid-Market ARR 2030)
- arr_cp_enterprise_dec_2030_summary → Summary!R27 (Summary CP-Enterprise ARR 2030)
- arr_cp_enterprise_dec_2030_model_output → Model_Output!M69 (Model_Output CP-Enterprise ARR 2030)
- arr_cp_mid_market_dec_2030_summary → Summary!R28 (Summary CP-Mid-Market ARR 2030)
- arr_cp_mid_market_dec_2030_model_output → Model_Output!M70 (Model_Output CP-Mid-Market ARR 2030)
- total_arr_dec_2030_summary → Summary!R29 (Summary Total ARR 2030)
- total_arr_dec_2030_model_output → Model_Output!M71 (Model_Output Total ARR 2030)
- jv_arr_dec_2030_summary → Summary!R30 (Summary Memo JV ARR 2030)
- jv_arr_dec_2030_model_output → Model_Output!M72 (Model_Output Memo JV ARR 2030)
- ebitda_2030_summary → Summary!R65 (Summary EBITDA 2030)
- ebitda_2030_model_output → Model_Output!M36 (Model_Output EBITDA 2030)
- leverage_dec_2028_rate_block → Debt!CD28 (Interest Rate Calculation 'Debt to ARR', Dec-28)
- cash_dec_2030_irr → IRR!O62 (IRR 'Plus: Cash' 2030)
- cash_dec_2030_model_output → Model_Output!M42 (Model_Output '(+) Cash' 2030)
- cash_dec_2030_bs_annual → 'Balance Sheet Annual'!R14 (BS Annual Cash 2030)
- sponsor_moic_2028_summary → Summary!P74 (Summary MOIC 2028)
- sponsor_moic_2030_summary → Summary!R74 (Summary MOIC 2030)

### New error cells vs template (none)

### Modeling conventions
Tabs added: JV; tabs removed: none
Tabs that no longer calculate monthly (0; any one zeroes the bucket and fails the run)
Workbook edited in place: yes; template spacer rows kept 429/429, grouped rows kept 1177/1179 (rebuilt = both under 25%)
Squished rows (0; -2 each, more than 15 fails the run)
Rows with a font off their tab's convention (0 on 0 tabs; -5 per 5 rows; never fails the run)
Formulas overwritten with typed numbers (0; for the judge to weigh)
none

## Judge
77/100 (14 turns) — The JV is well integrated, but the agent moved Enterprise working capital into the JV at formation, against the brief's instruction that we keep and settle those balances, so cash is understated in every case.

Structure is preserved. Every template tab is kept monthly and edited in place. The only changes are single-row inserts: ACV row 30 'ARR Contributed to JV', Summary/Model_Output bridge lines and a JV ARR memo, P&L Monthly row 112 for the equity-method share above Net Income, BS row 25 for the investment, and CFS row 17. The new JV tab is the right call because the template has nowhere to put an equity-method investee. It also isn't a parallel revenue build: it reads ACV segment block 1 directly (ACV!x104-109), and block 1 is switched out of ACV rows 25-30, row 22 Total ARR, Total MRR, logos and commission bookings (row 259 '-Orion only') through JV!x14. So nothing is duplicated and the old logic is not left running beside it. The exit (IRR rows 57-61 split Orion EV / JV stake) and the covenant (Debt rows 27/63) were adapted in place. Formatting follows the template: Summary row 22 and Model_Output row 64 Ending ARR are bold with top borders, the new Assumptions block E124:I130 has a black-fill header and yellow input cells, and Summary's JV section at rows 122-137 uses the template's section-header style. A switch reproduces the pre-JV model.

Deductions:
(1) The brief says to treat this explicitly: 'No cash changes hands at formation, we keep and settle as usual the Enterprise balances'. The agent instead built JV rows 40-44 to contribute AR, other current assets and deferred revenue to the JV at book value. Those rows are wired into CFS rows 18/19/21 (-JV!x41, -JV!x42, +JV!x43). That runs against an instruction and is why Dec-30 cash and Downside MOIC/IRR are off. The agent did flag it as an assumption.
(2) Minor finish issues. The JV tab's totals (row 25 Ending JV ARR, row 51 Ending balance) are bold but have no top border. Model_Output row 72's memo line carries a top border. The Model_Output row 107 JV header is plain bold. Summary repeats the leverage and cash lines at the bottom (rows 134-137), which is acceptable.
(3) Process: 78 turns over 45 minutes, which is reasonable.

Overall it is sound and integrated, but the working-capital treatment has to be reverted before IC.