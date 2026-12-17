# UK primary legislation of 2011

The [2011 catalogue](https://www.legislation.gov.uk/primary/2011) has **80 primary registrations**. We checked the originals of 25 UK public general Acts, 16 Scottish Acts, 29 Northern Ireland Acts, three Church Measures and seven Welsh Assembly Measures. The [first 73 originals](primary-sources.json) and the [seven Welsh Measures](welsh-measures/README.md) together account for every entry on the annual primary feed. English and Welsh editions count as one registration.

The [timing assessment](primary-timing/coverage.json) covers all 80 registrations. The [2011–2025 comparison](../primary-series-2011/REPORT.md) includes this assessment at a cut-off of **11 December 2026**. The first date a provision came into force and whether its wording still applies are separate questions.

## Provision and territory assessment

The [assessment](provision-assessment/coverage.json) pairs every English address with England, Wales, Scotland and Northern Ireland. A date for a whole provision concerns the original provision at that address. A later insertion at the same address needs separate evidence. A remainder appointment supplies an upper bound because some purposes may already have started.

| Historical commencement result | Address and territory pairs |
| --- | ---: |
| Supported whole start | 79,692 |
| Started by a supported date | 29,202 |
| No sufficient whole start or bound located | 16,967 |
| Territorial extent unresolved | 1,752 |
| Outside recorded territorial extent | 105,091 |
| **Total** | **232,704** |

The [historical extent review](historical-extent/coverage.json) examined 2,736 addresses present only in the originals. Express clauses supplied 235 readings and earlier displayed texts supplied 2,063. It withheld 438, including 17 requiring separate review of the original. The [reader](../../../audit/historical_extent_2011.py) checks identity, wording, variant and territorial evidence. [Lean](historical-extent/Checked.lean) checks the 2,719 readings where the original could be tested.

Of the **108,894 pairs** with an exact historical date or bound, 101,683 have later changes that need review. The evidence supports a reviewed ending in 1,534 pairs. These include 1,048 in the European Union Act, 312 in the Fixed-term Parliaments Act, 46 in the Domestic Fire Safety (Wales) Measure, 79 in the two Northern Ireland Budget Acts and 49 in the Olympic amendment Act. Savings can preserve earlier effects. [Whole-enactment repeals](repeals/REPORT.md) · [Budget Acts](ni-budget/REPORT.md) · [Olympic period and savings](olympic-amendment/REPORT.md)

The first pass found no applicable ending in the other 5,677 pairs. A [second check](continuity/REPORT.md) withheld 1,484 of those after comparing changes without geographic filters, publication flags and extracted text. The remaining 4,193 pairs have matching directly extracted text in the two snapshots. The [whole-element comparison](continuity-blocks/REPORT.md) includes inserted words, table cells and descendants. It finds 2,658 matching pairs, 1,464 with differences and 71 requiring separate review. Of those with differences, 38 pairs at 25 addresses still differ after removing whitespace and folding quote styles. A [further comparison](block-comparison/README.md) traces all 719 different extracted passages to presentation or markup. The [Education (Wales) Measure review](measure-omission/REPORT.md) confirms an omission affecting 38 English rows in the first pass. The original commencement dates still stand. This evidence cannot establish uninterrupted force or decide whether a provision governs a particular case.

### Where the evidence enters Lean

The [annual reader](../../../audit/assessment_2011.py) joins the [published text](provision-assessment/provisions.jsonl.gz), [commencement entries](provision-assessment/stages.jsonl.gz), [other changes](provision-assessment/changes.jsonl.gz) and [historical readings](provision-assessment/lifecycle.jsonl.gz). The receipt lists 610 [Lean files](provision-assessment/proofs/). They check 7,741 comparisons of recorded stages and targets, 127,546 scope decisions, and the publication and timing results for all 232,704 pairs.

A [second enumeration](../../../audit/authority_evidence.py) checks every selected authority index and date against the accepted clauses, without using the first reader’s ancestor index. The [Lean model](../../../UKLaw/Interpretation/AuthorityEvidence.lean) checks 711 different combinations covering all 232,704 pairs. It bars a partial-purpose reading from supplying a whole date and withholds an inherited date where the address was absent from the original. Reuse of an old number remains possible. Python supplies the source identities, extracted words, address joins, scope inputs and multiplicities. Legal interpretation of named subjects and exceptions remains a reviewed premise.

### Orders, exceptions and repeated appointments

All 168 non-Church orders have made texts and complete searches for later changes in the captured feeds. These searches returned 165 entries, including records of the orders’ own commencement. Nine orders with later changes have separate readings of the affected articles. The [source inventory](provision-assessment/sources.json) and [order changes](provision-assessment/order-changes.json) preserve those inputs.

- [Northern Ireland](ni-orders/REPORT.md) covers 50 orders. [Section 111(1)(e) of the Justice Act](https://www.legislation.gov.uk/nia/2011/24/section/111/enacted) started section 109 and Schedule 6 on 5 May 2011. The [July order](https://www.legislation.gov.uk/nisr/2011/224/article/2/made) repeats paragraph 5 and separately starts section 54 on 5 July. The [model](../../../UKLaw/Legislation/JusticeCommencement2011.lean) uses July for the transition concerning an earlier release and subsequent failure. [Checked cases](provision-assessment/proofs/JusticeTransition.lean)
- [Police Reform](police-reform/REPORT.md) checks seven orders including corrected targets. The [separate repeat review](police-repetition/REPORT.md) supports 15 December 2011 for section 82(1) and (12) and 16 January 2012 for the intervening subsections. A later reference to the introductory subsection cannot move its first start.
- [Scottish appointments](scotland-orders/README.md) include a Wildlife order whose date was changed twice. The annual [amendment check](../../../audit/scotland_amendments_2011.py) also verifies the revised repeal list in [SSI 2011/287](https://www.legislation.gov.uk/ssi/2011/287/made) and the insertion of the Public Records Schedule by [SSI 2012/42](https://www.legislation.gov.uk/ssi/2012/42/made). The [public records study](public-records/README.md) distinguishes guidance, consultation, filing deadlines, return and continuing duties after dissolution.
- [Localism](localism/REPORT.md), [Finance](finance/REPORT.md), [Pensions](pensions-orders/REPORT.md) and [Welsh Measures](measure-scope/README.md) have separate reviews. The reader excludes a Part or chapter as a whole if an exception affects one of its members, even when the XML gives that member a separate address.
- [Other UK appointments](../../../audit/uk_orders_2011.py) preserve partial purposes and special times. [SI 2012/1662](https://www.legislation.gov.uk/uksi/2012/1662/article/2/made) specifies 00:02 for some provisions. [SI 2011/2329](https://www.legislation.gov.uk/uksi/2011/2329/article/2/made) starts others at the moment of making. Neither supplies a whole civil day in those readings. The appointment of certain postal amendments also depends on a scheme.

## Comparing original and dated editions

All 80 English originals and all 80 editions for the review date were available. The [edition inventory](editions/dated-sources.json) contains **58,176 distinct provision addresses** across the two sets. The seven Welsh Measures use English for these totals, with the [Welsh texts compared separately](#comparing-the-welsh-texts). A single address can identify different wording at different dates.

| Address in the English XML | Count |
| --- | ---: |
| In both editions | 51,700 |
| Original only | 2,736 |
| Dated only | 3,740 |
| **Original total** | **54,436** |
| **Dated total** | **55,440** |

The [reader](../../../audit/editions_2011.py) checks identities, extracts addresses and compares the sets. [Lean](editions/EditionCoverage.lean) checks their partitions and totals. An address absent from the dated edition can reflect a structural change. Absence alone cannot establish repeal. Presence alone cannot establish commencement.

## What Lean checked

[Origins.lean](primary-timing/Origins.lean) checks the applicable interpretation route on each of the 80 enactment dates and two calculations that depend on another date. [Five proof files](primary-timing/) check 159 readings from selected passages or default rules. Each reading in the receipt identifies its proof file and position. A reading can concern a group of provisions, an amendment or a single power.

| Result of reading the original wording | Readings |
| --- | ---: |
| Commencement day for the stated subject, including eight statutory defaults | 75 |
| Appointment by another authority | 64 |
| Deemed commencement day | 11 |
| Date relevant to application | 2 |
| Fallback date if there is no earlier appointment | 1 |
| Earliest lawful appointment | 1 |
| Retrospective effect without a single calendar date | 1 |
| Conditions that do not supply a date on their own | 4 |
| **Total** | **159** |

The [reader](../../../audit/annual_timing_2011.py) checks identities, hashes and source passages outside Lean. The choice of passages, translations, legal interpretation and facts are inputs. Twelve further passages in eight Acts remain outside the date calculations. They include qualifications, transitional cases and a lead-in to a list. A day alone also leaves open any specified time or order of events within that day. These counts cannot establish how many provisions apply today.

### Different kinds of start date

- **Welsh Measures.** The original English and Welsh preambles agree on all seven dates of approval in Council. The catalogue creation dates and original XML enactment metadata fall 7–12 days later. The [bilingual review](welsh-measures/README.md) preserves both. For [Measure 2, section 11](https://www.legislation.gov.uk/mwa/2011/2/section/11/enacted) the period begins on 16 March 2011. Its two months give 16 May 2011. The model checks 14 timing clauses against both languages. It leaves questions about the reach of the listed provisions open.
- **Northern Ireland tourism.** [Section 6(3)](https://www.legislation.gov.uk/nia/2011/3/section/6/enacted) gives section 1(3) a start three years after the appointment of section 1(2). [Article 2 of the order](https://www.legislation.gov.uk/nisr/2011/106/article/2/made) appoints 11 April 2011. This gives 11 April 2014. The order's own changes search returned no entries.
- **Pensions.** [Section 29(7) and (8)](https://www.legislation.gov.uk/ukpga/2011/19/section/29/enacted) deem separate amendments effective on 1 January 1997 and 5 July 2010. The latter follows the non-power scope of [section 99 of the 2008 Act](https://www.legislation.gov.uk/ukpga/2008/30/section/99). The earlier power-conferring scope began on 26 November 2008. [Section 29 itself](https://www.legislation.gov.uk/uksi/2014/1683/made) commenced on 24 July 2014. [Source comparison](pensions/coverage.json) and [Lean proof](pensions/Checked.lean). Transitional rules can affect a particular pension.
- **Scottish budget.** The [2011 Budget Act](https://www.legislation.gov.uk/asp/2011/4/enacted) received Royal Assent on 16 March 2011. The [Scottish default rule](https://www.legislation.gov.uk/asp/2010/10/section/2/enacted) gives 17 March 2011. Financial years and spending conditions need separate treatment.
- **Northern Ireland budgets.** Both [2011 Budget Acts](ni-budget/REPORT.md) were repealed on 16 July 2014. The model checks departmental limits, borrowing, repayment and savings. It distinguishes authority for a financial year from actual spending.

### When a date cannot decide the case

The [conditions model](../../../UKLaw/Legislation/TimingConditions2011.lean) treats four passages as tests of further facts. The annual date reader preserves the open result for each.

- [Forth Crossing Act 2011 section 80](https://www.legislation.gov.uk/asp/2011/2/section/80/enacted) requires one day for sections 1–7 and permits separate appointments for different purposes. For a specified purpose, conflicting days rule out a common day. Partial agreement leaves the result open.
- [Budget Responsibility and National Audit Act 2011 Schedule 4 paragraph 7](https://www.legislation.gov.uk/ukpga/2011/4/schedule/4/paragraph/7/enacted) asks whether the Comptroller and Auditor General already had a contractual duty to provide the service when Schedule 3 paragraph 3 started.
- [Armed Forces Act 2011 Schedule 2 paragraphs 8 and 10](https://www.legislation.gov.uk/ukpga/2011/18/schedule/2/enacted) concern two different earlier amendments. The test asks whether the relevant amendment had begun strictly before paragraph 1. Simultaneous commencement satisfies the condition that it had not begun earlier. Missing evidence leaves the outcome open.

## Changes and orders

The [effects inventory](published-effects/coverage.json) reconciles **11,304 published entries** in the incoming changes feeds of all 80 registrations. Each count agrees with the total on the final captured feed. Of these, 7,391 entries concern commencement and 3,913 concern other changes. One entry can concern several provisions. A reference to an instrument in a feed supplies a lead for checking the operative text, as a particular passage may contain a purpose restriction, a saving or an amendment to an earlier appointment.

| Authority cited for commencement | Entries |
| --- | ---: |
| Primary registration in the 2011 catalogue | 683 |
| 168 statutory instruments, orders and rules | 6,433 |
| Four Church instruments | 274 |
| A Scottish identifier missing from the catalogue | 1 |
| **Total** | **7,391** |

The [reader](../../../audit/effects_2011.py) checks each page and reconciles the recorded authority identifiers. The [Lean proof](published-effects/Checked.lean) checks totals and examples of the Scottish transitional rule below. The [additional collector](../../../audit/supplemental_orders_2011.py) covers 19 Welsh orders and the four Church instruments that the earlier collection misses. The four Church instruments still lack comparable later-change searches. Their appointments remain outside the 168-order assessment.

### Welsh commencement orders

The [19 Welsh orders](welsh-orders/coverage.json) account for **551** of the 6,433 instrument entries. These comprise 554 stages because three entries for domestic fire safety have two dates each. The [reader](../../../audit/welsh_orders_2011.py) matches dates to 22 readings of the original orders. It checks the changes feeds for all 19 instruments. Eighteen searches returned no entries. The two entries for [Order 969](https://www.legislation.gov.uk/wsi/2012/969/made) concern its own commencement on 27 March 2012. Its article 2 appoints 1 April for the provisions it names. The [Lean proof](welsh-orders/Checked.lean) checks dates, the clock boundary and the Education Measure ranges.

- [Section 108 of the Welsh Language Measure](https://www.legislation.gov.uk/mwa/2011/1/section/108) has a specific appointment at **16:00 on 25 March 2015** under [article 2 of Order 985](https://www.legislation.gov.uk/wsi/2015/985/article/2/made). The feed records the same time. The model tests the second before the appointment and the exact instant. The order was made on that date and the comparison makes no assumption about its signing time.
- The [2012](https://www.legislation.gov.uk/wsi/2012/2656/made), [2013](https://www.legislation.gov.uk/wsi/2013/2090/made) and [2014](https://www.legislation.gov.uk/wsi/2014/1066/made) Education orders together name sections 1–15 and 17–25. The proof leaves section 16 outside all three. Two preambles cite section 32, which governs orders generally. The third cites section 33, which addresses commencement specifically. The calculation does not decide the legal sufficiency of the recitals.
- The [fire safety order](https://www.legislation.gov.uk/wsi/2013/2727/made) has different dates for different buildings and a further exception. [Order 1413](https://www.legislation.gov.uk/wsi/2015/1413/made) gives a separate day for specified provisions so far as they extend to Scotland and Northern Ireland. A date match leaves those qualifications in place.

### Church Measures

The [appointment comparison](church-appointments/coverage.json) reconciles all 274 commencement entries in the three Measures' feeds to four original instruments. Each search for later changes to an instrument returned HTTP 404. The [Lean proof](church-appointments/Checked.lean) checks the conditional results under the captured wording. Later amendment or revocation of the instruments remains unverified.

- **Ecclesiastical Fees.** The [first appointment](https://www.legislation.gov.uk/ukci/2011/1/made) specifies Part 1, section 4, section 5(2) and (3), section 6 and both schedules from 1 July 2011. The [second](https://www.legislation.gov.uk/ukci/2011/3/made) covers the remainder on 1 October. Section 5(1) therefore has a different start from the other two subsections. The Measure's feed records ten July entries and two October entries.
- **Care of Cathedrals.** The [appointment](https://www.legislation.gov.uk/ukci/2011/2/made) gives 1 September 2011 for “the following provisions” and then provides no list in the XML. The explanatory note describes the entire Measure. The reader retains the publisher's date but leaves all 73 individual scope findings unresolved.
- **Mission and Pastoral.** The [instrument](https://www.legislation.gov.uk/ukci/2012/1/made) defines the Measure in article 1(2) and appoints 1 July 2012 in article 2. The 189 dates in the feed agree. An extra unnumbered citation in the XML names a different instrument. The [publication review](church-print/REPORT.md) found no independent signed or printed copy that could establish where this discrepancy arose.

### Property Factors (Scotland) Act 2011

The [official changes feed](https://www.legislation.gov.uk/changes/affected/asp/2011/8/data.feed?results-count=100) records section 12 of Scottish Act 8 as commenced by section 33(2) of **Act 88**. There are only 16 Acts in the [2011 Scottish catalogue](https://www.legislation.gov.uk/asp/2011). The [dated text of Act 8](https://www.legislation.gov.uk/asp/2011/8/section/12/2026-12-11) links section 12 to the same commentary identifier, `key-e4dee9443630d2f30da0b5c33e2ee53e`. Its words point to section 33(2). The evidence receipt retains the original erroneous identifier.

[Section 33(2) of Act 8](https://www.legislation.gov.uk/asp/2011/8/pdfs/asp_20110008_en.pdf#page=21) specifies 1 October 2012 unless an earlier day is appointed. Section 12 sits outside the exempted Part. The schedules to [SSI 2011/328](https://www.legislation.gov.uk/ssi/2011/328/made) and [SSI 2012/149](https://www.legislation.gov.uk/ssi/2012/149/made) omit section 12. The two order searches record no later changes. These sources support the October date and identify a metadata error in the feed.

Article 3 of the second order refers to section 12 in a transitional exception. The [Lean model](../../../UKLaw/Legislation/PropertyFactors2011.lean) keeps this exception separate from the Act's pending-application and removal exceptions. It checks operation on 1 July and 1 October, the application and its determination status. An operator who was already operating on 1 July does not satisfy this particular transition. Other exceptions and the underlying legal facts must still be examined. Section 3 itself started in stages. The model leaves the meaning of its commencement day for section 12(2) as an explicit input.

## Comparing the Welsh texts

The [bilingual address comparison](welsh-addresses/coverage.json) checks both original and dated editions in each language. An address identifies the location of a provision. Matching locations cannot establish equivalent wording or legal effect.

| Edition | English addresses | Welsh addresses | Identical paths | Matched by numbered heading | Only English | Only Welsh |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Original | 4,639 | 4,629 | 4,615 | 0 | 24 | 14 |
| 11 December 2026 | 4,032 | 4,020 | 3,849 | 167 | 16 | 4 |

For the [Rights of Children and Young Persons Measure](https://www.legislation.gov.uk/mwa/2011/2/schedule/2026-12-11), 58 numbered English “Article” headings match the [Welsh “Erthygl” headings](https://www.legislation.gov.uk/mwa/2011/2/schedule/2026-12-11/welsh). The [reader](../../../audit/welsh_addresses_2011.py) accepts a match only when the headings themselves, the parent address, article number and remaining paragraph path correspond uniquely. The [Lean proof](welsh-addresses/Checked.lean) checks these path components and the partitions. The remaining unmatched paths are retained individually.

Across the seven Measures, **330 of 4,016 paired dated addresses** have different publication flags. The flags describe how each XML edition represents dates, territory, omissions and displayed text. They require review before using either language to infer legal status.

The Safety on Learner Transport (Wales) Measure illustrates how a single field affects many addresses. The [English XML](https://www.legislation.gov.uk/mwa/2011/6/2026-12-11/data.xml) sets both root dates to 1 October 2014. The [Welsh XML](https://www.legislation.gov.uk/mwa/2011/6/2026-12-11/welsh/data.xml) has the same start and no end. In the reader's half-open interval the English dates exclude every day. Removing only that end attribute in an in-memory copy makes all 32 address readings agree with Welsh. The 18 published changes all concern commencement. This is a publication discrepancy. Neither original was changed, and the test establishes no expiry or repeal.

## A worked legal rule

[Finance Act 2011 section 84](https://www.legislation.gov.uk/ukpga/2011/11/pdfs/ukpga_20110011_en.pdf#page=53) started on the first Sunday after passage, 24 July 2011. The [reader](../../../audit/investments_2011.py) checks the affected passages of Finance Act 1986 section 99 [the day before](https://www.legislation.gov.uk/ukpga/1986/41/section/99/2011-07-23), [on the day](https://www.legislation.gov.uk/ukpga/1986/41/section/99/2011-07-24) and [at the review cutoff](https://www.legislation.gov.uk/ukpga/1986/41/section/99/2026-12-11).

For section 99(5A)(b), an interest under a collective investment scheme is an exempt investment unless more than 20% of the relevant market value is attributable to non-exempt investments. The [Lean model](../../../UKLaw/Legislation/CollectiveInvestments2011.lean) proves when the answer holds for every possible classification of the unresolved value. It uses exact values in a common unit and requires a positive total.

| Known exempt | Known non-exempt | Unclassified | Interest under this test |
| ---: | ---: | ---: | --- |
| 80 | 20 | 0 | Exempt |
| 7,999 | 2,001 | 0 | Exception applies |
| 79 | 20 | 1 | Unresolved |
| 80 | 0 | 20 | Exempt |
| 0 | 21 | 79 | Exception applies |

The classification of the scheme, its terms, the value and status of underlying investments, and the wider tax treatment are separate questions. The model handles only the specified statutory test.

## Wording and publication findings

Two additional occurrences enter the [wording register](../wording-register/REPORT.md). The [Reservoirs (Scotland) Act, section 116(1)](scotland-orders/reservoirs-print/README.md) says “Scottish Minsters”. An [Education Act commencement order](education-print/README.md) reverses “Children” and “Learning” in another Act’s short title. Both errors appear in print and the original and dated XML. Neither establishes that the instruments were invalid.

An [Energy Act order](energy-print/README.md) places section 108 in Part 2 while both checked editions of the Act place it in Part 3. The authority reader withholds an unqualified day for that appointment and preserves the publisher’s date separately. The order was available only as made. Its wrong Part number stays outside the register.

In [section 5(5)(b) of the Appropriation Act](appropriation-date/REPORT.md), the original print has 14 February 2011. The enacted XML loses the final digit. The printed date qualifies a safeguard. It supplies no general commencement day. This observation leaves the [wording register](../wording-register/REPORT.md) unchanged.

## Replay

The offline commands require the cached official captures used for the receipts and Poppler’s pdftotext for the print comparisons.

~~~sh
lake build
base=results/2026-12-11/primary-2011
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.assessment_2011 \
  --source-dir "$base/provision-assessment" --expect "$base/provision-assessment/coverage.json" \
  --output .audit-cache/replay-assessment-2011
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.continuity_2011 \
  --expect "$base/continuity" --output .audit-cache/replay-continuity-2011
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_timing_2011 \
  --expect results/2026-12-11/primary-2011/primary-timing/coverage.json \
  --output .audit-cache/replay-timing-2011
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.effects_2011 \
  --expect results/2026-12-11/primary-2011/published-effects \
  --output .audit-cache/replay-effects-2011
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_addresses_2011 \
  --expect results/2026-12-11/primary-2011/welsh-addresses \
  --output .audit-cache/replay-welsh-addresses-2011
editions=results/2026-12-11/primary-2011/editions
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.editions_2011 \
  --source "$editions/dated-sources.json" --expect "$editions" --output .audit-cache/replay-editions-2011
welsh=results/2026-12-11/primary-2011/welsh-orders
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_orders_2011 \
  --source "$welsh/sources.json" --expect "$welsh" --output .audit-cache/replay-orders-2011
church=results/2026-12-11/primary-2011/church-appointments
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.church_2011 \
  --source "$church/sources.json" --expect "$church" --output .audit-cache/replay-church-2011
~~~

The [Welsh](welsh-measures/README.md), [Northern Ireland budget](ni-budget/REPORT.md) and [print comparison](appropriation-date/REPORT.md) reports give their own replay steps. The timing command also checks the separate pensions proof and receipt.
