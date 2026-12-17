# 2024 Acts and Measures in Lean

The audit reconciles all 53 official 2024 primary legislation registrations with their original XML and a complete affected changes feed. It uses 52 whole editions dated 11 December 2026 and 12 additional Welsh-language editions across the six Welsh Acts. The original Bishop’s Stortford Cemetery Act and its changes feed are available. The dated whole-edition request returned 404. [Source capture](source-capture.json) · [Welsh editions](welsh-editions.json)

The review follows 71 appointing instruments cited in the cohort’s changes feeds. It also checks the history of one related order identified in the earlier appointment audit. A date for a whole provision, a remainder appointment, and a start limited by purpose or territory have distinct readings. [Order changes](order-changes.json) · [Coverage and Lean proofs](coverage.json)

| Coverage | Count |
| --- | ---: |
| Official effect records | 5,690 |
| Recorded commencement stages | 5,304 |
| Direct statutory timing readings | 103 |
| Commencement instrument readings | 377 |
| Provision addresses | 27,094 |
| Provision and territory rows | 108,376 |
| Cohort proof files checked in Lean | 180 |

| Commencement evidence on 11 December 2026 | Provision and territory rows |
| --- | ---: |
| Whole commencement or a completed remainder appointment established | 14,615 |
| Whole commencement or remainder appointment scheduled after the audit day | 1,614 |
| Whole commencement authority still to establish | 54,618 |
| Extent unresolved | 444 |
| Outside the recorded or reviewed extent | 37,085 |

The review records 386 later effects, including 39 with unresolved targets. Establishing continuing force requires evidence of amendments, endings and applicable savings. [Provision ledger](provisions.jsonl.gz) · [Legal start and ending ledger](lifecycle.jsonl.gz) · [Later effects](changes.jsonl.gz)

## Confirmed wording and publication findings

| Where | Verified finding |
| --- | --- |
| Procurement Act 2023 (Commencement No. 3 and Transitional and Saving Provisions) Regulations 2024, Schedule | The description of section 53 says **“publiction”** in the original print and dated revised text. The provision number points to the correct section. The amended appointment took effect on 24 February 2025. [Original print](https://www.legislation.gov.uk/uksi/2024/716/pdfs/uksi_20240716_en.pdf) · [Dated XML](https://www.legislation.gov.uk/uksi/2024/716/2026-12-11/data.xml) · [Section 53](https://www.legislation.gov.uk/ukpga/2023/54/section/53/enacted) |
| Elections and Elected Bodies (Wales) Act 2024, Schedule 1 paragraph 2 | Both revised language editions still point to **Schedule 2** of the Senedd Cymru (Members and Elections) Act. The 12 November 2024 correction slip, the enacted XML and the applied omission identify **Schedule 3**. Schedule 2 has no paragraph 2(4). The official changes feed explicitly records the wrong schedule number as a publication error. The correcting instruction took effect on **1 January 2025**. [Correction slip](https://www.legislation.gov.uk/asc/2024/5/pdfs/asccs_20240005_mi_001.pdf) · [Dated English XML](https://www.legislation.gov.uk/asc/2024/5/2026-12-11/data.xml) · [Dated Welsh XML](https://www.legislation.gov.uk/asc/2024/5/2026-12-11/welsh/data.xml) · [Appointment](https://www.legislation.gov.uk/wsi/2024/1337/article/2/made) |
| Senedd Cymru (Members and Elections) Act 2024, Schedule 3 paragraphs 2 and 3 | The changes feed and dated English annotations show **25 June 2024**. Section 25(2)(c) brings the whole Schedule into force two months after 24 June 2024, on **24 August 2024**. The published entry for paragraph 1 has the August date. [Commencement clause](https://www.legislation.gov.uk/asc/2024/4/section/25/enacted) · [Dated Schedule](https://www.legislation.gov.uk/asc/2024/4/schedule/3/2026-12-11) |
| Budget (Scotland) Act 2024, Schedules 1–3 | The changes feed and dated annotations give **29 March 2023**, a year before the correct start. Royal Assent was 28 March 2024 and section 10 starts the Act the next day. [Original Act](https://www.legislation.gov.uk/asp/2024/3/enacted) · [Dated schedules](https://www.legislation.gov.uk/asp/2024/3/schedules/2026-12-11) |
| Procurement commencement explanatory tables | The tables in S.I. 2024/716 and S.I. 2024/959 date all 21 appointments they attribute to S.I. 2024/361 to **11 March 2024**. The 11th was the making day. Regulation 2 appoints **12 March 2024**. [Operative regulation](https://www.legislation.gov.uk/uksi/2024/361/regulation/2/made) · [First table](https://www.legislation.gov.uk/uksi/2024/716/pdfs/uksi_20240716_en.pdf) · [Second table](https://www.legislation.gov.uk/uksi/2024/959/pdfs/uksi_20240959_en.pdf#page=3) |
| Border Security, Asylum and Immigration Act 2025 explanatory notes, paragraph 286 | The notes swap the repeal provisions. Section **40** repeals the Safety of Rwanda Act. Section **41** repeals specified Illegal Migration Act provisions. [Notes](https://www.legislation.gov.uk/ukpga/2025/31/notes/division/7/index.htm) · [Sections 40–41](https://www.legislation.gov.uk/ukpga/2025/31/part/2/2025-12-02) |
| Northern Ireland Department of Health hospital parking report, paragraph 1.2 | The report describes the 2024 Act as postponing the 2022 Act’s commencement until May 2026. The ban had already taken effect on **12 May 2024**. It ceased to have effect on **17 May 2024** under the 2024 Act. The sources establish the legal dates. Evidence about payment or recovery of actual charges during those five days remains open. [2022 Act](https://www.legislation.gov.uk/nia/2022/24/enacted) · [2024 Act](https://www.legislation.gov.uk/nia/2024/2/enacted) · [Departmental report](https://www.health-ni.gov.uk/publications/report-costs-arising-delayed-implementation-hospital-parking-charges-act) |

The Welsh automatic registration record retains two October entries marked as superseded and gives the November date in the applied entries. The later order changed the trigger before the original date arrived. The existing Lean proof checks the amended appointment for sections 3 and 4 and its dependency on regulations made on 4 November 2026. The 2024 assessment records the statutory conditions in section 72(5) for further review. [Amended order](https://www.legislation.gov.uk/wsi/2026/117/article/2/made) · [Linked regulations](https://www.legislation.gov.uk/wsi/2026/132/regulation/1/made) · [Appointment receipt](../commencement-catalogue/welsh-registration.json)

Two other screen hits match recorded omissions. The January 2025 amendment omitted Schedule 3 paragraph 2(4). The campaign spending regulations omitted section 10(10)(h)(ii) and preserve the earlier rules for Senedd general election polls held on or before 6 April 2026. The effects feed records England and Wales extent with Welsh application for both omissions. The ledger shows the omissions in the English territorial display. [Publication evidence](publication-findings.json) · [Campaign spending regulations](https://www.legislation.gov.uk/wsi/2025/801/made)

The UK’s 15 December 2024 CPTPP entry is supported by New Zealand’s formal announcement and the treaty’s timing rule. New Zealand’s general treaties table gives different dates for UK entry and for application between the UK and Australia and Brunei. The receipt preserves the competing dates. The exact bilateral timing for Brunei needs further evidence. [Depositary announcement](https://www.mfat.govt.nz/en/trade/free-trade-agreements/free-trade-agreements-in-force/cptpp/cptpp-accession) · [General treaties table](https://www.mfat.govt.nz/en/about-us/who-we-are/treaties/comprehensive-and-progressive-agreement-for-tpp) · [UK published dates](https://www.gov.uk/government/publications/the-uks-accession-to-cptpp-for-small-and-medium-sized-enterprises-smes/the-uks-accession-to-cptpp-for-smes)

## Statutory rules encoded in Lean

### Post Office Horizon

The model checks selected statutory conditions for quashing convictions, the separate treatment of cautions in England, Wales and Northern Ireland, and alternatives to prosecution in Scotland. It covers the qualifying offence and timing conditions, earlier court decisions, notification, police record directions and the separate spending power. The *Hamilton* source checks 39 successful appeals and three dismissals. Scotland’s statutory report was published and laid on 6 March 2026. It records that 64 convictions had been identified as quashed, one alternative to prosecution was deleted and 62 people in those two categories were notified. Lean checks that the reported aggregate permits 61 or 62 notifications in the conviction category. [Horizon model](../../../UKLaw/Legislation/HorizonRedress.lean) · [Lean witnesses](Horizon.lean) · [Source receipt](horizon-sources.json)

### Scottish children’s rights

The model checks the three dates on which different provisions of the UNCRC Incorporation Act began to apply. It identifies relevant functions by legislative competence and their legal source, then checks the statutory exception for certain actions required or authorised by legislation. It also covers proceedings concerning earlier acts, the one-year period that disregards time under 18, the limits on damages, and the opportunity to express views about a remedy. The 2026 Act’s replacement exceptions require an appointed start. The captured changes feed and dated text showed the original exception on the audit date. [Scottish UNCRC model](../../../UKLaw/Legislation/ScottishUNCRC.lean) · [Original Act](https://www.legislation.gov.uk/asp/2024/1/enacted) · [2026 appointment power](https://www.legislation.gov.uk/asp/2026/9/section/5/enacted)

In *JH and LL*, the High Court treated the Lord Advocate’s prosecutorial choices as covered where she retained discretion. The supplementary opinion corrected the discussion of the age definition in the criminal procedure statute. In *MH*, the Sheriff Appeal Court treated the order-making power as conferred by the receiving Westminster Act, including words inserted by the Scottish Parliament. In *Stringfellow*, the Outer House found that the housing authority and the court were acting in connection with relevant functions on the facts before it. [*JH and LL* judgment](https://www.scotcourts.gov.uk/media/fryhm1b0/2025hcjac2-references-by-hma-in-summary-prosecutions-by-pf-dundee-against-jh-and-ll.pdf) · [Supplementary opinion](https://www.scotcourts.gov.uk/media/peef0gtm/2025hcjac12-references-by-hma-in-summary-prosecutions-by-pf-dundee-against-jh-and-ll.pdf) · [*MH*](https://www.scotcourts.gov.uk/media/d2qinp2f/2026saccrim8-mh-against-procurator-fiscal-glasgow.pdf#page=31) · [*Stringfellow*](https://www.scotcourts.gov.uk/media/zygc3i4r/2026csoh19-glasgow-city-council-against-james-j-r-stringfellow-and-others.pdf#page=51)

### Hospital parking, Rwanda and trade accession

- The hospital parking model checks the statutory attendance categories, relevant hospital parking sites, and the 2026 Act’s deferral before the scheduled May 2026 resumption. An affirmative instrument must specify the start date. The date it specifies can be no later than 12 May 2029. The source review found no appointment. The first cost report was published on 10 November 2026. The statutory period to prepare it ended on 6 November, and the date of preparation needs separate evidence. [2026 Act](https://www.legislation.gov.uk/nia/2026/4/enacted) · [Report publication](https://www.health-ni.gov.uk/publications/report-costs-arising-delayed-implementation-hospital-parking-charges-act)
- The Safety of Rwanda Act started on **25 April 2024** when the treaty entered into force. Its ordinary operation ended on **2 December 2025**. The model checks the narrow route for individual grounds, the exclusion for onward removal claims, the threshold for interim relief and the rule about who could decide compliance with a Strasbourg interim measure. The ledger uses the statutory extent for ordinary provisions. The amendments in section 7 require their receiving provisions’ extent. [Treaty Series confirmation](https://assets.publishing.service.gov.uk/media/662f6eb4ce557c60ed19ad14/TS_20.2024_UK_Rwanda_Agreement_Provision_Asylum_Partnership_Shared_International_Commitments_Protection_Refugees_Migrants.pdf) · [2024 Act](https://www.legislation.gov.uk/ukpga/2024/8/enacted) · [Repeal provision](https://www.legislation.gov.uk/ukpga/2025/31/section/40)
- The trade model checks the treaty-linked start and exceptions, the treatment of earlier applications for protected designations, and the protection of acts under some earlier performers’ arrangements. It verifies that Procurement Act Schedule 9 took effect before the Trade Act received Royal Assent and that Schedule 2 took effect in two stages. The exact legal consequence of each link in section 7(3)–(4) remains open in the ledger. [Trade Act](https://www.legislation.gov.uk/ukpga/2024/6/enacted) · [Trade Act commencement](https://www.legislation.gov.uk/ukpga/2024/6/section/7) · [Later procurement appointment](https://www.legislation.gov.uk/uksi/2024/716/regulation/2)

[Hospital parking, Rwanda and trade models](../../../UKLaw/Legislation/Primary2024Events.lean) · [Statutory event proofs](StatutoryEvents.lean) · [Event source receipts](statutory-event-sources.json) · [Publication proofs](Publication.lean) · [Publication evidence](publication-findings.json)

## Replay

Run these commands from the repository root with the archived official sources in `.audit-cache`. The receipts record the source URLs and fingerprints. The horizon, statutory event and publication replays use the report and court captures listed in their receipts.

```bash
python3.12 -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2024/source-capture.json \
  --order-changes results/2026-12-11/primary-2024/order-changes.json \
  --welsh-editions results/2026-12-11/primary-2024/welsh-editions.json \
  --events results/2026-12-11/primary-2024/statutory-event-sources.json \
  --expect results/2026-12-11/primary-2024/coverage.json \
  --output .audit-cache/primary-cohorts/2024/replay
python3.12 -m audit.primary_2024_events \
  --capture results/2026-12-11/primary-2024/source-capture.json \
  --order-changes results/2026-12-11/primary-2024/order-changes.json \
  --expect results/2026-12-11/primary-2024/statutory-event-sources.json \
  --output .audit-cache/primary-cohorts/2024/replay
python3.12 -m audit.horizon_redress \
  --expect results/2026-12-11/primary-2024/horizon-sources.json \
  --output .audit-cache/primary-cohorts/2024/replay
python3.12 -m audit.primary_2024_publication \
  --expect results/2026-12-11/primary-2024/publication-findings.json \
  --output .audit-cache/primary-cohorts/2024/replay
```
