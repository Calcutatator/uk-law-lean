# Historical commencement by original address in Scotland’s 2009 Acts

Of **4,661 original addresses**, **3,291** have an exact
whole commencement day, **1,018** have a day by which the whole
address was covered and **352** remain open. The count includes
enclosing provisions and their subdivisions. Each row represents a
published address in the original Act, including Schedules. These results
concern timing within the relevant scope. They provide no count of law
currently in force or guarantee that the original wording survived unchanged.

| Act | Exact date | Started by | Open |
|---|---:|---:|---:|
| [Scottish Parliamentary Pensions Act 2009](https://www.legislation.gov.uk/asp/2009/1/enacted) | 799 | 5 | 0 |
| [Budget (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/2/enacted) | 60 | 0 | 0 |
| [Disabled Persons' Parking Places (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/3/enacted) | 176 | 0 | 0 |
| [Damages (Asbestos-related Conditions) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/4/enacted) | 28 | 1 | 0 |
| [Health Boards (Membership and Elections) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/5/enacted) | 63 | 0 | 34 |
| [Flood Risk Management (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/6/enacted) | 1,010 | 167 | 64 |
| [Education (Additional Support for Learning) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/7/enacted) | 20 | 82 | 0 |
| [Offences (Aggravation by Prejudice) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/8/enacted) | 4 | 0 | 44 |
| [Sexual Offences (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/9/enacted) | 35 | 744 | 0 |
| [Scottish Local Government (Elections) Act 2009](https://www.legislation.gov.uk/asp/2009/10/enacted) | 4 | 19 | 0 |
| [Convention Rights Proceedings (Amendment) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/11/enacted) | 7 | 0 | 0 |
| [Climate Change (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/12/enacted) | 1,085 | 0 | 210 |

## How to read the ledger

The [ledger](timing.jsonl.gz) carries the full address, original source identifier,
subject, rule, date, kind, commencement reading and citation. The
[separate timing study](../scottish-timing/README.md) examines the governing
law, actual appointments and limits on their operation. This reader repeats
the source checks and requires the previous receipt to match. It then
checks the entire [original address inventory](../originals/coverage.json)
and all split sections and Schedule ranges.

* **Exact** records a specific whole day, including the assent-day default
  under [SI 1999/1379 Schedule 1 paragraph 2](https://www.legislation.gov.uk/uksi/1999/1379/schedule/1/paragraph/2/made).
  An express rule starting on Royal Assent retains its own basis.
* **Started by** records an upper bound because an appointment addresses
  what remains or because an enclosing address contains different dates.
  No earlier date is inferred for an unallocated subdivision.
* **Open** retains limited appointments, unresolved events and subjects
  for which no sufficient authority was identified. The category alone
  cannot establish that the address never commenced.

## Checks on difficult cases

* [Parliamentary pensions s.5](https://www.legislation.gov.uk/asp/2009/1/section/5/enacted)
  names particular items of Schedules 1 and 3. Those items have the assent
  date. The two Schedule roots and the mixed introductions have the
  later bound of 1 September 2009.
* [Damages s.4](https://www.legislation.gov.uk/asp/2009/4/section/4/enacted)
  starts subsection (1) at assent through the default. The other limbs
  fall within [SSI 2009/172](https://www.legislation.gov.uk/ssi/2009/172/made)
  on 17 June. Deemed retrospective effect and the exceptions for final
  settlements or proceedings are separate questions.
* The [Health Boards pilot](https://www.legislation.gov.uk/ssi/2009/242/made)
  covers only two areas. The conditional trigger under s.6 is left open.
  [SSI 2009/433](https://www.legislation.gov.uk/ssi/2009/433/made) identifies
  paragraph 1 of the single Schedule. The later repeal of paragraph 2
  supplies no commencement day for it.
* The [first](https://www.legislation.gov.uk/ssi/2009/393/made) and
  [second](https://www.legislation.gov.uk/ssi/2010/401/made) flood orders
  allocate the lettered limbs of ss.79(2) and 82(2) individually.
  Section 79(2)(h) waits until 1 June 2011. Section 96 and Schedules 2
  and 3 have a 24 December 2010 remainder appointment following partial
  starts. Section 95(3) mentions Schedule 4, which has no traced
  appointment of its own.
* The [education order](https://www.legislation.gov.uk/ssi/2010/277/made)
  places s.18(2) immediately after s.19(2). The bound of 14 November 2010
  is a calendar-day statement. The [timing study](../scottish-timing/README.md)
  separately checks the order in which the edits take effect.
* [SSI 2010/115](https://www.legislation.gov.uk/ssi/2010/115/made) specifies
  24 March 2010 in respect of offences committed on or after that date.
  The ledger conservatively leaves the 44 addresses under ss.1–2 open
  for an unqualified whole start. The earlier model checks that condition.
* [SSI 2010/357](https://www.legislation.gov.uk/ssi/2010/357/made)
  includes s.15 of 2009 asp 9 through its remainder despite the lack of
  a separate entry. [SSI 2013/341](https://www.legislation.gov.uk/ssi/2013/341/made)
  names s.52 and s.53(2)(a)–(d). The latter date bounds all of s.53.
* [Climate appointments](https://www.legislation.gov.uk/ssi/2009/341/made)
  name Schedule 2 paragraphs 1, 2 and 7. Section 99 only starts for those
  purposes. The remaining Schedule text, section 25 and its Schedule 1
  have no whole day in the reviewed orders. The seven designation-dependent
  sections stay open. The deadline for ss.44–52 is separate from the
  actual appointment under article 2(4).

## Proof and replay

[Lean](Checked.lean) checks **694 weighted subjects** using an
[independent rule selection](../../../../UKLaw/Interpretation/ScottishAddresses2009.lean)
and the provision lifecycle evaluator, assuming the address is within the
relevant extent. It checks each result and the three weighted totals.
Grouping preserves the distinctions that change the timing rule. The
Python reader supplies the mapping from CLML, weights, citations and
source hashes. The interpretation of the original instruments, their legal
validity, territorial coverage and case-specific savings remain outside
the kernel.

[Source and proof receipt](coverage.json). Replay offline with
`python -m audit.scottish_addresses_2009 --expect`. This recompiles
the checks and compares all outputs byte for byte.
