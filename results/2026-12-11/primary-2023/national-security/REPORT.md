# National Security Act 2023

The [Act as passed](https://www.legislation.gov.uk/ukpga/2023/32/enacted) and the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2023/32/2026-12-11) were compared at every ledger address. The 2023 ledger and the consolidated territory profiles agree on 10,092 open address and territory pairs, all without located whole authority. This review gives 9,600 exact whole starts and 8 upper bounds, and leaves 484 pairs open. No pair is excluded on extent. Each new date keeps the annual flag for reported later effects. These are historical start dates. They say nothing about current force, savings or the number of provisions in force.

| Day | Reading | Pairs |
| --- | --- | ---: |
| 2023-12-20 | exact | 7,836 |
| 2025-07-01 | exact | 888 |
| 2026-06-29 | upper bound | 8 |
| 2026-06-29 | exact | 28 |
| 2026-07-08 | exact | 824 |
| 2026-07-17 | exact | 24 |

## Appointments relied on

* [Section 100](https://www.legislation.gov.uk/ukpga/2023/32/section/100/enacted) leaves everything except sections 95 to 102 to regulations, which may differ by purpose or area. [Section 98](https://www.legislation.gov.uk/ukpga/2023/32/section/98/enacted) extends the Act to the whole United Kingdom. Under subsection (2), an amendment takes the extent of the provision it amends. The 11 December 2026 edition marks every reviewed address E+W+S+N.I.
* [SI 2023/1272](https://www.legislation.gov.uk/uksi/2023/1272/made), regulation 2(a) to (c), brings Parts 1, 2 and 3 into force on 20 December 2023 without any purpose limit. [SI 2025/674](https://www.legislation.gov.uk/uksi/2025/674/made), regulation 2, does the same for Part 4 on 1 July 2025. Neither instrument has been amended.
* Schedules 1 to 15 have no appointment of their own. Each is introduced by a section in Part 1, 2 or 4: sections 16, 23 to 27, 39, 43, 51, 54, 57, 58, 66, 70 and 73. The reader checks each schedule heading, the introducing section and the Part boundaries. It also requires the official effects feed to record every paragraph of each schedule as wholly in force on the same day under the same regulation, 228 paragraph entries in all.

## Later insertions

Inserted text takes the start of the provision that inserted it. Each inserted unit was compared with the instrument's text and with the 11 December 2026 edition.

* The [National Security (State Threats) Act 2026](https://www.legislation.gov.uk/ukpga/2026/24/enacted) came into force on Royal Assent, 8 July 2026, under section 7(1). Sections 1 to 3 and 5 and paragraph 24 of its Schedule insert sections 17A to 17C and 33A to 33H, section 33(3)(a)(viii) to (x) and (5), and section 96(4)(ba), (6)(za) and (6A) to (6C). Section 6 gives the same UK extent.
* [Section 232(2) of the Crime and Policing Act 2026](https://www.legislation.gov.uk/ukpga/2026/20/section/232/enacted) inserts Schedule 7 paragraph 7(1)(za), (zb) and (1A). Section 255(3)(i) starts it at the end of two months beginning with Royal Assent on 29 April 2026, so on 29 June 2026. Section 254(2)(z10) extends Part 15, which contains section 232, to the whole United Kingdom. Paragraph 7 and paragraph 7(1) get only an upper bound of 29 June 2026, because their present text combines words from 2023 and 2026. Paragraph 7(1)(a) and 7(2) only lost words, so their remaining text keeps 20 December 2023.
* [SI 2026/847](https://www.legislation.gov.uk/uksi/2026/847/made), made on 16 July 2026, inserts Schedule 6A from the following day, 17 July 2026, and extends to the whole United Kingdom.

## Still open

* 400 pairs: sections 84 to 91 and Schedule 16. The feed records only the general power in section 100(1) for them, and the 11 December 2026 edition shows them as prospective. Section 92 has its own appointment.
* 72 pairs: the amendments in Schedule 1 Part 2. Under section 98(2) each takes the extent of the provision it amends. Paragraph 1 amends the Electoral Law Act (Northern Ireland) 1962, so it is dated for Northern Ireland only. Paragraphs 2 and 3 amend the Representation of the People Act 1983 and the Political Parties, Elections and Referendums Act 2000. Their extent was not checked against those Acts, so they stay open. Schedule 1 as a whole contains them, so it stays open as well.
* 12 pairs: Schedule 7, paragraph 8 and paragraph 8(4). Section 239(6) to (8) of the Crime and Policing Act 2026 inserts text there, but the feed gives no commencement date and the edition does not show the text. No bound covers the whole address.

## Checks

Python reads 17 cached XML captures, listed with hashes in `coverage.json`, and the official changes feed with its 677 commencement entries. It requires each dated original address to match the enacted text, or to differ only by the reviewed omissions and insertions (identical: 2,185, insertionParent: 2, omissionOnly: 2, verifiedInsertion: 219 distinct addresses). Each dated pair must be shown as current wording for its territory. Lean checks the start reading for all 96 address classes and territories, using the shared lifecycle rules. It also reconciles the counts.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.national_security_2023 --expect results/2026-12-11/primary-2023/national-security --output .audit-cache/national-security-2023/replay
```
