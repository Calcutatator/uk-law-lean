# Commencement evidence for UK primary legislation, 2010–2025

The series covers **1,097 registrations** and **687,110 distinct provision addresses** as of 11 December 2026. Each address has four results, one each for England, Wales, Scotland and Northern Ireland. [The 2010 intake](../primary-2010/REPORT.md) adds 83 registrations and eight Welsh Measures. Five local Acts have no dated comparison. English addresses supply the counts. Welsh counterparts are checked separately and add no duplicate registrations.

**549,307 territory rows have an exact whole start** and **131,900 have an upper bound**. The second group covers the remainder of an already partly commenced provision. A start may have been followed by amendment, expiry, repeal or a saving for earlier cases. These counts cannot establish a proportion of UK law currently in force.

| Year | Registrations | Addresses | Territory rows | Whole start | Started by | Future | Outside extent | Unresolved | Annual proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [2010](../primary-2010/provision-assessment/coverage.json) | 91 | 71,949 | 287,796 | 121,840 | 13,704 | 0 | 73,060 | 79,192 | 635 |
| [2011](../primary-2011/provision-assessment/coverage.json) | 80 | 58,176 | 232,704 | 79,692 | 29,202 | 0 | 105,091 | 18,719 | 610 |
| [2012](../primary-2012/provision-assessment/coverage.json) | 44 | 36,927 | 147,708 | 46,975 | 28,629 | 0 | 46,676 | 25,428 | 458 |
| [2013](../primary-2013/provision-assessment/coverage.json) | 73 | 44,901 | 179,604 | 27,783 | 15,521 | 0 | 51,103 | 85,197 | 340 |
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
| **Total** | **1,097** | **687,110** | **2,748,440** | **549,307** | **131,900** | **5,388** | **901,141** | **1,160,704** | **5,240** |

The future column combines 3,875 scheduled whole dates and 1,513 later bounds after the snapshot. Outside extent excludes the territory on the recorded evidence. An unresolved row cannot establish that the provision is dormant.

## Evidence still needed

* 1,064,416 rows lack enough authority for a whole date or bound.
* 96,288 lack a resolved territorial extent.
* 0 have competing dates.

All 34 originally conflicting territory rows now have a reviewed first commencement date. The [2013 follow-up](../primary-2013/courts-repetition/REPORT.md) supports 8 May 2013 for Schedule 8 paragraph 13 of the Crime and Courts Act 2013 in all four territories. It preserves the October reference and distinguishes commencement from the changeover event.

The [receipt](coverage.json) lists unresolved counts for 816 registrations by reason and identifies each remaining conflict separately. Each annual receipt links to its assessment directory. The lifecycle ledger in that directory retains each original result. The [prior review](../primary-span-conflicts/REPORT.md) resolved five rows in 2015 and 25 in 2017. The 2013 follow-up resolves the other four. Each adjustment is counted once.

## Verification and limits

The [reader](../../../audit/primary_series_2010.py) replays the pinned [2011–2025 series](../primary-series-2011/REPORT.md), including the earlier review. For 2010 it checks the combined registration inventory, [dated editions](../primary-2010/editions/dated-sources.json), annual inputs, proofs and ledger hashes. It pairs each publication row with its lifecycle row and checks all four territories once per address. The [Lean proof](Checked.lean) checks partitions, sums, prior totals and the remaining conflict count. Annual proof files are counted within their assessments and checked by hash here. Running their kernel checks again requires the individual annual replays.

The results concern these primary registrations and the commencement evidence examined for them. They leave individual legal effects, savings, factual conditions, earlier primary law, the full body of secondary law and case law outside the aggregate. Separate case studies add no addresses.

With the cached official sources in place, an independent replay compares the receipt, report and proof byte for byte.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_series_2010 --expect results/2026-12-11/primary-series-2010/coverage.json --output .audit-cache/series-2010-replay
~~~
