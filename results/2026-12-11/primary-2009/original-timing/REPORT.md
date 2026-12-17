# When the original 2009 provisions began

**All 52,076 original addresses across the 56 primary registrations are accounted for.**
The date of review is 11 December 2026. A parent such as a section is counted separately from each subsection.
The 52,250 original source identifiers remain visible in the [ledger](timing.jsonl.gz), including repeated labels.
Bilingual Measures are counted once. No proportion of all UK law in force can be inferred.

| Result | Original addresses | Interpretation |
| --- | ---: | --- |
| Exact day | 36,677 | The reviewed evidence gives a day for the whole address. |
| Started by | 9,166 | The evidence covers the whole address by that day. Earlier or staged operation is possible. |
| Never started | 14 | A later Act expressly confirms that two original paragraphs never commenced. Their subdivisions inherit the result. |
| Open | 6,219 | The evidence does not establish a whole date or bound. This includes partial, local and conditional starts. |
| **Total** | **52,076** | These are original addresses before any breakdown by territory. |

## How to read the evidence

The [reader](../../../../audit/original_timing_2009.py) reloads every enacted XML edition, checks the exact
identifier list for each address and refuses missing or repeated rows. It verifies input and output hashes for
the contributing studies. The [Lean model](../../../../UKLaw/Legislation/OriginalTiming2009.lean) checks
the Church rules and proves that adding a date to an open case preserves the total and the never-started count.
The [annual proof](Checked.lean) reconciles every registration and checks the combined figures.
The source readings in the contributing studies are conditional on the cited authorities and their scope.

* [Eighteen Westminster Acts](../westminster-timing/REPORT.md), [two tax Acts](../tax-timing/REPORT.md)
  and [the final eight Acts](../late-timing/REPORT.md) cover all 27 Public General Acts and one local Act.
  The studies of [local democracy](../local-appointments/REPORT.md), [health](../health-appointments/REPORT.md),
  [education](../education-appointments/REPORT.md), [the marine environment](../marine-appointments/REPORT.md),
  [welfare](../welfare-appointments/REPORT.md), [coroners and justice](../coroners-appointments/REPORT.md) and
  [policing](../policing-appointments/REPORT.md) supply 10,459 additional historical answers.
  Only addresses previously open can enter those additions.
* The [secondary instruments](../appointments/REPORT.md) include directions that were withdrawn
  before their proposed day. A commencement record on its own does not settle a start date.
* The [Scottish Acts](../scottish-addresses/REPORT.md), [Assembly Acts](../ni-timing/REPORT.md)
  and [Welsh Measures](../welsh-addresses/REPORT.md) have separate commencement regimes.
  A date for one purpose or a pilot area does not settle a provision as a whole.
* The [Ecclesiastical Offices Measure](../church-appointments/REPORT.md) uses the operative appointments
  as made. Four instrument change searches were unavailable. Its 200 addresses carry a separate flag.
  The exceptions in Schedule 2 stay open. [Section 2(4) of the Pensions Measure](https://www.legislation.gov.uk/ukcm/2009/2/section/2/enacted)
  expressly starts the second Measure on passage, 2 April 2009.
* [Finance (No. 2) Act 2015 Schedule 7 paragraph 101](https://www.legislation.gov.uk/ukpga/2015/33/schedule/7/paragraph/101/enacted)
  identifies paragraphs 71 and 99 of Corporation Tax Act 2009 Schedule 2. Fourteen original addresses
  move from the tax study’s undated group to a separate negative result.

The [2010–2025 series](../../primary-followups/REPORT.md) includes addresses found only in later editions and
uses a different unit, a provision paired with a territory. These figures cannot be added to it.
Later amendments, territorial changes, repeals, expiries, savings and practical application are separate questions.

## By registration

| Enacted text | Exact day | Started by | Never started | Open | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| [Scottish Parliamentary Pensions Act 2009](https://www.legislation.gov.uk/asp/2009/1/enacted) | 799 | 5 | 0 | 0 | 804 |
| [Scottish Local Government (Elections) Act 2009](https://www.legislation.gov.uk/asp/2009/10/enacted) | 4 | 19 | 0 | 0 | 23 |
| [Convention Rights Proceedings (Amendment) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/11/enacted) | 7 | 0 | 0 | 0 | 7 |
| [Climate Change (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/12/enacted) | 1,085 | 0 | 0 | 210 | 1,295 |
| [Budget (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/2/enacted) | 60 | 0 | 0 | 0 | 60 |
| [Disabled Persons' Parking Places (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/3/enacted) | 176 | 0 | 0 | 0 | 176 |
| [Damages (Asbestos-related Conditions) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/4/enacted) | 28 | 1 | 0 | 0 | 29 |
| [Health Boards (Membership and Elections) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/5/enacted) | 63 | 0 | 0 | 34 | 97 |
| [Flood Risk Management (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/6/enacted) | 1,010 | 167 | 0 | 64 | 1,241 |
| [Education (Additional Support for Learning) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/7/enacted) | 20 | 82 | 0 | 0 | 102 |
| [Offences (Aggravation by Prejudice) (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/8/enacted) | 4 | 0 | 0 | 44 | 48 |
| [Sexual Offences (Scotland) Act 2009](https://www.legislation.gov.uk/asp/2009/9/enacted) | 35 | 744 | 0 | 0 | 779 |
| [Learning and Skills (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/1/enacted) | 207 | 8 | 0 | 0 | 215 |
| [Local Government (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/2/enacted) | 344 | 339 | 0 | 0 | 683 |
| [Healthy Eating in Schools (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/3/enacted) | 74 | 0 | 0 | 0 | 74 |
| [National Assembly for Wales Commissioner for Standards Measure 2009](https://www.legislation.gov.uk/mwa/2009/4/enacted) | 71 | 0 | 0 | 128 | 199 |
| [Education (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/5/enacted) | 135 | 0 | 0 | 48 | 183 |
| [Health and Social Care (Reform) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/1/enacted) | 133 | 918 | 0 | 0 | 1,051 |
| [Financial Assistance Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/2/enacted) | 53 | 0 | 0 | 0 | 53 |
| [Public Authorities (Reform) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/3/enacted) | 183 | 2 | 0 | 0 | 185 |
| [Building Regulations (Amendment) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/4/enacted) | 62 | 1 | 0 | 2 | 65 |
| [Budget Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/5/enacted) | 42 | 0 | 0 | 0 | 42 |
| [Presumption of Death Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/6/enacted) | 54 | 148 | 0 | 0 | 202 |
| [Budget (No. 2) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/7/enacted) | 25 | 0 | 0 | 0 | 25 |
| [Rates (Amendment) Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/8/enacted) | 105 | 2 | 0 | 6 | 113 |
| [Financial Provisions Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/9/enacted) | 34 | 0 | 0 | 0 | 34 |
| [Ecclesiastical Offices (Terms of Service) Measure 2009](https://www.legislation.gov.uk/ukcm/2009/1/enacted) | 40 | 155 | 0 | 5 | 200 |
| [Church of England Pensions (Amendment) Measure 2009](https://www.legislation.gov.uk/ukcm/2009/2/enacted) | 6 | 0 | 0 | 0 | 6 |
| [Broads Authority Act 2009](https://www.legislation.gov.uk/ukla/2009/1/enacted) | 379 | 0 | 0 | 189 | 568 |
| [Banking Act 2009](https://www.legislation.gov.uk/ukpga/2009/1/enacted) | 174 | 2,465 | 0 | 7 | 2,646 |
| [Finance Act 2009](https://www.legislation.gov.uk/ukpga/2009/10/enacted) | 4,725 | 431 | 0 | 484 | 5,640 |
| [Borders, Citizenship and Immigration Act 2009](https://www.legislation.gov.uk/ukpga/2009/11/enacted) | 682 | 0 | 0 | 31 | 713 |
| [Political Parties and Elections Act 2009](https://www.legislation.gov.uk/ukpga/2009/12/enacted) | 252 | 2 | 0 | 298 | 552 |
| [Parliamentary Standards Act 2009](https://www.legislation.gov.uk/ukpga/2009/13/enacted) | 296 | 0 | 0 | 123 | 419 |
| [Law Commission Act 2009](https://www.legislation.gov.uk/ukpga/2009/14/enacted) | 5 | 0 | 0 | 0 | 5 |
| [Autism Act 2009](https://www.legislation.gov.uk/ukpga/2009/15/enacted) | 50 | 0 | 0 | 0 | 50 |
| [Holocaust (Return of Cultural Objects) Act 2009](https://www.legislation.gov.uk/ukpga/2009/16/enacted) | 27 | 0 | 0 | 0 | 27 |
| [Driving Instruction (Suspension and Exemption Powers) Act 2009](https://www.legislation.gov.uk/ukpga/2009/17/enacted) | 26 | 3 | 0 | 11 | 40 |
| [Perpetuities and Accumulations Act 2009](https://www.legislation.gov.uk/ukpga/2009/18/enacted) | 152 | 0 | 0 | 0 | 152 |
| [Green Energy (Definition and Promotion) Act 2009](https://www.legislation.gov.uk/ukpga/2009/19/enacted) | 46 | 0 | 0 | 0 | 46 |
| [Appropriation Act 2009](https://www.legislation.gov.uk/ukpga/2009/2/enacted) | 157 | 0 | 0 | 0 | 157 |
| [Local Democracy, Economic Development and Construction Act 2009](https://www.legislation.gov.uk/ukpga/2009/20/enacted) | 1,789 | 35 | 0 | 573 | 2,397 |
| [Health Act 2009](https://www.legislation.gov.uk/ukpga/2009/21/enacted) | 349 | 38 | 0 | 76 | 463 |
| [Apprenticeships, Skills, Children and Learning Act 2009](https://www.legislation.gov.uk/ukpga/2009/22/enacted) | 2,541 | 133 | 0 | 677 | 3,351 |
| [Marine and Coastal Access Act 2009](https://www.legislation.gov.uk/ukpga/2009/23/enacted) | 1,548 | 2,906 | 0 | 667 | 5,121 |
| [Welfare Reform Act 2009](https://www.legislation.gov.uk/ukpga/2009/24/enacted) | 351 | 94 | 0 | 382 | 827 |
| [Coroners and Justice Act 2009](https://www.legislation.gov.uk/ukpga/2009/25/enacted) | 2,377 | 39 | 0 | 904 | 3,320 |
| [Policing and Crime Act 2009](https://www.legislation.gov.uk/ukpga/2009/26/enacted) | 734 | 72 | 0 | 453 | 1,259 |
| [Consolidated Fund Act 2009](https://www.legislation.gov.uk/ukpga/2009/27/enacted) | 5 | 0 | 0 | 0 | 5 |
| [Northern Ireland Act 2009](https://www.legislation.gov.uk/ukpga/2009/3/enacted) | 62 | 357 | 0 | 0 | 419 |
| [Corporation Tax Act 2009](https://www.legislation.gov.uk/ukpga/2009/4/enacted) | 14,978 | 0 | 14 | 5 | 14,997 |
| [Industry and Exports (Financial Support) Act 2009](https://www.legislation.gov.uk/ukpga/2009/5/enacted) | 10 | 0 | 0 | 0 | 10 |
| [Geneva Conventions and United Nations Personnel (Protocols) Act 2009](https://www.legislation.gov.uk/ukpga/2009/6/enacted) | 25 | 0 | 0 | 1 | 26 |
| [Business Rate Supplements Act 2009](https://www.legislation.gov.uk/ukpga/2009/7/enacted) | 45 | 0 | 0 | 531 | 576 |
| [Saving Gateway Accounts Act 2009](https://www.legislation.gov.uk/ukpga/2009/8/enacted) | 12 | 0 | 0 | 266 | 278 |
| [Appropriation (No. 2) Act 2009](https://www.legislation.gov.uk/ukpga/2009/9/enacted) | 21 | 0 | 0 | 0 | 21 |

[Receipt and dependencies](coverage.json). To repeat the aggregation with the original XML cache and compiled library, use

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.original_timing_2009 --expect results/2026-12-11/primary-2009/original-timing
~~~
