The by-office re-cut is in `Proton Accounting Model.xlsx`, and the model calculates cleanly in all three cases. The Base case moves up materially, mainly because the sponsor's office plan has more new clients than the model's firm plan did.

**Base case, before → after**

| | Before | After |
|---|---|---|
| FY31 organic net fee revenue ($000s) | 45,304 | 48,213 |
| FY31 Adjusted EBITDA ($000s) | 12,048 | 14,672 |
| FY31 occupancy ($000s) | 1,446 | 1,571 |
| Sponsor MOIC / IRR (FY31 exit) | 2.21x / 17.2% | 2.72x / 22.1% |
| FY31 net debt / EBITDA | 1.0x | 0.5x |

FY31 share of revenue by office: Sacramento 59%, Fresno 24%, Reno 17%.

**Things to raise before this goes to IC**
- **The office plan is bigger than the firm plan.** Summed across offices, Tax and Audit new clients are about 30% above the model's firm plan (Tax FY27: 603 vs 464). Client Accounting Services and Advisory match. This difference drives the uplift above, so check it's intended.
- **Capacity now binds.** Hiring is unchanged, as you asked. Hours the firm can't staff rise from 645 to 5,611 a year by FY31, and that revenue is lost. The existing "REVIEW" flag on Summary covers this.
- **The office Lender case is much harsher.** Its new-client numbers are about 60% of Base, against 85% in the old firm Lender case. Lender now returns 0.71x (−6.6% IRR) and cash goes negative, so the model check shows ERROR in that case. The old Lender case was about 1.0x; that figure comes from LibreOffice and is only approximate, because its balance sheet didn't fully converge. Upside is 3.95x with no errors.
- **Occupancy steps up in FY27.** The three offices actually hold 29,600 sq ft, while the old firm-wide rate of 202 sq ft per employee implied about 26,200.
- **The charts are gone.** The automatic recalculate-and-save after each change deletes the two Summary charts and the two cell comments from the file; my own saves kept them. I wrote the Opex comment (the hardcoded rebranding cost at T22) into a note on Opex. The Revenue S45 comment no longer applies, because that hardcode is gone. The two charts need re-adding in Excel.

**What I changed**
- **Inputs:** new rows 242–419 hold each office's clients at 1 July 2026, the offices' professionals, space and rent, the three municipal wins with their December 2026 date, and the office plan by case. The old firm-level new-client, retention and rate-increase drivers are now calculated from the office build, and their unused case rows are cleared.
- **New "Office Revenue" tab:** a build for each line and office from July 2026, plus checks that it ties to the firm totals. Hours per client, realization, seasonality and the June 2026 rates stay firm-wide. The firm Revenue tab now adds up the offices; history is unchanged. One capacity test still applies to all the work.
- **Sacramento audit:** the plan includes the three municipal clients. I book all three in the December 2026 quarter and spread the rest of the year by the model's seasonality. This replaces a hardcoded 9 at Revenue S45 whose comment said the wins were "on top of plan", which would have counted them twice.
- **Opex:** occupancy by office uses each office's space and rent. Space per employee and rent move at the model's rates. New hires join offices in proportion to professionals at 30 June 2026, and departures follow firm attrition. I counted support staff as people in each office's space, as the model already does.
- **Summary (IC page):** a new section covers revenue by office and line, each office's share, active clients by office and line, and occupancy by office. The firm totals are as before, and two new tie-out checks both show OK.

**Existing errors in the model**
- **Fixed:**
  - Summary's FY24 lost clients missed a quarter, so ending clients didn't match active clients.
  - "Organic growth" on Summary was total growth including acquisitions.
  - The Tax and Audit rate-increase links on Revenue were swapped; the office build now replaces them.
- **Left as is:** Payroll services revenue appears on the income statement but isn't included in total net revenue.
