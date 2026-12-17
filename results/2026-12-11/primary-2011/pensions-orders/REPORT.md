# Pensions Act 2011 commencement orders

The [reader](../../../../audit/pensions_orders_2011.py) checks six made orders, their signatures, powers and later changes. All six changes feeds were complete with no recorded later effects. The [receipt](sources.json) links 46 appointing clauses to all 79 recorded starts. Before checking territorial extent or subsequent changes, 301 original addresses have a whole appointment, 68 have an upper bound and 8 have only limited evidence. Another 142 addresses fall outside these orders, including provisions with direct statutory starts.

## Appointment dates

| Order | Whole appointments | Other scope |
| --- | --- | --- |
| [No. 1](https://www.legislation.gov.uk/uksi/2011/3034/made) | 1 January 2012, s. 20. 3 January 2012, ss. 19, 21, 23–24, 26, 34–35, Sch. 4 paras. 17–20 and 37, Sch. 5. 6 April 2012, s. 2(1)–(4), (9), (10) and Sch. 2 paras. 3(7)–(8), 4(a), (d). | 3 January, remainder of s. 8 and limited s. 22 and Sch. 4 para. 1. 6 April, limited s. 2(5)–(8) and Sch. 2 paras. 1 and 3(1). |
| [No. 2](https://www.legislation.gov.uk/uksi/2012/682/made) | — | 6 March 2012, remainder of ss. 9, 12 and 13. |
| [No. 3](https://www.legislation.gov.uk/uksi/2012/1681/made) | 30 June 2012, ss. 5, 16, 17 and 36. 23 July 2012, Sch. 4 paras. 2–16. | 30 June, remainder of ss. 4, 6, 11, 14 and 15. 23 July, limited s. 22 and Sch. 4 para. 1. |
| [No. 4](https://www.legislation.gov.uk/uksi/2013/585/made) | 13 March 2013, Sch. 4 paras. 21–36. | Same day, remainder of s. 22 and Sch. 4 para. 1. |
| [No. 5](https://www.legislation.gov.uk/uksi/2014/1683/made) | 24 July 2014, s. 29. | Retrospective amendments and restrictions discussed below. |
| [No. 6](https://www.legislation.gov.uk/uksi/2015/676/made) | — | 1 April 2015, remainder of s. 7. |

## Purpose and reference checks

[Section 38(1)](https://www.legislation.gov.uk/ukpga/2011/19/section/38/enacted) applies on **3 November 2011** only to exercise of a power to make orders or regulations that a Part 2 amendment confers or modifies. The reader separately checks selected power provisions, including sections 10(2) and 18. No order here gives either section a whole start. The [Lean checks](Checked.lean) separate the section 7 regulation-making purpose from its later commencement and verify paragraph coverage for all three Schedule 4 stages.

The register marks sections 5, 16 and 17 as remainders. No. 3 article 2(2) omits the qualification in article 2(1). These amendments address earnings thresholds, a power to modify schemes by resolution, and reimbursement of penalties. The separate table in No. 6 corroborates the unqualified appointments. This reading preserves the register's original classifications in the receipt.

No. 1 article 4(f)(iv) specifies **separate paragraphs 4(a) and 4(d)** of Schedule 2. [The official feed](https://www.legislation.gov.uk/changes/affected/ukpga/2011/19/data.feed) links effect `key-b747287e07ca2e06719b081867780389` to a nonexistent nested paragraph 4(a)(d). This is a metadata discrepancy. Article 4(b) concerns Schedule 5 of the **1992 Act**. The 2011 Act's own Schedule 5 is appointed under article 3(j).

[Section 29(7)–(8)](https://www.legislation.gov.uk/ukpga/2011/19/section/29/enacted) backdates particular amendments to 1 January 1997 or, for the relevant definition, [5 July 2010](../pensions/coverage.json). [SI 2014/1711](https://www.legislation.gov.uk/uksi/2014/1711/made) takes effect immediately after section 29. Regulation 6 excludes the Imperial Home Decor Scheme. Regulations 41, 44, 47, 69, 72 and 76 protect specified earlier matters on conditions. This review checks those provisions as made and leaves scheme-specific application and later legal survival open.

## Offline replay

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.pensions_orders_2011 --expect results/2026-12-11/primary-2011/pensions-orders/sources.json
~~~
