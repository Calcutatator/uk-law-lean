# EU legislation at the end of the Brexit transition

We queried the EU Publications Office's Cellar service for all **39,689 EU-origin identifiers** in the acquired UK Lex catalogue. The service returned **310,796 metadata rows** across 331 requests. We found a Cellar work for 39,678 identifiers and corroborated **39,595** of those matches by document date or title. Lean checked each record's timing classification with 25,518 distinct proofs. [Office timing ledger](office-timing.jsonl.gz) · [Coverage and proof hashes](coverage.json) · [Source request receipts](requests.json) · [Cellar access and data model](https://eur-lex.europa.eu/content/help/data-reuse/reuse-contents-eurlex-details.html)

| What the recorded dates show | Records |
| --- | ---: |
| Entry and validity dates span the transition, with no later application stage identified by this pass | 16,173 |
| A single recorded last day of validity precedes the transition boundary | 10,935 |
| A taking-effect date is recorded and a separate entry date is absent | 3,414 |
| An application date falls after the boundary | 131 |
| Recorded application phases straddle the boundary | 62 |
| An earlier partial application is recorded before a later application date | 32 |
| Recorded entry into force falls after the boundary | 59 |
| Timing or scope requires more evidence | 8,789 |
| Work identity requires review | 94 |

Section 3 tests what was operative immediately before 11 pm on **31 December 2020**. It distinguishes a provision's entry into force, a later application date, and notification of an addressed decision. The bulk pass distinguishes those date roles where they are marked in the source. It uses metadata captured in December 2026, so a recorded date may reflect an EU amendment made after the transition. A whole-law reading also needs the controlling text, territorial application under Part 4 of the Withdrawal Agreement, the section 7A and 7B routes, the English version, and any relevant exclusions or domestic reproduction. Directives in the source inventory require their own route and transposition checks. Current UK application also depends on subsequent domestic changes. [Incorporation rule at transition](https://www.legislation.gov.uk/ukpga/2018/16/section/3/2020-12-31) · [Act's commencement](https://www.legislation.gov.uk/uksi/2020/1622/regulation/3/made) · [EU rules for calendar days](https://eur-lex.europa.eu/eli/reg/1971/1182/oj/eng)

The [Windsor Framework follow-up](../windsor-framework/REPORT.md) examines a separate route for EU rules that apply in Northern Ireland. The worked official-controls example traces a January 2021 amendment through an Annex 2 instrument and its relevant delegated supplement.

## Financial regulations

For **all 16 EU regulations** in the [unmatched financial schedule review](../financial-status/REPORT.md), we read the original closing clauses and calculated entry into force from the Official Journal publication day. Fifteen meet the temporal test for their original ordinary timetable. The Sustainability Disclosure Regulation's general start was later. The proofs also check 12 separately timed provisions or classes. Eight of the readings, including the general disclosure start, are excluded from section 3 by their timing alone. The 15 positive timing readings still require the other incorporation tests for each provision. [Source passages and 66 proof receipts](financial-timing.json)

- **Sustainability disclosures.** The Regulation entered into force on 29 December 2019. Its general application date was 10 March 2021, while its original early rule-making and standards provisions used 29 December 2019. The EU Taxonomy amendment added an earlier standards phase on 12 July 2020 and later disclosure phases. Two UK instruments then omitted specified early provisions and the corresponding timing clauses at implementation-period completion. [Original Article 20](https://eur-lex.europa.eu/eli/reg/2019/2088/oj/eng) · [Taxonomy amendment](https://www.legislation.gov.uk/eur/2020/852/article/25/adopted) · [UK omissions](https://www.legislation.gov.uk/uksi/2020/628/regulation/22/made) · [Amendment to the timing clauses](https://www.legislation.gov.uk/uksi/2020/1385/regulation/78/made)
- **Securities financing reporting.** The relevant delegated regulation entered into force on 11 April 2019. Lean calculates the four reporting dates by adding 12, 15, 18 and 21 months. The first three were before the transition ended. The phase for non-financial counterparties started on 11 January 2021 under the EU rule. [Reporting phases](https://www.legislation.gov.uk/eur/2015/2365/article/33/adopted) · [Delegated act](https://www.legislation.gov.uk/eur/2019/356/article/5/adopted)
- **Settlement discipline.** At the transition, the delegated settlement-discipline rules were due to start on 1 February 2021. An EU amendment published in January 2021 moved the date to 2022. The UK instrument separately omitted Article 76(2), (4) and (5) at implementation-period completion. The dated text still displays paragraph (3). The UK instrument's Gibraltar savings require a separate scope check. [Schedule in effect at the transition](https://eur-lex.europa.eu/eli/reg_del/2020/1212/oj/eng) · [Subsequent EU amendment](https://eur-lex.europa.eu/eli/reg_del/2021/70/oj/eng) · [UK omission](https://www.legislation.gov.uk/uksi/2018/1320/regulation/22/made) · [Gibraltar savings](https://www.legislation.gov.uk/uksi/2019/680/regulation/11/2026-12-11) · [Dated Article 76](https://www.legislation.gov.uk/eur/2014/909/article/76/2026-12-11)

## UK status catalogue comparison

We reconciled the 6,921 rows in the June 2026 government catalogue to the EU-origin inventory. The title or printed number links **2,598 dashboard rows to 2,591 instruments**. Another 75 have possible EU identifiers requiring review. **Forty** entries labelled amended or unchanged have a recorded expiry, entry date or application date that calls for checking their domestic route and provision scope. These comparisons concern the labels and matched timing evidence. [Crosswalk](dashboard-crosswalk.jsonl.gz) · [Coverage and review rows](dashboard-crosswalk-coverage.json) · [Government catalogue](../dashboard/REPORT.md)

- **Border controls and third-country entries.** The original text of Regulation 2020/2190 and its Official Journal date establish entry on 12 January 2021, with application stated from 1 January. Regulation 2020/2209 entered into force on 31 December 2020 and also gave 1 January as its application date. Lean rules out section 3 incorporation of the reviewed amendments through their stated application at the transition. In both cases the effect of obligations under the Withdrawal Agreement or Windsor Framework requires its own test. [Border controls amendment](https://eur-lex.europa.eu/eli/reg_del/2020/2190/oj/eng) · [Third-country entries amendment](https://eur-lex.europa.eu/eli/reg_impl/2020/2209/oj/eng)
- **Food residue reference points.** The date of 28 November 2022 in Regulation 2019/1871 applies to the new reference points in its Annex. Article 8 separately continued the earlier reference points until that date. Lean verifies the two timing readings for the same instrument. [Article 8 as adopted](https://www.legislation.gov.uk/eur/2019/1871/article/8/adopted)
- **A catalogue-date error.** Lex gives 28 September **2099** for Regulation 903/2009. The original XML and the EU metadata agree on 28 September **2009**. The mismatch is in the catalogue's document date. [Original edition](https://www.legislation.gov.uk/eur/2009/903/adopted/data.xml) · [Original wording and date receipts](dashboard-originals.json)

## Replay

The proof replays use the saved ledgers and authority passages. Collecting from the public endpoint again may return changed metadata. The request receipts record the capture time and hash of each response.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.eu_transition --replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.eu_financial_timing --replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.eu_dashboard_timing --replay
```

The UK legislative text comes from The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
