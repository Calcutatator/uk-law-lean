# Welfare Reform Act 2009 appointments

Of the 504 original addresses left open by the [first review](../late-timing/REPORT.md),
[the additional ledger](timing.jsonl.gz) assigns **28 exact days**
and **94 upper bounds**. **382 stay open**. The first
review's settled entries are unchanged. An upper bound records a day by which the
whole address had a commencement direction within its scope. It allows earlier
starts for particular purposes. Addresses include parents and children.

## Controlling directions

[Section 61(3)–(5)](https://www.legislation.gov.uk/ukpga/2009/24/section/61/enacted)
allows the Secretary of State to appoint different days by purpose or area.
Both birth registration orders recite consultation with the Registrar General.
[Section 60](https://www.legislation.gov.uk/ukpga/2009/24/section/60/enacted) gives
section 24 and Schedule 4 UK extent and limits section 56 and Schedule 6 to
England and Wales. The general rule for other provisions is Great Britain, subject
to the inherited extent of amendments, repeals and revocations and the exception
in Schedule 6 paragraph 20(2). This review counts addresses once within their scope.

* [SI 2010/45](https://www.legislation.gov.uk/uksi/2010/45/article/2/made)
  starts section 24 and all of Schedule 4 for regulation powers on 12 January 2010
  and all other purposes on 1 April. That covers 57 addresses. Article 2(3)
  starts section 55(3) and part of (1) on 14 January. [SI 2012/2523](https://www.legislation.gov.uk/uksi/2012/2523/article/2/made)
  expressly names this Act at article 2(1)(e) and covers sections 54 and
  55(1)–(2) so far as outstanding on 8 October 2012. Its general references
  to the 2008 Act supply no extra readings.
* [SI 2010/293](https://www.legislation.gov.uk/uksi/2010/293/made) starts
  sections 10 and 35 on 10 February 2010. Section 14 has three stages for
  regulations, assessment and eligibility, and remaining purposes ending
  11 April 2011. Section 33 has two ending 6 April 2010, subject to the temporary
  substitutions in article 3. Section 26 stays open even though the feed marks
  22 March 2010 as whole. Article 2(4) substitutes the first qualifying benefit
  week for a person subject to the specified restriction immediately before
  that date. The model requires that fact and a verified first day. Partial
  repeal entries do not settle Schedule 7 or section 58(1).
* [SI 2010/2377](https://www.legislation.gov.uk/uksi/2010/2377/article/2/made)
  starts named subsections of sections 12 and 13 on 1 October or 1 November
  2010, splitting section 13(4) by purpose. [SI 2011/2857](https://www.legislation.gov.uk/uksi/2011/2857/article/2/made)
  starts section 13(5)(a) and (b) on 29 November 2011. It omits (c) and
  limits section 12(5) to inserting (3B)(a) and (3C), leaving (3B)(b)
  outside that reading. Neither enclosing section receives a whole date.
* [SI 2011/682](https://www.legislation.gov.uk/uksi/2011/682/article/2/made)
  limits section 32(1)–(2) by function. [SI 2011/2427](https://www.legislation.gov.uk/uksi/2011/2427/article/2/made)
  starts section 3(3) on 31 October 2011 and completes (2) and (5) that day.
  Section 3(1) has separate wording beyond the insertion of (1A).

## Conflicting dates

[SI 2012/68](https://www.legislation.gov.uk/uksi/2012/68/made) shows
11 January 2011 in its XML heading and metadata and 11 January 2012 in its
signature. Both precede the express 19 January 2012 appointment of section 29,
which agrees with the dated annotation. The making year remains disputed.

[SI 2012/1256 article 2](https://www.legislation.gov.uk/uksi/2012/1256/article/2/made)
gives **21 May 2012** for part of section 3(1) and **28 May 2012** for the
specified birth registration provisions. Ten feed records and ten annotations in
the [dated Act](https://www.legislation.gov.uk/ukpga/2009/24/2026-12-11) give
21 May for article 2(2), including overlapping range and individual labels.
The order's explanatory note and earlier commencement tables in SI 2012/2523
and [SI 2016/913](https://www.legislation.gov.uk/uksi/2016/913/made) corroborate
28 May. The ledger uses the later bound for 14 addresses in Schedule 6 paragraphs
5–9, 12(4), 14 and 20. SI 2016/913 appoints paragraphs 1 and 17 on
19 September 2016. Both orders limit section 56 itself to the named entries.
These are XML comparisons. No printed text or correction history was examined.

## Verification

[Coverage](coverage.json) records the source identities, all 63 external
commencement records, the ten as-made orders and complete empty incoming
effect searches for those orders. The searches cannot exclude unrecorded
changes. [Lean](Checked.lean) checks 92 distinct subject groups,
[rule selection and date evaluation](../../../../UKLaw/Legislation/WelfareAppointments2009.lean),
totals and examples. XML reading, legal interpretation, mapping and weights
remain external. These are historical appointment findings only. They leave
subsequent repeal, continued wording, individual entitlement and present force
undecided.

Run `python -m audit.welfare_appointments_2009 --expect` with the official cache
present to rerun Lean and compare all four files byte for byte.
