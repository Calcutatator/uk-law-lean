# Assimilated law catalogue and financial revocation

We checked all **6,921 entries** in the Department for Business and Trade's final catalogue. Lean verified the counts of each label and of rows carrying the same financial-revocation note. The five status totals agree with the Government's report for 23 June 2026. The catalogue excludes legislation made by devolved legislatures and governments. [Dashboard and scope](https://www.gov.uk/government/publications/retained-eu-law-dashboard) · [Parliamentary report, Table 1](https://assets.publishing.service.gov.uk/media/6a54b938c3d64d94cacab81a/assimilated_law_parliamentary_report_december_2025_to_june_2026.pdf#page=13)

| Catalogue label | Entries | Entries with the financial-revocation note |
| --- | ---: | ---: |
| Unchanged | 4,221 | 349 |
| Amended | 929 | 0 |
| Repealed | 1,634 | 2 |
| Replaced | 62 | 0 |
| Expired | 75 | 0 |
| Total | 6,921 | 351 |

The report says that 350 financial-services items fall within its unchanged category and are due for revocation. In the CSV, the standard note about revocation subject to commencement appears in 349 unchanged entries and two entries marked repealed. The two are the Capital Requirements Regulation and the European Market Infrastructure Regulation. Both rows give 1 January 2026 as the recorded change date. The note count compares one phrase and leaves open how the report identified its 350 items. A single status can obscure phased changes. For example, an order brought the revocation of specified Capital Requirements Regulation provisions into force on 1 January 2026. Another order appoints 1 January 2027 for further provisions. [CSV](https://assets.publishing.service.gov.uk/media/6a55eabd1228eb26a4cab8d9/reul_dashboard_update_december_2025_June_2026.csv) · [S.I. 2025/873, regulation 4](https://www.legislation.gov.uk/uksi/2025/873/regulation/4) · [S.I. 2026/174, regulation 2](https://www.legislation.gov.uk/uksi/2026/174/regulation/2/made)

A comparison against the 587 rows in the 2023 sunset schedule found 228 unique complete-title matches and 359 rows without a complete-title match. The comparison normalizes case, whitespace, Unicode and trailing periods. It preserves the schedule's published identifiers, where available. A missing title match leaves open whether the same item appears under different wording. [Sunset schedule audit](../REPORT.md) · [Title crosswalk](schedule-crosswalk.jsonl.gz)

The financial-services follow-up matches 55 of the 351 records with that note to an entry in the reviewed appointment orders. It checks all 29 revocation stages in that series. [Financial-services follow-up](../financial-revocation/REPORT.md)

## What the December order revokes

The official title search returned 17 commencement instruments, including the amendment to the No. 10 regulations. We saved a receipt for each original. The provision-level check covers regulation 2 of the No. 16 regulations. It appoints **1 January 2027** for the revocation of **Part 5** of S.I. 2019/335. Section 1(4) preserves the effect of prior amendments to other legislation as those amendments had effect immediately before revocation. [Section 1](https://www.legislation.gov.uk/ukpga/2023/29/section/1) · [Schedule 1, Part 2](https://www.legislation.gov.uk/ukpga/2023/29/schedule/1/part/2) · [S.I. 2026/1266](https://www.legislation.gov.uk/uksi/2026/1266/made)

The Lean model checks the effect attributable to this order on 11 December 2026 and on the appointed day. It checks all six regulations in Part 5, a neighbouring Part and the scope of the change to the instrument as a whole. Both the 11 December and the future-dated 1 January XML returned text for regulations 79–84 when captured for this review. Their appearance in dated XML alone cannot establish that they apply on that date. [Lean model](../../../../UKLaw/Legislation/AssimilatedLawCatalogue.lean) · [Source and proof receipts](coverage.json)

## Replay

The ledger preserves dashboard labels, recorded dates and explanatory notes. The Lean proofs check the two counts for each label in each batch of the parsed ledger. The title join and extraction from the official documents are performed in Python. Wider financial-services commencement, savings and legal application require their own provision-level review.

[Dashboard ledger](dashboard-ledger.jsonl.gz) · [Source and proof receipts](coverage.json)

~~~bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.reul_dashboard
~~~

Add `--download` to obtain missing files from the public sources. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
