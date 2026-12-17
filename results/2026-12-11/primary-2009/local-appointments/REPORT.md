# Local Democracy, Economic Development and Construction Act 2009

The [supplemental ledger](timing.jsonl.gz) assigns 1,410 exact days and one upper bound to 1,411 of the 1,984 original addresses left open by [the first review](../late-timing/REPORT.md). The earlier 413 conclusions remain separate. Together the two reviews account for 2,397 original English-language addresses, with 573 still lacking whole start dates. These are historical dates. They give no current in-force percentage.

## Appointments covering whole original provisions

| First day or bound | New addresses | Authority and scope |
| --- | ---: | --- |
| 25 November 2009 | 44 | [SI 2009/3087 art.2](https://www.legislation.gov.uk/uksi/2009/3087/article/2/made) starts s.69(3),(6)–(8) and ss.71, 84, 86 and 87 in England and Wales, the day after making. |
| 17 December 2009 | 580 | [SI 2009/3318 art.2](https://www.legislation.gov.uk/uksi/2009/3318/article/2/made) starts ss.88–113, 118–120 and Schedule 6 the day after making. |
| 12 January 2010 | 34 | [Article 3](https://www.legislation.gov.uk/uksi/2009/3318/article/3/made) starts ss.114–117. |
| 1 April 2010 | 752 | [Article 4](https://www.legislation.gov.uk/uksi/2009/3318/article/4/made) starts ss.23–24, 31, 55–61, 63, 65–67, the rest of s.69, ss.70, 72–83 and 85 and Schedules 1, 2, 4 and 5. |
| By 1 April 2010 | 1 | The parent s.69 combines the two appointments. Its original English assessment duty in subsection (1) starts in April, after the definition and guidance provisions. |

[Sections 146–149](https://www.legislation.gov.uk/ukpga/2009/20/section/148/enacted) determine the powers, extent and separate appointment routes. SI 2009/3318 imposes no general England-only limit. Some consequential powers extend to Scotland and Northern Ireland. Amendments may follow the extent of the enactments amended. An unrestricted start remains subject to each provision's own limits. For example, the model distinguishes county assessments from non-unitary district participation under [s.69](https://www.legislation.gov.uk/ukpga/2009/20/section/69/enacted). It stops at the recorded rewrite on 29 April 2026. Other modifications and concurrent exercises of functions require separate review. The cached effects record a same-day modification of s.70(2)(b) by SI 2010/490. This audit assigns a start to the section and leaves the modified operation unresolved.

[Schedule 4 paragraph 28](https://www.legislation.gov.uk/ukpga/2009/20/schedule/4/paragraph/28/enacted) has **two subparagraphs labelled (3)**. One replaces paragraphs (a) and (b), the other replaces a reference in the words that follow. Both original identifiers survive in their original order on one normalized row. Both texts were checked against the dated edition. Article 4(ff) appoints the entire Schedule. A reference to the bare label alone would require disambiguation.

## What remains open

* 104 addresses in Part 1 Chapter 1 lack a whole appointment. [Localism Act 2011 ss.45–46](https://www.legislation.gov.uk/ukpga/2011/20/section/45/enacted) repeal Chapters 1 and 2. Chapter 1's repeal started on 15 January 2012 under [s.240(1)](https://www.legislation.gov.uk/ukpga/2011/20/section/240/enacted). The dated publication still displays the Chapter 1 heading as prospective. Its display supplies no start.
* 168 Chapter 2 addresses have English evidence under [SI 2010/881](https://www.legislation.gov.uk/uksi/2010/881/made). Article 2 gives the Secretary of State limited powers from 20 March 2010. Article 3 starts the named material on 15 June, preserving those earlier purposes. Article 4 defers ss.10(1)–(2) and 12(1)(d),(3)(b) to 15 December. No corresponding Welsh appointment was established. The Chapter 2 repeal took effect on 1 April 2012 under [SI 2012/628 art.5](https://www.legislation.gov.uk/uksi/2012/628/article/5/made) and [WSI 2012/887 art.3](https://www.legislation.gov.uk/wsi/2012/887/article/3/made). The specified English saving concerns rate relief and the Welsh saving concerns tenancies. Both Parts 6 and 7 of Schedule 25 list s.148(1)(a). No independent legal effect is inferred from its second listing.
* 300 addresses in Part 2 Chapters 2–3 still need the relevant England and Wales appointments. The single Schedule 7 address spans five Parts. Parts 1, 3 and 4 have evidence. [SSI 2011/337](https://www.legislation.gov.uk/ssi/2011/337/made) deals only with the Scottish Part 5 route. Neither the other construction appointments nor the appointments of particular repeals establish the whole Schedule.

## Checks and limits

The [receipt](coverage.json) reconciles all 353 published commencement records. The Act supplies 24. Ten orders supply 329. The first three orders account for 302 records matched to the reviewed targets, days, qualifications and provisions. The other seven orders were already checked for construction. Four self-start entries for SI 2009/3318 concern its own articles. The reader keeps those apart from the appointed days. Separate generic notices about amended provisions do not add original starts.

[Lean](Checked.lean) checks 401 groups against [the new model](../../../../UKLaw/Legislation/LocalAppointments2009.lean) and the earlier classification. Python handles the textual evidence and grouping. The proof tests the English petition scheme rules in [ss.12–14](https://www.legislation.gov.uk/ukpga/2009/20/section/12/enacted), including the deferred electronic facility condition, qualifying signatures, acknowledgement, active petitions, reasons and publication. Scheme approval, additional orders, lawfully counted signatures and local facts remain inputs. The repeal test concerns fresh petitions only. No conclusion follows about accrued rights, earlier liabilities or individual decisions.

Replay using the existing offline cache

    python -m audit.local_appointments_2009 --output .audit-cache/local-appointments/replay --expect results/2026-12-11/primary-2009/local-appointments
