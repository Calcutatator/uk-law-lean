# Coroners and Justice Act 2009 appointments

The [initial review](../late-timing/REPORT.md) left 2,823 of 3,320
original addresses open. The [supplementary ledger](timing.jsonl.gz) dates 1,919
previously open addresses. It preserves the initial dates by excluding those rows.

| Historical timing | Exact | Started by | Open |
| --- | ---: | ---: | ---: |
| Initial | 497 | 0 | 2,823 |
| Additional | 1,880 | 39 | |
| Combined | 2,377 | 39 | 904 |

The Lord Chancellor and Secretary of State have different appointment powers under
[section 182(4) and (5)](https://www.legislation.gov.uk/ukpga/2009/25/section/182/enacted).
Each additional address is counted under its final supporting step.

| Authority | Day | Additional addresses |
| --- | --- | ---: |
| [SI 2009/3253 art.2](https://www.legislation.gov.uk/uksi/2009/3253/article/2/made) | 2009-12-14 | 18 |
| [SI 2010/28 art.2](https://www.legislation.gov.uk/uksi/2010/28/article/2/made) | 2010-01-12 | 12 |
| [SI 2010/145 art.2](https://www.legislation.gov.uk/uksi/2010/145/article/2/made) | 2010-02-01 | 308 |
| [SI 2010/816 art.2](https://www.legislation.gov.uk/uksi/2010/816/article/2/made) | 2010-04-06 | 808 |
| [SI 2010/816 art.5](https://www.legislation.gov.uk/uksi/2010/816/article/5/made) | 2010-10-04 | 15 |
| [SI 2010/1858 art.2](https://www.legislation.gov.uk/uksi/2010/1858/article/2/made) | 2010-08-02 | 27 |
| [SI 2010/1858 art.3](https://www.legislation.gov.uk/uksi/2010/1858/article/3/made) | 2010-08-15 | 64 |
| [SI 2011/1452 art.2](https://www.legislation.gov.uk/uksi/2011/1452/article/2/made) | 2011-06-27 | 55 |
| [SI 2012/2374 art.2](https://www.legislation.gov.uk/uksi/2012/2374/article/2/made) | 2012-09-24 | 21 |
| [SI 2012/2374 art.3](https://www.legislation.gov.uk/uksi/2012/2374/article/3/made) | 2012-10-08 | 21 |
| [SI 2013/1104 art.2](https://www.legislation.gov.uk/uksi/2013/1104/article/2/made) | 2013-05-28 | 8 |
| [SI 2013/1869 art.2](https://www.legislation.gov.uk/uksi/2013/1869/article/2/made) | 2013-07-25 | 556 |
| [SI 2013/2908 art.2](https://www.legislation.gov.uk/uksi/2013/2908/article/2/made) | 2013-11-18 | 6 |

## Boundaries

* [Section 182(6)–(7)](https://www.legislation.gov.uk/ukpga/2009/25/section/182/2026-12-11) added Northern Ireland
  competence and consultation rules on 12 April 2010. The dates here record what the
  named provisions of published orders appoint. This review does not certify observance
  of consultation obligations, assign those dates across jurisdictions, or combine
  restricted Northern Ireland and England and Wales appointments.
* [SI 2010/145 art.2(1)](https://www.legislation.gov.uk/uksi/2010/145/article/2/made) specifies the instant immediately
  before 1 February for section 142. This day-level ledger leaves that instant open.
  Article 2(2) separately starts the scheduled provisions on 1 February. Under Schedule
  paragraph 23, only appointment purposes start for paragraphs 5, 7 and 10 of Schedule 15.
  [SI 2010/816 Schedule paragraph 17](https://www.legislation.gov.uk/uksi/2010/816/schedule/paragraph/17/made)
  supplies a 6 April bound for the remainder.
* [SI 2010/186 art.2](https://www.legislation.gov.uk/uksi/2010/186/article/2/made) names the amendment order itself.
  Its footnote and the changes record refer to SI 2010/145. The reviewed starts exclude
  paragraph 27(a) under either reading and leave Schedule 23 open. [SI 2011/722](https://www.legislation.gov.uk/uksi/2011/722/made)
  amends the saving in article 7(2) of SI 2010/816. This review uses the distinct
  appointments in articles 2 and 5, preserving the saving question.
* [SI 2012/2374 art.3](https://www.legislation.gov.uk/uksi/2012/2374/article/3/made) covers the remainder of
  sections 106–108. Earlier unqualified subsection dates under SI 2009/3253 remain
  separate. Local justice areas and England and Wales appointments cannot by
  themselves supply unrestricted dates.
* The [July 2013 order](https://www.legislation.gov.uk/uksi/2013/1869/article/2/made) specifies parts of sections
  32 and 41. Those sections stay open. The reader also withholds mixed or changed
  provisions including sections 24, 36 and 42, and Schedule 1 paragraph 1.
  The evidence covers selected appointments only. Remaining orders, territorial
  issues, application, later amendments and current legal force need separate review.

## Replay

The [reader](../../../../audit/coroners_appointments_2009.py) checks the original and dated Act,
the prior ledger, ten made commencement orders, two amendments and the associated changes
feeds. The [receipt](coverage.json) stores the text and hashes. The
[Lean model](../../../../UKLaw/Legislation/CoronersAppointments2009.lean) supplies independent grouped routes.
[Kernel checks](Checked.lean) compare each initially open group with the reader's
classification. XML interpretation remains an external premise.

Offline replay uses `python -m audit.coroners_appointments_2009 --expect results/2026-12-11/primary-2009/coroners-appointments`.
