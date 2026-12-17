# Eight Westminster Acts passed in November and December 2009

The [reader](../../../../audit/late_timing_2009.py) checked **16,743 original addresses**.
The [Lean model](../../../../UKLaw/Legislation/LateTiming2009.lean) supplies 1,738 specific whole dates
and 814 upper bounds. 14,191 addresses still require investigation, mainly of appointments.
The [ledger](timing.jsonl.gz) preserves the two identifiers at each of seven ambiguous addresses.
All seven remain open. No territorial or current force total follows.

| Original Act | Exact date | Started by | Open |
| --- | ---: | ---: | ---: |
| [Local Democracy, Economic Development and Construction Act 2009](https://www.legislation.gov.uk/ukpga/2009/20/enacted) | 379 | 34 | 1,984 |
| [Health Act 2009](https://www.legislation.gov.uk/ukpga/2009/21/enacted) | 80 | 0 | 383 |
| [Apprenticeships, Skills, Children and Learning Act 2009](https://www.legislation.gov.uk/ukpga/2009/22/enacted) | 108 | 0 | 3,243 |
| [Marine and Coastal Access Act 2009](https://www.legislation.gov.uk/ukpga/2009/23/enacted) | 174 | 780 | 4,167 |
| [Welfare Reform Act 2009](https://www.legislation.gov.uk/ukpga/2009/24/enacted) | 323 | 0 | 504 |
| [Coroners and Justice Act 2009](https://www.legislation.gov.uk/ukpga/2009/25/enacted) | 497 | 0 | 2,823 |
| [Policing and Crime Act 2009](https://www.legislation.gov.uk/ukpga/2009/26/enacted) | 172 | 0 | 1,087 |
| [Consolidated Fund Act 2009](https://www.legislation.gov.uk/ukpga/2009/27/enacted) | 5 | 0 | 0 |

## When did the construction payment amendments apply?

[Sections 147–149](https://www.legislation.gov.uk/ukpga/2009/20/section/149/enacted)
split the appointments. For an otherwise qualifying contract, the time test looks at **when it was entered into**.
The relevant work determines which England and Wales route applies. The payment due date alone cannot decide it.

| Route | Section 138 power | Section 138 generally | Sections 139–145 |
| --- | --- | --- | --- |
| [Operations in Wales](https://www.legislation.gov.uk/wsi/2011/1514/made) | 18 June 2011 | [1 October 2011](https://www.legislation.gov.uk/wsi/2011/1597/made) | 1 October 2011 |
| [Other contracts in the England and Wales extent](https://www.legislation.gov.uk/uksi/2011/1569/made) | 24 June 2011 | [1 October 2011](https://www.legislation.gov.uk/uksi/2011/1582/made) | 1 October 2011 |
| [Scotland](https://www.legislation.gov.uk/ssi/2011/269/made) | 24 June 2011 | 24 June 2011 | [1 November 2011](https://www.legislation.gov.uk/ssi/2011/291/made) |

A contract entered into on 1 October 2011 meets the section 144 date condition on both England and Wales routes.
In Scotland it fails that test until the contract date reaches 1 November. Lean proves an upper bound covering
all three routes. It leaves the construction classification, exclusions, mixed operations and actual debt to separate review.
[Section 146(3)(e)](https://www.legislation.gov.uk/ukpga/2009/20/section/146/enacted) treats Schedule 7 Part 5 as part of Part 8.
[Scotland appointed those repeals separately](https://www.legislation.gov.uk/ssi/2011/337/made).
The original Schedule as a whole remains open.

## Limits on direct commencement

* The Health Act starts some provisions for making regulations. This gives no whole date.
* The duty to bring some apprenticeship provisions into force by a deadline cannot stand in for the order.
* [Marine and Coastal Access Act s.324](https://www.legislation.gov.uk/ukpga/2009/23/section/324/enacted)
  starts certain powers at passage. For provisions in Part 3, sections 190–193 and Part 9, 12 January 2010
  is a conservative outer date where the earlier power might apply. The linked Schedules 5, 6, 19 and 20
  are attributed to the respective Parts by their introductory sections. Part 5 has Welsh exceptions.
* The Coroners and Justice Act separates passage, 1 January 2010 and 12 January 2010.
  Mixed introducing sections and unallocated repeal tables remain open.
* [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2009-12-16)
  supplies the default day for the Consolidated Fund Act. Commencement and financial application are separate.

[Checked groups](Checked.lean) · [Sources, counts and file hashes](coverage.json)

The reader groups identical legal subjects, checks every source address against the original roster and
compares its dates with the Lean evaluation for each group. Source extraction and selection of the clauses
remain review steps. Replay uses the official cache and a built Lean library.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.late_timing_2009 --expect results/2026-12-11/primary-2009/late-timing
~~~
