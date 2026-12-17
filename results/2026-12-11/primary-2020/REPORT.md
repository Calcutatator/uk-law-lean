# 2020 Acts and Measures in Lean

The audit verified all 61 original Acts and Measures in the 2020 catalogue, 57 whole editions dated 11 December 2026, and 5,960 entries in 61 complete official changes feeds. The three Acts registered under the `anaw` series are included. The date-specific XML endpoint returned 404 for two Northern Ireland Budget Acts, the Executive Committee (Functions) Act and the Housing (Amendment) Act. Their original editions and effects feeds are recorded. [Source coverage](source-coverage.json) · [Capture manifest](primary-sources.json)

Lean checked 153 timing readings across the 61 registrations in five proof files. These include 76 dated commencement readings, five dated deemed-commencement readings, 34 delegated appointments and 38 passages whose timing needs further interpretation. The audit verified the 80 original commencement instruments named in the Acts’ changes feeds, their 80 complete effects feeds containing 60 later effects, and ten Welsh-language editions across five Acts. [Timing and proof receipts](primary-timing/coverage.json) · [Capture with original instruments](source-capture.json) · [Instrument changes](order-changes.json) · [Welsh editions](welsh-editions.json)

## Provision assessment

The audit assessed **44,054 provision addresses** across the 61 registrations. Lean checked 194 proof files. The final replay matched 188 previously checked files byte for byte and checked six changed files in the kernel. The ledger records a result for each UK territory at each address. [Coverage and proof receipts](coverage.json) · [Incremental replay receipt](incremental-kernel.json) · [Lifecycle ledger](lifecycle.jsonl.gz)

| Commencement finding on 11 December 2026 | Provision–territory rows |
| --- | ---: |
| Whole commencement date established | 30,652 |
| Latest day by which the whole had started established | 655 |
| No whole commencement authority established | 60,525 |
| Extent unresolved | 24,896 |
| Outside published extent | 59,488 |

Of the 31,307 rows with a whole date or bound, 7,894 have no applicable ending located in the reviewed sources. A further 23,413 have later effects that need review. The Sentencing Act’s general appointment established dates in 20,202 provision–territory rows. Reading the Coronavirus Act appointments within their devolved powers resolved the four apparent conflicts for section 10(3). [Later-effects ledger](changes.jsonl.gz)

## Sentencing Code commencement and earlier convictions

The Secretary of State specified **1 December 2020** under section 416(1). The source check matched that day to 1,446 official commencement records. The general scope used in the audit excludes Schedules 22 and 26 and holds the Schedule 28 repeal entries for individual review under section 416(9). Part 6 of Schedule 22 started at **11 p.m. on 31 December 2020** under section 417(9). S.I. 2020/1520 amended its wording immediately before that time. The changes feed says four of the renumbered subparagraphs moved to Schedule 2, while regulation 5 and the revised Act place all four in Schedule 22. [Enacted section 416](https://www.legislation.gov.uk/ukpga/2020/17/section/416/enacted) · [General commencement](https://www.legislation.gov.uk/uksi/2020/1236/regulation/2/made) · [Pre-start amendments](https://www.legislation.gov.uk/uksi/2020/1520/regulation/5/made) · [Source and proof receipt](sentencing-sources.json)

Lean checks the conviction-date cutoff in section 2 and the maximum-penalty and exception conditions in the pre-consolidation Act. It also checks the paired committal in *R v Jex* [2021] EWCA Crim 1708. Committal in respect of the earlier suspended sentence used the saved Criminal Justice Act 2003 power. The later convictions used section 20 of the Code. The Court of Appeal read section 20(1)(d) as including the equivalent older power, whose reference is still absent from the printed words. [Section 2](https://www.legislation.gov.uk/ukpga/2020/17/section/2/2026-12-11) · [Pre-consolidation rule](https://www.legislation.gov.uk/ukpga/2020/9/section/1/2026-12-11) · [Judgment, paragraphs 26–39](https://www.judiciary.uk/wp-content/uploads/2022/07/R-v-Jex-Ors-2021-EWCA-Crim-1708.pdf#page=11) · [Lean cases](SentencingCommencementCases.lean)

The model also checks the 2 May 2022 start of Schedule 22 paragraph 24 for either-way offences and its omission on 14 July 2022. [Qualified start](https://www.legislation.gov.uk/uksi/2022/500/regulation/4/made) · [Omission](https://www.legislation.gov.uk/ukpga/2022/35/schedule/2/paragraph/21/enacted) · [Omission commencement](https://www.legislation.gov.uk/uksi/2022/816/regulation/3/made)

## Coronavirus Act mental-health provisions

The Welsh regulations commenced section 10 for its Welsh application at **9 a.m. on 27 March 2020** under section 87(4). The Northern Ireland order brought section 10(3) and Schedule 10 into force on **2 April 2020** under section 87(8). The Welsh appointment covers the Welsh mental-health provisions. The Northern Ireland limb has its own appointment. [Enabling powers](https://www.legislation.gov.uk/ukpga/2020/7/section/87/enacted) · [Welsh regulations](https://www.legislation.gov.uk/wsi/2020/366/regulation/2/made) · [Northern Ireland order](https://www.legislation.gov.uk/nisr/2020/58/article/2/made)

Lean checks when the temporary modifications in Schedule 10 Part 2 were in operation. The first suspension took effect on 10 August 2020, revival on 18 January 2021 and the second suspension on 10 May 2021. Part 2 expired on 25 March 2022. Section 89(2)(p) preserves Parts 3 and 4 and the supporting provisions to the extent they relate to those Parts. The suspension orders preserve the validity of qualifying assessment applications made during their respective operative periods. [First suspension](https://www.legislation.gov.uk/nisr/2020/141/made) · [Revival](https://www.legislation.gov.uk/nisr/2021/7/made) · [Second suspension and savings](https://www.legislation.gov.uk/nisr/2021/98/schedule/made) · [Expiry](https://www.legislation.gov.uk/ukpga/2020/7/section/89/2026-12-11) · [Source and proof receipt](coronavirus-mental-health-sources.json)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2020/source-capture.json \
  --order-changes results/2026-12-11/primary-2020/order-changes.json \
  --events results/2026-12-11/primary-2020/sentencing-sources.json \
  --welsh-editions results/2026-12-11/primary-2020/welsh-editions.json \
  --expect results/2026-12-11/primary-2020/coverage.json \
  --output .audit-cache/primary-cohorts/2020/provision-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2020/primary-sources.json \
  --expect results/2026-12-11/primary-2020/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2020/primary-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.sentencing_2020 \
  --expect results/2026-12-11/primary-2020/sentencing-sources.json \
  --output .audit-cache/primary-cohorts/2020/sentencing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.coronavirus_mental_health \
  --expect results/2026-12-11/primary-2020/coronavirus-mental-health-sources.json \
  --output .audit-cache/primary-cohorts/2020/mental-health-replay
```
