# 2019 Acts and Measures in Lean

The audit matched and verified the original and dated revised texts of all 53 primary registrations in the official 2019 catalogue. These include 31 UK Public General Acts, 17 Scottish Parliament Acts, four Acts of the National Assembly for Wales and one Church Measure. It verified 2,356 entries in 53 complete changes feeds and eight Welsh-language editions across the Assembly Acts. The feeds cite 80 commencement instruments. [Source coverage](source-coverage.json) · [Capture manifest](edition-capture.json) · [Welsh editions](welsh-editions.json)

Lean checked 93 timing readings, including 53 dated commencement readings, three deemed starts, 28 delegated appointments and nine passages that still need interpretation. The replay compares the original timing clauses with their dated editions. Three Welsh Acts fall under the earlier interpretation regime. The Legislation (Wales) Act 2019 applies its own Part 2 to itself. For other Welsh Acts Part 2 applies to Acts that received Royal Assent on or after 1 January 2020. [Timing and proof receipts](primary-timing/coverage.json) · [Legislation (Wales) Act 2019, section 3](https://www.legislation.gov.uk/anaw/2019/4/section/3/2019-10-11)

The audit verified all 80 original commencement instruments cited in the Act changes feeds, and all 80 complete instrument changes feeds, which contain 40 effects. [Capture with original instruments](source-capture.json) · [Instrument changes](order-changes.json)

## Provision assessment

The audit assessed **17,441 provision addresses** across the 53 registrations. Lean checked 87 proof files. The ledger records a result for each UK territory at each address. [Coverage and proof receipts](coverage.json) · [Lifecycle ledger](lifecycle.jsonl.gz)

| Commencement finding on 11 December 2026 | Provision–territory rows |
| --- | ---: |
| Whole commencement date established | 9,174 |
| Latest day by which the whole had started established | 519 |
| No whole commencement authority established | 30,927 |
| Extent unresolved | 1,716 |
| Outside published extent | 27,428 |

The revised edition shows omissions at four addresses in Schedule 5 to the Public Services Ombudsman (Wales) Act where the instrument establishes the schedule’s commencement. The ledger records the commencement and the published edition reading for each address. [Provision ledger](provisions.jsonl.gz) · [Later-effects ledger](changes.jsonl.gz)

## Reviewed commencement and savings

The Public Services Ombudsman (Wales) Act’s sections 77–82 started on **22 May 2019**. The first 76 sections and the schedules started on **23 July 2019**. Lean checks the saving for an investigation begun before the later date if it was undetermined or the matter unresolved at the cutover. It checks the complaint and referral periods, the rules on alternative remedies and the conditions for the Ombudsman to investigate on its own initiative. The audit matched 136 commencement records to the bilingual appointment instrument. [Welsh Ombudsman Act](https://www.legislation.gov.uk/anaw/2019/3/section/74/enacted) · [Commencement regulations](https://www.legislation.gov.uk/wsi/2019/1096/regulation/2/made) · [Lean cases](CommencementAndSavings.lean)

The Legislation (Wales) Act’s interpretation rules applied to the Act itself from **11 September 2019**. Part 2 started for the remaining purposes on **1 January 2020**, the date inserted into section 3 by the order. The review matched 36 official appointment records to that day. [Section 44](https://www.legislation.gov.uk/anaw/2019/4/section/44/enacted) · [Commencement order](https://www.legislation.gov.uk/wsi/2019/1333/made) · [Source and proof receipt](reviewed-commencement-sources.json)

The Children (Equal Protection from Assault) (Scotland) Act’s main provisions started on **7 November 2020**, after the 12-month period from Royal Assent. The awareness duty and power to make transitional regulations began on **8 November 2019**. Lean checks when section 3 preserves the earlier law for proceedings about conduct before the main start. [Scottish Act](https://www.legislation.gov.uk/asp/2019/16/enacted) · [Scottish Government account](https://www.gov.scot/news/defence-to-assault-on-children-removed/) · [Lean cases](CommencementAndSavings.lean)

Sections 8–12 of the Northern Ireland (Executive Formation etc) Act started on **22 October 2019** because an Executive had yet to form at the earlier statutory deadline. The Secretary of State’s report records that event. The separate extension to 13 January 2020 applied to the appointment period under the 2018 Act. Lean checks both branches of the 2019 commencement condition. [Section 13](https://www.legislation.gov.uk/ukpga/2019/22/section/13/enacted) · [Official report, page 6](https://assets.publishing.service.gov.uk/government/uploads/system/uploads/attachment_data/file/841607/FINAL_EF_Act_Report.pdf#page=6) · [Extension instrument](https://www.legislation.gov.uk/uksi/2019/1364/made)

## Civil partnership and the effect of *Steinfeld and Keidan*

The Supreme Court made its declaration of incompatibility on **27 June 2018**. Under section 4(6) of the Human Rights Act 1998, the existing eligibility rule continued to operate. The statutory instruments changed eligibility on **2 December 2019** in England and Wales, **13 January 2020** in Northern Ireland and **1 June 2021** in Scotland. The Scottish model also checks the interim recognition of certain relationships formed elsewhere as marriages from 1 February 2021 and the rules for proceedings pending at the June cutover. [Judgment, paragraph 62](https://supremecourt.uk/uploads/uksc_2017_0060_judgment_8a1384d106.pdf#page=21) · [England and Wales](https://www.legislation.gov.uk/uksi/2019/1458/made) · [Northern Ireland](https://www.legislation.gov.uk/uksi/2019/1514/made) · [Scotland](https://www.legislation.gov.uk/ssi/2021/23/made) · [Lean cases](CivilPartnershipCases.lean)

Lean checks the increase in the minimum age in England and Wales on **27 February 2023** and the treatment of schedules already issued. The as-made XML and the King's Printer PDF both omit **“Act”** from the reference to the Civil Partnership Act 2004 in regulation 11(a), which concerns schedules issued before that date. Regulation 10(a) and the definition in regulation 3 give the full reference. [Official print, page 4](https://www.legislation.gov.uk/uksi/2023/88/pdfs/uksi_20230088_en.pdf#page=4) · [Source and proof receipt](civil-partnership-sources.json)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2019/source-capture.json \
  --order-changes results/2026-12-11/primary-2019/order-changes.json \
  --events results/2026-12-11/primary-2019/reviewed-commencement-sources.json \
  --welsh-editions results/2026-12-11/primary-2019/welsh-editions.json \
  --expect results/2026-12-11/primary-2019/coverage.json \
  --output .audit-cache/primary-cohorts/2019/provision-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2019/edition-capture.json \
  --expect results/2026-12-11/primary-2019/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2019/original-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_2019_commencement \
  --expect results/2026-12-11/primary-2019/reviewed-commencement-sources.json \
  --output .audit-cache/primary-cohorts/2019/commencement-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.civil_partnership_commencement \
  --expect results/2026-12-11/primary-2019/civil-partnership-sources.json \
  --output .audit-cache/primary-cohorts/2019/civil-partnership-replay
```
