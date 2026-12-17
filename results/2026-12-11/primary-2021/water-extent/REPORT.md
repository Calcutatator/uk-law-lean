# Environment Act 2021 · Water amendments

At 11 December 2026 this review narrows **165 of 348 address and territory pairs** across
84 of 87 reviewed addresses. It moves 114 unresolved starts, 49 exact starts and 2 upper
bounds to outside extent. The 183 other pairs retain the annual reading. All 165 had a
later-effect flag, which remains in the evidence. No English or Welsh reading changes.

[Section 146(5)(f)](https://www.legislation.gov.uk/ukpga/2021/30/section/146/enacted)
gives an amendment or repeal the same extent as the provision it changes. The annual
edition can carry broader inherited XML labels. The statutory test concerns jurisdiction,
so language about an undertaker’s service area cannot by itself justify an exclusion.

| Environment Act address | Grounds for excluding Scotland and Northern Ireland unless otherwise specified |
| --- | --- |
| Sections 78–83 and 85 | [Water Industry Act 1991 s.223(3)](https://www.legislation.gov.uk/ukpga/1991/56/section/223/2021-11-09) limits extent to England and Wales except for giving effect to Schedule 2 schemes. The amendments concern planning, monitoring, reporting, storm overflows and the related regulation procedure. They do not implement a transfer scheme. |
| Section 86(1)–(6) and Schedule 13 | The same rule covers appointment conditions and appeals. Section 86(6) inserts [Schedule 2ZA](https://www.legislation.gov.uk/ukpga/1991/56/schedule/2ZA) after Schedule 2. This is a separate appeals procedure under s.12D. The UK-wide metadata on the Schedules container does not make this a Schedule 2 scheme. |
| Section 88(1) | [Water Resources Act 1991 s.225(3)](https://www.legislation.gov.uk/ukpga/1991/57/section/225/2021-11-09) governs the new abstraction compensation provisions 61ZA and 61ZB. Those targets have England and Wales extent. The references to s.2(4)–(6), the Isles of Scilly, s.166(3) in Scotland and territorial sea extensions do not identify a Scottish or Northern Irish extension of these provisions. |
| Section 88(2) | **Northern Ireland only.** [Water Act 2003 s.105(12)](https://www.legislation.gov.uk/ukpga/2003/37/section/105) gives s.27 the extent it would have in the Water Resources Act. The XML group for s.27 includes Scotland. This review leaves that discrepancy open. |
| Section 88(3) and section 88 as a whole | **Northern Ireland only.** [Water Act 2014 s.93(1)–(2)](https://www.legislation.gov.uk/ukpga/2014/21/section/93/enacted) permits Schedule 8 also to extend to Scotland for the limited River Esk purpose in s.61(11)(b). No decision is made on whether the particular repeal reaches Scotland. All three amended provisions exclude Northern Ireland. |
| Sections 94, 96 and 97 | [Land Drainage Act 1991 s.76(3)](https://www.legislation.gov.uk/ukpga/1991/59/section/76) limits the Act to England and Wales. |
| Section 95 | The target is [Environment (Wales) Act 2016 s.83](https://www.legislation.gov.uk/anaw/2016/3/section/83/enacted). The [Government of Wales Act 2006 s.108(2), (6)(b)](https://www.legislation.gov.uk/ukpga/2006/32/section/108/2016-03-21) at Welsh assent excluded extension beyond England and Wales. The review does not decide the application of Welsh regulations in England. |

## Reservations and verification

Section 86(7) amends Schedule 4 to the Enterprise and Regulatory Reform Act 2013.
[Section 102(3)](https://www.legislation.gov.uk/ukpga/2013/24/section/102/enacted)
covers Part 3 across the UK with exceptions for specified Schedule 6 paragraphs. This
prevents an exclusion for the whole of section 86. Section 87 amends the general
document service rule in s.216. Its possible use to implement a [Schedule 2
scheme](https://www.legislation.gov.uk/ukpga/1991/56/schedule/2) is left open.

The [reader](../../../../audit/water_extent_2021.py) checks 17 official XML captures,
compares enacted and dated amendment wording, and matches every reviewed address to
four annual ledger rows. The [receipt](coverage.json) preserves prior dates and sources.
[Lean](Checked.lean) checks the exclusions against the encoded target rules at every
reviewed address and reconciles prior categories. The legal reading and source extraction
are external judgments. Neither the original dates nor the exclusions establish continuing
legal effect. The [annual assessment](../REPORT.md) is unchanged.

~~~sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -B -m audit.water_extent_2021 --expect results/2026-12-11/primary-2021/water-extent
~~~
