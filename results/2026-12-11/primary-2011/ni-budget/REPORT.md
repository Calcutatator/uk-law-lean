# Northern Ireland Budget Acts of 2011

Both Acts were repealed in full at the **beginning of 16 July 2014**. [Section 5](https://www.legislation.gov.uk/nia/2014/10/section/5/enacted) of the second 2014 Budget Act gives effect to [Schedule 3](https://www.legislation.gov.uk/nia/2014/10/schedule/3/enacted). The repeal applies to both named Acts. The Assembly Acts contain no separate commencement day. [Sections 13 and 14 of the Interpretation Act](https://www.legislation.gov.uk/apni/1954/33/section/14/2014-07-16) put commencement at the start of the Royal Assent day.

| Act | First day | Last day before repeal |
| --- | --- | --- |
| [Budget Act 2011](https://www.legislation.gov.uk/nia/2011/14/body/enacted) | 22 March 2011 | 15 July 2014 |
| [Budget (No. 2) Act 2011](https://www.legislation.gov.uk/nia/2011/29/body/enacted) | 25 July 2011 | 15 July 2014 |

The [reader](../../../../audit/ni_budget_2011.py) checks the operative clause and table, the two complete changes feeds with one repeal apiece, and the texts before repeal, on repeal day and on 2026-12-11. It checks the pre-repeal sections and compares the continuous schedule text after normalising typography, currency markers and nil em dashes. The [receipt](sources.json) records the source editions and SHA-256 digests.

## A limit the overall total cannot show

[July section 6](https://www.legislation.gov.uk/nia/2011/29/section/6/enacted) authorises additional resources for the year ending **31 March 2010**. The July 2011 date of that authority and the earlier year it covers are separate. [Schedule 4](https://www.legislation.gov.uk/nia/2011/29/schedule/4/enacted) sets the limit for each department and purpose.

| Department and entry | Additional limit |
| --- | ---: |
| Agriculture and Rural Development, entry A | £14,140,142.57 |
| Education, teachers’ superannuation, entry A | £3,696,852.13 |
| Total | £17,836,994.70 |

The [Lean model](../../../../UKLaw/Legislation/NorthernIrelandBudget2011.lean) proves that the two line limits imply the aggregate limit. A hypothetical £3,696,852.14 charged solely to the Education entry fits the overall amount but exceeds the line by a penny. The check rejects it. Only amounts charged to this additional authority count against its limits. Accruing resources fall outside section 6 under section 8. Where purpose evidence is missing, a claim inside the ceiling stays unverified. Section 5 separately appropriates £23,278,781.13 of supply for Agriculture and Rural Development under Schedule 3.

## Other amounts and revisions

The figures below are in pounds. The accruing column sums the limits on directions for specific purposes. It does not create an unrestricted fund.

| Financial year and enactment | Supply | Resources | Accruing limits |
| --- | ---: | ---: | ---: |
| 2010–11, March 2011 revision | 15,345,417,000 | 16,233,236,000 | 2,356,226,000 |
| 2011–12, March 2011 | 6,654,663,000 | 7,336,432,000 | — |
| 2011–12, July 2011 | 8,141,695,000 | 8,656,468,000 | 2,116,272,000 |
| 2011–12, March 2012 revision | 15,244,040,000 | 16,220,944,000 | 2,221,321,000 |

On **20 March 2012** [sections 1(3), 2(4) and 3(3) of the next Budget Act](https://www.legislation.gov.uk/nia/2012/2/body/enacted) superseded the corresponding 2011–12 authorisations. The revised totals replace the earlier figures. The [kernel checks](Checked.lean) verify sums over 271 financial entries in 13 columns and reconcile 73 adjusted lines against the earlier figures. The reader matches row order, department and line letter. It treats printed dashes as nil. These tests do not equate every word of each purpose or reconstruct the three Acts of 2010.

## Borrowing and repeal

[March section 5](https://www.legislation.gov.uk/nia/2011/14/section/5/enacted) caps aggregate borrowing against March section 4 at £3,327,331,000. [July section 2](https://www.legislation.gov.uk/nia/2011/29/section/2/enacted) caps borrowing against July section 1 at £4,070,847,000. The March 2012 replacement clauses omit both powers. Both clauses require repayment of principal with interest due from the Consolidated Fund by **31 March 2012**. This was a Saturday. [Interpretation Act section 39(4)](https://www.legislation.gov.uk/apni/1954/33/section/39/2012-03-31) extends deadlines falling on Sundays or public holidays. Saturday alone gives no extension. The model leaves any special holiday or contrary intention open.

[Section 28](https://www.legislation.gov.uk/apni/1954/33/section/28/2014-07-16), subject to [section 2](https://www.legislation.gov.uk/apni/1954/33/section/2/2014-07-16), preserves prior operation, qualifying transactions, accrued rights, incurred obligations and related remedies. A remedy can be pursued later if the underlying basis qualifies. Those defaults alone give no fresh spending authority, continuation of an instrument or revival of the two 2008 Acts repealed by [July 2011 section 7 and Schedule 5](https://www.legislation.gov.uk/nia/2011/29/schedule/5/enacted).

This is a historical reading of the named enactments. The checks leave actual transactions, debt, legal compliance, all individual purpose classifications and other possible authorities open. Python supplies the mapping from the official text to the formal inputs. Lean checks the encoded rules and amounts.

## Offline replay

The replay requires the cached official XML documents and feeds. It rechecks Lean before comparing the receipt, report and generated proof byte for byte.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_budget_2011 --expect results/2026-12-11/primary-2011/ni-budget/sources.json
~~~
