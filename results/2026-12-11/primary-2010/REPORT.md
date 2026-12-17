# UK primary legislation of 2010

The [2010 primary catalogue](https://www.legislation.gov.uk/primary/2010) lists **91 registrations**. We checked the original English XML for all 91 and counted **54,033 distinct original provision addresses**. The cohort has 41 public general Acts, five local Acts, 18 Scottish Acts, 16 Northern Ireland Acts, three Church Measures and eight Welsh Assembly Measures. Each Welsh Measure appears once in the totals.

The [comparison of editions](editions/dated-sources.json) adds English XML dated 11 December 2026 for 86 registrations. Five local Acts have no dated comparison. The unqualified selector returned the enacted edition for each. The [territorial assessment](#commencement-by-address-and-territory) gives a separate result for each of the four UK territories.

| Address in the English XML | Count |
| --- | ---: |
| Shared by the original and the dated text | 48,209 |
| Original only, where a dated text is available | 5,576 |
| Dated text only | 17,916 |
| Original with no dated comparison | 248 |
| **Distinct addresses** | **71,949** |

There are 66,125 dated addresses. A shared address can contain changed wording or more than one printed paragraph. [Historical editions and express extent clauses](historical-extent/REPORT.md) supply territorial evidence for 5,464 of the 5,576 original-only addresses. Another 112 remain open. The 248 unpaired addresses are separate.

## Which words are defective?

The [numbering review](numbering/REPORT.md) found three cases where both print and dated text repeat a label. One is in the Scottish register duties, one in the flood definition and one in a 2017 addition to the Corporation Tax Act. The [wording register](../wording-register/REPORT.md) counts each site once.

A [fourth case](consumer-insert/REPORT.md) concerns the Financial Services Act 2010. The words inserted by Schedule 2 paragraph 32 omit a subject in “or if does not have one”. The definition in the receiving Act was later omitted. The same study confirms section 425B in the receiving Act even though the dated amending paragraph shows only section 425A.

Three other results show why the distinction between editions matters.

* The [Scottish disclosure provision](double-jeopardy/REPORT.md) displays a second (ii) in the revised XML where the print of the amending Act inserts (iii).
* An [NI Budget Act](ni-budget/REPORT.md) has a £10 million discrepancy in the enacted XML. The official print and the pre-repeal revision balance. The discrepancy gives no evidence that money was lost.
* The [Scottish alcohol provision](alcohol-expiry/REPORT.md) contains blank references. Its commencement order omitted the section and a later Act repealed it. It stays outside the register of commenced wording.

## What Lean checks

The [initial rules](primary-timing/coverage.json) give **199 readings** across all 91 registrations. They comprise 102 commencement dates, 71 appointment routes, 13 application dates, ten deemed starts, one conditional expiry and two unresolved events. Two appointment routes concern tax application. The 26 defaults are included in these counts. Nine additional relative conditions are tracked separately.

The [original address ledger](original-scope/REPORT.md) gives **27,168 framework dates** under express provisions and defaults. It retains 30 instant-sensitive addresses and 26,835 open for other reasons, including appointment and mixed scope. Proofs cover each of the 54,033 original positions exactly once. An address count cannot measure the share of UK law currently operative or formalized.

| Review | What the model distinguishes |
| --- | --- |
| [Equality Act](equality-direct/REPORT.md) | Direct discrimination in a domestic refusal of employment in Great Britain, including comparator evidence and exceptions |
| [Indirect discrimination](equality-essop/REPORT.md) | Group and individual disadvantage, justification and the distinct outcomes of the Supreme Court appeals in Essop and Naeem |
| [Bribery Act](bribery/REPORT.md) | Six giving and receiving cases, foreign official influence, association, the corporate defence and the territorial test |
| [Debt relief](debt-relief/REPORT.md) | Debt eligibility, caps, offers, and the international obligation and transitional tests |
| [Flood and coastal erosion](flood/REPORT.md) | Inclusion, exclusions, the incorporated water main definition and the separate minimum considerations for a risk assessment |
| [Corporation tax](loss-relief-numbering/README.md) | The duplicate label, an overseas comparison and the dates of the insertion and its application |
| [Church Measures](church-appointments/REPORT.md) | Five instruments and 30 appointments, one limited to the remaining purposes |
| [Local Acts](street-trading/REPORT.md) | Framework commencement, historical adoption and whether a council resolution still applies |
| [Tax rewrites and supply](tax-rewrites/REPORT.md) and [other Finance Acts](finance-timing/README.md) | Early, general and split dates, with distinct tax periods and appointment conditions |
| [Scotland](scottish-timing/README.md) and [Northern Ireland](ni-timing/REPORT.md) | Different default regimes, express starts and provisions needing an order |
| [Westminster](westminster-timing/REPORT.md) and [Welsh Measures](welsh-timing/README.md) | Evidence for original dates, including [the Clerk's notice](https://senedd.wales/media/xkxcrlny/gen-ld8227-e-english.pdf) for the Welsh Remuneration Board |


## Commencement by address and territory

The [assessment](provision-assessment/coverage.json) follows all 71,949 distinct English provision addresses across England, Wales, Scotland and Northern Ireland. The [2010–2025 series](../primary-series-2010/REPORT.md) counts these 91 registrations once. The date for evidence throughout is 11 December 2026.

| First commencement evidence | Address and territory pairs |
| --- | ---: |
| Whole start on a particular date | 121,840 |
| Whole provision started by a particular date | 13,704 |
| Outside recorded territorial extent | 73,060 |
| No sufficient authority for a whole date or bound | 77,716 |
| Extent unresolved | 1,476 |
| **Total** | **287,796** |

Of the 135,544 pairs with a whole date or an upper bound, **125,927 need further review of later changes**. The ordinary ending check records 163 endings, of which 51 concern Northern Ireland Budget Acts and 112 concern section 3 of the Superannuation Act. The [pension review](effects/REPORT.md) retains two express savings. The other [9,454 pairs](continuity/README.md) had no applicable ending identified in that check. The second check found equal extracted text blocks for 7,056 pairs. It excludes text inside amendment blocks and children with their own addresses. The [whole-element comparison](continuity-blocks/REPORT.md) then included inserted text, descendants and text boundaries. Of these 7,056 pairs, 3,938 still matched, 3,046 differed and 72 were withheld. After ignoring whitespace and quotation style, 16 pairs at seven distinct addresses still had different characters. This diagnostic can hide meaningful differences and is separate from the strict test. Continuing operation still requires independent evidence.

The territories measure a start within a recorded legal extent. An English row for [Waste (Wales) Measure 2010 s.1(2)](https://www.legislation.gov.uk/mwa/2010/8/section/1) does not show that the Welsh Ministers' power regulates England. Extent, application and commencement are separate questions. The 494 direct English starts for the Welsh Measures must be read with this distinction.

The [reader](../../../audit/annual_scope_2010.py) also checks express restrictions in nine Westminster Acts. Where a broad XML tag covers several territories but legislation limits an amendment to one, the positive date is withheld elsewhere. For example, [chapter 36, section 4](https://www.legislation.gov.uk/ukpga/2010/36/section/4) restricts sections 2(2) and 3(1) to Great Britain and sections 2(3) and 3(2) to Northern Ireland. A mixed parent is withheld if one of its children is excluded. Rows withheld on that basis can remain in the unresolved group. For many amendments that inherit another enactment's extent, the inherited scope still needs independent verification.

## Changes and orders

The [changes inventory](effects/REPORT.md) reconciles 10,911 entries on 177 pages. There are 4,631 ordinary commencement records. The remaining 6,280 entries include temporary arrangements and changes to other legislation. A feed entry on its own cannot establish a start. The order review checked all 161 secondary instruments identified by those records and ran a separate affected-legislation search for each. Those searches contain 132 entries, including records of the orders' own starts. Seven orders required individual review of later changes.

| Orders checked | Evidence | Example of a limitation |
| ---: | --- | --- |
| 49 | [Scottish Acts](scotland-orders/README.md) | A later instrument revoked the planned start of section 184 of the Criminal Justice and Licensing (Scotland) Act before it arrived |
| 46 | [15 other Westminster Acts](westminster-orders/REPORT.md) | The first Academies order's January appointment for section 12(4) was removed. The August order supplies the start |
| 18 | [Northern Ireland Acts](ni-orders/REPORT.md) | 132 apparent whole starts were limited to the remaining provisions |
| 17 | [Welsh Measures](welsh-orders/README.md) | Both language editions were checked, retaining area restrictions |
| 16 | [Equality Act](equality-orders/REPORT.md) | 114 entries concern renumbered or inserted Schedule 26 provisions. Their identity map is separate |
| 15 | [Flood and Water Management Act](flood-orders/README.md) | Some Welsh dates depend on notice, appeals or other facts |

Two orders yield no transferable date for an original whole provision. [SI 2012/736](https://www.legislation.gov.uk/uksi/2012/736/made) concerns specific tax amendments and [SI 2021/1322](https://www.legislation.gov.uk/uksi/2021/1322/made) covers part of a renumbered paragraph for Wales and Scotland. Five [Church instruments](church-appointments/REPORT.md) are separate from the 161. Changes searches for those five returned HTTP 404. Their original appointments remain documented but the territorial totals withhold those starts.

The four compressed ledgers record [publisher stages](provision-assessment/stages.jsonl.gz), [other changes](provision-assessment/changes.jsonl.gz), [publication evidence](provision-assessment/provisions.jsonl.gz) and [territorial results](provision-assessment/lifecycle.jsonl.gz). The assessment pairs each publication row with its territorial result and independently recomputes supporting rules from complete path components. The [combined check](../../../audit/primary_series_2010.py) also rederives each Act's order list and reviewed rules. The source documents, the reading of their words and the mapping to addresses are external inputs to Lean.

## Welsh Measures

The [bilingual review](welsh-addresses/README.md) matches all 2,070 original English addresses to Welsh and 1,818 dated pairs, with two dated English-only addresses. Both versions of the dated Waste Measure differ at section 9(3). The English text follows the 2020 replacement. The Welsh text still reflects the 2019 wording. The evidence supports a publication discrepancy.

All eight original English and Welsh preambles give matching approval dates. Seven provide matching complete dates of passage. The [bilingual print of Measure 1, PDF pages 12 and 13](https://www.legislation.gov.uk/mwa/2010/1/pdfs/mwa_20100001_mi.pdf#page=12) omits the passage year in Welsh and supplies 2009 in English. The Welsh reading retains just the day and month.

| Measure | Passed in English text | Passed in Welsh text | Approved in Council | Catalogue date |
| --- | --- | --- | --- | --- |
| [mwa/2010/1](https://www.legislation.gov.uk/mwa/2010/1/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/1/enacted/welsh) | 2009-11-10 | 10 Tachwedd (year absent) | 2010-02-10 | 2010-02-23 |
| [mwa/2010/2](https://www.legislation.gov.uk/mwa/2010/2/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/2/enacted/welsh) | 2010-01-19 | 2010-01-19 | 2010-03-17 | 2010-03-17 |
| [mwa/2010/3](https://www.legislation.gov.uk/mwa/2010/3/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/3/enacted/welsh) | 2010-03-10 | 2010-03-10 | 2010-05-11 | 2010-06-09 |
| [mwa/2010/4](https://www.legislation.gov.uk/mwa/2010/4/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/4/enacted/welsh) | 2010-05-26 | 2010-05-26 | 2010-07-21 | 2010-05-26 |
| [mwa/2010/5](https://www.legislation.gov.uk/mwa/2010/5/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/5/enacted/welsh) | 2010-09-21 | 2010-09-21 | 2010-11-10 | 2010-09-21 |
| [mwa/2010/6](https://www.legislation.gov.uk/mwa/2010/6/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/6/enacted/welsh) | 2010-10-06 | 2010-10-06 | 2010-12-15 | 2010-10-06 |
| [mwa/2010/7](https://www.legislation.gov.uk/mwa/2010/7/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/7/enacted/welsh) | 2010-11-02 | 2010-11-02 | 2010-12-15 | 2010-11-02 |
| [mwa/2010/8](https://www.legislation.gov.uk/mwa/2010/8/enacted) · [Welsh](https://www.legislation.gov.uk/mwa/2010/8/enacted/welsh) | 2010-11-02 | 2010-11-02 | 2010-12-15 | 2010-11-02 |

For Measures 4–8 the catalogue date matches passage, while for Measures 1 and 3 it falls after approval. Only Measure 2 matches approval. [Sections 93 and 102 of the Government of Wales Act 2006](https://www.legislation.gov.uk/ukpga/2006/32/section/102/enacted) distinguish the steps in making a Measure. A publication date cannot substitute for a commencement rule.

The [source manifest](originals/sources.json) includes the four XML editions per Measure, original and dated in both languages, and 716 entries from 11 changes pages. The [receipt](originals/coverage.json) preserves the raw preambles, XML metadata dates and extracted dates separately. Measure 7 has a non-standard Welsh formula. The reader accepts only the captured form for this exception. [Print comparison](welsh-print/README.md)

## Verification

The [reader](../../../audit/originals_2010.py) matches the complete official annual feed against both source lists, validates each XML identity, checks the printed enactment dates in the 83 other registrations against metadata and counts distinct English addresses. The [Lean proof](originals/Checked.lean) checks distinct identifiers, the six series counts, address totals, calendar comparisons and whether a second language supplies a complete passage date. The source matches and interpretation of the text are external to Lean. The inventory establishes identity and dates of enactment. The additional reviews above supply the commencement and wording evidence.

To replay from the project root with the cached official files, run the following command.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.originals_2010 --expect results/2026-12-11/primary-2010/originals --output .audit-cache/replay-originals-2010
~~~


To reproduce the core comparison and proofs, use the same local official cache, Poppler and the Lean version in the project.

~~~sh
lake build
base=results/2026-12-11/primary-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_timing_2010 --expect "$base/primary-timing/coverage.json" --output .audit-cache/replay-timing-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.editions_2010 --source "$base/editions/dated-sources.json" --expect "$base/editions" --output .audit-cache/replay-editions-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.original_scope_2010 --expect "$base/original-scope" --output .audit-cache/replay-original-scope-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.numbering_2010 --expect "$base/numbering" --output .audit-cache/replay-numbering-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.flood_2010 --expect "$base/flood" --output .audit-cache/replay-flood-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.debt_relief_2010 --expect "$base/debt-relief" --output .audit-cache/replay-debt-relief-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.tax_rewrite_2010 --expect "$base/tax-rewrites" --output .audit-cache/replay-tax-rewrites-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.bribery_2010 --expect "$base/bribery" --output .audit-cache/replay-bribery-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.assessment_2010 --source-dir "$base/provision-assessment" --expect "$base/provision-assessment/coverage.json" --output .audit-cache/replay-assessment-2010
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.continuity_2010 --expect
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.continuity_blocks_2010 --expect
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.consumer_insert_2010 --expect
~~~
