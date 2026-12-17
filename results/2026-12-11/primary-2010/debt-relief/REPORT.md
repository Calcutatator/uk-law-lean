# Debt Relief (Developing Countries) Act 2010

The [Act](https://www.legislation.gov.uk/ukpga/2010/22) limits recovery for qualifying debts. The [calculation](../../../../UKLaw/Legislation/DebtRelief2010.lean) and [eligibility and enforcement model](../../../../UKLaw/Legislation/DebtReliefScope2010.lean) evaluate one identified debt or qualifying part. A missing result leaves the amount undecided. It cannot be read as an award of zero.

For example, for an eligible potential initiative country, a qualifying ordinary debt with baseline 101 gives exactly **33.33** under the 33% rule when the other tests are satisfied. If section 6 applies and the required offer value is 33, a timely offer of 33 meets the condition. An offer of 32 alone fails it. The offer value and the reduced recovery are different quantities. Valuation evidence must be supplied.

## Sources and time

* [Section 9](https://www.legislation.gov.uk/ukpga/2010/22/section/9/enacted) gives a start on 8 June 2010. The [permanent order](https://www.legislation.gov.uk/uksi/2011/1336/made) took effect on 26 May 2011, before the original sunset on 8 June 2011. The proof takes authority for the order from the reviewed recital.
* The [reader](../../../../audit/debt_relief_2010.py) extracts 101 original passages across all ten sections. One substitution and two omissions in [section 7](https://www.legislation.gov.uk/ukpga/2010/22/section/7) reproduce all 99 normalized dated passages. The amendment is in [SI 2018/1311 regulation 3](https://www.legislation.gov.uk/uksi/2018/1311/regulation/3/made).
* The [saving](https://www.legislation.gov.uk/uksi/2020/1493/regulation/3/made) requires separate attention to [Withdrawal Agreement article 67](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX%3A02020W%2FTXT-20240517). The model tests the relevant event strictly before [23:00 on 31 December 2020](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted). It leaves unsupported event times unresolved.

## Scope

The [checks](Checked.lean) cover initial and replacement debt, public guarantees, exclusions, the ratio and caps, offers, and selected international enforcement protections. The calculation requires evidence of the country classification, terms, severable amount, relevant proceedings, offer timing and net present value, treaty coverage and other case-specific facts. No currency rounding rule is supplied. The text reconstruction is a separate check from the legal interpretation. [Evidence, hashes and limits](sources.json)
