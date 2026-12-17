# Commencement wording in public instrument texts

This pass adds a commencement inventory for the acquired public texts of statutory instruments and related instruments. It covers **146,513 candidate instrument identifiers** across ten publication series. The sources contain **1,087,822 instrument text records** for these series. **86,049 instruments** had at least one readable start day in the screened wording, including 23,987 where the evidence for the day came only from OCR. The results describe the available text editions and evidence as of 11 December 2026.

## Coverage and rules

| Outcome in the available text | Instruments |
| --- | ---: |
| One readable date without another issue from the rules applied | 85,031 |
| One readable date with other wording or evidence to review | 1,017 |
| Different dates in different extracts | 1 |
| Commencement wording with no date resolved | 25,751 |
| Text available with no supported commencement statement found | 29,726 |
| No text in the acquired material | 4,987 |

This pass screens self-commencement wording in the opening provisions. The bulk scan reads up to 16,000 characters from a whole-item text or a record linked to one of the first eight articles, regulations, rules, sections or paragraphs. The source ledgers preserve provenance and snippets. Bulk records can contain several provisions under one link. Some scans include adjacent instruments. A cited title that disagrees with the catalogue title remains available for review and cannot supply a resolved date for that instrument. Unqualified wording can give a date candidate. Other cases include staged starts, separate purposes, named external events, uncaptured making dates and explicit clocks. The scan currently uses English-language patterns and can miss commencement statements in other forms or locations.

The [Lean model](../../../UKLaw/Interpretation/InstrumentDates.lean) checks calendar-day calculations and comparisons for each of the normalized clause readings in the ledger. It distinguishes a calendar date written in the clause, a day given relative to the date of making, a date defined as the later of two days, and other wording. A missing making date stays unresolved. Clock wording is preserved and the comparison remains at day granularity. An express cessation date is recorded separately from commencement. The model proves that no day can lie between reversed start and end dates, even if both endpoints are included. These checks cover what the dates say and how they compare. They do not establish that the wording was translated exhaustively, that an instrument took effect in each context, or that it remains in force.

An official date-of-making input requires agreement between the publisher’s metadata and the printed preliminaries. The [Statutory Instrument Practice guidance](https://www.legislation.gov.uk/pdfs/StatutoryInstrumentPractice_5th_Edition.pdf#page=89) explains why some instruments omit a commencement clause. This audit leaves those cases unresolved pending the applicable legal rule and making evidence. An absent clause in a bulk extract cannot support an inference about commencement. The [scope model](../../../UKLaw/Interpretation/InstrumentScope.lean) separately handles the choice of interpretation regime for a reviewed instrument.

### Examples from original official XML

- [The Public Procurement (Revocation) Regulations 2025, reg. 1(2)](https://www.legislation.gov.uk/uksi/2025/522/regulation/1/made) start 21 days after the making day. The original XML shows 24 April 2025 as the making day. Lean calculates 15 May 2025.
- [The Scottish shellfish order, S.S.I. 2005/221 art. 1](https://www.legislation.gov.uk/ssi/2005/221/article/1/made) names 16:30 on 19 April 2005. The ledger records the clock wording alongside the calendar day.
- [The Welsh Disease Control order, W.S.I. 2017/677 art. 1(3)](https://www.legislation.gov.uk/wsi/2017/677/article/1/made) states 10 June 2017. Bulk extracts also suggest 11 September. The ledger retains the difference and separately identifies the date in the order as made.
- [The Wiltshire electoral order, S.I. 2024/457 art. 1](https://www.legislation.gov.uk/uksi/2024/457/article/1/made) has different stages tied to purpose and the ordinary day of election. It is outside the single-day rules in this pass.

## Three confirmed historical wording defects

The [source receipts](reviewed-road-orders.json) pin the King's Printer PDFs. Page 1 of each original states the dates in article 1. They match the dates flagged in the bulk text. [Lean proves](ReviewedRoadOrders.lean) that no calendar day can satisfy both written bounds in any of the three orders.

| Scottish road order | Stated start | Stated cessation |
| --- | --- | --- |
| [S.S.I. 2015/355, North West Scotland](https://www.legislation.gov.uk/ssi/2015/355/pdfs/ssi_20150355_en.pdf#page=1) | 1 November 2015 | 1 February 2015 |
| [S.S.I. 2024/287, South East Scotland](https://www.legislation.gov.uk/ssi/2024/287/pdfs/ssi_20240287_en.pdf#page=1) | 1 November 2024 | 1 February 2024 |
| [S.S.I. 2025/297, South West Scotland](https://www.legislation.gov.uk/ssi/2025/297/pdfs/ssi_20250297_en.pdf#page=1) | 1 November 2025 | 1 February 2025 |

The [captured official changes feeds](road-order-effects.json) returned zero entries for these orders. The defects are confirmed in the original wording. The checks do not determine the intended dates, how to construe the orders, whether any correction was issued outside those feeds, or whether any restrictions applied to specific journeys. The three historical observations are kept separate from the [review of defects in legislation still in force](../../../research/confirmed-errors-in-force-2026-12-11.md).

The later effects review found a fourth historical defect. The original Biggar order names 31 December 2025 as its start and 2 January 2025 as its end. A replacement order expressly revoked it and states an end date of 2 January 2026. [Biggar source review and proofs](../published-inventory/secondary-archive/2024-2025-effects/biggar-road-orders/REPORT.md)

## Parliamentary proceedings

The Greater London Authority Elections Rules 2000 state a 29 February commencement. The Lords agreed to an address praying for annulment on 22 February, and section 5 of the Statutory Instruments Act 1946 barred further proceedings after that date. The changes feed records the later formal revocation. The parliamentary record establishes the earlier limit on using the instrument. [Source review and checked cases](../parliamentary-scrutiny/REPORT.md)

## Evidence and replay

The saved ledger contains 113,295 clause readings. Lean checked 18,154 distinct inputs across 71 batches. The audit read 65 official XML captures. For 13 instruments it identified a calendar day from the operative wording of the original XML.

[Coverage and proof hashes](coverage.json) · [Instrument ledger](instruments.jsonl.gz) · [Proof inputs](date-checks.jsonl.gz) · [Additional official XML receipts](made-sources.json)

The ledger links each clause to its Lean proof input. Identical normalized inputs are checked once. Proof replay verifies the links and regenerated hashes without needing the original bulk archives. Reconstructing the extraction from source still requires the staged corpus and the pinned official captures.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.instrument_date_audit --replay
lake env lean results/2026-12-11/instrument-commencement/ReviewedRoadOrders.lean
```

Use the [main audit instructions](../../../README.md#replay-the-11-december-verification) for the staging commands. With the original staged corpus and XML cache available, omit `--replay` to rebuild the ledger. With the original PDFs in the cache, `python -m audit.road_date_reviews` rechecks the published dates against the bulk flags and proof inputs.

Official legislation sources are from The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
