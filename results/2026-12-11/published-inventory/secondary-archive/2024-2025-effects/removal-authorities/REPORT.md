# Original authorities for 2024–2025 secondary instrument removals

We located all **211** authorities cited by the **234** whole-removal records. The review uses 118 original XML texts and 93 official prints. The [supplement](supplement.json) fills nine XML gaps and replaces 93 responses that lacked the operative text. The [three additional originals](identity-originals.json) check the identities of the earlier instruments. They are outside the 211. [Source inventory](original-authorities.json) · [Coverage and proofs](coverage.json) · [Full ledger](whole-removals.jsonl.gz)

| Date comparison | Records |
| --- | ---: |
| Publisher and source give the same day | 213 |
| First day after six written expiries and nine calculated periods | 15 |
| Day immediately after the boundary specified for the fishery revocation | 1 |
| Different dates | 2 |
| No express commencement for the revocation | 3 |

Lean checked **231** source-based readings. These include conditional dates, dates derived from an Assembly vote, an appointment and an assent date. For S.I. 2024/1211, articles 1(b)(i) and 14 put the revocation immediately before 4 December 2024. The ledger represents that boundary at the end of 3 December and retains the actual words. The revised annotation gives 3 December and the changes feed gives 4 December. [Original fishery order](https://www.legislation.gov.uk/uksi/2024/1211/made) · [Date model](../../../../../../UKLaw/Interpretation/RemovalAuthority.lean)

For S.I. 2024/824, 2025/1064 and 2026/356 the verified day of making agrees with the dated annotation and the changes feed. Lean checks the conclusion **conditional** on the default timing assumption in [Statutory Instrument Practice, section 1.3](https://www.legislation.gov.uk/pdfs/StatutoryInstrumentPractice_5th_Edition.pdf#page=11). Regulation 2 of the last instrument appoints provisions of the parent Act. Its date cannot be assigned to regulation 3. These three cases stay outside the 231. The [clock proofs](proofs/WrittenClockTimes.lean) cover 68 occurrences across 65 instruments. The [original S.I. 2025/927](https://www.legislation.gov.uk/uksi/2025/927/pdfs/uksi_20250927_en.pdf#page=1) twice combines a 24-hour time with “p.m.”. Only the calendar day is used.

## Which instrument does the clause affect?

The 234 records cover 229 distinct reported identifiers and 232 combinations of reported identifier, authority and publisher address. For **174** identifiers, at least one independently matched, unqualified clause supplies an ending by the audit day. For **12**, all the matched dates lie later. **43** remain unresolved by this test. Each finding concerns only these clauses. The proof makes no inference about the whole statute book, the validity of instruments or continuing rights. [Grouped ledger](reported-subjects.jsonl.gz) · [Lean witnesses](proofs/SubjectEvidence.lean) · [Evidence rules](../../../../../../UKLaw/Interpretation/RemovalEvidence.lean)

The [Coventry revocation](https://www.legislation.gov.uk/uksi/2025/806/pdfs/uksi_20250806_en.pdf#page=1) names [S.I. 2025/800](https://www.legislation.gov.uk/uksi/2025/800/pdfs/uksi_20250800_en.pdf#page=1). Both its preamble footnote and the feed point to [S.I. 2025/799](https://www.legislation.gov.uk/uksi/2025/799/pdfs/uksi_20250799_en.pdf#page=1), a Hallglen and Falkirk revocation. The ledger preserves the reported identifier and both original titles. The proof withholds an ending for the reported subject. In the [Dunning revocation](https://www.legislation.gov.uk/uksi/2025/697/pdfs/uksi_20250697_en.pdf#page=1), the place name differs from the longer one in [S.I. 2025/689](https://www.legislation.gov.uk/uksi/2025/689/pdfs/uksi_20250689_en.pdf#page=1). That identity also remains qualified.

## Two conflicting published dates

The Northern Ireland renewable heat scheme closure was approved on **7 September 2026**. The rule starts on the day following approval. The feed dates the revocation of S.R. 2025/195 to the 7th, one day early. [Assembly evidence and savings](../../../../ni-rhi-closure/REPORT.md)

The second discrepancy concerns the Social Security Benefits Up-rating Order (Northern Ireland) 2024. The feed dates its revocation to **7 April 2025**. Article 34 of the 2025 Order revokes it, and article 1(1)(o) expressly brings article 34 into operation on **6 May 2025**. The complete later effects search for the 2025 Order records its own revocation by the 2026 Order on 5 May 2026. The original wording and the earlier feed date disagree. The finding concerns the publication record for the annual order's revocation. [Original 2025 Order, article 1, PDF p. 5](https://www.legislation.gov.uk/nisr/2025/64/pdfs/nisr_20250064_en.pdf#page=5) · [Article 34](https://www.legislation.gov.uk/nisr/2025/64/article/34/made) · [Source review](up-rating-source-review.json)

## Conditions which survive a date comparison

- [Sentencing Act 2026, section 33](https://www.legislation.gov.uk/ukpga/2026/2/section/33/enacted) and [S.I. 2026/86, regulation 4](https://www.legislation.gov.uk/uksi/2026/86/regulation/4/made) distinguish the ordinary 31 March date from six sentence-length bands for qualifying prior recalls. In a specified Parole Board case the later of the band date and the day after a 56-day period applies. The period starts the day after service. The model separately checks custody immediately before the applicable date under section 33(14).
- [Section 23](https://www.legislation.gov.uk/ukpga/2026/2/section/23/enacted) and [S.I. 2026/953](https://www.legislation.gov.uk/uksi/2026/953/made) distinguish the ordinary 1 October 2026 appointment from the 12 October 2027 appointment for a qualifying curfew licence. The proof tests application to an earlier sentence under subsections (12)–(15) given evidence of the offence and the modified statutory tests. It cannot determine release eligibility. [Sentencing rules and proofs](../../../../../../UKLaw/Legislation/SentencingRecall.lean)
- [Finance Act 2025, section 29(6) and (9)](https://www.legislation.gov.uk/ukpga/2025/8/section/29/enacted) applies to claims from 30 October 2024. The distinct 20 March 2025 assent date uses the reviewed assumption of no contrary commencement provision. The financial services case uses [S.I. 2025/1078, regulation 7(a) and (e)](https://www.legislation.gov.uk/uksi/2025/1078/regulation/7/made) for 6 April 2026 and preserves the qualification concerning amendments under [section 1(4)](https://www.legislation.gov.uk/ukpga/2023/29/section/1). A feed comment refers to a different risk margin instrument.
- The [Northern Ireland waiting review](../ni-waiting/REPORT.md) distinguishes governing articles from inconsistent schedule headings. The [overseas qualifications review](../qualification-charges/REPORT.md) combines two territorial revocations that the general assessment withholds individually.

## Replay

The input captures and cached official files are required. The Python reader selects and normalises the source clauses. Lean verifies the stated comparisons and conditional rules from those inputs. The result remains conditional on accurate extraction and interpretation.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_removal_authorities \
  --expect results/2026-12-11/published-inventory/secondary-archive/2024-2025-effects/removal-authorities/coverage.json \
  --output .audit-cache/secondary-cohort-effects/2024-2025/revocation-sources/replay
```
