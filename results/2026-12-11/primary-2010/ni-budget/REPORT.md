# Northern Ireland Budget Acts of 2010

**One £10 million discrepancy in the enacted XML.** The Department of Education's youth service entry B
in [Schedule 4](https://www.legislation.gov.uk/nia/2010/6/schedule/4/enacted/data.xml) reads £9,092,000.
The [official print, page 27, PDF page 28](https://www.legislation.gov.uk/nia/2010/6/pdfs/nia_20100006_en.pdf#page=28)
and the [dated version on 17 July 2013](https://www.legislation.gov.uk/nia/2010/6/schedule/4/2013-07-17)
both give **£19,092,000**. This affects the published representation of a repealed provision.
It establishes no spending error, loss or defect in the printed Act.

| Check | Enacted XML | Official print |
| --- | ---: | ---: |
| Sum of all 25 resource lines | £6,652,114,000 | £6,662,114,000 |
| Total in Schedule 4 and [section 6(2)](https://www.legislation.gov.uk/nia/2010/6/section/6/enacted) | £6,662,114,000 | £6,662,114,000 |
| Shortfall | £10,000,000 | £0 |

A second check uses the [June Education B amount](https://www.legislation.gov.uk/nia/2010/11/schedule/2/enacted)
and the [2011 replacement and increase](https://www.legislation.gov.uk/nia/2011/14/schedule/2/enacted).
£19,092,000 + £15,578,000 + £3,404,000 = £38,074,000. Only the printed figure reconciles.
The receipt retains the original XML cell and records the print amount used for this calculation.

## Dates and conditions

| Act | Royal Assent and framework start | What the authority covered |
| --- | --- | --- |
| [2010 c.6](https://www.legislation.gov.uk/nia/2010/6/body/enacted) | 12 March 2010 | Revised figures for the year ending 31 March 2010 and initial authority for the year ending 31 March 2011 |
| [2010 c.8](https://www.legislation.gov.uk/nia/2010/8/body/enacted) | 26 March 2010 | Financial powers, appropriation, authorities and limits effective from **12 April 2010** |
| [2010 c.11](https://www.legislation.gov.uk/nia/2010/11/body/enacted) | 28 June 2010 | Further 2010–11 authority and a £16,272,049.74 excess supply grant for the year ending 31 March 2009 |

[Interpretation Act (Northern Ireland) 1954 sections 13–14](https://www.legislation.gov.uk/apni/1954/33/section/14/2010-03-26)
place the default start at the beginning of the assent day. Section 14(2) also addresses a particular
day ascertained by another method. [2010 c.8 section 1](https://www.legislation.gov.uk/nia/2010/8/section/1/enacted)
requires an Order in Council under [section 4 of the 1998 Act](https://www.legislation.gov.uk/ukpga/1998/47/section/4/2010-03-26)
transferring policing and justice matters during the year ending 31 March 2011.
[SI 2010/977](https://www.legislation.gov.uk/uksi/2010/977/made) was made on 31 March 2010.
Article 1(2) put it into force on 12 April. Articles 2 and 5 changed the reservation
in Schedule 3 paragraph 11. The reader checks the preceding and changed texts.
The effective date satisfies the year condition even though the making date precedes April.

The model tests each office's section 3 limits separately from the section 4 limits on
accruing resources. The latter require evidence of a valid direction. A purpose or direction
that remains unverified cannot support a positive finding.

[2011 c.14 sections 1–3](https://www.legislation.gov.uk/nia/2011/14/body/enacted)
superseded eight sections' grants or limits on **22 March 2011**.
This covers c.6 sections 4 and 6, c.8 sections 2–4 and c.11 sections 1, 3 and 4.
The two borrowing provisions were outside those express replacements.
[2010 c.6 section 5](https://www.legislation.gov.uk/nia/2010/6/section/5/enacted) and
[2010 c.11 section 2](https://www.legislation.gov.uk/nia/2010/11/section/2/enacted)
set separate aggregate ceilings of £3,098,985,000 and £3,509,581,000.
Both require repayment from the Consolidated Fund including interest due by **31 March 2011**,
a Thursday. The check reserves contrary intention, special holidays under
[section 39](https://www.legislation.gov.uk/apni/1954/33/section/39/2011-03-31)
and authority to draw against a credit whose underlying supply was superseded.

## Repeal and savings

[2013 c.9 section 5 and Schedule 3](https://www.legislation.gov.uk/nia/2013/9/schedule/3/enacted)
repealed all three Acts at the beginning of **18 July 2013**. The official change records
contain the repeal for each Act and eight references to the 2011 revisions.
The checks compare each body and schedules before repeal and the repeal annotations on
18 July and 2026-12-11. No express savings were located in the repealing Act.
Subject to contrary intention, [1954 Act section 28](https://www.legislation.gov.uk/apni/1954/33/section/28/2013-07-18)
protects previous operation, things duly done, accrued rights, incurred obligations
and associated proceedings and remedies. It supplies no new grant or automatic
continuation of an instrument. The 2007 Act and Order repealed under
[2010 c.11 section 6 and Schedule 4](https://www.legislation.gov.uk/nia/2010/11/schedule/4/enacted)
are not revived by that default.

## Scope and reproducibility

Python checks the XML, print, row labels, dates, scope and official change feeds.
It matches department, line letter and occurrence within a heading across revisions.
The checks cover 265 financial cells and 75 revision comparisons.
Lean verifies the encoded amount, date, devolution, limit, repayment and savings rules.
This does not determine individual transactions, the validity of every direction,
equivalence of all purpose descriptions or the effects of unreviewed authorities.

Offline replay uses the cached official documents, Poppler and Lean.

~~~sh
python -m audit.ni_budget_2010 --output .audit-cache/ni-budget-2010/replay --expect results/2026-12-11/primary-2010/ni-budget/sources.json
~~~
