# 2023 Acts and Measures in Lean

The official 2023 catalogue has 69 primary registrations. Each has a verified whole original, a verified whole revised edition dated 11 December 2026, and a complete changes feed. The feeds contain 11,476 effect records and cite 111 appointing instruments. The capture includes originals and complete changes feeds for all 111 instruments and three additional instruments linked by the commencement catalogue. It also includes the original and dated Welsh-language editions of all four Senedd Acts. [Primary and secondary source capture](source-capture.json) · [Order changes](order-changes.json) · [Welsh editions](welsh-editions.json)

## Provision commencement and recorded effects

The audit compares 53,568 provision addresses across England, Wales, Scotland and Northern Ireland. Lean checked 10,145 comparisons with commencement stages, 194 timing readings and the classifications of 214,272 provision and territory pairs. The run checked 595 Lean proof files. The four evidence ledgers match the original run byte for byte. The stage address index maps the numeric labels in the proofs to the original path segments. [Coverage and proof receipts](coverage.json) · [Stage address index](stage-address-segments.json)

| Commencement finding as of 11 December 2026 | Provision and territory pairs |
| --- | ---: |
| Whole commencement date established | 55,652 |
| Date by which the whole provision had commenced established | 7,757 |
| Outside the published extent | 33,654 |
| Extent unresolved | 5,640 |
| Whole commencement authority unresolved | 111,569 |

Of the 63,409 pairs with a whole date or a latest date by which the whole provision had started, 46,398 have recorded later effects that need review. The evidence records the nature and source of each unresolved effect. The nine outstanding instrument reviews and purpose-limited appointments also affect coverage. [Provision evidence](provisions.jsonl.gz) · [Commencement and effect evidence](lifecycle.jsonl.gz) · [Amendment records](changes.jsonl.gz)

The published edition comparison raised 17 flags across the four territories. Four share the duplicate paragraph label in the Energy Act. Three concern the original limbs of the Welsh social procurement definition of a major construction contract. Regulation 46(2) replaced the limbs on 24 February 2025, and the amended definition commenced on 21 March 2025. Ten trace to two statutory omissions with Welsh application in the changes feeds. Their presentation outside Wales requires a territorial reading of the amendments. [Procurement definition amendment](https://www.legislation.gov.uk/wsi/2024/782/regulation/46/made) · [Welsh commencement order](https://www.legislation.gov.uk/wsi/2025/338/article/2/made) · [Retained EU Law Act omission](https://www.legislation.gov.uk/asc/2025/3/schedule/3/paragraph/17) · [Non-domestic rating omission](https://www.legislation.gov.uk/asc/2024/6/schedule/paragraph/7)

## Earlier appointments removed before their appointed days

| Appointment | Original date | Removal date and effect |
| --- | --- | --- |
| Energy Act 2023, sections 303 and 304 under S.I. 2024/32 regulation 3(b) | 31 January 2024 | S.I. 2024/98 omitted regulation 3(b) on 30 January 2024. The earlier, limited appointment for section 304(3) under regulation 2(e) was outside the omission. [Original order](https://www.legislation.gov.uk/uksi/2024/32/made) · [Amending instrument](https://www.legislation.gov.uk/uksi/2024/98/made) |
| Higher Education (Freedom of Speech) Act 2023 under S.I. 2024/566 | 1 August 2024 and 1 September 2025 | S.I. 2024/824 revoked the entire order on 25 July 2024, before either appointment. [Original order](https://www.legislation.gov.uk/uksi/2024/566/made) · [Revocation](https://www.legislation.gov.uk/uksi/2024/824/made) |
| Retained EU Law (Revocation and Reform) Act 2023, section 6 under S.I. 2024/714 | 1 October 2024 | S.I. 2024/976 revoked the entire order on 18 September 2024. [Original order](https://www.legislation.gov.uk/uksi/2024/714/made) · [Revocation](https://www.legislation.gov.uk/uksi/2024/976/made) |
| Economic Crime and Corporate Transparency Act 2023, failure-to-prevent-fraud provisions under S.I. 2024/1108 regulation 3 | 1 September 2025 | S.I. 2025/349 revoked regulation 3 on 13 March 2025 and appointed the same September date for sections 199 to 206 and Schedule 13, so far as they were already awaiting commencement. The Scottish civil recovery appointment under S.I. 2024/1108 regulation 2 remains separately evidenced. [Original order](https://www.legislation.gov.uk/uksi/2024/1108/made) · [Replacement and revocation](https://www.legislation.gov.uk/uksi/2025/349/made) |

Lean checks all five original appointment dates against the corresponding removals. For the two revoking instruments without an express effective day, the review used the verified dates of making and checked them against the official changes feeds. [Statutory Instrument Practice, section 1.3](https://publishing.legislation.gov.uk/sites/default/files/Statutory%20Instrument%20Practice%20-%205th%20Edition.pdf#page=11) · [Lean witnesses](proofs/RemovedAppointments.lean) · [Source and proof receipt](order-removals.json)

## Procurement

The model checks when the former defence and security, public contracts, concessions and utilities regimes continue to apply. The 2025 transition distinguishes a notice submitted for publication, a notice actually published, contacts to begin a specified procedure and an award already made. A qualifying 2015 prior information notice or utilities periodic indicative notice has the earlier cutoff of 26 May 2023. The last day to change the duration of a saved dynamic purchasing system or utilities qualification system was 23 February 2026. A saved system expires by the end of 23 February 2029, with an earlier expiry preserved. [Saving regulations](https://www.legislation.gov.uk/uksi/2024/716/2026-12-11/data.xml) · [Procurement model](../../../UKLaw/Legislation/Procurement.lean)

**The official commencement annotation for regulation 5 of S.I. 2026/360 retains 1 October 2026.** S.I. 2026/746 took effect on 1 July 2026 and substituted **1 May 2027**. The revised commencement clause and the changes feeds for both affected instruments carry the May date. The model checks the effect on saved Public Contracts Regulations duties. The framework-award and eligible below-threshold award publication duties switch to the central digital platform on the scheduled date. The parallel contract-notice duty and the contract-award-notice route in regulation 108(1)(a) are removed on that date. [Old annotation](https://www.legislation.gov.uk/uksi/2026/360/regulation/5) · [Revised commencement clause](https://www.legislation.gov.uk/uksi/2026/360/regulation/1) · [Deferring amendment](https://www.legislation.gov.uk/uksi/2026/746/regulation/2/made)

The model checks the separate deadlines for publishing a public contract’s details notice and a copy of the contract, including the strict £5 million threshold and the devolved exceptions to the copy duty. It also checks the requirement that both the start of proceedings and notification occur during the applicable standstill for the statutory suspension in section 101. [Contract details](https://www.legislation.gov.uk/ukpga/2023/54/section/53) · [Automatic suspension](https://www.legislation.gov.uk/ukpga/2023/54/section/101)

Section 69’s initial payments compliance period ends on 31 March 2026 for contracts in the general phase and 30 September 2026 for contracts in the Welsh-regulated phase, with publication due on 29 April and 29 October respectively where a payment or a sum becoming payable triggers the duty. The section 70 model covers the general April 2026 appointment, the strict £30,000 payment threshold, quarterly deadlines and the savings for procurement steps already taken under the Act. The Welsh-regulated commencement scope of section 70 requires its own authority. [Phase appointments](https://www.legislation.gov.uk/uksi/2025/1316/regulation/2/made) · [Payment transition](https://www.legislation.gov.uk/uksi/2026/360/regulation/6/made) · [Payments compliance](https://www.legislation.gov.uk/ukpga/2023/54/section/69) · [Payment information](https://www.legislation.gov.uk/ukpga/2023/54/section/70)

[Procurement Lean witnesses](Procurement.lean) · [Procurement source receipt](procurement-sources.json)

## Historical nationality rules

The British Nationality (Regularisation of Past Practice) Act 2023 inserted section 50B into the British Nationality Act 1981. For the purposes of the 1981 Act, it treats a person who exercised a qualifying residence right during the applicable remedial period as free of the immigration time restriction at that time. The 2023 Act gives the insertion retrospective effect. The model checks the relevant legal source of the right, the four inclusive date ranges, and how the rule feeds into the settled-parent route to citizenship at birth in the United Kingdom. Ordinary residence and the other settlement conditions remain separately evidenced. [2023 Act](https://www.legislation.gov.uk/ukpga/2023/27/section/1) · [Nationality model](../../../UKLaw/Legislation/NationalityPastPractice.lean)

| Residence right | First day | Last day |
| --- | --- | --- |
| Great Britain and Northern Ireland | 1 January 1983 | 1 October 2000 |
| Guernsey | 1 August 1993 | 30 September 2004 |
| Jersey | 1 January 1983 | 8 February 2004 |
| Isle of Man | 1 October 1994 | 1 October 2000 |

The court record in *Roehrig* gives a UK birth date of 20 October 2000 and records that the appellant’s mother was exercising a worker’s freedom of movement right. Lean checks that the birth date falls outside the Great Britain and Northern Ireland remedial period. The Court of Appeal dismissed the appeal concerning the settled-parent route. [Receiving provision](https://www.legislation.gov.uk/ukpga/1981/61/section/50B) · [Court of Appeal judgment](https://caselaw.nationalarchives.gov.uk/ewca/civ/2024/240) · [Nationality witnesses](Nationality.lean) · [Nationality source receipt](nationality-sources.json)

## Online Safety Act communications offences

Part 10 commenced on 31 January 2024. The Lean model checks the elements and exemptions of the false communications offence, the elements of the threatening communications offence, and the burden of proof when the reasonable-demand defence is raised for a threat of serious financial loss. It models the sending and linked-content rules, the overseas jurisdiction and venue conditions, and corporate officer liability. The special prosecution period uses the prosecutor's evidence date and the three-year outer limit. A case filed on the third anniversary requires a finding on the outer boundary. The model accepts evidence about facts such as intent, foreseeable audience and whether an excuse was reasonable. [Appointing regulation](https://www.legislation.gov.uk/uksi/2024/31/regulation/2/made) · [Part 10](https://www.legislation.gov.uk/ukpga/2023/50/part/10) · [Lean model](../../../UKLaw/Legislation/OnlineSafetyCommunications.lean) · [Source and proof receipt](online-safety-sources.json)

## Energy Act commencement numbering

Energy Act 2023 section 334(3) has two consecutive paragraphs numbered **(f)**. The first names section 160 and the second names section 202. The King's Printer edition, the enacted XML and the dated revised XML all contain both. The February 2024 correction slip addresses sections 232 and 248. Section 334 came into force on Royal Assent on 26 October 2023. Both entries use subsection (3)'s two-month timetable, and the official changes feed records both sections beginning on 26 December 2023. [King's Printer edition, PDF page 316](https://www.legislation.gov.uk/ukpga/2023/52/pdfs/ukpga_20230052_en.pdf#page=316) · [Dated section](https://www.legislation.gov.uk/ukpga/2023/52/section/334/2026-12-11/data.xml) · [Correction slip](https://www.legislation.gov.uk/ukpga/2023/52/pdfs/ukpgacs_20230052_en_001.pdf) · [Source and proof receipt](energy-commencement-sources.json)

## Replay

Run these commands from the repository root with the archived official sources in `.audit-cache`. The receipts contain the source URLs and fingerprints.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2023/source-capture.json \
  --order-changes results/2026-12-11/primary-2023/order-changes.json \
  --welsh-editions results/2026-12-11/primary-2023/welsh-editions.json \
  --expect results/2026-12-11/primary-2023/coverage.json \
  --output .audit-cache/primary-cohorts/2023/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.procurement \
  --expect results/2026-12-11/primary-2023/procurement-sources.json \
  --output .audit-cache/primary-cohorts/2023/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.nationality_past_practice \
  --capture results/2026-12-11/primary-2023/primary-sources.json \
  --expect results/2026-12-11/primary-2023/nationality-sources.json \
  --output .audit-cache/primary-cohorts/2023/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.online_safety_communications \
  --expect results/2026-12-11/primary-2023/online-safety-sources.json \
  --output .audit-cache/primary-cohorts/2023/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.energy_commencement \
  --expect results/2026-12-11/primary-2023/energy-commencement-sources.json \
  --output .audit-cache/primary-cohorts/2023/replay
```
