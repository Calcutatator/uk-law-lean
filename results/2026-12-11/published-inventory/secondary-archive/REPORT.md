# Secondary legislation catalogue

The public legislation.gov.uk secondary feed reported **156,498 registrations** for the 11 December 2026 snapshot. The audit verifies **156,498 distinct identifiers** across 14 cohorts covering the public listings through 2026. Lean checks the contiguous year ranges and the count for each of the ten publisher series. The aggregate replay verifies the identity and source page of every registration against the pinned official listing. [Official list](https://www.legislation.gov.uk/secondary) · [API and catalogue filters](https://legislation.github.io/data-documentation/api/search.html) · [Complete register receipt](complete-register/coverage.json) · [Lean series proof](complete-register/Checked.lean)

| Best text evidence at catalogue reconciliation | Registrations |
| --- | ---: |
| Whole revised XML dated 11 December 2026 | 102 |
| Other whole official XML | 1,382 |
| Screened provision text | 75,428 |
| Screened item text | 64,516 |
| No text captured at reconciliation | 15,070 |

The text recovery counts below use subsequent source checks. The register measures publication coverage. Establishing continuing force requires the applicable commencement, later effects, territory and savings for the provisions concerned.

## Later revocations and expiry

The [2024–2025 review](2024-2025-effects/removal-authorities/REPORT.md) and [2026 review](2026-effects/REPORT.md#original-expiry-and-revocation-authorities) now cover 454 candidate records and 444 reported identifiers. The source ledgers preserve distinct references, conflicting titles and application conditions. A separate [recordkeeping study](ni-all-chronological-tables/recordkeeping/REPORT.md) shows how a duty can continue after revocation.

## 2024–2025 registrations

Lean checked **3,928 official registrations** from 20 catalogue pages, comprising 1,976 from 2024 and 1,952 from 2025. The proof checks the distinct ordered identities and text-evidence classifications against the ledger. [Coverage and proof receipts](2024-2025/coverage.json) · [Registration ledger](2024-2025/registrations.jsonl.gz)

| Strongest available text evidence | Registrations |
| --- | ---: |
| Whole revised XML dated 11 December 2026 | 9 |
| Other whole official XML | 288 |
| Screened provision rows | 1,875 |
| Screened item text | 1,614 |
| No text captured | 142 |

The screened corpus has no rows for 152 of the registrations. Ten of those already have whole XML from direct official captures. The gap list identifies the remaining recovery work. Across the cohort the official listing advertises a dated XML edition for 682 registrations, other XML for 1,975 and an original print for 1,271 as their strongest publication link. Link evidence and acquired text are recorded in the ledger. [Gap list](2024-2025/without-screened-text.csv)

The follow-up recovered the original text of all **142** remaining instruments. Lean checks that 63 have whole original XML and 79 have identified original print text. The 3,928 registrations now all have some captured text. [Recovery sources and proofs](2024-2025-recovered/REPORT.md)

The effects follow-up checks **24,682** distinct official change records across complete searches for all **3,928** registrations. The UK statutory instrument search repeats 2,335 Welsh records also returned by the Welsh search. The ledger records both source locations and counts each identical record once. [Effects coverage and proofs](2024-2025-effects/REPORT.md)

The separate 2026 changes review checks four completed official searches covering 2,017 of the 2,019 registrations in the annual snapshot. It also checks the signed wording of the two ministerial orders. [2026 changes and original authorities](2026-effects/REPORT.md)

## Registrations through 1947

The official listing for years 1200–1947 contains **3,140 registrations** across seven pages. The earliest entry returned is dated 1823. There are 2,833 Northern Ireland Statutory Rules and Orders and 307 UK Statutory Rules and Orders. Lean checked each registration and its evidence classification. [Coverage and proof receipts](1200-1947/coverage.json) · [Registration ledger](1200-1947/registrations.jsonl.gz)

The official catalogue advertises an original print for each item. The screened corpus provides item text for 93. At reconciliation the other **3,047** had a print link and no captured text. Recovery has verified the print of the earliest entry, an 1823 order governing appeals from Guernsey. All four pages contain extractable text. [Gap list](1200-1947/without-screened-text.csv) · [1823 original](https://www.legislation.gov.uk/uksro/1823/513/pdfs/uksro_18230513_en.pdf) · [Print receipt](early-print-1823-513.json)

A four-print sample downloaded directly from the official links. Three first pages contain embedded text. The fourth yielded text through OCR. [Print and OCR receipts](early-print-readability.json)

The recovery run uses the 3,047 official links in the checked gap ledger. Its first filed snapshot verifies **14 original PDFs and 41 pages**, all with embedded text. Lean checks the page order and the text-evidence label for each page. The run can resume from its per-print receipts and use OCR when the text layer is sparse. [Snapshot](early-print-capture.json) · [Lean page checks](early-print-proofs/PageEvidence0001.lean)

The 12 December snapshot verifies **449 original PDFs and 1,892 pages**. There are 1,793 pages with an embedded text layer, 97 with OCR drafts, one with a sparse text layer and one with no detected alphanumeric text. Lean checks the page evidence across 15 batches. The wording and continuing effect still require legal source review. [Expanded print receipts and proof hashes](early-print-2026-12-12/coverage.json)

The page-by-page replay of the four original samples checks 22 pages. Ten have embedded text and all 12 pages of S.R. & O. 1947 No. 2662 yielded OCR drafts. One sample print also appears in the main snapshot. The drafts are searchable and their wording still needs comparison with the scans. [Sample page receipts](early-print-pilot-pages.json) · [Lean sample checks](early-print-pilot-proofs/PageEvidence0001.lean)

Some official PDFs include neighbouring instruments. S.R. & O. 1947 No. 206 starts at the *Appointed Day* heading near the foot of the first page and ends at the assistant secretary’s signature on the second. Its regulation 2 appoints **1 January 1948** for sections 29(3) and 30 of the Fire Services Act (Northern Ireland) 1947. The next heading starts the separately numbered 1947 No. 168. Establishing an instrument’s provisions requires identifying the text that belongs to it. [Official print](https://www.legislation.gov.uk/nisro/1947/206/pdfs/nisro_19470206_en.pdf)

The historical Northern Ireland tables match 2,765 of the 2,833 catalogue entries in that series. The reconciliation records the effects annotations where the tables supply them. The original prints explain the four unmatched numbers for years covered by the tables and expose discrepancies in jurisdiction, numbering and publication. [Reconciliation, source review and Lean proofs](ni-chronological-tables/REPORT.md)

## 1948–1959 registrations

Lean checked **11,884 registrations** across 60 official pages. They include 9,633 UK statutory instruments and 2,251 Northern Ireland statutory rules and orders. There is one whole official XML capture, 608 registrations with screened provision rows and 5,675 with screened item text. A further 5,600 registrations had no captured text at reconciliation. [Coverage and proofs](1948-1959/coverage.json) · [Registration ledger](1948-1959/registrations.jsonl.gz) · [Gap list](1948-1959/without-screened-text.csv)

Lean matches all 2,251 Northern Ireland entries to the twelve annual change tables, including 1,399 with revocation annotations. [Annual change table comparison](ni-1948-1959/REPORT.md)

## 1960–1969 registrations

Lean checked **10,562 registrations** across 53 official pages. The catalogue lists 8,244 UK statutory instruments and 2,318 Northern Ireland statutory rules and orders. There are 432 registrations with screened provision rows, 9,793 with screened item text and 337 with no captured text. [Coverage and proofs](1960-1969/coverage.json) · [Registration ledger](1960-1969/registrations.jsonl.gz) · [Gap list](1960-1969/without-screened-text.csv)

The Northern Ireland follow-up matches 2,316 of the 2,318 registrations against the annual change tables. It checks which entries carry revocation, spent or expiry annotations and identifies two numbers absent from the tables. [Annual table comparison and Lean proofs](ni-1960-1969/REPORT.md)

## 1970–1979 registrations

Lean checked **17,158 registrations** across 18 official pages. There are two with whole official XML, 1,424 with screened provision rows and 15,262 with screened item text. The reconciliation identified **470** with no captured text. [Coverage and proofs](1970-1979/coverage.json) · [Registration ledger](1970-1979/registrations.jsonl.gz) · [Gap list](1970-1979/without-screened-text.csv)

## 1980–1989 registrations

Lean checked **17,662 registrations** across 18 official pages. The strongest available text was whole XML for nine registrations, screened provision rows for 5,908, and screened item text for 11,398. The reconciliation identified **347 registrations** with no captured text. [Coverage and proof receipts](1980-1989/coverage.json) · [Registration ledger](1980-1989/registrations.jsonl.gz) · [Gap list](1980-1989/without-screened-text.csv)

The chronological table comparison matches 3,360 of the 3,361 Northern Ireland registrations. The original print and the 1996 revocation schedule use different years for the unmatched instrument. [Chronological table coverage, original sources and proofs](ni-1980-1989/REPORT.md)

## 1990–1999 registrations

Lean checked **22,886 registrations** across 23 official pages. There are nine with whole official XML, 20,382 with screened provision rows and 2,187 with screened item text. The reconciliation identified **308** with no captured text. [Coverage and proofs](1990-1999/coverage.json) · [Registration ledger](1990-1999/registrations.jsonl.gz) · [Gap list](1990-1999/without-screened-text.csv)

## 2000–2004 registrations

Lean checked **13,421 registrations** across 14 official catalogue pages. The strongest available text was whole XML for 27 registrations, screened provision rows for 12,263, and screened item text for 432. The reconciliation identified **699 registrations** with no captured text. [Coverage and proof receipts](2000-2004/coverage.json) · [Registration ledger](2000-2004/registrations.jsonl.gz) · [Gap list](2000-2004/without-screened-text.csv)

## 2005–2009 registrations

Lean checked **13,585 registrations** across 14 official catalogue pages. There are 20 with whole official XML, 11,169 with screened provision rows and 1,095 with screened item text. The initial reconciliation leaves **1,301** without captured text. One official title field is blank. The original Northern Ireland rule supplies the title and the later orders establish which authority brought about its revocation. [Coverage and proofs](2005-2009/coverage.json) · [Registration ledger](2005-2009/registrations.jsonl.gz) · [Gap list](2005-2009/without-screened-text.csv) · [Original title and revocation sequence](2005-2009/ni-industrial-emissions/REPORT.md)

## 2010–2012 registrations

Lean checked **12,063 registrations** across 25 official catalogue pages. The strongest available text was whole XML for 14 registrations, screened provision rows for 5,097, and screened item text for 5,758. The reconciliation identified **1,194 registrations** with no captured text. [Coverage and proof receipts](2010-2012/coverage.json) · [Registration ledger](2010-2012/registrations.jsonl.gz) · [Gap list](2010-2012/without-screened-text.csv)

Lean also matches all 3,100 Northern Ireland registrations in these two cohorts to their annual table entries and checks the published status annotations. [Chronological table coverage and proofs](ni-2000-2004-and-2010-2012/REPORT.md)

## 2013–2015 registrations

The 12 official catalogue pages list **11,109 registrations** across the three years. Lean checks the registration identities and their available text classifications. There are 95 registrations backed by whole official XML, 5,338 with screened provision rows and 5,368 with screened item text. The initial reconciliation leaves **308** with no captured text. [Capture and proofs](2013-2015/coverage.json) · [Registration ledger](2013-2015/registrations.jsonl.gz) · [Gap list](2013-2015/without-screened-text.csv)

## 2016–2019 registrations

Lean checked **8,261 registrations** across nine official catalogue pages. The strongest available text was whole XML for 484 registrations, screened provision rows for 4,931, and screened item text for 2,439. The reconciliation identified **407 registrations** with no captured text. [Coverage and proof receipts](2016-2019/coverage.json) · [Registration ledger](2016-2019/registrations.jsonl.gz) · [Gap list](2016-2019/without-screened-text.csv)

## 2020–2023 registrations

Lean checked **8,820 registrations** across nine official catalogue pages. The listing contains 2,438 from 2020, 2,307 from 2021, 2,062 from 2022 and 2,013 from 2023. There are 512 registrations with acquired whole official XML, 5,545 with screened provision rows, 2,079 with screened item text and **684 with no captured text**. [Coverage and proof receipts](2020-2023/coverage.json) · [Registration ledger](2020-2023/registrations.jsonl.gz) · [Gap list](2020-2023/without-screened-text.csv)

The Northern Ireland follow-up checks all **2,321** registrations in the 2016–2023 catalogue cohorts against the eight annual tables. Two rules supported by original instruments lack a standalone heading. The 2022 table cites one of them under the rule that it amends. [Coverage and Lean proofs](ni-modern-chronological-tables/REPORT.md)

## Northern Ireland annual register

The full chronological table reconciliation checks **26,747 Northern Ireland catalogue registrations** across the period 1922–2023. It matches 26,673 by year and number and verifies the classification of the table’s annotations. The 101 indexed tables start in 1923. For 5,021 matched registrations, the table is a lead to the operative text still missing at reconciliation. [Combined chronological table audit and proofs](ni-all-chronological-tables/REPORT.md)

Lean checks **32,865 entries** from the 101 annual tables for 1923–2023 and tests the target numbers and years of 11,212 simple revocation notes. The original instruments establish that the table for 2009 gives the wrong revoker number for the exchangeable driving licences order. [Register, confirmed correction and Lean proofs](ni-annual-register/REPORT.md)

These are publication counts. The audit still needs commencement, later effects, and territorial and purpose evidence to determine the provisions in force. [Parliamentary scrutiny example](../../parliamentary-scrutiny/REPORT.md)

## Replay

The replay uses the pinned official pages, the captured CLML and the screened shards listed in the coverage receipt.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_archive_register \
  --expect results/2026-12-11/published-inventory/secondary-archive/complete-register/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/complete-register
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/1948-1959/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/1948-1959/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/1948-1959
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/1960-1969/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/1960-1969/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/1960-1969
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/1970-1979/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/1970-1979/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/1970-1979
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/1980-1989/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/1980-1989/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/1980-1989
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/1990-1999/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/1990-1999/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/1990-1999
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/2000-2004/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2000-2004/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/2000-2004
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/2005-2009/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2005-2009/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/2005-2009
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/2010-2012/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2010-2012/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/2010-2012
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/2024-2025/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2024-2025/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/2024-2025
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/1200-1947/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/1200-1947/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/1200-1947
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/2020-2023/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2020-2023/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/2020-2023
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_catalogue \
  --capture results/2026-12-11/published-inventory/secondary-archive/2016-2019/catalogue-capture.json \
  --expect results/2026-12-11/published-inventory/secondary-archive/2016-2019/coverage.json \
  --output .audit-cache/secondary-catalogue/replay/2016-2019
```

The archive recovery records checksums at download and for each page’s embedded layer or OCR draft. The snapshot command verifies cached files and generates the page checks for the receipts available at the time.

~~~bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.early_print_recovery --download
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.early_print_recovery \
  --snapshot .audit-cache/secondary-catalogue/early-print-recovery/snapshot.json \
  --proof-directory .audit-cache/secondary-catalogue/early-print-recovery/snapshot-proofs
~~~
