# UK primary legislation, 2013–2025

The annual assessments cover **882 distinct catalogue registrations** for these years. The two annual ledgers agree on **520,058 distinct provision addresses**. Each address occurs exactly once for England, Wales, Scotland and Northern Ireland, giving 2,080,232 rows in each ledger. The review date is 11 December 2026.

These counts describe commencement evidence. A start date alone cannot establish that wording remains in force. Repeals, expiry, savings, qualifications and later amendments may affect the result. No denominator for law currently in force is established.

## Annual checks

Each linked receipt records its own proof and ledger hashes. The five classification columns count address and territory pairs.

| Year | Registrations | Addresses | Rows | Whole start | Started by | Future | Outside extent | Unresolved | Proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [2013](../primary-2013/provision-assessment/coverage.json) | 73 | 44,901 | 179,604 | 27,779 | 15,521 | 0 | 51,103 | 85,201 | 340 |
| [2014](../primary-2014/provision-assessment/coverage.json) | 72 | 55,663 | 222,652 | 13,141 | 1,646 | 0 | 87,710 | 120,155 | 206 |
| [2015](../primary-2015/provision-assessment/coverage.json) | 69 | 39,592 | 158,368 | 19,802 | 91 | 0 | 53,451 | 85,024 | 213 |
| [2016](../primary-2016/provision-assessment/coverage.json) | 87 | 60,558 | 242,232 | 23,603 | 7,526 | 0 | 106,121 | 104,982 | 337 |
| [2017](../primary-2017/coverage.json) | 48 | 33,832 | 135,328 | 15,127 | 2,862 | 0 | 31,688 | 85,651 | 208 |
| [2018](../primary-2018/coverage.json) | 66 | 32,516 | 130,064 | 17,931 | 177 | 0 | 29,991 | 81,965 | 214 |
| [2019](../primary-2019/coverage.json) | 53 | 17,441 | 69,764 | 9,174 | 519 | 0 | 27,428 | 32,643 | 87 |
| [2020](../primary-2020/coverage.json) | 61 | 44,054 | 176,216 | 30,652 | 655 | 0 | 59,488 | 85,421 | 194 |
| [2021](../primary-2021/coverage.json) | 70 | 34,563 | 138,252 | 29,877 | 1,139 | 0 | 46,137 | 61,099 | 263 |
| [2022](../primary-2022/coverage.json) | 93 | 40,162 | 160,648 | 29,260 | 7,464 | 54 | 51,696 | 72,174 | 367 |
| [2023](../primary-2023/coverage.json) | 69 | 53,568 | 214,272 | 55,652 | 7,757 | 0 | 33,654 | 117,209 | 595 |
| [2024](../primary-2024/coverage.json) | 53 | 27,094 | 108,376 | 10,938 | 3,677 | 1,614 | 37,085 | 55,062 | 180 |
| [2025](../primary-2025/coverage.json) | 68 | 36,114 | 144,456 | 17,830 | 11,331 | 3,720 | 60,762 | 50,813 | 333 |
| **Total** | **882** | **520,058** | **2,080,232** | **300,766** | **60,365** | **5,388** | **676,314** | **1,037,399** | **3,537** |

* **Whole start** means a whole commencement date on or before the review date. **Started by** records a date by which the whole provision had begun, based on a remainder appointment.
* **Future** comprises 3,875 whole dates and 1,513 remainder dates scheduled after the review date.
* **Outside extent** records a territory excluded by the published extent. It says nothing about whether the same address operates elsewhere.
* **Unresolved** comprises 949,197 rows without a whole commencement authority, 88,168 with unresolved extent and 34 with conflicting dates. A missing authority is insufficient evidence of non-commencement.

## Evidence and limits

The [reader](../../../audit/primary_span.py) compares each annual roster with the [primary series in the captured catalogue](../published-inventory/registrations.jsonl), verifies each source manifest, each listed annual ledger digest and the complete annual Lean file inventory. It checks matching identities in the provision and lifecycle ledgers, reconstructs the territory counts and reconciles every Act or Measure with the annual totals. Separate case studies and overlapping later reviews do not add rows here.

The [aggregate Lean proof](Checked.lean) checks every annual partition, the sums and the four-territory identity. The [coverage receipt](coverage.json) pins its inputs. This run verifies annual proof files against their recorded hashes without rerunning the individual annual proofs. It does not prove that the extraction captured every legally significant provision, or that each interpretation of the law is correct.

Replay from the repository root with the annual files and Lean available.

```sh
python -m audit.primary_span --first-year 2013 --expect results/2026-12-11/primary-span/coverage.json --output .audit-cache/primary-span-replay
```
