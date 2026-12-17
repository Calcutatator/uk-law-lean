# Original commencement in the three 2010 Finance Acts

The review binds **2,194 of 2,637 original XML addresses** under
200 complete section, subsection, schedule or paragraph roots. It leaves 443
addresses unresolved for whole-provision dating. They include mixed parents, parts with special
timing, and provisions requiring order evidence. These figures measure historical coverage only.

| Act | Royal Assent | Roots | Addresses bound | Withheld |
|---|---|---:|---:|---:|
| [Finance Act 2010](https://www.legislation.gov.uk/ukpga/2010/13/enacted) | 2010-04-08 | 126 | 1223 | 257 |
| [Finance (No. 2) Act 2010](https://www.legislation.gov.uk/ukpga/2010/31/enacted) | 2010-07-27 | 16 | 353 | 0 |
| [Finance (No. 3) Act 2010](https://www.legislation.gov.uk/ukpga/2010/33/enacted) | 2010-12-16 | 58 | 618 | 186 |

The ordinary rule in [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2010-04-08)
gives the start of assent day where no other commencement is provided. The reader checks that
edition against ss.22 and 26 and the earlier extract used by the annual timing study.
It applies the rule to the original provision, preserving distinct dates for its amendments,
transactions and savings. Schedule paths are independent of their introducing sections.

## April Act

* [Sections 9–12](https://www.legislation.gov.uk/ukpga/2010/13/section/9/enacted) split alcohol duty
  amendments between 29 March and 30 June. Section 10(2) deems the tobacco duty amendment
  to start at **6 pm on 24 March**, and section 12(12) dates fuel duty amendments to 1 April.
  Lean tests one second before and at the tobacco threshold. A retrospective boundary cannot
  establish that Parliament enacted the provision before assent. Section 33(4) dates its amendments
  to 6 April. Section 35(2) requires a Treasury order for Schedule 10.
* [Section 39](https://www.legislation.gov.uk/ukpga/2010/13/section/39/enacted) starts its amendments
  on 24 September and applies them to options granted from then. Subsections (4)–(8) contain
  distinct rules for the transitional period from 24 March to 23 September and for exchanges.
* [Schedule 6](https://www.legislation.gov.uk/ukpga/2010/13/schedule/6/enacted) deems Part 1 and
  the amendments in Part 3 to start on 6 April. An existing definition can block the new charity
  definitions under paragraph 33(2). Paragraph 34 splits gift aid from other purposes and
  reserves other Part 2 amendments to Treasury orders. Paragraph 29 is a separate order power.
* [Schedule 12 paragraph 15](https://www.legislation.gov.uk/ukpga/2010/13/schedule/12/paragraph/15/enacted)
  reaches back to 1 April 2009 for paragraph 6 and the related part of paragraph 1, and 1 April
  2010 for paragraph 14 repeals. Schedule 17 paragraph 11 reserves amendments to order.
  Provisions saying an amendment always had effect, including ss.45(3), 58(19) and 65(2),
  receive no invented historical effect date.

## July Act

[Section 4](https://www.legislation.gov.uk/ukpga/2010/31/section/4/enacted) links the repeal of
Finance Act 1999 s.125 to the insurance premium tax amendments. The ordinary start is 27 July.
The published [rate provision](https://www.legislation.gov.uk/ukpga/1994/9/section/51/2010-07-27)
and [repealed section](https://www.legislation.gov.uk/ukpga/1999/16/section/125/2010-07-27)
corroborate that reading across six captures. Section 4(2) tests when a qualifying premium is
statutorily regarded as received, with a threshold of **4 January 2011**. The model requires
that input and leaves it unknown in the absence of evidence.

## December Act

* [Schedule 2 paragraphs 6–8](https://www.legislation.gov.uk/ukpga/2010/33/schedule/2/enacted)
  use 6 April 2011 under [S.I. 2011/662 article 2](https://www.legislation.gov.uk/uksi/2011/662/article/2/made).
  This is an application date. Lean tests paragraph 6 for the specified amendments, assuming
  company-held shares or securities, a period end, the issue date and evidence of protected
  funds including reinvestment. Paragraph 7 varies the test by amendment. Neither paragraph
  is exported as a start on the appointed day.
* Section 23 dates its amendments to 1 January 2011. Sections 25–27 defer Schedules 9–11
  to orders and section 29 defers Schedule 13 amendments. The powers do not date their subjects.
  Schedule 14 paragraphs 1 and 2 deem the amendments for asbestos compensation settlements to start on 6 April 2006.
* [Schedule 8](https://www.legislation.gov.uk/ukpga/2010/33/schedule/8/enacted) paragraph 1(8)
  covers the amendments by (2), (4) and (7). Only paragraph 3 expressly starts as a whole
  on **1 January 2011**. VAT incurred earlier by the person or a predecessor triggers the
  exclusion in (3). Sub-paragraph (4) separately limits business-purpose treatment of later VAT
  and remains outside the exclusion test. Paragraph 4(6) gives no finite historical start.

## Checks and limitations

The assent-day XML is a diagnostic. In [chapter 13](https://www.legislation.gov.uk/ukpga/2010/13/2010-04-08)
the schedules container starts in July 2011 even though 18 individual schedules show assent day.
The text also shows s.58(2)–(5) omitted. Section 59(4)(c) names those provisions and (5) specifies
2012–13 and later tax years. The model withholds those subsections. In
[chapter 33](https://www.legislation.gov.uk/ukpga/2010/33/schedule/8/paragraph/3/2010-12-16)
the XML labels Schedule 8 paragraph 3 with 16 December, earlier than its explicit start.
The reader records both dates and follows the enacted clause. No legislative error is inferred.

The [receipt](coverage.json) pins 15 official XML captures and the relevant
subset of [annual timing](../primary-timing/coverage.json). It includes 14
clause-specific boundaries in addition to the complete roots. The [Lean checks](Checked.lean)
test every selected root and withheld parent in the reviewed domain, the clocks, and examples
with missing premises. The reader supplies the mapping from text to these rules. Counts use
distinct original addresses, including their original descendants. No later insertion inherits
a binding. This is a historical study with no finding of current force or individual tax liability.
Reproduce all three files offline with `python -m audit.finance_timing_2010 --expect`
using the captured cache and Lean.
