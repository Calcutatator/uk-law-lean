# Recovered legislation and commencement checks

We recovered a source copy for **all 230** registrations that had no screened text in the [catalogue reconciliation](../REPORT.md). The recovery covers 227 secondary instruments from the 2026 listing and three historical local Acts. It supplements the original screening run. It does not establish a complete list of UK legislation in force on 11 December 2026.

| Source evidence | Items |
| --- | ---: |
| Secondary instruments with machine-readable text from OpenLegislation | 195 |
| Secondary instruments with text acquired directly from legislation.gov.uk | 36 |
| Secondary instruments in both rows above | 4 |
| Local Acts with official original scans | 3 |

The mirror supplied Markdown for 62 instruments and PDFs with embedded text for 133. The direct official captures comprise 34 XML documents and two PDFs. They include every secondary instrument absent from the mirror's captured listings. Each source in the [item ledger](sources.json) has a recorded URL and SHA-256 hash. The mirror describes its [public data service](https://openlegislation.uk/data) and its [relationship to the official source](https://openlegislation.uk/about).

We checked the title and registration number on the first page of each mirror PDF. The downloaded sizes differ from the mirror's listed sizes. For S.I. 2026/91 and the two Scottish road orders below, separate downloads from legislation.gov.uk were byte-for-byte identical to the mirror copies. We did not independently verify every mirror PDF that way.

The [three original local Act scans](../original-local-acts.json) contain 130 pages. Searchable OCR drafts and page hashes are available from the saved captures. The drafts require checking against the images before they can support legal conclusions. In the South Yorkshire scan, for example, the OCR reads paragraph `(b)` as `(6)` on one page. We used the [original pages](https://www.legislation.gov.uk/ukla/1988/27/pdfs/ukla_19880027_en.pdf#page=9) to read the paragraph label used in the model. [OCR receipt](local-act-ocr.json)

## Dates in the recovered instruments

The scanner looked for supported self-commencement wording in all 227 secondary instruments. It looks at opening operative provisions and separates them from dates in headings, notes and preparatory text. Where we captured both editions, the scanner uses the direct official original.

| Result | Instruments |
| --- | ---: |
| A single calendar day could be read from the supported clauses | 160 |
| Commencement wording found, with no resolved day | 39 |
| No self-commencement clause matched by the current rules | 28 |

The [clause ledger](commencement.jsonl) records 200 readings, including 43 with stated cessation dates. Lean verified the date computations for the 118 distinct sets of inputs behind those readings. This verification covers the date rules applied to the extracted inputs. Whether a provision continued in force needs evidence of subsequent changes, conditions and scope. The 67 unresolved instruments can include purpose-specific starts, missing evidence of an event and wording outside the current rules. Some instruments appoint dates for another instrument without a clause for their own start. [Lean checks](Dates0000.lean) · [Proof receipt](commencement-receipt.json)

The [provision-level follow-up](appointed-commencement/REPORT.md) checks the operative appointments in all 10 commencement orders in this recovery group against official XML. It distinguishes whole provisions, parts, purpose restrictions and later dates for what remained uncommenced.

## Legal effects modelled from recovered sources

- **Northern Ireland Dilapidation Act 2026.** The commencement provision starts on 1 December 2026. The first order schedules the main provisions and schedules for 24 February 2027, with the public register duty in section 30 starting on 1 September 2027. The Lean model checks when the order was made and which sections and schedules follow each date. [Act s. 32](https://www.legislation.gov.uk/nia/2026/11/section/32/enacted) · [S.R. 2026/217](https://www.legislation.gov.uk/nisr/2026/217/made/data.xml) · [Lean model](../../../../UKLaw/Legislation/NorthernIreland2026Commencements.lean)
- **Northern Ireland Redress Scheme Act 2026.** Parts 1 and 3 started on 8 October 2026. Under the commencement order, Part 2, comprising sections 31–43, started on 11 December 2026. The part membership is checked against the enacted text. [Act s. 47](https://www.legislation.gov.uk/nia/2026/9/section/47/enacted) · [S.R. 2026/220](https://www.legislation.gov.uk/nisr/2026/220/made/data.xml)
- **Welsh power to modify the Tax Acts.** The model checks the original five-year duration, the conditions for the one permitted extension and the saving for valid regulations. The 2026 extension came into force on 20 March 2026 and extends the section 1 power through 30 April 2031. We checked dates for the published review, draft laying and Senedd approval. The first exercise of the power is a separately reviewed input. The validity of individual regulations remains outside the proof. [2022 Act ss. 6, 7 and 9](https://www.legislation.gov.uk/asc/2022/2/2026-03-20) · [S.I. 2026/86](https://www.legislation.gov.uk/wsi/2026/86/made) · [Senedd record](https://record.senedd.wales/Plenary/15795) · [Procedure receipt](welsh-tax-procedure.json) · [Lean model](../../../../UKLaw/Legislation/WelshTaxPower.lean)
- **South Yorkshire Light Rail Transit Act 1988.** The Tinsley Chord Order repealed the passing-carriage clearance rule in section 9(5)(b) on 16 December 2015. The neighbouring kerb-clearance paragraph is outside that repeal. The model separately checks incorporation of relevant unrepealed rules and replacement references in sections 41 and 44 under this order. The effect of other legislation is outside the proof. [Original Act pp. 9–10](https://www.legislation.gov.uk/ukla/1988/27/pdfs/ukla_19880027_en.pdf#page=9) · [Order arts. 1, 4 and 34](https://www.legislation.gov.uk/uksi/2015/1876/body/2015-12-16) · [Lean model](../../../../UKLaw/Legislation/TinsleyChord.lean)

## Two historical wording omissions

The opening clause of each order below runs the citation directly into “comes into force” without punctuation or a conjunction. We checked both original prints. Lean verified that their stated commencement dates precede their stated cessation dates, which are before the audit date. These findings do not establish an effect on validity and are separate from the 15 confirmed defects in commenced wording or references in the [main audit](../../REPORT.md).

| Original print | Stated start | Stated cessation |
| --- | --- | --- |
| [M90/A90 Junction 2 Temporary Speed Restrictions Order 2026](https://www.legislation.gov.uk/ssi/2026/32/pdfs/ssi_20260032_en.pdf#page=1) | 2 February 2026 | 30 September 2026 |
| [A85 Methven Temporary Waiting, Loading and Unloading Order 2026](https://www.legislation.gov.uk/ssi/2026/59/pdfs/ssi_20260059_en.pdf#page=1) | 11 February 2026 | 28 February 2026 |

[Original print evidence](reviewed-road-prints.json) · [Lean date checks](ReviewedRoadDates.lean)

## Replay

From the repository root, use the saved files in `.audit-cache/catalogue-2026-12-11` and the cached legislative XML. `pdftotext` is required for the print readings. To reproduce the local Act drafts, use `pdftoppm` and Tesseract with the versions recorded in the OCR receipt.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.gap_recovery
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.recovered_dates
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.recovered_road_prints
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.semantic_sources
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_tax_procedure
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.local_act_ocr
```
