# 2015 Acts and Measures in Lean

The audit matched the original text of all 69 primary registrations from 2015. They comprise 37 UK Public General Acts, 13 Scottish Parliament Acts, ten Northern Ireland Assembly Acts, six Acts of the National Assembly for Wales and three Church Measures. The replay checks the catalogue page and the official XML for each registration. [Original and catalogue receipts](primary-sources.json)

Lean checked **162 timing readings** in six proof files. The readings include 90 dated commencements, seven deemed dates, four dated application rules and 37 delegated appointments. Twenty-three readings require further interpretation or evidence, and one depends on evidence of a specified event. The original timing run describes the clauses in the Acts. Later commencement instruments and changes supply further evidence of operative dates. [Coverage and Lean proofs](primary-timing/coverage.json)

The audit also verified **all 69 whole editions dated 11 December 2026** and the **6,607 effects** in the Acts’ complete changes feeds. The dated timing replay compares the authority wording with the originals and records differences at 50 addresses in 12 Acts. It checks the same 162 timing readings in Lean. [Edition and changes receipts](edition-capture.json) · [Dated timing proofs](edition-timing/coverage.json)

The audit obtained and verified the original XML and complete changes feeds for all **145 commencement instruments** named in those feeds. The assessment also checks the six Welsh-language original and dated edition pairs. [Original instrument capture](original-commencement-capture.json) · [Instrument effects](order-changes.json) · [Welsh editions](welsh-editions.json)

## Provision assessment

The completed run covers **39,592 provision addresses** across the 69 registrations. It compares 38,657 original and 37,267 dated addresses and assesses 1,604 later effects, including 178 whose target remains unresolved. Lean checked **213 proof files**. [Coverage and proof receipts](provision-assessment/coverage.json) · [Provision ledger](provision-assessment/provisions.jsonl.gz) · [Territorial ledger](provision-assessment/lifecycle.jsonl.gz)

| Commencement result | Provision and territory rows |
| --- | ---: |
| Whole commencement date established | 19,802 |
| Latest date by which the whole had started established | 91 |
| Outside publisher-recorded extent | 53,451 |
| Whole commencement authority unresolved | 75,555 |
| Extent unresolved | 9,464 |
| Conflicting whole-start candidates | 5 |

The source follow-up accounts for all 61 Welsh date-and-wording flags through the later omissions and substitution in the two Acts. It also resolves the five competing whole-start rows under the Justice Act (Northern Ireland) 2015. Schedule 8 started under the Act in July 2015. An order listed three of its paragraphs for commencement in October 2016, when the separate court reorganisation took effect. [Source review and Lean proofs](justice-commencement/REPORT.md)

## Trafficking defences and prosecution rules

Lean checks the age, causation and charge conditions in England and Wales and Northern Ireland, and the Scottish prosecution presumption. The model includes both captured editions of the England and Wales offence schedule and checks the scope of three Court of Appeal holdings. The source review verifies two commencement date discrepancies and a section reference discrepancy in Northern Ireland prosecution guidance, and a date discrepancy in a judgment’s XML metadata. [Source review and Lean proofs](trafficking-defences/REPORT.md)

## Consumer goods contracts and remedies

Lean checks the 1 October 2015 contract cutoff and selected rules on goods, defects and remedies. The worked cases cover the rejection period across a repair, the two six-month periods and the survival of earlier law for older contracts. [Source review and Lean proofs](consumer-goods/REPORT.md)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2015/primary-sources.json \
  --expect results/2026-12-11/primary-2015/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2015/original-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2015/edition-capture.json \
  --expect results/2026-12-11/primary-2015/edition-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2015/edition-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2015/original-commencement-capture.json \
  --order-changes results/2026-12-11/primary-2015/order-changes.json \
  --welsh-editions results/2026-12-11/primary-2015/welsh-editions.json \
  --expect results/2026-12-11/primary-2015/provision-assessment/coverage.json \
  --output .audit-cache/primary-cohorts/2015/provision-replay
```
