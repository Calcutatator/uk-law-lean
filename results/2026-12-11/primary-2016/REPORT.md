# 2016 Acts and Measures in Lean

The audit matched the original text of all 87 primary registrations from 2016. They comprise 30 Northern Ireland Assembly Acts, 25 UK Public General Acts, 22 Scottish Parliament Acts, six Acts of the National Assembly for Wales, two Church Measures and two UK Local Acts. [Original and catalogue receipts](primary-sources.json)

The audit obtained and verified 85 whole editions dated 11 December 2026 and all 10,194 entries in the 87 Acts' changes feeds. The two Local Acts have original text and complete changes-feed receipts. Their dated XML endpoints returned 404. The dated timing replay compares the original authority clauses with the available revised text and records wording differences at 24 addresses across eight Acts. [Edition and changes capture](edition-capture.json) · [Dated timing replay](edition-timing/coverage.json)

The audit obtained and verified the original XML of all **212 commencement instruments** named in the Acts’ feeds. It also collected **213 complete instrument changes feeds**, including the related replacement order, and all six Welsh-language original and dated edition pairs. The provision-level Lean run uses those receipts. [Original instrument capture](original-commencement-capture.json) · [Instrument changes](order-changes.json) · [Welsh editions](welsh-editions.json)

## Northern Ireland Royal Assent

The dates in two original XML metadata fields differ from the dates printed in the Acts. Each original print agrees with the Assembly's record. Both dated XML editions carry the correct date in their metadata. [Source and proof receipts](assent-sources.json)

| Act | Date in original XML metadata | Royal Assent |
| --- | --- | --- |
| Departments Act (Northern Ireland) 2016 | 22 February 2016 | **29 February 2016** |
| Budget (No. 2) Act (Northern Ireland) 2016 | 25 July 2016 | **29 July 2016** |

Section 3 of the Departments Act took effect on the assent date under the statutory default. The other sections and schedules began on **8 May 2016**, appointed jointly by the First Minister and deputy First Minister. The original XML's earlier date belongs to the publisher's metadata. [Assembly record](https://www.niassembly.gov.uk/assembly-business/legislation/2011-2016-mandate/primary-legislation-current-bills/departments-bill/) · [Original print, PDF page 5](https://www.legislation.gov.uk/nia/2016/5/pdfs/nia_20160005_en.pdf#page=5) · [Commencement order](https://www.legislation.gov.uk/nisr/2016/89/article/2/made)

The Budget Act took effect under the same statutory default on **29 July 2016**. The Budget (No. 3) Act (Northern Ireland) 2020 repealed it in full on **25 November 2020**. Lean checks the default and the order of the verified dates. [Assembly record](https://www.niassembly.gov.uk/assembly-business/legislation/2016-2017-mandate/primary-legislation---current-bills/budget-no.-2-bill/) · [Original print, PDF page 5](https://www.legislation.gov.uk/nia/2016/30/pdfs/nia_20160030_en.pdf#page=5) · [Northern Ireland interpretation rule](https://www.legislation.gov.uk/apni/1954/33/section/14) · [Repeal schedule](https://www.legislation.gov.uk/nia/2020/6/schedule/5/enacted) · [Lean cases](NorthernIrelandAssent.lean)

The original-text replay uses both verified assent dates. Lean checked **193 readings** across all 87 Acts, including 92 dated commencement readings, seven deemed dates, two dated application rules, 65 delegated appointments and 27 readings that require further interpretation or evidence. The two Northern Ireland defaults are included in the dated commencement count. [Coverage and proof receipts](primary-timing/coverage.json)

## Provision assessment

The completed assessment covers **60,558 distinct provision addresses** across all 87 registrations. It compares 56,439 original and 58,808 dated provision addresses and records 3,402 later effects against specific provision targets or as unresolved. Lean checked **337 proof files**. [Coverage and proof receipts](provision-assessment/coverage.json) · [Provision ledger](provision-assessment/provisions.jsonl.gz) · [Territorial ledger](provision-assessment/lifecycle.jsonl.gz) · [Later-effects ledger](provision-assessment/changes.jsonl.gz)

| Commencement result | Provision and territory rows |
| --- | ---: |
| Whole commencement date established | 23,603 |
| Latest date by which the whole had started established | 7,526 |
| Outside publisher-recorded extent | 106,121 |
| Whole commencement authority unresolved | 97,982 |
| Extent unresolved | 7,000 |

The assessed effects include **497** for which the target remains unresolved and **14** whose date is after 11 December 2026. A commencement date establishes a start. Continuing application also depends on later changes and savings.

The publication comparison flags a single date-and-wording mismatch at Environment (Wales) Act 2016 section 84(4)(a). The consolidated text shows the omission directed by the Local Government Finance (Wales) Act 2024 from 16 November 2024. The publisher records England and Wales extent and Wales-only territorial application for the same effect. The flagged England row needs a territorial metadata review. [Amending schedule](https://www.legislation.gov.uk/asc/2024/6/schedule/paragraph/20/enacted) · [Commencement provision](https://www.legislation.gov.uk/asc/2024/6/section/23/enacted)

## Welsh occupation contracts

The follow-up verifies selected rules under the Renting Homes (Wales) Act 2016 using both language editions, the amending instruments and two judgments. It checks conversion, notice and written-statement deadlines, and how the first electrical report affects rent. The original prints confirm three Welsh drafting defects. A repeated paragraph in the English edition is a separate consolidation error. [Source coverage and Lean proofs](occupation-contracts/REPORT.md)

## Welsh emissions targets and carbon budgets

Lean verifies the budget timetable, the targets and credit limits in the captured regulations, and the first statutory statement's two emissions results. The audit checks the late setting of the 2026–2030 budget and confirms two drafting defects in the implementing regulations and one publication discrepancy in the Act. [Source coverage and Lean proofs](climate-budgets/REPORT.md)

## Houses in multiple occupation

Lean checks the definition’s occupancy and household thresholds, exceptions, and the link to the Northern Ireland fire safety rules from 1 April 2019. It also checks the duration and limited application of continuation notices and how earlier registrations carry into licences. [Source coverage and Lean proofs](houses-in-multiple-occupation/REPORT.md)

## Rent repayment orders in England

Lean checks which rules govern a continuing offence that crosses 1 May 2026, who can be ordered to repay rent, and the timing and amount limits for applications and awards. The review links the commencement and saving provisions to the decisions in *Rakusen* and *Moh*. [Source coverage and Lean proofs](rent-repayment-orders/REPORT.md)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.northern_ireland_2016_assent \
  --expect results/2026-12-11/primary-2016/assent-sources.json \
  --output .audit-cache/primary-cohorts/2016/assent-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2016/primary-sources.json \
  --events results/2026-12-11/primary-2016/assent-sources.json \
  --expect results/2026-12-11/primary-2016/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2016/timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2016/edition-capture.json \
  --events results/2026-12-11/primary-2016/assent-sources.json \
  --expect results/2026-12-11/primary-2016/edition-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2016/edition-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2016/source-capture.json \
  --order-changes results/2026-12-11/primary-2016/order-changes.json \
  --events results/2026-12-11/primary-2016/assent-sources.json \
  --welsh-editions results/2026-12-11/primary-2016/welsh-editions.json \
  --expect results/2026-12-11/primary-2016/provision-assessment/coverage.json \
  --output .audit-cache/primary-cohorts/2016/provision-replay
```
