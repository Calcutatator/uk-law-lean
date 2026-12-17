# Updated commencement evidence for 2010–2025

The review resolves **228,341 additional provision and territory pairs** across 18 Acts. **887,053 remain open** in the 16-year series. Each of the 687,110 addresses is considered for England, Wales, Scotland and Northern Ireland. An address can occur in an original or later edition.

| Historical assessment | Previous | Change | Updated |
| --- | ---: | ---: | ---: |
| Whole start dated | 587,022 | +183,372 | 770,394 |
| Started by a known day | 134,826 | +44,944 | 179,770 |
| Outside published extent | 905,810 | +25 | 905,835 |
| Start scheduled later | 5,388 | +0 | 5,388 |
| Unresolved | 1,115,394 | -228,341 | 887,053 |
| All pairs | 2,748,440 | +0 | 2,748,440 |

Of the newly assigned starts, **222,140 retain the recorded later-effect warning**. For 6,176 the annual ledger had no warning. This does not establish that the text continues in force. The separate territorial exclusions have no start date.

## Sources of the change

| Act and review | Previously open | Exact | By a day | Outside | Still open |
| --- | ---: | ---: | ---: | ---: | ---: |
| [ukpga/2010/4](../primary-2010/tax-parts/REPORT.md) | 29,932 | 13,784 | 0 | 0 | 16,148 |
| [ukpga/2010/8](../primary-2010/tax-parts/REPORT.md) | 18,692 | 13,504 | 0 | 0 | 5,188 |
| [ukpga/2013/29](../primary-2013/finance-followup/REPORT.md) | 25,980 | 22,924 | 2,800 | 0 | 256 |
| [ukpga/2014/26](../primary-2014/finance-followup/REPORT.md) | 26,740 | 23,036 | 2,432 | 0 | 1,272 |
| [ukpga/2015/11](../finance-originals/REPORT.md) | 8,916 | 7,712 | 0 | 0 | 1,204 |
| [ukpga/2015/33](../finance-originals/REPORT.md) | 5,902 | 2,340 | 0 | 0 | 3,562 |
| [ukpga/2016/24](../primary-2016/finance-followup/REPORT.md) | 19,796 | 18,412 | 1,312 | 0 | 72 |
| [ukpga/2017/10](../finance-originals/REPORT.md) | 5,416 | 1,524 | 0 | 0 | 3,892 |
| [ukpga/2018/12](../primary-2018/data-protection-followup/REPORT.md) | 27,238 | 16 | 21,908 | 25 | 5,289 |
| [ukpga/2018/3](../finance-originals/REPORT.md) | 4,552 | 3,176 | 0 | 0 | 1,376 |
| [ukpga/2019/1](../finance-originals/REPORT.md) | 13,092 | 10,312 | 0 | 0 | 2,780 |
| [ukpga/2020/14](../finance-originals/REPORT.md) | 11,112 | 9,020 | 0 | 0 | 2,092 |
| [ukpga/2021/26](../primary-2021/finance-followup/REPORT.md) | 17,240 | 7,480 | 6,152 | 0 | 3,608 |
| [ukpga/2022/3](../finance-originals/REPORT.md) | 13,280 | 12,008 | 0 | 0 | 1,272 |
| [ukpga/2023/30](../primary-2023/finance-followup/REPORT.md) | 28,792 | 18,452 | 10,340 | 0 | 0 |
| [ukpga/2024/12](../finance-originals/REPORT.md) | 1,048 | 888 | 0 | 0 | 160 |
| [ukpga/2024/3](../finance-originals/REPORT.md) | 10,424 | 9,424 | 0 | 0 | 1,000 |
| [ukpga/2025/8](../finance-originals/REPORT.md) | 10,964 | 9,360 | 0 | 0 | 1,604 |

## What the proof checks

The [first review](../primary-followups/REPORT.md) already resolved 45,310 pairs. Each new decision must be absent from that ledger and match an unresolved annual address, territory, previous reading and extent. The Python reader rejects missing or repeated keys and checks the annual hashes. It keeps both values of the original flag for reported later effects.

The one permitted pre-year exception in this review is [Finance Act 2013 section 86(4)](https://www.legislation.gov.uk/ukpga/2013/29/section/86/enacted). It expressly deems the whole section in force on 20 March 1993. The reader accepts that date only for this section with the stated authority.

Lean checks each distinct transition, including the flag for later changes, then verifies totals by Act, status and year. The underlying legal readings and source extraction are separate steps. These totals cannot measure the share of UK law currently in force or the share with a model of its legal meaning.

## Largest remaining reviews

| Registration | Open pairs |
| --- | ---: |
| [ukpga/2024/13](https://www.legislation.gov.uk/ukpga/2024/13) | 23,076 |
| [ukpga/2023/52](https://www.legislation.gov.uk/ukpga/2023/52) | 16,693 |
| [ukpga/2010/4](https://www.legislation.gov.uk/ukpga/2010/4) | 16,148 |
| [ukpga/2016/25](https://www.legislation.gov.uk/ukpga/2016/25) | 14,980 |
| [ukpga/2018/22](https://www.legislation.gov.uk/ukpga/2018/22) | 14,716 |
| [ukpga/2023/29](https://www.legislation.gov.uk/ukpga/2023/29) | 13,457 |
| [ukpga/2013/24](https://www.legislation.gov.uk/ukpga/2013/24) | 12,152 |
| [ukpga/2017/7](https://www.legislation.gov.uk/ukpga/2017/7) | 11,300 |
| [ukpga/2017/32](https://www.legislation.gov.uk/ukpga/2017/32) | 11,248 |
| [ukpga/2023/32](https://www.legislation.gov.uk/ukpga/2023/32) | 10,092 |
| [ukpga/2023/55](https://www.legislation.gov.uk/ukpga/2023/55) | 9,808 |
| [ukpga/2023/50](https://www.legislation.gov.uk/ukpga/2023/50) | 9,468 |

[New decisions](resolutions.jsonl.gz) · [Receipt and remaining balances](coverage.json) · [Generated Lean](Checked.lean) · [Original series](../primary-series-2010/REPORT.md)

The following offline comparison regenerates the eight new studies against the cached source material, checks their outputs, reads the earlier ledgers and recompiles the new grouped proof.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.additional_followups --expect results/2026-12-11/primary-followups-2 --output .audit-cache/additional-replay
~~~

