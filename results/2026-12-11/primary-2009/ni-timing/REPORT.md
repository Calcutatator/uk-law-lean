# Commencement of the nine Northern Ireland Acts of 2009

The [reader](../../../../audit/ni_timing_2009.py) and [Lean model](../../../../UKLaw/Legislation/NorthernIrelandTiming2009.lean)
check **691 exact dates and 1,071 upper bounds** across 1,770
original addresses. 8 remain open. The [ledger](timing.jsonl.gz) retains both identifiers
for the repeated label at Health and Social Care (Reform) Act Schedule 6 paragraph 3(9).
Each normalized address counts once. These are historical dates before any territorial assessment.
They add no rows to the 2010–2025 series.

| As enacted | Exact day | Started by | Open |
| --- | ---: | ---: | ---: |
| [Health and Social Care (Reform) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/1/enacted) | 133 | 918 | 0 |
| [Financial Assistance Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/2/enacted) | 53 | 0 | 0 |
| [Public Authorities (Reform) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/3/enacted) | 183 | 2 | 0 |
| [Building Regulations (Amendment) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/4/enacted) | 62 | 1 | 2 |
| [Budget Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/5/enacted) | 42 | 0 | 0 |
| [Presumption of Death Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/6/enacted) | 54 | 148 | 0 |
| [Budget (No. 2) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/7/enacted) | 25 | 0 | 0 |
| [Rates (Amendment) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/8/enacted) | 105 | 2 | 6 |
| [Financial Provisions Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/9/enacted) | 34 | 0 | 0 |

## A wrong reference in the Building Regulations (Amendment) Act

[Section 15(1) and (3)](https://www.legislation.gov.uk/nia/2009/4/section/15/2026-12-11) each say “the Schedule to this Order”.
They occur in an Act. Its [section 14](https://www.legislation.gov.uk/nia/2009/4/section/14/enacted) gives effect to its
[own repeal table](https://www.legislation.gov.uk/nia/2009/4/schedule/enacted), which names exactly the Article 8 and 22 entries.
The [official print](https://www.legislation.gov.uk/nia/2009/4/pdfs/nia_20090004_en.pdf#page=8) shows the two references on
printed page 7, PDF page 8, and the table on the next page. The [notes](https://www.legislation.gov.uk/nia/2009/4/pdfs/niaen_20090004_en.pdf#page=3)
identify that table. The [principal Order at assent](https://www.legislation.gov.uk/nisi/1979/1709/2009-03-02) has three schedules.
None contains those entries. Both references persist in the dated Act. They share a drafting issue.
The two commencement clauses themselves started on 2 March 2009 under the default in
[section 14(1) of the 1954 Act](https://www.legislation.gov.uk/apni/1954/33/section/14/2009-03-02).
Their [assent-day XML](https://www.legislation.gov.uk/nia/2009/4/section/15/2009-03-02) and the December 2026 edition
show the same references and Northern Ireland extent. A later edition date is not a new commencement.

The unambiguous linked sections 6, 7 and 11 depend on articles 8, 12 and 22 of the 1979 Order.
[S.R. 2012/187](https://www.legislation.gov.uk/nisr/2012/187/made) started the first two articles on 15 May 2012 and the last
on 31 October 2012. [S.R. 2012/186](https://www.legislation.gov.uk/nisr/2012/186/made) separately appointed section 14 for
31 October 2012. Lean returns the corresponding repeal dates only if the reader expressly identifies
the Schedule as that of the Act. We leave the table's overall start and section 9 open. The model
does not determine the effect of any inconsistent timing or saving in a particular case.

## Other limits

* The [1954 Act](https://www.legislation.gov.uk/apni/1954/33/2009-07-02) supplies the default day and calendar rules.
  [Presumption of Death Act s.20](https://www.legislation.gov.uk/nia/2009/6/section/20/enacted) uses a month after the assent day.
  We exclude 2 July, end the month on 2 August and use 3 August 2009, also recorded in the dated annotations.
  [S.R. 2009/356](https://www.legislation.gov.uk/nisr/2009/356/made) establishes a later bound for the rest.
* [Health and Social Care (Reform) Act s.34(1)(d)](https://www.legislation.gov.uk/nia/2009/1/section/34/2026-12-11)
  uses the singular “section 28 to 31” in both XML editions and [print](https://www.legislation.gov.uk/nia/2009/1/pdfs/nia_20090001_en.pdf#page=22)
  (printed page 20, PDF page 22). We read it as the inclusive range. Subsection (2) starts powers
  only for specified purposes. [S.R. 2009/114](https://www.legislation.gov.uk/nisr/2009/114/made) supplies a later bound.
* The two Public Authorities orders divide the repeals by subject. The Rates orders divide
  sections and entries across several dates. Section 17's exception for amendments relating to
  two paragraphs needs a separate scope decision for the paragraphs themselves. The [receipt](coverage.json)
  names all reserved addresses and records the ten instruments, their operative terms and change searches.

The [generated proof](Checked.lean) checks the initial reading of every distinct subject group and its
address count. Python matches source text, identifiers and authorities. The [2009 effects](../effects/REPORT.md)
supply an independent check on the instrument list. Later amendments, personal rights and an in-force count
are outside this timing assessment.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_timing_2009 --expect results/2026-12-11/primary-2009/ni-timing --output .audit-cache/ni-timing-2009-replay
~~~
