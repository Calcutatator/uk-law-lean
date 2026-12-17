# Marine and Coastal Access Act 2009 appointments

The [original timing review](../late-timing/REPORT.md) left 4,167 of the Act’s
5,121 addresses open. The [supplementary ledger](timing.jsonl.gz) resolves
**3,500 previously open addresses**, including 1,374 exact days and
2,126 upper bounds. It contains no rows already dated by the first review.

| Historical timing | Exact | Started by | Open |
| --- | ---: | ---: | ---: |
| Original review | 174 | 780 | 4,167 |
| Combined | 1,548 | 2,906 | 667 |

[Section 324](https://www.legislation.gov.uk/ukpga/2009/23/section/324/enacted) starts certain powers on passage and
provides different dates for different purposes. An appointment covering the remainder
gives a date by which the entire address has started. It can leave the first day of
a particular power uncertain. The table counts each additional address once under
the final supporting step.

| Authority | Day | Additional addresses |
| --- | --- | ---: |
| [SI 2009/3345 art.2](https://www.legislation.gov.uk/uksi/2009/3345/article/2/made) | 2010-01-12 | 1,713 |
| [SI 2010/298 art.2](https://www.legislation.gov.uk/uksi/2010/298/article/2/made) | 2010-04-01 | 131 |
| [SI 2010/298 art.3](https://www.legislation.gov.uk/uksi/2010/298/article/3/made) | 2011-01-01 | 113 |
| [SI 2010/907 art.2](https://www.legislation.gov.uk/uksi/2010/907/article/2/made) | 2010-04-01 | 42 |
| [SI 2010/2195 art.3](https://www.legislation.gov.uk/uksi/2010/2195/article/3/made) | 2010-10-01 | 85 |
| [SI 2011/556 art.2](https://www.legislation.gov.uk/uksi/2011/556/article/2/made) | 2011-04-01 | 312 |
| [SI 2011/556 art.3](https://www.legislation.gov.uk/uksi/2011/556/article/3/made) | 2011-04-06 | 1,071 |
| [SI 2013/3055 art.2](https://www.legislation.gov.uk/uksi/2013/3055/article/2/made) | 2014-03-31 | 33 |

## A repeated citation error in the publication

The [dated text of section 219](https://www.legislation.gov.uk/ukpga/2009/23/section/219/2026-12-11) gives 1 January 2011
but identifies SI 2010/298 article 2 with Schedule paragraph 13. [Article 2](https://www.legislation.gov.uk/uksi/2010/298/article/2/made)
actually specifies 1 April 2010 and Part 1 of the Schedule, paragraphs 1–12.
[Article 3](https://www.legislation.gov.uk/uksi/2010/298/article/3/made) specifies 1 January 2011 and
[Part 2](https://www.legislation.gov.uk/uksi/2010/298/schedule/part/2/made), paragraphs 13–14.

The same article mismatch occurs under **27 shared effect identifiers** in the Act changes
feed and the dated commentary. The [receipt](coverage.json) links their text and target URIs
under `citation_review`. Twenty-five point to paragraph 13 and two to paragraph 14.
These are two presentations of the same records. The review counts the issue once
and uses the operative article for timing. No enacted wording error is inferred.

## Examples and limits

* Section 176(1) on keeping accounts started on 1 October 2010. Section 176(2)
  on the financial year followed on 1 April 2011. The section as a whole gets
  the later bound. Section 179 started at the earlier step, subject to the
  [preparatory exercise restriction](https://www.legislation.gov.uk/uksi/2010/2195/article/4/made).
* [SI 2009/3345 Schedule paragraph 15](https://www.legislation.gov.uk/uksi/2009/3345/schedule/paragraph/15/made)
  covers selected limbs in Schedule 16. The omission in paragraph 8 is excepted.
  The later remainder gives paragraph 8 as a whole a 1 January 2011 bound.
* Some original labels have multiple identifiers. Five Schedule 7 addresses
  retain both source identifiers because the entire Schedule falls within
  [SI 2011/556 art.3(2)(a)](https://www.legislation.gov.uk/uksi/2011/556/article/3/made). The other repeated
  label at Schedule 10 paragraph 9(5) stays open alongside the rest of Schedule 10.
* The joint [SI 2010/630 art.3](https://www.legislation.gov.uk/uksi/2010/630/article/3/made) addresses Wales
  on 1 April 2010. Its 38 self-commencement records and 11 later changes leave
  article 3 intact. Articles 8 and 12 preserve earlier acts and proceedings.
  [SI 2011/556 art.2(2)(n)](https://www.legislation.gov.uk/uksi/2011/556/article/2/made) excepts Welsh
  sea fisheries districts and parts in Wales, including the Welsh inshore region.
  The joint order uses a separate statutory definition. This review has not
  independently reconciled those boundaries and keeps section 187 open.
* Sections 116–148 and Schedules 10–13 await review of Welsh evidence.
  The feed alone for [WSI 2014/3088](https://www.legislation.gov.uk/wsi/2014/3088/made) is insufficient.
  Powers already exercisable under section 324(1)(c) do not by themselves prove
  full dates for sections 149, 152, 188 or 189. Section 321 and Schedule 22
  depend on the repeal entries. Sections 12(5)(c), 75(1) and 158(6)(d)
  and their enclosing addresses stay open because the wording changed before
  or on the proposed day.
* Commencement differs from application. [SI 2010/298 art.4](https://www.legislation.gov.uk/uksi/2010/298/article/4/made)
  protects certain existing consents and pending applications and
  [SI 2011/556 art.4](https://www.legislation.gov.uk/uksi/2011/556/article/4/made) qualifies the Schedule 9
  treatment of dredging consents. No individual application is decided here.

The [reader](../../../../audit/marine_appointments_2009.py) verifies the Act, the prior ledger,
seven made orders, their changes feeds and the affected Act feed from cached official XML.
The [Lean model](../../../../UKLaw/Legislation/MarineAppointments2009.lean) checks the order, article, date and
classification of every group of initially open addresses against the
[generated examples](Checked.lean). Translating source language and associating XML
paths with these groups remain review steps. These historical dates do not certify
territorial extent, the survival of the original wording or current legal force.

For offline replay use
`python -m audit.marine_appointments_2009 --expect results/2026-12-11/primary-2009/marine-appointments`.
