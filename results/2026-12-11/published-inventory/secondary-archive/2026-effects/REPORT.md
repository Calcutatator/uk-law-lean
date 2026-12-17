# Later effects on 2026 secondary instruments

Lean checked **4,588** official effect records across 11 pages of the completed UK statutory instrument, Scottish, Northern Ireland and Welsh feeds. The searches cover **2,017 of the 2,019 registrations** in the annual snapshot. There are 438 registrations with an incoming effect and 1,579 with none returned by the completed searches. A single record points to an unlisted Scottish registration. [Official API documentation](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation) · [Coverage and proof receipts](coverage.json) · [Instrument ledger](instruments.jsonl.gz) · [Effects ledger](incoming-effects.jsonl.gz)

Lean checks nine records of whole removal by the audit day, 23 provision removals, 49 prospective or future removal readings and 165 effects needing review of their scope or date. The original XML review supplies one named start day for each of 108 instruments. Establishing continuing force requires commencement, any later authority, scope and savings for the relevant provision. [Original date readings](original-date-readings.jsonl.gz) · [Coverage](coverage.json)

The Scottish feed lists the expiry of a Dundee road order under number 3369. The original print identifies order number 339 and states the same expiry day. Its written period includes the audit date, and its schedule contains a separate wording error. Lean checks the signed period, speed tiers and application conditions. [Dundee source review and proofs](dundee-road-order/REPORT.md)

The changes endpoint returned HTTP 404 for the two UK ministerial orders, both in the series search and in individual searches. The original signed prints establish the stated commencement, territorial extent, and operations affecting the named school trust and further education institution. [Ministerial orders and proofs](ministerial-orders/REPORT.md)

## Original expiry and revocation authorities

The [Welsh school funding review](school-funding/REPORT.md) checks an early amendment that appeared in the 2010 text on 1 April 2026. A replacement is due to start the day before the original instrument's general commencement. The review also checks two corrected passages in the bilingual print and the distinct budget and publication deadlines.

The 220 whole-instrument removal records name **216** authorities. The review pins all 216 using 20 XML responses and 196 official prints. Of **219** source-based comparisons, 213 agree on the named day, four give the day after the end of the written or calculated period and two disagree. One more revocation, [S.I. 2026/953, regulation 7](https://www.legislation.gov.uk/uksi/2026/953/regulation/7/made), has no express commencement. Its making date, revised annotation and feed date agree. Its timing remains conditional on the [default assumption in Statutory Instrument Practice](https://www.legislation.gov.uk/pdfs/StatutoryInstrumentPractice_5th_Edition.pdf#page=11). [Proof receipts](removal-authorities/coverage.json) · [Original sources](removal-authorities/original-authorities.json) · [Removal ledger](removal-authorities/whole-removals.jsonl.gz)

The 220 records give 218 distinct subject, authority and publisher address combinations covering 215 reported identifiers. At least one matched unqualified clause supplies an ending by 11 December for **162**. For **44** all matched dates are later. The other **nine** remain open under this test. The result describes the clauses reviewed. Other legal effects and savings need separate evidence. [Grouped results](removal-authorities/reported-subjects.jsonl.gz) · [Lean checks](removal-authorities/proofs/SubjectEvidence.lean)

The changes record for [S.I. 2026/96](https://www.legislation.gov.uk/uksi/2026/96/made) gives **27 February 2026**, its planned start. The revoking [S.I. 2026/142](https://www.legislation.gov.uk/uksi/2026/142/made) came into force on **18 February**, the day after laying. The [parliamentary record](https://statutoryinstruments.parliament.uk/instrument/4mcOVzpi/) and the [election commencement review](../../../electoral-commencement/REPORT.md) corroborate that sequence.

The ledger keeps original clauses separate from publisher addresses. For [S.I. 2026/783](https://www.legislation.gov.uk/uksi/2026/783/pdfs/uksi_20260783_en.pdf), the feed cites regulation 1 and the operative revocation is in regulation 2. In [S.S.I. 2026/297](https://www.legislation.gov.uk/ssi/2026/297/pdfs/ssi_20260297_en.pdf), the operative name points to No. 29 while the notice and footnote point to No. 291. The notice says the published No. 291 differed from the signed instrument. The model withholds the contested attribution and any general conclusion from that disputed print. [W.S.I. 2026/111](https://www.legislation.gov.uk/wsi/2026/111/made) separates 31 January 2027 commencement from application in Wales for financial years starting on or after 1 April 2027.

Article 1 of the original A85 Methven order gives **28 February 2026** as its cessation date. The complete effects search lists **1 July 2026** for the same clause, with one entry. The original M90/A90 order gives **30 September 2026**, which agrees with its effects entry. Both signed orders omit the conjunction between the title and the commencement wording. The replay verifies the dates from the original sentences and preserves that wording in the source ledger. [Methven signed order](https://www.legislation.gov.uk/ssi/2026/59/pdfs/ssi_20260059_en.pdf#page=1) · [Methven change record](https://www.legislation.gov.uk/changes/affected/ssi/2026/59) · [M90/A90 signed order](https://www.legislation.gov.uk/ssi/2026/32/pdfs/ssi_20260032_en.pdf#page=1)

The review checks **60** clock readings, 58 from prints and two from original XML. The [Dovestones revocation](https://www.legislation.gov.uk/uksi/2026/903/pdfs/uksi_20260903_en.pdf#page=1) took effect immediately on making at 3:55 p.m. on 3 August 2026. Lean also verifies the day calculations for three free-zone designations that run for ten years from the day after making. [Clock proof](removal-authorities/proofs/WrittenClockTimes.lean) · [Period proofs](removal-authorities/proofs/WrittenPeriods.lean)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_effects \
  --cohort 2026 --allow-incomplete \
  --additional-originals results/2026-12-11/published-inventory/secondary-archive/2026-effects/additional-originals.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2026-effects/coverage.json \
  --output .audit-cache/secondary-cohort-effects/2026/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_removal_authorities \
  --cohort 2026 \
  --expect results/2026-12-11/published-inventory/secondary-archive/2026-effects/removal-authorities/coverage.json \
  --output .audit-cache/secondary-cohort-effects/2026/removal-authorities-replay
```
