# Enacted extent for 2009 addresses missing from the dated editions

**4,405 of 7,883 original-only addresses have an express territorial reading.** The 3,478 remaining
addresses stay open. The comparison uses the [English edition inventory](../editions/dated-sources.json)
on 11 December 2026. A parent and its separately numbered children count separately.

The four UK territories yield 13,301 inside and 4,319 outside observations on the resolved addresses.
Extent describes where a provision forms part of the law. This exercise cannot decide its
commencement, application, later territorial changes or survival.
The ledger ignores extension beyond the four UK territories, including Gibraltar in c.12.

| Enacted authority | Resolved | Held in this Act |
| --- | ---: | ---: |
| [ukpga/2009/1/section/264](https://www.legislation.gov.uk/ukpga/2009/1/section/264/enacted) | 134 | 7 |
| [ukpga/2009/11/section/57](https://www.legislation.gov.uk/ukpga/2009/11/section/57/enacted) | 73 | 30 |
| [ukpga/2009/12/section/42](https://www.legislation.gov.uk/ukpga/2009/12/section/42/enacted) | 194 | 0 |
| [ukpga/2009/18/section/23](https://www.legislation.gov.uk/ukpga/2009/18/section/23/enacted) | 1 | 0 |
| [ukpga/2009/20/section/147](https://www.legislation.gov.uk/ukpga/2009/20/section/147/enacted) | 642 | 1 |
| [ukpga/2009/21/section/39](https://www.legislation.gov.uk/ukpga/2009/21/section/39/enacted) | 6 | 33 |
| [ukpga/2009/22/section/268](https://www.legislation.gov.uk/ukpga/2009/22/section/268/enacted) | 1,373 | 113 |
| [ukpga/2009/24/section/60](https://www.legislation.gov.uk/ukpga/2009/24/section/60/enacted) | 25 | 147 |
| [ukpga/2009/25/section/181](https://www.legislation.gov.uk/ukpga/2009/25/section/181/enacted) | 162 | 174 |
| [ukpga/2009/26/section/115](https://www.legislation.gov.uk/ukpga/2009/26/section/115/enacted) | 3 | 85 |
| [ukpga/2009/4/section/1328](https://www.legislation.gov.uk/ukpga/2009/4/section/1328/enacted) | 1,537 | 668 |
| [ukpga/2009/7/section/32](https://www.legislation.gov.uk/ukpga/2009/7/section/32/enacted) | 10 | 0 |
| [ukpga/2009/8/section/32](https://www.legislation.gov.uk/ukpga/2009/8/section/32/enacted) | 245 | 0 |

The [reader](../../../../audit/historical_extent_2009.py) checks the enacted and dated sources for all
33 registrations with missing paths and verifies the differences against the edition receipt.
[Coverage](coverage.json) gives each resolved path, its authority and route, each original section
used as an authority, plus the outstanding paths by registration. Selection is a human review of
the frozen addresses. [Lean](Checked.lean) checks scope for each selected class, the partition,
territory counts and the differences between the two sets of labels.

* Corporation Tax Act s.1328 gives the UK rule for the body and Schedule 2. The 668 missing
  Schedule 1 addresses stay open under the exception for inherited extent. Extent also applies
  to a provision which never commenced. The Finance Act lacks a general enacted extent clause.
  Its 1,217 missing addresses remain open.
* For Acts with inherited amendments the reader uses selected independent provisions or express
  exceptions. For instance, c.22 s.237(1)–(6) concerns powers and limits on orders.
  Subsection (7) inserts text into another Act and is held. Schedule 10 is also held given
  the question of its relationship to Part 7. A power to amend by a future order does not itself
  make that amendment.
* The address comparison makes no assumption from an Act's title, the country of its legislature,
  an absent XML flag or the extent of a surviving parent.

## Separate check of shared paths

For c.20 and c.22, 686 selected shared addresses have a dated label differing from the original
express rule in 767 territory readings. The separate `extent_conflicts` field identifies only
the affected territories. None of these addresses enters the 4,405. These are review flags.
An intervening amendment, changed wording, repealed text or a publisher label can matter.

* [Local Democracy Act s.147](https://www.legislation.gov.uk/ukpga/2009/20/section/147/enacted)
  originally includes Scotland and Northern Ireland for specified powers and Part 9, and Scotland
  for Part 8. The comparison finds 81 shared addresses differing in both territories and 34 in
  Scotland only. The [dated section](https://www.legislation.gov.uk/ukpga/2009/20/section/147/2026-12-11)
  no longer lists section 85(2)–(6) in subsection (1)(b).
* [Apprenticeships Act s.268](https://www.legislation.gov.uk/ukpga/2009/22/section/268/enacted)
  includes Northern Ireland for named sections, Part 7 and Part 13. The selected shared
  addresses show 571 Northern Ireland differences. The check omits amending sections 159 and 160.
  The original s.68 includes Scotland too. The power to provide services has a separate application test.

Run offline with `python -m audit.historical_extent_2009 --expect results/2026-12-11/primary-2009/historical-extent`.
