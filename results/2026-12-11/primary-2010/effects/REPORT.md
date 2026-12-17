# Published changes affecting the 2010 cohort

The [reader](../../../../audit/effects_2010.py) downloaded or reused 177 pages across 91 affected-legislation searches and matched **10,911 entries** to the totals reported by the publisher. A single statutory change can generate many rows. This count measures what the publisher indexed.

| Entry class | Count |
| --- | ---: |
| Standard commencement, parent Act or Measure itself | 325 |
| Standard commencement, 161 secondary instruments | 4,265 |
| Standard commencement, five Church instruments | 30 |
| Standard commencement, another Act | 11 |
| Temporary commencement | 14 |
| Amendments commenced | 18 |
| Other effects | 6,248 |
| **Total** | **10,911** |

The first four rows give 4,631 records labelled “coming into force”. The [common ledger](../../../../audit/provision_assessment.py) keeps the other 6,280 on its changes side. The two special categories merit separate review. Neither should supply an unconditional whole-Act date. [Source hashes and search results](coverage.json) · [Lean checks](Checked.lean)

## Temporary schemes

[Crime and Security Act 2010 section 33](https://www.legislation.gov.uk/ukpga/2010/17/section/33/enacted) permits successive local pilots. Two orders covered sections 24–30. [SI 2011/1440](https://www.legislation.gov.uk/uksi/2011/1440/made) started in its listed areas on 30 June 2011. [SI 2011/2279](https://www.legislation.gov.uk/uksi/2011/2279/made) began in additional areas on 7 October 2011. Both end dates include 29 June 2012. The 14 records concern two groups of seven sections. Later appointments under section 59 are separate.

## A tax-specific start can be indexed in two ways

[Finance (No. 3) Act 2010 sections 26–27](https://www.legislation.gov.uk/ukpga/2010/33/section/26/enacted) reserve Schedules 10 and 11 to Treasury appointment. Later primary legislation gives particular amendments effect for specified purposes.

* [Finance Act 2019 section 67(2)](https://www.legislation.gov.uk/ukpga/2019/1/section/67/enacted) deems the Schedule 10 amendments commenced for the soft drinks industry levy on that section’s start. The model uses 12 February 2019 under the [assent-day default](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2019-02-12), assuming no contrary provision. The feed assigns eleven qualified rows to this section.
* [Finance Act 2021 Schedule 15 paragraphs 3 and 5](https://www.legislation.gov.uk/ukpga/2021/26/schedule/15) make separate provision for plastic packaging tax. Paragraph 5(2) refers to the start of paragraph 4. [SI 2021/1409](https://www.legislation.gov.uk/uksi/2021/1409/made) separates 10 December 2021 for regulation-making from 1 April 2022 for the remaining purposes. [Section 85](https://www.legislation.gov.uk/ukpga/2021/26/section/85) separately tests the production or import date. The changes search has 18 “amendments commenced” entries across the two schedules.
* The lists of affected paragraphs differ. [Finance Act 2013 Schedule 50 paragraphs 15–16](https://www.legislation.gov.uk/ukpga/2013/29/schedule/50/enacted) condition the repeal of Schedule 10 paragraph 10 on both tax year and filing date. Inferring either universal repeal or revival from an index row would lose this qualification.

The [Lean model](../../../../UKLaw/Legislation/Returns2010.lean) keeps those purposes separate. Its interval test addresses only the two tax items and whole-month periods under [Finance Act 2009 Schedule 55 paragraph 13A](https://www.legislation.gov.uk/ukpga/2009/10/schedule/55/paragraph/13A). It makes no determination of liability or penalty.

## A general repeal with two savings

[Superannuation Act 2010 section 3](https://www.legislation.gov.uk/ukpga/2010/37/section/3) began on 16 December 2010. Its wording still appears in the dated XML. [SI 2010/2996](https://www.legislation.gov.uk/uksi/2010/2996/made) generally repealed it on **21 December 2010**, before the conditional 12-month expiry.

[Section 4(7)](https://www.legislation.gov.uk/ukpga/2010/37/section/4/enacted) preserves application to benefits connected with a pre-repeal loss. Article 2(2) preserves earlier scheme provisions to the extent they do not have effect by virtue of a later scheme. The [Lean model](../../../../UKLaw/Legislation/Superannuation2010.lean) distinguishes these routes. The notice of dismissal or voluntary agreement must be strictly after the start. The numerical tests assume coverage, unchanged month limits, consistent dates and a valuation under the applicable guidance. The proof leaves later revivals, individual scheme terms and entitlement to separate review.

## Replay

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.effects_2010 --expect results/2026-12-11/primary-2010/effects --output .audit-cache/replay-effects-2010
~~~
