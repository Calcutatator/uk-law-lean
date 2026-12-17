# 2018 Acts and Measures in Lean

The audit matched and verified the original text of all 66 primary registrations in the official 2018 catalogue. These comprise 34 UK Public General Acts, 15 Scottish Parliament Acts, nine Church Measures, five Acts of the National Assembly for Wales and three UK Local Acts. [Original text and catalogue receipts](primary-sources.json)

The audit verified 63 whole editions dated 11 December 2026 and 8,979 entries in 66 complete changes feeds. The three Local Acts have original text and changes-feed receipts. Their dated XML endpoints returned 404. The audit verified the original text and changes feed of all 105 commencement instruments cited in the Act feeds. Those instrument feeds contain 422 effects. The audit also verified original and dated Welsh-language editions for all five Welsh Acts. [Edition and effects capture](edition-capture.json) · [Original instruments](source-capture.json) · [Instrument effects](order-changes.json) · [Welsh editions](welsh-editions.json) · [Source coverage](source-coverage.json)

Lean checked 131 timing readings across all 66 registrations. They include 62 dated commencement readings, two deemed starts, one dated application reading and 40 delegated appointments. A further 26 readings require evidence of an event or further interpretation. The shared model computes both dates in the Edinburgh Fund Act using a period that combines a calendar month and additional days. [Timing and proof receipts](edition-timing/coverage.json)

## Provision assessment

The audit assessed **32,516 provision addresses** across the 66 registrations. Lean checked 214 proof files. The lifecycle ledger records a result for each UK territory at each address. These commencement results describe when the whole provision started or was fully in force by a given date. Later changes can affect whether it is still operative. [Coverage and proof receipts](coverage.json) · [Lifecycle ledger](lifecycle.jsonl.gz) · [Later-effects ledger](changes.jsonl.gz)

| Commencement finding on 11 December 2026 | Provision–territory rows |
| --- | ---: |
| Whole commencement date established | 17,931 |
| Latest day by which the whole had started established | 177 |
| No whole commencement authority established | 73,381 |
| Extent unresolved | 8,584 |
| Outside published extent | 29,991 |

## Right to buy and right to acquire in Wales

Sections 2 to 5 began restricting the rights on **24 March 2018**. Sections 6 and 7 and Schedule 1 began on **26 January 2019**, when the rights were abolished in relation to Welsh dwellings. The audit matched all 11 appointment entries to the bilingual order. Lean checks when a qualifying notice served before abolition, or a grant following that notice, preserves the law as it stood on **25 January 2019**. It also checks the separate saving for the Housing Act 1996 purchase-grant provision. [Abolition Act](https://www.legislation.gov.uk/anaw/2018/1/enacted) · [Appointment and savings](https://www.legislation.gov.uk/wsi/2018/100/made) · [Consequential amendments and savings](https://www.legislation.gov.uk/wsi/2019/110/made) · [Proofs](CommencementAndSavings.lean)

**Confirmed current reference defect.** Section 7(7)(e)(ii) of the Prevention of Social Housing Fraud Act 2013 gives the year of the Welsh abolition Act as **2017**. The amendment took effect on 26 January 2019, and the same year appears in the original English and Welsh prints and the receiving provision's 11 December 2026 text. Section 12 of the abolition Act gives the correct year, **2018**. The reference and the amendment that inserted it account for one defect. [Original English print, PDF page 14](https://www.legislation.gov.uk/anaw/2018/1/pdfs/anaw_20180001_en.pdf#page=14) · [Original Welsh print, PDF page 14](https://www.legislation.gov.uk/anaw/2018/1/pdfs/anaw_20180001_we.pdf#page=14) · [Dated receiving provision](https://www.legislation.gov.uk/ukpga/2013/3/section/7/2026-12-11) · [Correct short title](https://www.legislation.gov.uk/anaw/2018/1/section/12/enacted)

The original English print has two further references to the **2017** Act in the restrictions inserted in 2018, and a repeated **“the”** in the instruction that inserted the first restriction. Sections 2 to 5 and the inserted restrictions were repealed in January 2019, with savings for qualifying matters. The official effects feed also describes S.I. 2019/110 regulation 5 as saving **Schedule 6** of the Act. The regulation identifies **Schedule 1**. [Original print, PDF page 3](https://www.legislation.gov.uk/anaw/2018/1/pdfs/anaw_20180001_en.pdf#page=3) · [Original print, PDF page 5](https://www.legislation.gov.uk/anaw/2018/1/pdfs/anaw_20180001_en.pdf#page=5) · [Repeal provision](https://www.legislation.gov.uk/anaw/2018/1/section/6/2026-12-11) · [Effects feed](https://www.legislation.gov.uk/changes/affected/anaw/2018/1/data.feed?results-count=100) · [Source receipt](reviewed-commencement-sources.json)

## Scottish prescription

Sections 5 and 13 commenced on **1 June 2022**. The remaining delegated provisions began on **28 February 2025**. The audit matched all 15 appointment records. Lean checks how the revised damages rule uses the earliest actual or imputed awareness of the loss, its factual cause and the responsible person. It checks the protection for rights and obligations extinguished before the cutover, the earliest expiry under the 2025 transitional provision and the conditions for a single extension by agreement. The old rule is checked against the start dates the courts used in *Morrison* and *Gordon*. [2018 Act](https://www.legislation.gov.uk/asp/2018/15/section/17/enacted) · [Commencement and savings](https://www.legislation.gov.uk/ssi/2022/78/made) · [Revised damages rule](https://www.legislation.gov.uk/ukpga/1973/52/section/11/2026-12-11) · [Morrison](https://supremecourt.uk/uploads/uksc_2013_0104_judgment_4e953c82d3.pdf#page=3) · [Gordon](https://supremecourt.uk/uploads/uksc_2016_0142_judgment_2901e0a0b1.pdf#page=10) · [Proofs](CommencementAndSavings.lean)

## Welsh EU continuity repeal

The Law Derived from the European Union (Wales) Act began in full on **7 June 2018**, the day after Royal Assent. The Assembly approved the repeal regulations on 20 November by 40 votes to eight. They were made on 21 November and repealed the Act on **22 November 2018**. Lean checks that the challenge restriction in section 6 could not operate on exit day through this Act. It also checks the 60-day enhanced procedure for making a repeal instrument in the terms of a draft, including the committee safeguard. [Enacted Act](https://www.legislation.gov.uk/anaw/2018/3/enacted) · [Assembly vote](https://record.senedd.wales/VoteOutcome/5365) · [Repeal regulations](https://www.legislation.gov.uk/wsi/2018/1211/made) · [Proofs](CommencementAndSavings.lean)

The lifecycle ledger applies both dates to 70 provision–territory rows with supporting extent evidence. The source review matched all 33 commencement entries and the whole-Act repeal entry. The ledger records 1,292 rows with unresolved extent. [Source and proof receipt](reviewed-commencement-sources.json) · [Lifecycle ledger](lifecycle.jsonl.gz)

## Edinburgh Bakers’ Widows’ Fund

The one-month window to make the authorised capital payments ran from **13 January to 12 February 2018** inclusive. Lean checks the transfer of the remaining assets and liabilities on **14 February** and dissolution of the fund and repeal of the 1813 Act on **15 February**. It checks the conditions for a single capital payment and the effect of accepting it on entitlement to a future annuity. [Fund Act](https://www.legislation.gov.uk/asp/2018/1/enacted) · [Proofs](CommencementAndSavings.lean)

## Middle Level navigation byelaws

The Middle Level Act began on **29 November 2018**. The Commissioners report that vessel registration began on **1 September 2020** and that its navigation byelaws came into force on **28 May 2021**. The published byelaw text specifies 28 days after confirmation for the general start and separate directions for the first four paragraphs of the safety byelaw. Section 236(7) of the Local Government Act 1972 supplies a one-month fallback where the confirming authority fixes no date. Lean checks the dates that follow under each rule and the vessel registration conditions. The confirmation terms and the safety directions remain necessary to establish the actual commencement dates. [Middle Level Act](https://www.legislation.gov.uk/ukla/2018/2/enacted) · [Published byelaws, PDF page 3](https://middlelevel.gov.uk/wp-content/uploads/2021/05/Byelaws-and-Appended-Boat-Removal-Protocol-1.pdf#page=3) · [Board report, PDF page 6](https://middlelevel.gov.uk/wp-content/uploads/2025/08/Chairmans-Report-2022.pdf#page=6) · [Source and proof receipt](middle-level-navigation-sources.json)

## Immigration and data rights

The original exemption began on **25 May 2018**. The Court of Appeal held that its safeguards did not meet Article 23 of the GDPR and suspended the declaration until **31 January 2022**, when the policy-document regime began. The Court found the amended regime deficient in 2023 and suspended the declaration for three months from its order. Parliament's debate records the suspension ending on **11 March 2024**. Lean checks that the 2024 replacement took effect on **8 March 2024**, the day after the regulations were made. [2021 judgment, paragraph 29](https://caselaw.nationalarchives.gov.uk/ewca/civ/2021/800#para_29) · [2023 judgment, paragraphs 26, 69, 93 and 104](https://caselaw.nationalarchives.gov.uk/ewca/civ/2023/1474) · [Parliamentary record](https://hansard.parliament.uk/Commons/2024-02-28/debates/6733b2a3-0e97-4c4b-b680-56b44da0ec4c/GeneralCommittees) · [2024 Regulations](https://www.legislation.gov.uk/uksi/2024/342/made)

The 2024 model checks which data rights the Secretary of State may restrict, the need for a fresh decision for each relevant provision, and the substantial-risk, necessity and proportionality tests. The decision and its reasons must be recorded. Notification is separately required unless the Secretary of State considers that it may prejudice the relevant immigration purpose in that case. The audit matched 17 effects relating to the exemption and checked the 2024 clauses against the 11 December 2026 edition. [Schedule 2, Part 1](https://www.legislation.gov.uk/ukpga/2018/12/schedule/2/part/1/2026-12-11) · [UK GDPR, Article 23](https://www.legislation.gov.uk/eur/2016/679/article/23/2026-12-11) · [Proofs](ImmigrationDataExemptionCases.lean) · [Source receipt](immigration-exemption-sources.json)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2018/source-capture.json \
  --order-changes results/2026-12-11/primary-2018/order-changes.json \
  --events results/2026-12-11/primary-2018/reviewed-commencement-sources.json \
  --welsh-editions results/2026-12-11/primary-2018/welsh-editions.json \
  --expect results/2026-12-11/primary-2018/coverage.json \
  --output .audit-cache/primary-cohorts/2018/provision-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2018/primary-sources.json \
  --expect results/2026-12-11/primary-2018/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2018/original-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2018/edition-capture.json \
  --expect results/2026-12-11/primary-2018/edition-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2018/edition-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_2018_commencement \
  --expect results/2026-12-11/primary-2018/reviewed-commencement-sources.json \
  --output .audit-cache/primary-cohorts/2018/transition-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.middle_level_navigation \
  --expect results/2026-12-11/primary-2018/middle-level-navigation-sources.json \
  --output .audit-cache/primary-cohorts/2018/middle-level-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.immigration_data_exemption \
  --expect results/2026-12-11/primary-2018/immigration-exemption-sources.json \
  --output .audit-cache/primary-cohorts/2018/immigration-replay
```
