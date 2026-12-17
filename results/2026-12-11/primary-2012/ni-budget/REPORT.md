# Northern Ireland Budget Acts of 2012

Both Acts were repealed in full at the **beginning of 24 July 2015**. [Section 6 of the 2015 second Budget Act](https://www.legislation.gov.uk/nia/2015/7/section/6/enacted) gives effect to [Schedule 4](https://www.legislation.gov.uk/nia/2015/7/schedule/4/enacted). The [reader](../../../../audit/ni_budget_2012.py) verifies both whole-Act changes against the previous day's text, the repeal-day text and the 2026-12-11 text. It checks [the default commencement rule](https://www.legislation.gov.uk/apni/1954/33/section/14/2015-07-24) in the four relevant editions of the Interpretation Act.

| Act | First day | Last day before repeal | Distinct effects |
| --- | --- | --- | --- |
| [Budget Act 2012](https://www.legislation.gov.uk/nia/2012/2/enacted) | 20 March 2012 | 23 July 2015 | Revised 2011–12 amounts and initial 2012–13 amounts |
| [Budget (No. 2) Act 2012](https://www.legislation.gov.uk/nia/2012/4/enacted) | 20 July 2012 | 23 July 2015 | Further 2012–13 amounts, additional 2010–11 resources and repeal of both 2009 Acts |

## Financial limits

The table shows pounds. Resources exclude accruing resources. The last column sums per-purpose limits on directions. Each appropriation and limit remains tied to its statutory purposes.

| Service year and instrument | Supply | Resources | Accruing limits |
| --- | ---: | ---: | ---: |
| 2010–11, July 2012 additional amount | — | 13,004,918.26 | — |
| 2011–12, March 2012 revision | 15,244,040,000 | 16,220,944,000 | 2,221,321,000 |
| 2012–13, March 2012 | 6,987,469,000 | 7,451,346,000 | — |
| 2012–13, July 2012 | 8,203,787,000 | 8,424,156,000 | 2,160,054,000 |
| 2012–13, March 2013 revision | 15,459,758,000 | 16,572,965,000 | 2,270,977,000 |

The March 2012 Act replaced the corresponding authorisations in the [first](https://www.legislation.gov.uk/nia/2011/14/enacted) and [second](https://www.legislation.gov.uk/nia/2011/29/enacted) 2011 Acts. On **14 March 2013**, [sections 1(3), 2(4) and 3(3) of the Budget Act 2013](https://www.legislation.gov.uk/nia/2013/4/enacted) replaced the corresponding 2012–13 authorisations. The revision is the new amount for the service year. Adding it to the earlier amounts would double count. The [Lean checks](Checked.lean) cover column sums for 388 financial entries in the selected schedules and 146 adjustments against earlier amounts in printed row order. These comparisons check arithmetic. They leave individual purpose descriptions, transactions, compliance and actual expenditure open.

[March section 5](https://www.legislation.gov.uk/nia/2012/2/section/5/enacted) and [July section 2](https://www.legislation.gov.uk/nia/2012/4/section/2/enacted) set separate borrowing ceilings of £3,493,734,000 and £4,101,893,000. The repayment clauses name **31 March 2013** for principal and interest. The replacement clauses leave borrowing outside their scope.

31 March fell on a Sunday. [Section 39(4) and (8)](https://www.legislation.gov.uk/apni/1954/33/section/39/2013-03-14) can extend the time to do an act. [Easter Monday](https://www.niassembly.gov.uk/assembly-business/official-report/committee-minutes-of-evidence/session-2013-2014/october-2013/carrier-bags-bill-informal-clause-by-clause-consideration/) fell on 1 April and appears in [the Northern Ireland bank holiday list](https://www.legislation.gov.uk/ukpga/1971/80/schedule/1/2013-04-01). If the extension applies, Monday remained a holiday and Tuesday was ordinary, the result is 2 April. The model leaves any contrary intention or special holiday designation open. The service year still ends on 31 March.

## What survives repeal

[Section 28](https://www.legislation.gov.uk/apni/1954/33/section/28/2015-07-24), subject to [section 2](https://www.legislation.gov.uk/apni/1954/33/section/2/2015-07-24), preserves previous operation, things duly done, accrued rights and incurred obligations, and related remedies. Its default also covers expiry or lapse. A remedy can be pursued later if the underlying matter qualifies. The absence of a special saving in the changes feed leaves those general rules in place. The [model](../../../../UKLaw/Legislation/NorthernIrelandBudget2012.lean) requires evidence of that basis. Repeal alone neither revives the 2009 Acts nor supplies new spending authority or continued operation of instruments.

## Supplemental 2012 commencement evidence

The [receipt](sources.json) records all six Northern Ireland orders and complete changes searches for each. The reviewer links 79 published stages to 51 readings. The annual reader already recognises one. The supplement contributes 50, retaining every purpose limit and remainder qualification.

* [Pensions Act 2012, section 34](https://www.legislation.gov.uk/nia/2012/3/section/34/enacted) distinguishes initial powers from later orders. [S.R. 2012/265 article 2(3)](https://www.legislation.gov.uk/nisr/2012/265/article/2/made) limits 2 July to making regulations. The other purposes begin on 23 July. The [first order](https://www.legislation.gov.uk/nisr/2012/233/article/2/made) at article 2(2)(j)(iv) specifies separate limbs (a) and (d) of Schedule 2 paragraph 4. The changes feed combines them into a nested address. The reader records its correction. It treats the 30 June remainder for section 33 conservatively even though the publisher dates subsection (1) as a whole.
* The [Air Passenger Duty Act, PDF page 6](https://www.legislation.gov.uk/nia/2012/5/pdfs/nia_20120005_en.pdf#page=6) says “Setting of Rate” in section 4. The [order, PDF page 1](https://www.legislation.gov.uk/nisr/2012/445/pdfs/nisr_20120445_en.pdf#page=1) says “Setting of Rates” in the preamble and article 2. Its footnote identifies chapter 5 correctly. This is a printed title discrepancy. It does not by itself establish invalidity. The order covers the remainder by 1 January 2013. Sections 3 and 4 are excluded from the power, and section 1(11) separately qualifies application.

## Offline replay

The proof checks typed amounts, lifecycle boundaries, savings examples and the distinction between whole, remaining and qualified commencement. The Python reader supplies the interpretation of clauses and the link to each printed address. Replay requires the official XML cache and the two PDFs under `.audit-cache/ni-budget-2012`.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_budget_2012 --expect results/2026-12-11/primary-2012/ni-budget/sources.json --output .audit-cache/ni-budget-2012/replay
```
