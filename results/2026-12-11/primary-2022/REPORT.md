# 2022 Acts and Measures in Lean

The official 2022 catalogue contains 93 primary registrations. The audit verified a whole original, a whole revised edition dated 11 December 2026, and a complete changes feed for each. The 9,526 effects cite 138 appointing instruments. The audit captured the original for each instrument and complete changes feeds with 116 records. The capture also covers the original and dated Welsh-language editions of both Senedd Acts. [Source capture](source-capture.json) · [Source coverage](source-coverage.json) · [Order changes](order-changes.json) · [Welsh editions](welsh-editions.json)

## Provision commencement and later effects

Lean checked 367 proof files for 40,162 provision addresses across England, Wales, Scotland and Northern Ireland. The 160,648 provision–territory rows include the following readings. [Coverage and proof receipts](coverage.json) · [Territorial ledger](lifecycle.jsonl.gz) · [Effects ledger](changes.jsonl.gz)

| Commencement reading | Provision–territory rows |
| --- | ---: |
| Whole provision started on a verified day | 29,260 |
| Whole provision started by a verified day | 7,464 |
| Whole commencement authority needs further review | 70,434 |
| Remainder appointment scheduled | 54 |
| Extent unresolved | 1,740 |
| Outside published extent | 51,696 |

Of the 36,724 rows with a whole commencement date or bound, 21,994 still have later effects to review. The other 14,730 have a verified start and no applicable ending located in the evidence reviewed. Eight commencement instruments have later effects that need further review. A complete inventory of continuing legal application remains open. [Coverage and proof receipts](coverage.json)

Section 16 of the Nuclear Energy (Financing) Act 2022 started at Royal Assent on 31 March. Section 44(2)(b) excludes it from the later general start for Part 2. Section 44(2)(d) includes the Schedule in the later start for section 42. The correction resolves the initially conflicting readings at 18 section 16 addresses in each of England, Wales and Scotland. The updated receipts record 201 freshly compiled proof files and 166 byte-identical files from the original kernel run. [Commencement section](https://www.legislation.gov.uk/ukpga/2022/15/section/44) · [Kernel replay receipt](incremental-kernel.json)

The Police, Crime, Sentencing and Courts Act 2022 section 97 appointment applies to Scotland. Sections 91 to 96 and Schedules 9 and 10 were appointed for England, Wales and Scotland by the neighbouring clause. Both dates are 30 November 2022. [S.I. 2022/1187, regulations 3 and 4](https://www.legislation.gov.uk/uksi/2022/1187/made)

## Confirmed wording and commencement publication discrepancies

The Nuclear Energy (Financing) Act 2022 King's Printer text and dated XML both repeat **Act** in section 44(1)(c). A separate short-title error appears in the current Energy Act 2004 section 170(1). The 2022 amendment used the correct short title. The 2023 amendment quoted **Finance** in both the text it sought to replace and its replacement. The audit verifies the resulting wording in three dated editions of the receiving provision. [2022 King's Printer text, PDF page 40](https://www.legislation.gov.uk/ukpga/2022/15/pdfs/ukpga_20220015_en.pdf#page=40) · [2023 amendment](https://www.legislation.gov.uk/ukpga/2023/52/section/47/enacted) · [Dated receiving provision](https://www.legislation.gov.uk/ukpga/2004/20/section/170/2026-12-11) · [Source receipt](commencement-publication.json)

The effects feed attributes **28 April 2022** to 24 paragraphs of Building Safety Act 2022 Schedule 11 under section 170(3)(d). That clause starts section 146 and Schedule 11 after two months beginning with Royal Assent, giving **28 June 2022**. The Royal Assent rule for early regulation-making in section 170(2) covers Parts 2 and 4. The construction-products provisions are in Part 5. [Commencement section](https://www.legislation.gov.uk/ukpga/2022/30/section/170) · [Section 146 and annotation](https://www.legislation.gov.uk/ukpga/2022/30/section/146) · [Effects and source receipt](commencement-publication.json)

The Nuclear Energy (Financing) Act 2022 effects feed gives **1 June 2022** for 26 entries attributed to section 44(2)(a), (b) and (d). Applying Parliamentary Counsel's rule for a period beginning with a day, two months from **31 March** expire at the end of **30 May**, giving a **31 May** commencement. The Lean proof checks that calendar calculation against the published dates. [Section 44(2)](https://www.legislation.gov.uk/ukpga/2022/15/section/44) · [Parliamentary Counsel’s guidance, paragraph 8.1.19](https://www.gov.uk/government/publications/drafting-bills-for-parliament/2024-03-19-drafting-guidance) · [Source receipt](commencement-publication.json) · [Lean witnesses](CommencementPublication.lean)

## Northern Ireland Royal Assent dates

The enacted and dated XML for the Support for Mortgage Interest etc (Security for Loans) Act and the General Teaching Council (Directions) Act both give **22 June 2022** in their enactment metadata. The Northern Ireland Assembly’s register, the original printed Acts and the displayed XML preambles give **6 June 2022**. Section 2(1) of each Act starts it on the following day. Lean checks the resulting date of **7 June 2022**, which the official changes feeds also record for both sections of each Act. Using the machine-readable date would yield **23 June 2022**. The cohort evaluator uses the independently verified date for these two Acts when supplied with the assent receipt. [Assembly register](https://www.niassembly.gov.uk/assembly-business/legislation/2017-2022-mandate/2017---2022-mandate-acts/) · [Mortgage interest Act print, PDF page 5](https://www.legislation.gov.uk/nia/2022/28/pdfs/nia_20220028_en.pdf#page=5) · [Teaching Council Act print, PDF page 5](https://www.legislation.gov.uk/nia/2022/29/pdfs/nia_20220029_en.pdf#page=5) · [Source receipt](assent-sources.json) · [Lean witnesses](NorthernIrelandAssent.lean)

## Leasehold Reform (Ground Rent) Act 2022

Lean checks which leases are regulated, including the terms on which a surrender and regrant can qualify without a premium. The general start is 30 June 2022. The start for leases setting a minimum occupant age of at least 55 is 1 April 2023. A grant pursuant to a binding contract made before the relevant day is excluded. The contract test disregards an option or right of first refusal on its own. [Sections 1 and 25](https://www.legislation.gov.uk/ukpga/2022/1/2026-12-11) · [Commencement regulations](https://www.legislation.gov.uk/uksi/2022/694/made)

The permitted rent is normally one peppercorn per year. For relevant shared ownership leases, the model attributes undivided rent to the landlord’s share. A qualifying replacement uses a cap based on the original rent until the original term would have ended. The peppercorn limit then applies to the whole rent, or to the tenant’s share alone for a relevant shared ownership lease. The model checks the community land trust definition inserted on 20 September 2023 and the 28-day refund period for a payment of prohibited rent. It accepts case evidence about the terms, history and amounts of a particular lease. [Sections 2 to 6](https://www.legislation.gov.uk/ukpga/2022/1/2026-12-11) · [Amending schedule](https://www.legislation.gov.uk/ukpga/2023/36/schedule/5/paragraph/49) · [Amendment commencement](https://www.legislation.gov.uk/uksi/2023/1001/regulation/2/made)

The enforcement model checks the £500 to £30,000 bounds for a single lease, the combined bounds for multiple leases, and the bar on penalising a breach already penalised by another authority. It checks the earlier of the six-year breach and six-month evidential deadlines for notice, the representations period, the separate authority and tribunal refund routes, and the statutory cap on recovery interest. [Section 9](https://www.legislation.gov.uk/ukpga/2022/1/section/9) · [Enforcement procedure](https://www.legislation.gov.uk/ukpga/2022/1/schedule) · [Lean model](../../../UKLaw/Legislation/GroundRent.lean) · [Source and proof receipt](ground-rent-sources.json) · [Lean witnesses](GroundRent.lean)

## Building Safety Act 2022 and defective premises

Sections 134 and 135 started on 28 June 2022. The audit matched the enacted insertions to section 2A of the Defective Premises Act 1972 and section 4B of the Limitation Act 1980 in their dated editions. Lean checks the duty for work providing a dwelling and the new duty for qualifying work on existing buildings completed after commencement. It models the work standard, the qualified instructions defence and deemed accrual after original completion or qualifying repair work. Under *URS v BDW*, a developer who orders the construction of a dwelling can be owed the section 1 duty. [Building Safety Act 2022 ss. 134–135](https://www.legislation.gov.uk/ukpga/2022/30/section/134) · [Defective Premises Act 1972](https://www.legislation.gov.uk/ukpga/1972/35/2026-12-11) · [URS v BDW, paras. 139–159](https://www.supremecourt.uk/cases/judgments/uksc-2023-0110)

The limitation model checks the ordinary 15-year period, the 30-year period for pre-commencement section 1 entitlements and the one-year window for cases whose 30-year period would expire during it. A settlement or final ruling before the reform is preserved. On a revived direct claim, the court must dismiss as to a defendant when necessary to protect that defendant's Convention rights. The model accepts case evidence about any applicable Limitation Act adjustment and distinguishes accrual during a day from accrual at its beginning. The dated text of Building Act 1984 section 38 records an earlier start for specified purposes. A claim under that route requires evidence that its actionable provision has commenced. [Limitation Act 1980 s. 4B](https://www.legislation.gov.uk/ukpga/1980/58/section/4B/2026-12-11) · [Building Safety Act 2022 s. 135](https://www.legislation.gov.uk/ukpga/2022/30/section/135/2026-12-11) · [Building Act 1984 s. 38](https://www.legislation.gov.uk/ukpga/1984/55/section/38/2026-12-11) · [Matthew v Sedman](https://www.supremecourt.uk/cases/uksc-2019-0080)

The extended section 1 period can determine whether a premises claim was time-barred at the time of a repair in related negligence or contribution proceedings. A compensatory repair in kind can trigger the contribution right. Lean checks the ordinary two-year contribution clock and the need for same-damage liability. The case checks use illustrative dates for those boundaries. [URS v BDW, paras. 120–125, 225–237 and 263–266](https://www.supremecourt.uk/cases/judgments/uksc-2023-0110) · [Lean model](../../../UKLaw/Legislation/BuildingDefects.lean) · [Source and proof receipt](building-defect-sources.json) · [Lean witnesses](BuildingDefectCases.lean)

## Replay

Use the archived official XML in `.audit-cache`. The receipts contain the source URLs and fingerprints.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2022/source-capture.json \
  --order-changes results/2026-12-11/primary-2022/order-changes.json \
  --welsh-editions results/2026-12-11/primary-2022/welsh-editions.json \
  --events results/2026-12-11/primary-2022/assent-sources.json \
  --expect results/2026-12-11/primary-2022/coverage.json \
  --output .audit-cache/primary-cohorts/2022/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_2022_publication \
  --expect results/2026-12-11/primary-2022/commencement-publication.json \
  --output .audit-cache/primary-cohorts/2022/findings/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ground_rent \
  --capture results/2026-12-11/primary-2022/primary-sources.json \
  --expect results/2026-12-11/primary-2022/ground-rent-sources.json \
  --output .audit-cache/primary-cohorts/2022/ground-rent/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.northern_ireland_2022_assent \
  --expect results/2026-12-11/primary-2022/assent-sources.json \
  --output .audit-cache/primary-cohorts/2022/assent/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.building_defects \
  --expect results/2026-12-11/primary-2022/building-defect-sources.json \
  --output .audit-cache/primary-cohorts/2022/building-safety/replay
```
