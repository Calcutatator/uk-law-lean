# UK primary legislation of 2012

The [original text inventory](primary-sources.json) covers all **44 primary registrations** in the [2012 catalogue](https://www.legislation.gov.uk/primary/2012). It includes 23 UK public general Acts, two local Acts, 11 Scottish Acts, five Northern Ireland Acts, two Welsh Acts and one Church Measure. The [annual assessment](provision-assessment/coverage.json) compares 36,927 provision addresses across four territories on **11 December 2026**. Each address has a separate entry for England, Wales, Scotland and Northern Ireland. The [cross-year comparison](../primary-series/REPORT.md) counts each registration once.

## What the evidence supports

| Historical commencement | Address and territory pairs |
| --- | ---: |
| Whole start on a specific date | 46,975 |
| Fully started by a known date, first day open | 28,629 |
| Outside recorded territorial extent | 46,676 |
| No whole commencement authority established | 20,536 |
| Extent unresolved | 4,892 |
| **Total** | **147,708** |

Of the 75,604 pairs with a whole date or upper bound, **71,785** still require review of later changes. Another **111** are covered by specific repeal findings. For the other **3,708**, the review located no applicable ending. That last category does not establish that the wording is in force. Savings, missing changes, particular facts or other legal authorities can affect the outcome. The 25,428 unresolved pairs also cannot establish that the provisions never commenced.

The [reader](../../../audit/annual_provisions.py) keeps the [publisher comparison](provision-assessment/provisions.jsonl.gz) and [legal chronology](provision-assessment/lifecycle.jsonl.gz) separate. The chronology uses the reviewed enactment, default law or appointment. A date appearing only in a changes feed cannot supply a legal start. The rules apply to original text at the stated address. A later insertion at the same address needs its own authority.

## Original timing

The [timing receipt](primary-timing/coverage.json) records 118 readings. Four files of Lean proofs check the clause calculations. A fifth connects the order and pension dates to the [cross-reference model](../../../UKLaw/Legislation/TimingReferences2012.lean). The initial reader found no timing cases for five texts. Review of the original wording and default commencement rules supplies those five cases. One reading can cover several provisions. Some concern a single power or an amendment to an earlier Act.

| Reading | Count |
| --- | ---: |
| Commencement date, including five defaults | 60 |
| Appointment by another authority | 34 |
| Deemed commencement | 18 |
| Date relevant to application | 4 |
| Conditional timing without a unique result | 2 |

Thirteen further passages in six Acts mention timing but remain outside the calculated cases. They include transitional conditions, references to events before a provision started and savings. The original XML, the choice of subjects, the reading of qualifications and identification of external sources are inputs to the proofs. A calendar day alone cannot settle questions about the time of day or individual circumstances.

## Edition comparison

The [edition inventory](dated-sources.json) identifies 35,055 addresses in original texts and 34,018 in the 42 available dated editions. Their union has **36,927 addresses**. The two local Acts, the Bank of Ireland (UK) plc Act and London Local Authorities Act, returned HTTP 404 for the dated whole text. Coverage of the original Act does not imply continued operation.

| Address comparison | Count |
| --- | ---: |
| In both editions | 32,146 |
| In the original only, with a dated edition to compare | 2,688 |
| In the dated edition only | 1,872 |
| In an original whose dated edition is missing | 221 |

[Lean](EditionCoverage.lean) checks the partition for every registration and the totals. A matching address can contain different text. Absence, by itself, cannot establish repeal. The [extent review](historical-extent/coverage.json) examines the 2,688 missing addresses. Express extent provisions supply 134 answers. Matching words and unique addresses in earlier official editions supply another 1,552. The remaining 1,002 and the 221 addresses in the two local Acts have no resolved territorial finding. The [Lean rules](../../../UKLaw/Interpretation/HistoricalExtent.lean) reject conflicting observations, changed wording, and attempts to displace current-edition evidence. The [generated checks](historical-extent/Checked.lean) cover 2,554 candidates. The selection of sources, word matching and reading of express provisions remain evidence inputs.

## Published changes

The complete searches for changes affecting these 44 registrations yielded **8,134 entries**. Of these, 5,599 record commencement. The receipt lists 121 related instruments in the supported secondary series. An additional [Church instrument, article 2](https://www.legislation.gov.uk/ukci/2013/1/made) appoints 1 June 2013 for section 1 of the Church of England Marriage (Amendment) Measure 2012. The appointment agrees with the record for that section and does not extend to section 2. A separate search for subsequent changes affecting the Church instrument returned HTTP 404. Its later history remains unverified.

The 121 made texts and both Welsh Acts’ original and revised Welsh texts were retrieved. The [123 searches for changes to instruments](provision-assessment/order-changes.json) include two additional amending orders from 2026 and returned 1,751 entries. Of the 121 cited instruments, 97 had no later effect recorded after separating their own commencement records. The review admits specified appointments from three more after checking the relevant amendments. The remaining 21 have changes still to assess, including 20 welfare orders. A complete feed means the number of entries agrees with the publisher's total for that search.

The [stage ledger](provision-assessment/stages.jsonl.gz) expands 5,610 published stages into 6,109 comparisons, including separate targets from a single range. Of these, 391 agree on a whole start and 295 agree on an upper bound. The remaining 5,423 have unresolved authority, target, scope or date. A complex publisher reference can remain unresolved even when the underlying provision has a separate verified commencement authority. The [other changes](provision-assessment/changes.jsonl.gz) comprise 2,535 entries, including 434 whose exact targets remain unresolved.

## Examples and limits

- **Welfare Reform Act.** [The original order](https://www.legislation.gov.uk/uksi/2012/1246/article/2/made) named 14 October for section 45. [Article 2(7) of the later order](https://www.legislation.gov.uk/uksi/2012/2530/article/2/made) revoked that appointment on 4 October. Article 2(1) appointed 8 October. Its paragraph (2)(c) appointed 22 October for section 46(4). The operative text identifies the No. 2 order, while the footnote cites the No. 3 order. The [revised text](https://www.legislation.gov.uk/uksi/2012/1246/2012-10-04) and the publisher's warning support the identified target. [Lean checks](provision-assessment/proofs/WelfareAppointments.lean) also verify that section 124 was removed from the [June list](https://www.legislation.gov.uk/uksi/2012/1440/article/2/made).
- **Territorial powers.** [Section 120](https://www.legislation.gov.uk/ukpga/2012/9/section/120/enacted) of the Protection of Freedoms Act reserves particular functions to the Welsh Ministers. For sections 26–28 the [Secretary of State's order](https://www.legislation.gov.uk/uksi/2013/2104/made) supplies an English start. The [Welsh order](https://www.legislation.gov.uk/wsi/2013/1566/made) specifies schools and further education institutions. Both name 1 September 2013. The second remains qualified, as the statute also addresses 16 to 19 Academies.
- **Repeals.** The [two Northern Ireland Budget Acts](ni-budget/REPORT.md) account for 75 address and territory pairs ending under the 2015 repeal. The [Olympic trading suspension](olympic-trading/REPORT.md) supplies 36 more from sections 1 and 2. Section 3 has separate transitional significance.
- **Printed and editorial discrepancies.** The [legal aid order review](legal-aid-orders/REPORT.md) verifies a printed reference to a nonexistent subsection and a separate wrong year in an editorial record. The [health orders](health-orders.md) and [Scottish land registration review](land-registration/REPORT.md) show why the publisher's indexing sometimes differs from the text. These observations do not change the [selected current wording register](../wording-register/REPORT.md).

In the [Health and Social Care Act review](health-orders.md), 40 address and territory pairs have a start bound even though the publisher marks a parent provision as prospective. The annotations on individual limbs of Schedule 5 paragraphs 5 and 147 and Schedule 21 paragraphs 4 and 13 identify specific appointments. The review keeps the XML status alongside the narrower evidence for those limbs. The parent's label alone cannot settle when each child provision began.

## Rules for specific cases

The [consumer insurance model](consumer-insurance/REPORT.md) checks when the statutory duty applies, the insurer's counterfactual underwriting decision and the remedy for a misrepresentation. The [Scottish minimum pricing model](minimum-price/REPORT.md) distinguishes powers to make orders, continuation of licensing conditions, rate changes and the price of bundled products.

The [Finance Act](finance/REPORT.md) and [Local Government Finance Act](local-government-finance/REPORT.md) reviews distinguish commencement from the accounting period, transaction or financial year to which a provision applies. The [Civil Aviation Act review](civil-aviation/REPORT.md) traces the separate appointed days and limitations for provisions and schedules.

## What changes under different readings

- **Olympic trading.** The Act began on 1 May 2012. Eight Sundays fell within a 50-day suspension. Loading rules continued and sections 1 and 2 were repealed on 10 September. [Worker notices, historical evidence and Lean checks](olympic-trading/REPORT.md)
- **Northern Ireland rates.** [Section 7](https://www.legislation.gov.uk/nia/2012/1/section/7/enacted) sets the day after Royal Assent for five sections. In this leap year that was 29 February. The other three began on 1 April.
- **Northern Ireland pensions.** [Section 27(5) and (6)](https://www.legislation.gov.uk/nia/2012/3/section/27/enacted) give two different retrospective instructions. The first uses 1 January 1997 for specified amendments. The second refers to [section 78 of the 2008 Act](https://www.legislation.gov.uk/nia/2008/13/section/78). That section had an initial purpose-limited stage and [a remainder appointment](https://www.legislation.gov.uk/nisr/2010/50/article/2/made) on 5 July 2010. The model preserves the scope question.
- **Welfare reform.** [Section 108(4)](https://www.legislation.gov.uk/ukpga/2012/5/section/108/enacted) links amendments to section 38 of the Limitation Act 1980. [Section 41(2)](https://www.legislation.gov.uk/ukpga/1980/58/section/41) supplies 1 May 1981. The direction excepts earlier proceedings.
- **Protection of Freedoms.** The defined day in [section 25(9)](https://www.legislation.gov.uk/ukpga/2012/9/section/25/enacted) refers to [section 1’s appointment](https://www.legislation.gov.uk/uksi/2013/1814/article/2/made) on 31 October 2013. The audit leaves individual application under [the transitional order](https://www.legislation.gov.uk/uksi/2013/1813/made) open. Its change search has 20 entries.

## One order or two

[Finance Act 2012 Schedule 24 paragraph 28](https://www.legislation.gov.uk/ukpga/2012/14/schedule/24/paragraph/28/enacted) describes an order appointing a day for sections 101 to 103 of the Finance Act 2009 for machine games duty. [Section 104(4)](https://www.legislation.gov.uk/ukpga/2009/10/section/104) allows appointments for different purposes and dates. The [2011 order](https://www.legislation.gov.uk/uksi/2011/2401/article/2/made) names section 103 generally from 6 October 2011. The [2013 order](https://www.legislation.gov.uk/uksi/2013/67/article/2/made) names sections 101 and 102 for machine games duty from 1 February 2013.

Neither reviewed order individually appoints all three sections. Assuming the general rate provision applies to the duty, their combined coverage includes all three by 1 February 2013. Lean checks both tests. The evidence leaves the legal sufficiency of the combined reading open. This is outside the wording register.

## Replay

The annual check uses the cached official originals, selected dated editions, appointment instruments and changes searches. The [reader](../../../audit/annual_timing_2012.py) pins the original inventory and preserves superseded readings. [External evidence checks](../../../audit/timing_references_2012.py)

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_timing_2012 \
  --expect results/2026-12-11/primary-2012/primary-timing/coverage.json \
  --output .audit-cache/replay-annual-2012
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_editions --year 2012 \
  --source results/2026-12-11/primary-2012/dated-sources.json \
  --expect results/2026-12-11/primary-2012/dated-sources.json \
  --output .audit-cache/replay-editions-2012
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_extent \
  --expect results/2026-12-11/primary-2012/historical-extent/coverage.json \
  --output .audit-cache/replay-extent-2012
annual=results/2026-12-11/primary-2012/provision-assessment
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_provisions --year 2012 \
  --source-dir "$annual" --expect "$annual/coverage.json" --output .audit-cache/replay-provisions-2012
```
