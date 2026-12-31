The Calder JV is now in `Orion Model External (10.8).xlsx`. The workbook recalculates with no new errors, the balance sheet balances every month, and the ARR bridge on both IC tabs (Summary and Model_Output) ends at our total ARR every year.

### IC numbers ($000 unless noted)

| | 2028 / Dec-28 | 2030 / Dec-30 |
|---|---|---|
| Our revenue | 2,110.4 | 2,779.8 |
| Enterprise ARR (direct, now in the JV) | 0.0 | 0.0 |
| Mid-Market ARR | 615.6 | 778.3 |
| Channel Partner – Enterprise ARR | 198.3 | 296.8 |
| Channel Partner – Mid-Market ARR | 1,443.4 | 1,895.4 |
| **Our total ARR** | **2,257.3** | **2,970.5** |
| JV ARR (100%) | 273.4 | 361.1 |
| Our share of JV profit | 69.8 | 92.9 |
| Sales commissions | 17.6 | |
| EBITDA (excludes our JV share) | | 514.5 |
| Leverage (term loan ÷ our ARR + 50% of JV ARR) | 1.56x, against the 2.00x covenant | |
| Cash | | 2,193.1 |
| Sponsor MOIC | 1.82x (2028 exit) | 2.84x (2030 exit) |
| Sponsor IRR | | 29.8% (2030 exit) |

Distributions we receive in 2029 total **78.0** (Q4-28 profit through Q3-29 profit).

**Where it lives:**
- **New `JV` tab (after ACV):** the JV's inputs (formation date, our 50%, 45% costs, 0% tax, 100% payout), its ARR bridge, P&L and distributions, and our equity-method investment balance.
- **Links into the model:**
  - **ACV:** our ARR and new bookings (so commissions) exclude direct Enterprise from Jan-28.
  - **P&L:** our share of JV profit sits below tax.
  - **Cash flow:** it's taken out as non-cash and the distributions are added back in.
  - **Balance sheet:** the investment in the JV is a new asset.
  - **Debt:** the covenant uses our ARR plus 50% of the JV's.
  - **IRR:** exit value is our ARR × 5.5 plus 50% of JV ARR × 5.5.
  - **IC tabs:** the new lines are added and both bridges have a "Contributed to Calder JV" line (–235.4 in 2028).

### Decisions you should know about
- **The bridges didn't tie before I started.** Breaks in the 2023–25 actual monthly roll-forward left the annual bridge $114k short of total ARR. I added an "Actuals roll-forward true-up" line, which is zero in all projection years. Summary's old "Total EV" line had been using that understated bridge figure; it now matches the IRR tab.
- **Enterprise balances at 31 Dec 2027:** receivables, other current assets and deferred revenue now follow our own revenue. The Enterprise portion is therefore collected or settled in January 2028, adding about +$51k to that month's operating cash flow. Nothing moves to the JV.
- **Investment starts at zero:** no cash at formation and no separate book value for the contributed business. Goodwill is unchanged; I did not allocate or impair any of it.
- **Q4-2030 JV profit is paid in January 2031,** after the model ends. Our $24.4k share is still in the investment balance at Dec-30, so it is not in exit cash. Following your buyer method, it isn't valued separately either.

### Existing issues I left alone
- The model has no cash interest in the P&L or cash flow. Only the PIK accrues to the loan, and the interest-paid line on the Debt tab isn't linked anywhere.
- State tax is charged on EBIT even when EBIT is negative, so 2028 shows a $3.6k tax credit.
- On the Cash Flow Annual tab, 2028 opening cash (1,375k) doesn't match the balance sheet (1,259k). The monthly statements are fine.

The original file is backed up at `/app/.tmp/claude-0/-app/f60a2a3d-a68e-4e74-8e6a-ed91c13e98f6/scratchpad/original_backup.xlsx`.
