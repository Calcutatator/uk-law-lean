# 2021 Acts and Measures in Lean

The official 2021 catalogue lists 70 primary registrations. The audit verified all 70 original texts, 69 whole revised editions dated 11 December 2026, and 6,278 entries in 70 complete changes feeds. It verified the originals of all 119 commencement instruments identified by those feeds, 120 related instrument feeds with 64 effects, and eight Welsh-language editions across four Acts. The publisher supplies the Budget (No. 2) Act (Northern Ireland) 2021 only as enacted. [Source coverage](source-coverage.json) · [Capture manifest](source-capture.json) · [Instrument changes](order-changes.json) · [Welsh editions](welsh-editions.json) · [Published Budget Act](https://www.legislation.gov.uk/nia/2021/5/enacted)

## Primary timing

Lean checked 159 timing readings across the 2021 catalogue. They include 86 commencement readings with a date, nine of which use the statutory default. There are also eight dated application readings and one deemed commencement. The other readings record 40 delegated appointments, three events awaiting corroboration and 21 passages whose timing needs further interpretation. [Primary timing and proof receipts](primary-timing/coverage.json)

## Provision assessment

The cohort run reconciled the Acts, instruments and published editions at **34,563 provision addresses**. Lean checked the results in 263 proof files. The final replay reused 259 byte-identical checked files and ran the kernel on four changed files. The lifecycle ledger has one row for each of the four UK territories at each address. [Coverage and proof receipts](coverage.json) · [Incremental replay receipt](incremental-kernel.json) · [Lifecycle ledger](lifecycle.jsonl.gz)

| Commencement finding on 11 December 2026 | Provision–territory rows |
| --- | ---: |
| Whole commencement date established | 29,877 |
| Latest day by which the whole had started established | 1,139 |
| No whole commencement authority established | 58,395 |
| Extent unresolved | 2,704 |
| Outside published extent | 46,137 |

Of the rows with a whole date or bound, 12,649 have no applicable ending located in the reviewed sources. A further 18,367 have later effects that need review. The ledger records 1,018 later effects in the cohort, including 211 effects with unresolved targets. Reconciling the Environment Act’s direct and Northern Ireland authorities established whole commencement dates in 3,697 additional rows. Unresolved starts include purpose-specific stages and the Northern Ireland policy duty whose commencement depends on the final laying described below. [Later-effects ledger](changes.jsonl.gz) · [Environment Act commencement](https://www.legislation.gov.uk/ukpga/2021/30/section/147/2026-12-11)

## Fire Safety Act and residential regulations

Section 1 of the Fire Safety Act 2021 started on 1 October 2021 for Wales and 16 May 2022 for England. Section 2's power to amend the Order started on 29 June 2021. Section 3 started when section 1 came fully into force for England on 16 May 2022. Lean checks the parts of buildings brought within article 6, the conditions on using the amendment power and the distinction between the responsible person and others whose control gives rise to a duty. [Fire Safety Act 2021](https://www.legislation.gov.uk/ukpga/2021/24/2026-12-11) · [Welsh commencement regulations](https://www.legislation.gov.uk/wsi/2021/1092/made) · [English commencement regulations](https://www.legislation.gov.uk/uksi/2022/544/made)

The original article 50 evidence rule applied to risk-based guidance in relation to relevant buildings in England. From 1 October 2023, evidence that applicable article 50 guidance was followed can support a finding of compliance with a covered duty in England and Wales. Evidence of departing from the guidance can support a finding of breach. The separate consultation rule continues to apply to revising or withdrawing risk-based guidance in relation to relevant buildings in England. [Fire Safety Order, article 50](https://www.legislation.gov.uk/uksi/2005/1541/article/50/2026-12-11) · [English appointment](https://www.legislation.gov.uk/uksi/2023/362/regulation/4/made) · [Welsh appointment](https://www.legislation.gov.uk/wsi/2023/914/regulation/3/made)

The 2022 England regulations began on 23 January 2023. The audit checks the thresholds for high-rise duties, annual fire-door information and door checks in buildings above 11 metres. Lean checks which floors count towards the seven-storey threshold and when a fault report is required. The 2025 evacuation-plan regulations began on 6 April 2026. Their additional route covers residential buildings above 11 metres with a simultaneous evacuation strategy. The model checks assessment offers and requests, when mitigation costs can be shared, the effect of an early review on annual deadlines, representation and the explicit-consent and data-protection conditions for sharing individual information. The building plan duty applies to every specified building. [2022 regulations](https://www.legislation.gov.uk/uksi/2022/547/2026-12-11) · [2025 regulations](https://www.legislation.gov.uk/uksi/2025/797/2026-12-11) · [Case proofs](FireSafetyCases.lean) · [Source and proof receipts](fire-safety-sources.json)

### Duplicate XML addresses in article 6

The current XML of the Fire Safety Order assigns the same identifier and URI to article 6(1A)(a) and (1B)(a). It repeats the same pattern for (1A)(b) and (1B)(b). The audit recovers the four distinct paragraphs from their numbered sequence and verifies their wording against the enacted insertion. Lean checks that the four published references contain only two distinct URIs. [Dated Order XML](https://www.legislation.gov.uk/uksi/2005/1541/2026-12-11/data.xml) · [Enacted amendment](https://www.legislation.gov.uk/ukpga/2021/24/section/1/enacted) · [Address evidence](fire-safety-sources.json)

## Northern Ireland 2021–22 Budget

The Budget (No. 2) Act was passed on 4 August 2021. Its main spending and resource authority relates to the year ending 31 March 2022. The Budget Act (Northern Ireland) 2022 superseded the 2021 issue, appropriation and non-accruing resource authorities for that year on 24 March 2022. It also replaced the 2021 Act's limits on accruing resources. Lean checks the replacement aggregate issue of £21,827,567,000 and non-accruing resource amount of £24,645,707,000. It checks the borrowing repayment boundary, the original-only Act's four express repeals and the distinction between the 2021–22 and 2022–23 service years. [2021 original](https://www.legislation.gov.uk/nia/2021/5/enacted) · [2022 replacement](https://www.legislation.gov.uk/nia/2022/6/enacted) · [Budget sources](northern-ireland-budget-sources.json) · [Lean witnesses](NorthernIrelandBudgetProofs.lean)

## Scottish forensic medical services

The Act started in two stages. Sections 17 to 21 started on 21 January 2021, and sections 1 to 16 and the schedule started on 1 April 2022. Lean checks the self-referral threshold, the separate police referral route, the professional-judgment exception, and evidence storage and transfer duties. It checks the amended police definitions from April 2022 and the June 2023 extension to people designated for relevant investigations under the Service Police Complaints Commissioner’s functions. [Dated Act](https://www.legislation.gov.uk/asp/2021/3/2026-12-11) · [Commencement regulations](https://www.legislation.gov.uk/ssi/2022/24/regulation/2/made) · [2022 police amendments](https://www.legislation.gov.uk/uksi/2022/261/made) · [2023 complaints regulations](https://www.legislation.gov.uk/uksi/2023/624/schedule/1/paragraph/8/made)

The ordinary 26-month retention period begins on the day the examination starts. The model checks the separate 30-day period after a qualifying destruction request, withdrawal before expiry, and the effect of a pending police transfer request before or after expiry. It checks separately what happens if a health board later establishes that a person who self-referred was under the age threshold. A deemed examination whose start day is unresolved needs case-specific evidence. The calendar calculation follows the Court of Session’s treatment of an included first day in *Pacitti Jones v O’Brien* and checks both normal and short final months. The two reporting duties use separate clocks. [Retention regulations](https://www.legislation.gov.uk/ssi/2022/89/regulation/2/made) · [Destruction rule](https://www.legislation.gov.uk/asp/2021/3/section/8/2026-12-11) · [Later age discovery](https://www.legislation.gov.uk/asp/2021/3/section/11/2026-12-11) · [Court of Session judgment](https://www.scotcourts.gov.uk/media/j0ym05jv/2005csih56-pacitti-jones-vclaire-obrien.pdf#page=5) · [Scottish drafting manual](https://www.gov.scot/binaries/content/documents/govscot/publications/advice-and-guidance/2018/12/drafting-matters/documents/00543712-pdf/00543712-pdf/govscot%253Adocument/00543712.pdf#page=26) · [Source and proof receipts](forensic-medical-services-sources.json) · [Lean witnesses](ScottishForensicMedicalServices.lean)

## Scottish secure tenancies and domestic abuse

Section 22 of the Domestic Abuse (Protection) (Scotland) Act 2021 started on 1 August 2026. The same instrument started sections 2 and 3 for the housing provisions in Part 2. Lean checks the two branches of the new ground in paragraph 15A of Schedule 2 to the Housing (Scotland) Act 2001. The sole-tenant route concerns possession so the landlord can let the home to the protected person. The joint-tenancy route ends the other tenant’s interest. The model checks qualifying occupation, notice timing, the reasonableness and conviction routes, the 28-day offer duty after termination of the tenancy and the exception for a protected person or qualifying family member in removal proceedings. [Commencement regulations](https://www.legislation.gov.uk/ssi/2025/400/regulation/2/made) · [Housing ground](https://www.legislation.gov.uk/asp/2001/10/schedule/2/paragraph/15A/2026-12-11) · [Court powers](https://www.legislation.gov.uk/asp/2001/10/section/16/2026-12-11) · [Consequential rules](https://www.legislation.gov.uk/ssi/2026/133/made)

Lean checks the £5,000 boundary in the added summary cause rule and the claim forms made available on 5 October 2026. Rule 2(4)(a) in the published XML joins the second form’s label as `Form3zb`. The King’s Printer’s original print and Schedule 1 give `Form 3zb`. The discrepancy is in publication spacing. [XML](https://www.legislation.gov.uk/ssi/2026/253/made/data.xml) · [Original print](https://www.legislation.gov.uk/ssi/2026/253/pdfs/ssi_20260253_en.pdf#page=1) · [Source and proof receipts](domestic-abuse-housing-sources.json) · [Lean witnesses](ScottishDomesticAbuseHousing.lean)

## Environment Act 2021

Lean checks the Royal Assent start for section 63 and the unqualified sections of Part 8, the geographic limits in section 147(2), and the Northern Ireland order’s two dates and statutory event exception. All 84 dated feed entries attributed to section 147(2) give 9 January 2022. The section 53 entry marks that start as whole. Section 147(2)(c) limits it to Great Britain, and the Northern Ireland order starts the remaining geographic application on 28 February 2022. The two water-quality branches and the split in commencement of the REACH powers depend on the legislation or regulation-making power in question. [Statutory commencement](https://www.legislation.gov.uk/ukpga/2021/30/section/147/2026-12-11) · [Northern Ireland order](https://www.legislation.gov.uk/nisr/2022/54/article/2/made) · [Assembly approval](https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/session-20212022/tuesday-22-february-2022/) · [Environment Act sources](environment-act-sources.json)

The dated Act and changes feed give 25 July 2022 for Schedule 2 paragraph 8. The order excludes that paragraph from the July 2022 appointment and starts it six months after the final policy statement is laid. Defra records the due-regard duty as commencing on 2 September 2026. That date is consistent with the final statement’s cover date of 2 March 2026. The original final-laying record remains unverified. Lean distinguishes dates derived from an evidenced final laying from the departments’ reported start and checks the scope and exclusions of the due-regard duty. [Published annotation](https://www.legislation.gov.uk/ukpga/2021/30/schedule/2/paragraph/8/2026-12-11) · [Commencement order](https://www.legislation.gov.uk/nisr/2022/54/article/2/made) · [Defra review](https://www.gov.uk/government/publications/environment-act-2021-post-legislative-scrutiny-memorandum/environment-act-2021-post-legislative-scrutiny-memorandum) · [Final statement](https://www.daera-ni.gov.uk/publications/ni-environment-principles-policy-statement) · [Lean cases](EnvironmentActCases.lean)

## Welsh smoke control

The 2021 Act’s Welsh fireplace and fuel amendments started on 16 April 2025. On 31 July 2025, the 2024 Welsh Act repealed the amending Part and its commencement power, extended the civil smoke-emission penalty regime to Wales, and inserted the separate Welsh fuel offences. Lean checks the £175 to £300 statutory penalty range, the 28-day objection and appeal periods, the two 56-day decision periods, the conditions on notices and fuel offences, and the roles of the Secretary of State and Welsh Ministers. [April commencement](https://www.legislation.gov.uk/wsi/2025/491/regulation/2/made) · [July commencement](https://www.legislation.gov.uk/wsi/2025/937/article/2/made) · [Current Welsh fuel offences](https://www.legislation.gov.uk/ukpga/1993/11/section/19F/2026-12-11) · [Lean cases](WelshSmokeControlCases.lean)

The original English and Welsh amendment instructions replace `Secretary of State` with `the relevant national authority` at three places. The earlier wording already has a definite article at each site. Lean reproduces the literal substitution and verifies three repeated articles in the dated Clean Air Act, one in Schedule 1A paragraph 4(4) and two in paragraph 4(5). The amendment has been in force since 31 July 2025. [Original English print, page 23](https://www.legislation.gov.uk/asc/2024/2/pdfs/asc_20240002_en.pdf#page=23) · [Welsh amendment](https://www.legislation.gov.uk/cy/asc/2024/2/schedule/1/paragraph/5/enacted) · [Receiving provision](https://www.legislation.gov.uk/ukpga/1993/11/schedule/1A/paragraph/4/2026-12-11) · [Source receipts](welsh-smoke-control-sources.json) · [Lean substitutions](WelshSmokeRepeats.lean)

## Replay

Use the archived official XML in `.audit-cache`. The receipts contain the source URLs and fingerprints.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2021/source-capture.json \
  --order-changes results/2026-12-11/primary-2021/order-changes.json \
  --events results/2026-12-11/primary-2021/environment-act-sources.json \
  --welsh-editions results/2026-12-11/primary-2021/welsh-editions.json \
  --expect results/2026-12-11/primary-2021/coverage.json \
  --output .audit-cache/primary-cohorts/2021/provision-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --expect results/2026-12-11/primary-2021/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2021/primary-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.fire_safety \
  --expect results/2026-12-11/primary-2021/fire-safety-sources.json \
  --output .audit-cache/primary-cohorts/2021/fire-safety/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.northern_ireland_budget_2021 \
  --expect results/2026-12-11/primary-2021/northern-ireland-budget-sources.json \
  --output .audit-cache/primary-cohorts/2021/budget-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scottish_forensic_medical_services \
  --expect results/2026-12-11/primary-2021/forensic-medical-services-sources.json \
  --output .audit-cache/primary-cohorts/2021/forensic-medical-services-replayed.json
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scottish_domestic_abuse_housing \
  --expect results/2026-12-11/primary-2021/domestic-abuse-housing-sources.json \
  --output .audit-cache/primary-cohorts/2021/domestic-abuse-housing-replayed.json
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.environment_act_2021 \
  --expect results/2026-12-11/primary-2021/environment-act-sources.json \
  --output .audit-cache/primary-cohorts/2021/environment-act-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_smoke_control \
  --expect results/2026-12-11/primary-2021/welsh-smoke-control-sources.json \
  --output .audit-cache/primary-cohorts/2021/welsh-smoke-replay
```
