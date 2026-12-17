# Commencement orders for 15 public general Acts of 2010

The [reader](../../../../audit/westminster_orders_2010.py) covers **46 instruments**. The [Equality](../equality-orders/REPORT.md) and [Flood](../flood-orders/README.md) orders have separate readers. The [review receipt](coverage.json) groups 388 target mentions into 166 readings. Each reading can cover several sections, each of which can contain several numbered provisions.

| Reading | Groups | What it supplies |
| --- | ---: | --- |
| Whole | 92 | A date for the specified scope, subject to subsequent checks of identity and territory |
| Remaining provisions or purposes | 13 | A date by which the whole had started within that scope |
| Qualified | 60 | Limited purpose, area, event or amendment evidence |
| Removed | 1 | No start from this appointment |

## Cases that change the answer

* [The first Academies order, Schedule 3](https://www.legislation.gov.uk/uksi/2010/1937/schedule/3/made) listed section 12(4) for 1 January 2011. An [amendment on 22 December 2010](https://www.legislation.gov.uk/uksi/2010/3037/article/2/made) removed that entry. [SI 2011/1149](https://www.legislation.gov.uk/uksi/2011/1149/made) appointed 1 August 2011. The proof tests the cancellation, both sides of the later date and the preservation of other entries.
* [The credit unions order, article 2(d)](https://www.legislation.gov.uk/uksi/2011/2835/made) names Part 2 of Schedule 2. [Section 55](https://www.legislation.gov.uk/ukpga/2010/38/section/55) gives the Treasury a power only in relation to section 51. The section 48(1)(c) entry in the same table was already effective on 17 December 2010. The order therefore supplies a bound of 31 March 2012 for this mixed table.
* [SI 2011/2391](https://www.legislation.gov.uk/uksi/2011/2391/made) names Schedule 10, paragraphs 5, 6 and 10. Article 3(1) limits article 2(a) to item 6 returns with filing dates **after** 19 October 2011. The XML lacks a usable parent link. The preamble identifies the Treasury power and footnote 1 gives 2010 chapter 33. The reader checks both against [section 26](https://www.legislation.gov.uk/ukpga/2010/33/section/26/enacted).
* [SI 2012/736](https://www.legislation.gov.uk/uksi/2012/736/made) concerns amendments and repeals made by Schedule 6 to the Finance Act. Articles 3–22 include separate calendar, tax and transaction rules. None is automatically a start for the whole paragraph that makes a change.
* [SI 2011/46, article 4](https://www.legislation.gov.uk/uksi/2011/46/made) protects earlier Freedom of Information requests. The relevant event is receipt before 19 January 2011. [SI 2010/2480, article 4](https://www.legislation.gov.uk/uksi/2010/2480/made) separately protects cases with a warning notice before 12 October 2010.
* [SI 2023/792](https://www.legislation.gov.uk/uksi/2023/792/made) starts the domain registry provisions in stages. Section 19 began on 17 July 2023 for consultation and regulations and on 6 April 2024 for other purposes.

The [188 kernel examples](Checked.lean) and [general theorems](../../../../UKLaw/Legislation/WestminsterOrders2010.lean) check the consequences of the supplied scopes, cancellation, relative dates and selected application rules. XML interpretation, target identification, the connection of Part 1 of the Constitutional Reform and Governance Act with its first two Schedules via sections 2(2) and 19, and change-feed completeness are external premises. The annual assessment applies territorial limits separately. The examples cannot establish that the wording continues to govern a particular case.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.westminster_orders_2010 --expect results/2026-12-11/primary-2010/westminster-orders --output .audit-cache/westminster-orders-replay
~~~
