# Northern Ireland's financial assistance powers and the 2025 emergency fuel scheme

**Both 2025 instruments were made within the three-month period following the recorded joint determination.** The instruments recite a designation and Executive Office approval. They do not independently establish every statutory prerequisite. This review also confirms one stray word in the amended payment scheme and reserves a separate timing question.

## Two routes for making regulations

The [Financial Assistance Act (Northern Ireland) 2009](https://www.legislation.gov.uk/nia/2009/2/enacted) received Royal Assent on 4 February 2009. Section 6(2) brought the Act into operation the next day. Of 48 source addresses compared with the [11 December 2026 text](https://www.legislation.gov.uk/nia/2009/2/2026-12-11), only the public-body definition in section 5 changed.

| Question | Section 1 | Section 2 |
| --- | --- | --- |
| What must the First Minister and deputy First Minister jointly determine? | Exceptional circumstances exist. Assistance to prevent, control or mitigate an aspect or effect is desirable. A scheme is appropriate. | Objective need requires assistance to tackle poverty, social exclusion or patterns of deprivation. Existing arrangements are absent, unsatisfactory or likely to be so. A scheme is appropriate. |
| When can the relevant department make regulations? | Within three months from the determination date | Within six months from the determination date |
| What Assembly procedure applies? | Negative resolution after making | Draft laid before and approved by Assembly resolution before making |

Both determinations and designations must be written. A designation for that kind of assistance requires the designated department to obtain the Office's approval. Where no designation is made, the Office itself is the relevant department. A doubtful designation leaves that question unresolved. The maker must first consult each other public body on which the scheme imposes functions. Section 4(5) allows assistance even where another power exists.

* The [Planning Act 2011, Schedule 6 paragraph 103](https://www.legislation.gov.uk/nia/2011/25/schedule/6/paragraph/103/enacted) replaced the reference to the 1991 Order. [S.R. 2015 No. 49, articles 2–3](https://www.legislation.gov.uk/nisr/2015/49/made) commenced a limited making-power stage on 13 February 2015 and the remainder on 1 April. [S.R. 2016 No. 159](https://www.legislation.gov.uk/nisr/2016/159/made) changed separate transitional provisions. The model requires a finding on the special purpose if the interim distinction matters.
* The statutory abbreviation OFMDFM remains in the Act. [Departments Act 2016, section 1](https://www.legislation.gov.uk/nia/2016/5/section/1/enacted) renamed the Office, effective [8 May 2016](https://www.legislation.gov.uk/nisr/2016/89/article/2/made).
* The model uses [Interpretation Act (Northern Ireland) 1954](https://www.legislation.gov.uk/apni/1954/33/2026-12-11) sections 1, 2, 14 and 39. It excludes the trigger day, counts calendar months and models the extension for a Sunday or public holiday. Test calendars are hypothetical. Neither instrument needs an extension. Section 41(6) distinguishes possible annulment after making from a prior veto. Timeliness of a resolution is supplied, including the longer of 30 days and ten sitting days. Same-day priority is reserved.
* Section 3(2) permits a specified expiry and express savings for outstanding matters. The example of calendar-month expiry uses the making date. It does not postpone an automatic expiry for holidays. Section 28(2)–(4) independently protects accrued rights on expiry, subject to contrary intention. Neither route proves a particular person's right to payment.

## Applied example and wording review

Both [S.R. 2025 No. 23](https://www.legislation.gov.uk/nisr/2025/23/made) and [No. 45](https://www.legislation.gov.uk/nisr/2025/45/made) recite the same determination on 17 December 2024, joint designation of the Department for Communities and approval by the Executive Office. They were **made** on 10 February and 7 March 2025 respectively. They **commenced** on 3 and 18 March. The second commencement falls after the ordinary corresponding date of 17 March, which does not change the making-date test. This review does not certify the underlying instruments in writing, consultation, factual merits, laying or absence of annulment from recitals.

**One confirmed wording issue.** The [base print, page 4](https://www.legislation.gov.uk/nisr/2025/23/pdfs/nisr_20250023_en.pdf#page=4) places the definite article before United Kingdom in Schedule 1 paragraph 2(3)(c). [Regulation 2(4) of the amending print, page 1](https://www.legislation.gov.uk/nisr/2025/45/pdfs/nisr_20250045_en.pdf#page=1) replaces only the two place-name words. The resulting phrase is “link to the Northern Ireland,”. Literal substitution agrees with the change between [17 March](https://www.legislation.gov.uk/nisr/2025/23/schedule/1/paragraph/2/2025-03-17) and [18 March](https://www.legislation.gov.uk/nisr/2025/23/schedule/1/paragraph/2/2025-03-18). The phrase remains in the [11 December 2026 edition](https://www.legislation.gov.uk/nisr/2025/23/schedule/1/paragraph/2/2026-12-11). The reader normalises space before the final stop and makes no separate punctuation finding.

The two complete instrument feeds contain 14 self-commencements and four changes to paragraph 2. Neither feed records revocation. No express sunset was identified in the payment scheme. The application window concerned the week of 16–22 September 2024 and the following winter. It had passed by the review date. The wording observation implies no current entitlement and no finding on outstanding liabilities.

**Separate question reserved.** [Schedule 1 paragraph 4(1)(c)](https://www.legislation.gov.uk/nisr/2025/23/schedule/1/paragraph/4/2026-12-11) refers to making a delayed application by 11 April. [Paragraph 6](https://www.legislation.gov.uk/nisr/2025/23/schedule/1/paragraph/6/2026-12-11) refers to non-receipt by 11 April 2025 and requires receipt of an application by 30 June. The [explanatory note, page 6](https://www.legislation.gov.uk/nisr/2025/23/pdfs/nisr_20250023_en.pdf#page=6) describes the latter process. Making an application and the Department receiving it are distinct events. Lean checks a hypothetical first application made and received on 30 June, with the other facts satisfied. Enforcing the April condition excludes it. Applying paragraph 6 in isolation would admit it. That diagnostic comparison settles neither the proper construction nor how claims were handled.

## Verification

The [Lean model](../../../../UKLaw/Legislation/NorthernIrelandFinancialAssistance2009.lean) proves conditional results for designation, consultation, prior approval and savings. [Generated checks](Checked.lean) test 68 examples, including date boundaries, alternative factual findings and the textual substitution. The [receipt](sources.json) records official XML and print hashes and eight change feeds. English interpretation, choice of assumptions and extraction are outside Lean. Replay from the repository root with the archived sources, Poppler and Lean available.

~~~sh
python -m audit.ni_financial_assistance_2009 --output .audit-cache/ni-financial-assistance-2009/replay --expect results/2026-12-11/primary-2009/ni-financial-assistance/sources.json
~~~
