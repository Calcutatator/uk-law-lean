# Health and Social Care Act 2012 commencement review

[Section 306](https://www.legislation.gov.uk/ukpga/2012/7/section/306/enacted)
allocates appointment powers and gives some provisions earlier effect,
including for certain enabling purposes. The [evidence reader](../../../audit/health_orders_2012.py)
checks the made XML for 12 orders against the enacted Act. It finds 45
groups of candidate readings. Of these, 29 provide dates by which specified
provisions were brought into force under the original wording, subject to
review of later changes. The other 16 retain qualifications that prevent
an unrestricted date finding. A group can contain many provisions.

The annual assessment admits a reading only after the control for that order
has passed. The reader requires the original edition, a verified making
date, the right parent and enabling provision, and a complete changes feed.
It distinguishes records of the order's own commencement from later effects.
An unreviewed amendment leaves the appointment open. Commencement evidence
alone does not settle how savings, later amendments or territorial application
affect a particular case.

## What changed in No. 2

The [changes record for SI 2012/1831](https://www.legislation.gov.uk/changes/affected/uksi/2012/1831)
includes the order’s own 14 commencement records and three changes by
[No. 3 article 15](https://www.legislation.gov.uk/uksi/2012/2657/article/15/made).
All three took effect on 22 October 2012. The reader compares the
[made text](https://www.legislation.gov.uk/uksi/2012/1831/made), the
[edition on that date](https://www.legislation.gov.uk/uksi/2012/1831/2012-10-22)
and the [dated review edition](https://www.legislation.gov.uk/uksi/2012/1831/2026-12-11).
Of the 14 articles, only article 10 changed.

| Amendment | Change to the temporary provisions |
| --- | --- |
| Article 15(a) | Makes article 10(2) subject to the new paragraph (2A). |
| Article 15(b) | Qualifies the Board’s restriction in paragraph (2)(b) for contracts entered into from 1 February 2013 for services from 1 April 2013. |
| Article 15(c) | Inserts paragraph (2A), allowing clinical commissioning groups to enter commissioning contracts from 1 February until section 34 starts, for services from 1 April 2013. |

The text of [article 2](https://www.legislation.gov.uk/uksi/2012/1831/article/2/made)
remains unchanged. The reader therefore retains its 1 October and 31 October
2012 bounds, including the original restrictions. This check covers article
2 only. The reader verifies the three inserted texts, their annotation links,
the affected and amending addresses, and the dates in the official feed.
The [annual checks](provision-assessment/order-changes.json) found no effects for the other eleven orders. The savings
in No. 4 still matter when interpreting the recorded commencement stages.

## Two records for editorial review

| Record | What the sources establish |
| --- | --- |
| [Section 288, annotation I2](https://www.legislation.gov.uk/ukpga/2012/7/section/288) | The annotation and effect record attribute subsections (2)(b), (3) and (4) to 1 April 2013. [No. 4 article 2(2)](https://www.legislation.gov.uk/uksi/2013/160/article/2/made) expressly lists subsection (3) alone. The [made PDF, page 3](https://www.legislation.gov.uk/uksi/2013/160/pdfs/uksi_20130160_en.pdf#page=3) agrees. [No. 7 article 2(3)](https://www.legislation.gov.uk/uksi/2014/39/article/2/made) supplies a later remainder date of 1 April 2014 for section 288. This does not establish a first commencement on that date. |
| [Schedule 21 paragraph 2](https://www.legislation.gov.uk/ukpga/2012/7/schedule/21/paragraph/2/enacted) | The effect record repeats (g) and gives a target ending in `/2/3/g/i/j`. No such descendant exists in the enacted hierarchy. The made order names separate limbs (g), (i) and (j). The reader uses those individual addresses. |

Both observations concern [publisher records](https://www.legislation.gov.uk/changes/affected/ukpga/2012/7)
and the scope of the cited order. They do not establish that the Act or
the orders are defective, or determine the current operation of section 288.
The source effect identifiers are `key-afc2642d9d55055fa835fef58147f9c9`
and `key-6a88dc6fa2f2d76b87297ce940c634ca` respectively.

## Limits retained

- [No. 4](https://www.legislation.gov.uk/uksi/2013/160/made) appoints sections 35–37 for England only and excludes section 35(6). The reader keeps the territorial limit and the express omissions in Schedules 5 and 13.
- [No. 5 article 2(2)](https://www.legislation.gov.uk/uksi/2013/671/article/2/made) uses a relative instant for parts of section 172. The reader leaves that instant open. The next paragraph separately appoints the remainder.
- [Section 307](https://www.legislation.gov.uk/ukpga/2012/7/section/307/enacted) calls for consultation for certain Scottish purposes. Where the preambles of [No. 9](https://www.legislation.gov.uk/uksi/2015/409/made) and [No. 10](https://www.legislation.gov.uk/uksi/2016/81/made) do not establish it, the reader withholds an unrestricted finding on the affected provisions. The absence of a recital does not show that consultation failed.

With the cached official sources, run `python -m audit.health_orders_2012`
to check the candidate readings and both editorial comparisons offline.
The annual assessment performs the separate order checks.
