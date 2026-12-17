# Scottish commencement orders for Acts of 2010

The [scope ledger](coverage.json) follows 49 Scottish statutory instruments in
the commencement records of 12 Acts. Its 169 groups include
88 whole starts, 24 completion bounds and 57
restricted or unresolved starts. A group can contain several provisions. None of these totals
counts law in force.

[Lean](Checked.lean) checks 1,644 queries against those readings, assuming the
address is inside the published extent. A missing whole date can reflect a restriction, an
earlier partial start or a provision commenced by the Act itself. The checks never promote the
dates of several children to a single date for their parent. England controls test the Scottish
scope of the orders. They do not determine the territorial extent of amendments.

## Three important differences in the Criminal Justice and Licensing records

- **Section 16 has a one-year discrepancy.** [The printed order, page 4](https://www.legislation.gov.uk/ssi/2010/413/pdfs/ssi_20100413_en.pdf#page=4)
  and [the made XML](https://www.legislation.gov.uk/ssi/2010/413/made/data.xml) give **13 December 2010** for
  offences committed on or after that date. Page 13 corroborates the year. [The Act's section 16
  annotation](https://www.legislation.gov.uk/asp/2010/13/section/16) and the captured changes feed give
  **13 December 2011**. The order's own changes search returned zero records. The review uses the
  2010 date with its restriction and counts no unconditional start. This is a discrepancy in the editorial record.
- **Schedule 2 paragraph 38 depended on another start.** [SSI 2010/413](https://www.legislation.gov.uk/ssi/2010/413/made)
  tied it to section 25(2) of the Welfare Reform Act 2009. The feed carries 19 November 2010, the
  order's making day, and comments that the trigger never commenced. [The 2012 Act, Schedule 14
  Part 3](https://www.legislation.gov.uk/ukpga/2012/5/schedule/14/part/3/enacted) and
  [SI 2012/2530, article 2(2)(g)](https://www.legislation.gov.uk/uksi/2012/2530/article/2/made)
  establish repeal of both provisions on 22 October 2012. The model leaves the appointment undated.
  It does not independently exclude every possible earlier triggering event.
- **Section 184 was withdrawn from an order.** [SSI 2011/366](https://www.legislation.gov.uk/ssi/2011/366/made)
  removed the appointment and related transitional provision on 31 October 2011, before the
  proposed 1 November start. The order's changes feed carries 1 November with express editorial
  instructions to change the annotation to 31 October. [The revised instrument](https://www.legislation.gov.uk/ssi/2011/354/2026-12-11)
  confirms both removals. The parent feed still includes the withdrawn entry. The 2010 partial
  starts remain separate. [SSI 2018/102, article 2(a)](https://www.legislation.gov.uk/ssi/2018/102/article/2/made)
  supplies a later completion bound of 29 June 2018.

## Five-year extension of the Public Services Reform powers

[Sections 133–134](https://www.legislation.gov.uk/asp/2010/8/section/134/enacted) provide the
order-making and extension timetable. Sections 14–30 and Schedules 5–7 all started on 1 August 2010
under [SSI 2010/221, article 3(2) and Schedule](https://www.legislation.gov.uk/ssi/2010/221/made).
The first extension took effect before the fifth anniversary even on the more restrictive
calculation. No exact answer to the original unextended boundary is necessary. Section 134(5)(b)
and each extension's article 2 count five years beginning with the **making day**. Article 1 makes
the order effective the following day. Each preamble records parliamentary approval.

| Instrument | Made | Effective | Last included day | Following day |
| --- | --- | --- | --- | --- |
| [SSI 2015/234](https://www.legislation.gov.uk/ssi/2015/234/made) | 3 Jun 2015 | 4 Jun 2015 | 2 Jun 2020 | 3 Jun 2020 |
| [SSI 2020/140](https://www.legislation.gov.uk/ssi/2020/140/made) | 5 May 2020 | 6 May 2020 | 4 May 2025 | 5 May 2025 |
| [SSI 2025/97](https://www.legislation.gov.uk/ssi/2025/97/made) | 27 Mar 2025 | 28 Mar 2025 | 26 Mar 2030 | 27 Mar 2030 |

[Four editorial notes](https://www.legislation.gov.uk/asp/2010/8/2026-12-11/data.xml) use
4 June 2020 for the first endpoint. This is one day later than the first following-day calculation.
The other two notes match the corresponding following days. All three orders were made and effective
well before the previous period ended. Under this rule the powers avoided automatic expiry through
11 December 2026. The 2030 endpoint assumes no further legal change.

[The independent model](../../../../UKLaw/Legislation/ScotlandOrders2010.lean) and
[its 55 checks](Sunset.lean) also distinguish the saving for existing section 14
or 17(1) orders from any new power. Section 134(8) required a 12-month wait before making an
order to start sections 3, 130, 131 or Schedules 2 or 3. [SSI 2011/278](https://www.legislation.gov.uk/ssi/2011/278/made)
was made on 21 June 2011, after that period.

## Other limits retained

- [Arbitration](https://www.legislation.gov.uk/ssi/2010/195/made) excludes statutory arbitration
  except for section 17. [The Tobacco amendments](https://www.legislation.gov.uk/ssi/2013/106/made)
  changed articles 3 and 4 of the earlier instrument, leaving the appointment table unchanged.
  Repeal and replacement of section 9 before its appointment prevent a whole start for the original version.
- [Marine](https://www.legislation.gov.uk/ssi/2011/58/made) section 167 starts in slices explicitly
  naming Schedule 4 paragraphs. [Interpretation No. 2](https://www.legislation.gov.uk/ssi/2011/17/made)
  revoked its predecessor before the first appointment and confined January to a limited purpose.
- [Public Services Reform No. 3](https://www.legislation.gov.uk/ssi/2011/30/made) article 3(3)
  refers to paragraph (1), although paragraphs (1) and (2) both make their dates subject to (3).
  The reader keeps the purpose limits in both schedules. [No. 8](https://www.legislation.gov.uk/ssi/2024/131/made)
  preserves an independent ambulance services exception.
- [Criminal Justice No. 8](https://www.legislation.gov.uk/ssi/2011/178/made) limits sections 141–149
  by article 3 even with blank purpose cells. The reader retains the restrictions in articles 3–10.
  [Crofting](https://www.legislation.gov.uk/ssi/2012/288/made) distinguishes powers to make regulations
  from later completion. Internal paragraphs of a substituted schedule do not create new original addresses.
- [Legal Services](https://www.legislation.gov.uk/ssi/2012/152/made) and [Housing](https://www.legislation.gov.uk/ssi/2011/96/made)
  use provision lists. The [Housing correction](https://www.legislation.gov.uk/ssi/2012/91/article/4/made)
  replaces the reference to Schedule 7 with Schedule 8 in a transitional provision, leaving the
  appointments unchanged. No whole-Act sweep is inferred. [Alcohol](../alcohol-expiry/REPORT.md) omits section 1.
  Its appointment for section 11(2)(a) retains the purpose restriction printed against section 11(2).

## Evidence and replay

[The manifest](review.json) pins source texts and selected controls. The reader checks the enacted
powers, addresses, made dates and appointment dates against the Acts' changes records, isolating the
exceptions above. Text extraction and the mapping of clauses to legal scopes take place outside Lean.
The standalone ledger is conditional on the as-made text except for the reconstructed amendments.
Only the annual callbacks use complete order-specific changes histories to admit each authority.
Unreviewed changes and incomplete searches fail closed. Savings and application to particular facts
require their own review.

With the pinned cache and Poppler available, run
`python -B -m audit.scotland_orders_2010 --expect` to recheck the inputs,
regenerate the proofs and compare all outputs byte for byte.
