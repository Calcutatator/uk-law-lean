# Consumer Rights Act 2015 · historical commencement

Of 9,766 previously unresolved address and territory pairs at 2026-12-11, 4,519 receive an exact start day, 2,926 receive a day by which the whole provision had started and 161 are outside an express statutory extent. 2,160 remain open.

These dates refer to original provisions. Every new positive start retains the parent’s later-effect review. This review establishes no count of provisions in force today and does not decide how later text applies to a particular transaction.

## Authority for each result

The first part of each basis field identifies a row below. The second gives the extent clause. For s.99(1) it gives a key into the receiving provisions in `sources.json` under `inheritedExtent`.

| Basis | Date or exclusion | Pairs | Authority |
| --- | --- | ---: | --- |
| assent | 2015-03-26 | 230 | CRA s.100(1), (2)(a),(c)–(e) |
| england | By 2015-05-27 | 83 | CRA s.100(2)(b),(3)(a), SI 2015/965 arts.1(2), 2(a) |
| wales | By 2015-11-23 | 83 | CRA s.100(2)(b),(3)(b), WSI 2015/1904 arts.1(2), 2, 4 |
| higherEducation | 2015-09-01 | 6 | CRA s.100(3)(a), SI 2015/1575 arts.1(2), 2, 3 |
| goods | 2015-10-01 | 2,488 | CRA s.100(5), SI 2015/1630 arts.3(a), 6 |
| general | 2015-10-01 | 1,795 | CRA s.100(5), SI 2015/1630 arts.3(c),(e),(g),(i), 6–8 |
| remainder | By 2015-10-01 | 2,236 | CRA s.100(5),(6), SI 2015/1630 arts.3(d),(f),(h),(j), 8 |
| transport | By 2016-10-01 | 524 | CRA s.100(2)(a),(5),(6), SI 2015/1630 arts.3(b),(c),(g), 4, 6 as amended by SI 2016/484 art.2(2),(3) |
| outside | Outside | 161 | CRA s.99(1) and the receiving enactment's express extent |

## Timing and extent

- [Sections 99 and 100](https://www.legislation.gov.uk/ukpga/2015/15/part/3/chapter/6/enacted) supply the exceptions to UK extent and the rules at Royal Assent on 26 March 2015. The reader checks Part 3 chapter membership. It limits s.27 to Scotland and Chapter 3 to England and Wales.
- [SI 2015/1630 arts.3–8](https://www.legislation.gov.uk/uksi/2015/1630/made) appoints 1 October 2015 for ss.1–47, matching the ConsumerGoods model. Earlier contracts may remain under former law. Article 6 also addresses earlier notices. Section 79(2) limits relevant conduct. Article 7 protects earlier contraventions. Article 8 addresses continuity and preserves the Consumer Protection Act 1987 for the named pyrotechnic regulations.
- For s.48(1)–(4), ss.49–59 and specified Schedule 4 paragraphs, the ordinary and consumer transport purposes together establish an upper bound. [SI 2016/484 art.2](https://www.legislation.gov.uk/uksi/2016/484/article/2/made) replaced 6 April 2016 with 1 October 2016. Both operative changes match [the consolidated order](https://www.legislation.gov.uk/uksi/2015/1630/2016-03-22). Section 48 as a whole also includes subsections commenced at Royal Assent.
- [SI 2015/965](https://www.legislation.gov.uk/uksi/2015/965/made) and [SI 2015/1333](https://www.legislation.gov.uk/uksi/2015/1333/made) have limited purposes for s.77 and Schedule 5. [SI 2015/1584](https://www.legislation.gov.uk/uksi/2015/1584/made) concerns specified competition provisions for regulations or guidance. The later remainder appointment gives the upper bound. Schedule 5 paragraph 12 itself started at Royal Assent.
- [WSI 2015/1904](https://www.legislation.gov.uk/wsi/2015/1904/made) revokes [WSI 2015/1831](https://www.legislation.gov.uk/wsi/2015/1831/made), made on its stated start day. The later remainder appointment supports 23 November 2015 as an upper bound in Wales. No decision is needed about the legal effect of 21 October. The dates, territorial clauses and powers match in the English and Welsh texts of all three Welsh orders. The Welsh XML for 1831 and 1904 labels articles as sections. The reader checks the corresponding words directly.
- [SI 2015/1575](https://www.legislation.gov.uk/uksi/2015/1575/made) and [WSI 2015/1605](https://www.legislation.gov.uk/wsi/2015/1605/made) commence s.89 in England and Wales with separate complaint conditions. The parent already covers Wales. The receiving [Higher Education Act 2004 s.53](https://www.legislation.gov.uk/ukpga/2004/8/section/53/2015-09-01) limits ss.11–12 to England and Wales despite broad metadata on the amending Act.
- The only other new exclusions follow [Unfair Contract Terms Act 1977 s.32](https://www.legislation.gov.uk/ukpga/1977/50/section/32/2015-10-01) and [Supply of Goods and Services Act 1982 s.20(6)](https://www.legislation.gov.uk/ukpga/1982/29/section/20/2015-10-01). All three exclusions check the receiving Part and target extent. Other inherited starts require a reviewed target and uniform published extent in a historical edition. Where only the receiving metadata supports a restriction the remaining territories stay open. Application can be narrower.

## Evidence that remains open

| Reason | Pairs | Explanation |
| --- | ---: | --- |
| laterAddress | 1,068 | The original publication has no matching address. |
| mixedAmendment | 768 | The target or its full extent has not been established for this address. |
| sameDayChange | 8 | Three changes to Schedule 5 paragraph 10 are recorded on the general appointment day. |
| ticketingSchedule | 212 | Section 93(10) gives Schedule 10 effect. Section 100(4) names only the Chapter. |
| unconfirmedExclusion | 52 | The published target extent alone is insufficient to exclude this territory. |
| welshSchedule | 52 | Schedule 9 appears in the Welsh orders. Their cited power expressly identifies the Chapters. |

The source replay includes 564 Act commencement records, 271 other Act records and all eight orders’ changes feeds. Three order changes require attention, two substitutions and a revocation. Of the 24 Act records without settled target addresses, 21 bear on every territory in the parent review and three more on England and Wales. The receipt preserves their identifiers and all eight other effects with a recorded stage by the transport date. No later effect is cleared.

For example, the original Schedule 5 paragraph 4(a)–(j) accounts for 40 pairs with no matching dated address. The historical UK extent follows s.99(4) for this standalone definition and the start follows art.3(h). The later omission remains material. A later addition with no enacted address receives no original authority.

## Replay

Run from the repository root with the pinned official cache and Lean toolchain.

```sh
python -m audit.consumer_followup_2015 --expect results/2026-12-11/primary-2015/consumer-followup
```

Python checks the original and dated CLML, named orders, changes, target mappings and all 9,766 eligible pairs. Lean checks the 1,357 distinct accepted combinations of rule-relevant address labels and territory, the lifecycle results for each basis, and the link to ConsumerGoods. Extracting those labels, identifying targets and interpreting the legal scope of the words remain reviewed inputs to Lean. The replay compares each file byte for byte.
