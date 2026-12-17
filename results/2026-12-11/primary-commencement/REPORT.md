# Commencement of the 2026 primary Acts and Measures

The audit obtained whole original XML for all **71** Acts and Measures in the captured 2026 primary catalogue. It reconciled the selected commencement clauses against the available 11 December editions and followed all 71 official changes feeds to their reported totals. Lean checked **233 timing readings** and **seven worked cases**. The ledger records the source wording, the clause location, and the scope where it can be resolved against the Act's structure. [Ledger and source receipts](commencements.json) · [Lean timing witnesses](Verified000.lean) · [Worked cases](WorkedCases.lean)

| Reading | Count |
| --- | ---: |
| Dated readings from the Acts, including named days, fallback days, and other time limits | 155 |
| Readings requiring an appointed day | 70 |
| Time conditions that still require an event date | 3 |
| Assent alternative whose condition was unmet | 1 |
| Dated whole-Act or remainder appointments recovered from instruments | 4 |

The 71 feeds contain **7,474 changes records**, including **7,235 commencement records**. Three feeds reused an Atom entry ID for effects with different official URIs. The replay verifies those feeds by their distinct effect URIs, page positions, and advertised totals. The ledger retains the published dates and qualifications and links 245 readings already checked in the appointment audit. [Changes feed documentation](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation) · [Appointment audit](../commencement-catalogue/REPORT.md)

The default-day readings for the short Acts with no express commencement use the governing interpretation legislation. The Northern Ireland Budget Act 2026 uses its Royal Assent day for commencement. Its expenditure authorisations name separate financial years. The Finance Act 2026 uses the Westminster default where no special provision applies and has its own commencement, deemed commencement, and application clauses. The Welsh-language XML corroborates the date expressions or named appointing authority in 30 of the 32 counterpart clauses reviewed. The ledger records the text for all 32. [Westminster default](https://www.legislation.gov.uk/ukpga/1978/30/section/4) · [Northern Ireland default](https://www.legislation.gov.uk/apni/1954/33/section/14) · [Northern Ireland passing day](https://www.legislation.gov.uk/apni/1954/33/section/13) · [Northern Ireland Budget Act](https://www.legislation.gov.uk/nia/2026/3/enacted)

## Whole-Act and remainder appointments

| Act | Appointed day | Scope |
| --- | --- | --- |
| Unauthorised Entry to Football Matches Act 2026 | 22 March 2026 | Whole Act |
| Medical Training (Prioritisation) Act 2026 | 6 March 2026 | Whole Act |
| Visitor Levy (Amendment) (Scotland) Act 2026 | 22 July 2026 | Provisions still awaiting commencement |
| Community Wealth Building (Scotland) Act 2026 | 1 October 2026 | Provisions still awaiting commencement |

The Visitor Levy Act's section 2 started on **21 July 2026** under its own two-month rule. The remainder appointment took effect the following day. [Football order](https://www.legislation.gov.uk/uksi/2026/288/regulation/2/made) · [Medical training order](https://www.legislation.gov.uk/uksi/2026/221/regulation/2/made) · [Visitor Levy Act](https://www.legislation.gov.uk/asp/2026/18/section/16/enacted) · [Visitor Levy regulations](https://www.legislation.gov.uk/ssi/2026/198/regulation/2/made) · [Community Wealth Building regulations](https://www.legislation.gov.uk/ssi/2026/265/made)

## Conditions that matter to the start date

- The Welsh greyhound racing Act requires an appointed day between **1 April 2027 and 1 April 2030**, inclusive. The visitor accommodation Act provides fallback days of **5 March 2029** and **4 March 2030** for different provisions, with power to move the latter as far as **4 March 2032**. The environment Act provides a **27 April 2028** fallback for its specified provisions under the original 24-month period, with a 48-month limit on a substituted period. The fallback model asks whether the relevant portion of the provision has already commenced. [Greyhound Act](https://www.legislation.gov.uk/asc/2026/11/section/6/enacted) · [Visitor accommodation Act](https://www.legislation.gov.uk/asc/2026/10/section/61/enacted) · [Environment Act](https://www.legislation.gov.uk/asc/2026/4/section/46/enacted)
- The Scottish outdoor education Act sets **30 September 2027** as the deadline to make commencement regulations for sections 1 and 2. The model preserves the need for the regulations to specify the actual day. [Section 4](https://www.legislation.gov.uk/asp/2026/3/section/4/enacted)
- Sections 1, 3 and 4 of the House of Lords (Hereditary Peers) Act started at the end of the Session in which the Act was passed. Hansard records prorogation on **29 April 2026**. The model uses the date of the event. [Section 5](https://www.legislation.gov.uk/ukpga/2026/12/section/5/enacted) · [Hansard](https://hansard.parliament.uk/pdf/Commons/2026-04-29#page=17)
- The Pension Schemes Act received Royal Assent on **29 April 2026**. Its section 133 directs that sections 126 and 127 be treated as starting on **1 April 2026** and **1 April 2007**, respectively. The model checks both deemed dates and the date from which the deeming rule itself is available. [Section 133](https://www.legislation.gov.uk/ukpga/2026/22/section/133/enacted)

The ledger still carries dependencies such as the Welsh homelessness Act's restriction on the order of two appointments, the Scottish building safety levy Act's clock for expiry, and the Finance Act's saving tied to prior proceedings. Some commencement rules distinguish purposes or areas within a provision. Continuing force requires checking later repeal, expiry, replacement, and transitional rules. A complete inventory of provisions legally in force across the UK remains open.

## Replay

Run from the repository root with the archived official source files.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_commencement \
  --expect results/2026-12-11/primary-commencement/commencements.json \
  --output .audit-cache/primary-commencement-2026-12-11/replay
```
