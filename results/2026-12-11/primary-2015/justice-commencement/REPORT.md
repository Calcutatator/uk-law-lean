# Justice Act commencement in Northern Ireland

Section 106(1)(d) of the Justice Act (Northern Ireland) 2015 brought Schedule 8 into operation on **25 July 2015**, the day after Royal Assent. Article 2(l) of S.R. 2016 No. 387 later listed paragraphs 1–3 of that schedule for **31 October 2016**. Section 106(2) gives the Department power to appoint a date for the other provisions. The source review verifies the enabling wording in the original Act, the edition on 30 October 2016 and the audit edition. The Lean model resolves the five affected address rows to 25 July 2015. [Original section 106](https://www.legislation.gov.uk/nia/2015/9/section/106/enacted) · [Original order, article 2](https://www.legislation.gov.uk/nisr/2016/387/article/2/made) · [Source receipt](sources.json) · [Lean model](../../../../UKLaw/Legislation/NorthernIrelandJusticeCommencement.lean)

The order validly supplies the date for sections 4 and 5 in the reviewed scope. The lay magistrate and justice of the peace carryovers in Schedule 8 depend on who held office immediately before those sections commenced. Those conditions are evaluated at the October 2016 reorganisation. [Schedule 8](https://www.legislation.gov.uk/nia/2015/9/schedule/8/enacted) · [Worked proofs](Cases.lean)

## Welsh wording comparisons

Three later Acts account for the 59 flagged Local Government (Wales) Act 2015 addresses. The 2021 Act omitted sections 2–39, covering 49 addresses. Two Acts of 2024 omitted sections 40 and 41, covering nine, and section 43, covering one. [2021 Act, section 150](https://www.legislation.gov.uk/asc/2021/1/section/150/enacted) · [Elections and Elected Bodies (Wales) Act 2024, Schedule 1 paragraph 14](https://www.legislation.gov.uk/asc/2024/5/schedule/1/paragraph/14/enacted) · [Senedd Cymru (Members and Elections) Act 2024, Schedule 1 paragraph 6](https://www.legislation.gov.uk/asc/2024/4/schedule/1/paragraph/6/enacted)

The two Planning (Wales) Act 2015 addresses were children of section 1(6), which was rewritten by the Infrastructure (Wales) Act 2024. The revised wording accounts for both absent addresses. [Infrastructure (Wales) Act 2024, Schedule 3 paragraph 12](https://www.legislation.gov.uk/asc/2024/3/schedule/3/paragraph/12/enacted) · [Current Planning (Wales) Act 2015 section 1](https://www.legislation.gov.uk/anaw/2015/4/section/1/2026-12-11)

## Replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_2015_review \
  --expect results/2026-12-11/primary-2015/justice-commencement/sources.json \
  --output .audit-cache/primary-cohorts/2015/justice-replay
```
