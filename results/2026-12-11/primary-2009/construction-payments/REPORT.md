# Payment notices under construction contracts

The [Lean model](../../../../UKLaw/Legislation/ConstructionPayments2009.lean) checks selected rules from
[sections 142–144 of the 2009 Act](https://www.legislation.gov.uk/ukpga/2009/20/part/8/enacted).
All seven inserted passages match their receiving text on [1 November 2011](https://www.legislation.gov.uk/ukpga/1996/53/part/II/2011-11-01)
and [11 December 2026](https://www.legislation.gov.uk/ukpga/1996/53/part/II/2026-12-11) after removing whitespace
and standardising apostrophes. The [reader](../../../../audit/construction_payments_2009.py) checks the source
amendment block, receiving element and displayed number. The XML identifier for section 111 changed from
section-111 to section-111n1. Matching the older identifier alone would miss the later rule.
An edition match does not establish that the text was unchanged on every intermediate date.

## A missed notice changes the deadline

Suppose an eligible contract on the [England and Wales route](../late-timing/REPORT.md) was made on
1 October 2011. Assume no excluded days in the interval, valid service and sufficient calculations.
The [examples](../../../../audit/ConstructionPaymentCases.lean) use pence and January 2024 dates.

| Event | Consequence in the model |
| --- | --- |
| Payment due on 3 January | A notice deadline of 8 January meets the five-day test. |
| The payer misses that deadline | The payee can use the default route if no qualifying earlier notification controls. |
| The payee gives a valid £800 notice on 11 January | A three-day delay moves the final payment date from 19 to 22 January. |
| A valid notice to pay £550 is served on 15 January | With seven days agreed and £50 already paid, £500 remains due. |
| The same notice is served on 16 January instead | It is late. The balance under the original notification is £750. |
| An adjudicator awards £650 on 20 January in the timely £550 case | The additional £100 is due by 27 January if the alternative final date is 22 January. |

Changing the facts can change the route. An earlier qualifying application on 6 January prevents a second
default notice. A stated sum of zero can be effective. A missing calculation basis fails the contents check.
The Scottish appointment for the notice rules was later, so a Scottish contract entered on 1 October 2011
fails the relevant temporal test. The tests also distinguish the separate statutory insolvency exception.

## Scope of the checks

* [Section 110](https://www.legislation.gov.uk/ukpga/1996/53/section/110/2011-11-01) tests specified defects
  in payment mechanisms. Other adequacy requirements and the separate pay-when-paid rule remain open.
* [Section 110A](https://www.legislation.gov.uk/ukpga/1996/53/section/110A/2011-11-01) and
  [section 110B](https://www.legislation.gov.uk/ukpga/1996/53/section/110B/2011-11-01)
  require findings about contract terms, notice history, service and contents. A contract requiring
  substitution by the Scheme needs separate Scheme terms. Each absent notice is assumed to be a known absence.
* [Section 111](https://www.legislation.gov.uk/ukpga/1996/53/section/111/2011-11-01) supplies the interim balance,
  pay-less rules, insolvency exception and two adjudication routes. The model assumes a single relevant notice of
  each type, a genuine proposal to pay less where applicable and established insolvency and adjudication facts.
  No final valuation or enforceability ruling follows. Each procedural calculation is conditional on its own premises.
* [Section 116](https://www.legislation.gov.uk/ukpga/1996/53/section/116/2011-11-01) excludes Christmas Day,
  Good Friday and applicable bank holidays. A supplied calendar determines exclusions. The calculations
  count from the day after the relevant date and backwards from the day before the final payment date
  for a notice to pay less. They assume the same exclusions in measuring and applying postponement.
  Missing calendar evidence or exceeding a bounded search leaves the result open.

[Source and proof hashes](coverage.json). Replay all 32 cases from the cache and compare the files using

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.construction_payments_2009 --expect results/2026-12-11/primary-2009/construction-payments
~~~
