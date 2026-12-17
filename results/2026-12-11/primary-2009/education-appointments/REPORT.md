# Apprenticeships, Skills, Children and Learning Act 2009

Of the 3,243 [previously open addresses](../late-timing/REPORT.md), the first five commencement
orders and three changes establish **2,433 exact days** and **133 upper bounds**.
Another 677 stay open. The 108 direct answers are unchanged.
These are dates for the original addresses. A later repeal or an exception can change the practical result.

## From the orders to each provision

[Sections 268 and 269](https://www.legislation.gov.uk/ukpga/2009/22/section/269/enacted) split the powers.
The [ledger](timing.jsonl.gz) assigns dates to complete units only. The [receipt](coverage.json)
includes the instrument bodies, tables, changes, source hashes and group sizes.

* [Order 1](https://www.legislation.gov.uk/uksi/2009/3317/made) starts provisions on 12 January 2010.
  Its saving for amendments by sections 55 and 56 and Schedule 2 paragraphs 7–9 preserves earlier academic years.
  [Order 2](https://www.legislation.gov.uk/uksi/2010/303/article/8/made) defers the effect of the
  insertions of section 509AB(6)(ca) and sections 508G and 508I until the 2011–12 academic year.
  That saving does not cover every amendment in section 57.
* [The agency’s plan](https://www.legislation.gov.uk/ukpga/2009/22/schedule/3/paragraph/13/enacted)
  has a different year. Its first year runs from 1 April to 31 August 2010. The duty to publish
  **before** the year begins first applies to the year opening on 1 September 2010 under
  [Schedule 2 to Order 2](https://www.legislation.gov.uk/uksi/2010/303/schedule/2/made).
* [The July amendment](https://www.legislation.gov.uk/uksi/2010/1891/made) narrows the September
  appointment for sections 242–250 to sections 242–245 and 249(3). The special reading of references
  to short stay schools in the inserted paragraph 3A lasts until section 249(1) starts.
* [Order 3](https://www.legislation.gov.uk/uksi/2010/1151/made) initially named 1 July for section 155.
  [Article 3 was revoked](https://www.legislation.gov.uk/uksi/2010/1702/made) in advance.
  [Order 4](https://www.legislation.gov.uk/uksi/2010/2374/made) completes section 202 in February 2011.
  [Order 5](https://www.legislation.gov.uk/uksi/2011/200/made) covers sections 32–36 in England in April
  and Wales in August. That yields an August upper bound. England-only starts do not establish whole dates
  for sections 11, 12 or 39. Separately appointed Welsh provisions stay open.

## A request to study or train

The model checks the text inserted by [section 40](https://www.legislation.gov.uk/ukpga/2009/22/section/40/enacted)
against Employment Rights Act 1996 sections 63D and 63E in the dated XML, ignoring whitespace and apostrophe style.
[Order 2 Schedule 3](https://www.legislation.gov.uk/uksi/2010/303/schedule/3/made) excludes small employers
from the 6 April 2010 start. Count each person employed during each relevant month, even for part of it.
The test compares the sum to 250 times the number of months, normally twelve. Two months with 249 and
250 employees fall short. With 249 and 251 they qualify. Missing monthly data stays unresolved.

The published records contain **17** April 2011 entries for the proposed expansion to small employers.
[The amending order](https://www.legislation.gov.uk/uksi/2011/882/article/2/made) omitted article 7 and
Schedule 6 on 21 March. Those entries cannot supply a whole date for section 40 or Schedule 1.

The [26 weeks of continuous employment](https://www.legislation.gov.uk/uksi/2010/800/made)
are supplied after the statutory continuity rules. [The other requirements](https://www.legislation.gov.uk/uksi/2010/156/made)
include writing, dating and previous submission details where applicable. A valid application and a duty
to consider it are distinct. The model tests prior requests, mandatory disregard, ordinary meeting and appeal
periods, decision contents, permissible grounds, accompaniment, postponement and withdrawal. Eligibility,
facts about excluded workers, justified absence, actual belief and evidence of agreement remain inputs.
Agreed extensions, special absences, detriment and dismissal need separate analysis.

**Postal notices need interpretation.** [Regulation 2(3)(b)](https://www.legislation.gov.uk/uksi/2010/155/regulation/2/2026-12-11)
uses delivery of the section 63D application when describing a posted notice. The
[printed text on page 2](https://www.legislation.gov.uk/uksi/2010/155/pdfs/uksi_20100155_en.pdf#page=2)
agrees. Lean leaves the appeal deadline unresolved when the two delivery dates differ.

[Regulation 17](https://www.legislation.gov.uk/uksi/2010/155/regulation/17/2026-12-11) concerns failures or threats
under regulation 16(2), (3) or (5). [The 2026 amendment](https://www.legislation.gov.uk/uksi/2026/473/made)
preserves the three-month period for earlier events. In examples without adjustments, an event on
30 September 2026 gives 29 December 2026 and one on 1 October gives 31 March 2027. Under regulation 17A,
conciliation dates of 28 March and 2 April in the latter example give 2 May. A tribunal’s further discretion
is separate. The two-week cap here differs from the eight-week limit for a section 63J award.
These are conditional examples. No individual filing deadline or present entitlement is established.

[Lean rules](../../../../UKLaw/Legislation/StudyTraining2009.lean) · [Generated checks](Checked.lean) ·
[Source reader](../../../../audit/education_appointments_2009.py)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.education_appointments_2009 --expect results/2026-12-11/primary-2009/education-appointments
~~~
