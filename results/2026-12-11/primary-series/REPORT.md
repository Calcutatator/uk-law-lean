# Commencement of UK primary legislation, 2012–2025

As of 11 December 2026 the assessment covers **926 registrations** and **556,985 distinct provision addresses**. Each address has separate results for England, Wales, Scotland and Northern Ireland. The four results describe evidence of commencement in the relevant territory. A provision that commenced may have been repealed, superseded or saved for particular cases.

| Year | Registrations | Addresses | Territory rows | Whole start | Started by | Future | Outside extent | Unresolved | Annual proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [2012](../primary-2012/provision-assessment/coverage.json) | 44 | 36,927 | 147,708 | 46,975 | 28,629 | 0 | 46,676 | 25,428 | 458 |
| [2013](../primary-2013/provision-assessment/coverage.json) | 73 | 44,901 | 179,604 | 27,779 | 15,521 | 0 | 51,103 | 85,201 | 340 |
| [2014](../primary-2014/provision-assessment/coverage.json) | 72 | 55,663 | 222,652 | 13,141 | 1,646 | 0 | 87,710 | 120,155 | 206 |
| [2015](../primary-2015/provision-assessment/coverage.json) | 69 | 39,592 | 158,368 | 19,807 | 91 | 0 | 53,451 | 85,019 | 213 |
| [2016](../primary-2016/provision-assessment/coverage.json) | 87 | 60,558 | 242,232 | 23,603 | 7,526 | 0 | 106,121 | 104,982 | 337 |
| [2017](../primary-2017/coverage.json) | 48 | 33,832 | 135,328 | 15,152 | 2,862 | 0 | 31,688 | 85,626 | 208 |
| [2018](../primary-2018/coverage.json) | 66 | 32,516 | 130,064 | 17,931 | 177 | 0 | 29,991 | 81,965 | 214 |
| [2019](../primary-2019/coverage.json) | 53 | 17,441 | 69,764 | 9,174 | 519 | 0 | 27,428 | 32,643 | 87 |
| [2020](../primary-2020/coverage.json) | 61 | 44,054 | 176,216 | 30,652 | 655 | 0 | 59,488 | 85,421 | 194 |
| [2021](../primary-2021/coverage.json) | 70 | 34,563 | 138,252 | 29,877 | 1,139 | 0 | 46,137 | 61,099 | 263 |
| [2022](../primary-2022/coverage.json) | 93 | 40,162 | 160,648 | 29,260 | 7,464 | 54 | 51,696 | 72,174 | 367 |
| [2023](../primary-2023/coverage.json) | 69 | 53,568 | 214,272 | 55,652 | 7,757 | 0 | 33,654 | 117,209 | 595 |
| [2024](../primary-2024/coverage.json) | 53 | 27,094 | 108,376 | 10,938 | 3,677 | 1,614 | 37,085 | 55,062 | 180 |
| [2025](../primary-2025/coverage.json) | 68 | 36,114 | 144,456 | 17,830 | 11,331 | 3,720 | 60,762 | 50,813 | 333 |
| **Total** | **926** | **556,985** | **2,227,940** | **347,771** | **88,994** | **5,388** | **722,990** | **1,062,797** | **3,995** |

A **whole start** has a specific day. **Started by** records an upper bound where a later instrument commenced the remainder. **Future** records starts or bounds after the review date. **Outside extent** means the territory falls outside the recorded territorial scope. An address can be inside scope and still have no verified start.

The unresolved rows include 969,733 without sufficient commencement authority, 93,060 without a resolved territorial scope and 4 conflicting dates. An unresolved row cannot establish that the provision is dormant.

The [reader](../../../audit/primary_series.py) replays the [2013–2025 comparison](../primary-span/REPORT.md) and its [conflict review](../primary-span-conflicts/REPORT.md). It moves 30 previously conflicting rows to whole starts exactly once. It checks each earlier year's roster, evidence hashes, proof inventory and the two complete address and territory ledgers. Annual proof files are counted within the provision assessments. Separate case studies add no addresses. The [Lean proof](Checked.lean) checks partitions and sums. The [receipt](coverage.json) identifies the annual inputs. This comparison checks the published annual proof hashes. Full kernel replays for the individual years have separate instructions.

No UK-wide percentage of currently operative law follows from these counts. The current series covers primary registrations for these years. A legal answer may also depend on earlier Acts, later amendments, secondary rules, transitional provisions, the relevant facts and binding judgments.

```sh
python -m audit.primary_series --expect results/2026-12-11/primary-series/coverage.json --output .audit-cache/series-replay
```
