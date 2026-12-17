# 2017 Acts and Measures in Lean

The audit matched the original text of all 48 primary registrations from 2017. They comprise 35 UK Public General Acts, seven Scottish Parliament Acts, four Acts of the National Assembly for Wales and two UK Local Acts. Lean checked 108 original timing readings. These include 49 dated starts, five deemed starts, 32 delegated appointments and one appointment deadline. Twenty readings require further interpretation and one depends on evidence of an event. [Original and catalogue receipts](primary-sources.json) · [Timing and Lean proof receipts](primary-timing/coverage.json)

The audit also verified 46 whole editions dated 11 December 2026 and all 5,776 entries in the 48 Act changes feeds. The two Local Acts have original text and complete changes-feed receipts. Their dated XML endpoints returned 404. The dated timing replay compares the published clauses with the originals. [Edition capture](edition-capture.json) · [Source coverage](source-coverage.json) · [Dated timing replay](edition-timing/coverage.json)

The audit verified the originals of all 99 commencement instruments cited in the Act changes feeds and checked 29 entries across their complete changes feeds. It also checked the original and dated Welsh editions of all four Welsh Acts. [Original commencement instruments](source-capture.json) · [Instrument changes](order-changes.json) · [Welsh editions](welsh-editions.json)

## Provision assessment

The territorial reassessment covers **33,832 provision addresses** across all 48 registrations. Lean checked **226 proof files**. The ledger records where a whole commencement date or bound follows from the Act, the appointment and its territorial scope. Later changes can affect whether a provision continues to apply. [Updated coverage and proof receipts](territorial-reassessment/coverage.json) · [Lifecycle ledger](territorial-reassessment/lifecycle.jsonl.gz) · [Later-effects ledger](territorial-reassessment/changes.jsonl.gz)

| Commencement result | Provision and territory rows |
| --- | ---: |
| Whole commencement date established | 15,709 |
| Latest date by which the whole had started established | 2,973 |
| Outside publisher-recorded extent | 31,688 |
| Whole commencement authority unresolved | 78,322 |
| Extent unresolved | 6,636 |

The new ledger changes 838 start readings for the Criminal Finances Act 2017. It establishes a whole commencement date or bound in 707 rows that had lacked a date or contained overlapping dates. It reopens 14 previously dated rows where whole commencement needs more evidence. The net increase is **693 rows**. The earlier cohort remains available as the basis for the comparison across 2017–2025. [Original coverage](coverage.json) · [Original lifecycle ledger](lifecycle.jsonl.gz) · [Territorial appointment comparison](../territorial-appointments/REPORT.md)

The three Schedule 1 paragraphs now have the dates established in the review of the original orders. The October 2017 appointments govern in the parts of Great Britain to which each paragraph extends. The separate 2021 appointment governs paragraphs 14 and 24 in Northern Ireland. The new ledger incorporates the resolution of all 25 overlapping dates. [Criminal Finances Act source review and Lean proofs](criminal-finances-commencement/REPORT.md)

## Scottish third-party contract rights

Sections 12 to 14 began on **31 October 2017**, the day after Royal Assent. Sections 1 to 11 began on **26 February 2018**. The audit matched all 11 appointment entries to regulation 2 and compared the operative wording of every section with the 11 December 2026 edition. The texts agree after normalising typographic apostrophes. [Dated Act](https://www.legislation.gov.uk/asp/2017/5/2026-12-11) · [Commencement order](https://www.legislation.gov.uk/ssi/2018/8/regulation/2/made) · [Source receipt](scottish-third-party-rights-sources.json)

Lean checks when a person can acquire a right under someone else's contract, when a condition permits them to use it, and which changes can affect the right. The tests distinguish the protections for an earlier event, notice and material reliance. They also check remedies, defences, the two routes to being treated as a party to an arbitration agreement, and the classification of an enforceable undertaking for prescription. Courts still determine facts such as whether the parties intended to benefit a person and what their agreement provides. [Lean model](../../../UKLaw/Legislation/ScottishThirdPartyRights.lean) · [Checked cases](ScottishThirdPartyRightsCases.lean) · [Arbitration definitions](https://www.legislation.gov.uk/asp/2010/1/section/4) · [Prescription classification](https://www.legislation.gov.uk/asp/2017/5/section/10)

The model checks when the former common-law rule still matters for older contracts and when a statutory replacement prevents an older right from being invoked. In *The Engine Yard*, the Outer House rejected the alleged right to demand delivery of a collateral warranty under a 2017 appointment. In *New House Purchasers*, the sheriff held that the earlier agreement conferred no benefit on the lender and could not impose the asserted duty on it. Lean checks the commencement boundary in both cases and uses the courts' findings about the contracts as inputs. [The Engine Yard, paragraphs 22–23 and 29](https://www.scotcourts.gov.uk/media/edxn0hhi/2024csoh13-the-engine-yard-edinburgh-limited-and-another-against-bayne-stevenson-associates-limited.pdf#page=14) · [New House Purchasers, paragraphs 17 and 24](https://www.scotcourts.gov.uk/media/t0lfkoeb/2025sckil16-new-house-purchasers-limited-against-jay-margaret-steel.pdf#page=4) · [Abolition and transitional rule](https://www.legislation.gov.uk/asp/2017/5/section/11)

## Digital Economy Act and age assurance

The July 2017 commencement order brought section 14 into force for making commercial-basis regulations under section 14(2). The Act's complete changes feed and the government's statement support the finding that the substantive duty in section 14(1) never commenced. Part 3 was repealed on **26 October 2023**, when the Online Safety Act received Royal Assent. [2017 commencement order](https://www.legislation.gov.uk/uksi/2017/765/regulation/2/made) · [Government statement](https://questions-statements.parliament.uk/written-questions/detail/2021-02-02/HL12891) · [Repeal provision](https://www.legislation.gov.uk/ukpga/2023/50/section/212/enacted) · [Source and proof receipt](provider-age-assurance-sources.json)

The provider duties in section 81 of the Online Safety Act began on **17 January 2025**. Lean checks the boundaries of that duty, including the UK connection, excluded service parts and separate obligations to use highly effective age assurance, keep a record of the method and relevant privacy considerations, and publish a summary. The underlying definition of excluded on-demand service parts includes the Media Act amendment that commenced on **23 August 2024**. [Scope of the duties](https://www.legislation.gov.uk/ukpga/2023/50/section/80/2026-12-11) · [Provider duties](https://www.legislation.gov.uk/ukpga/2023/50/section/81/2026-12-11) · [Appointment](https://www.legislation.gov.uk/uksi/2024/1333/regulation/2/made) · [Lean cases](ProviderAgeAssuranceCases.lean)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2017/primary-sources.json \
  --expect results/2026-12-11/primary-2017/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2017/original-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2017/edition-capture.json \
  --expect results/2026-12-11/primary-2017/edition-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2017/edition-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2017/source-capture.json \
  --order-changes results/2026-12-11/primary-2017/order-changes.json \
  --welsh-editions results/2026-12-11/primary-2017/welsh-editions.json \
  --expect results/2026-12-11/primary-2017/territorial-reassessment/coverage.json \
  --output .audit-cache/primary-cohorts/2017/provision-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scottish_third_party_rights \
  --expect results/2026-12-11/primary-2017/scottish-third-party-rights-sources.json \
  --output .audit-cache/primary-cohorts/2017/contract-rights-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.provider_age_assurance \
  --expect results/2026-12-11/primary-2017/provider-age-assurance-sources.json \
  --output .audit-cache/primary-cohorts/2017/age-assurance-replay
```
