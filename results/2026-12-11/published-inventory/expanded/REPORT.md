# Expanded official catalogue check

The audit reconciled **8,241 registrations** with the screened text and cached official XML as of 11 December 2026. It adds 2,865 registrations from the 1963–1987 primary listings and all 691 registrations in the captured Northern Ireland Orders in Council listing. The older primary cohort includes public, local and private Acts, Church Measures and older Northern Ireland primary legislation. [Registration ledger](registrations.jsonl) · [Coverage and source hashes](coverage.json)

| Published listings | Registrations | Screened text | No screened text | No screened text or captured official XML |
| --- | ---: | ---: | ---: | ---: |
| Primary legislation, 1963–1987 | 2,865 | 2,784 | 81 | 81 |
| Primary legislation, 1988–2026 | 2,666 | 2,663 | 3 | 3 |
| Northern Ireland Orders in Council, 1972–2016 | 691 | 668 | 23 | 23 |
| Secondary legislation, 2026 | 2,019 | 1,792 | 227 | 187 |
| Total | 8,241 | 7,907 | 334 | 294 |

The run followed every page in each selected feed and checked the stated totals against the returned registrations. Lean verified the evidence classifications for all 8,241 registrations in 93 batches. The strongest evidence for 28 registrations was whole revised XML dated 11 December. Another 525 had other whole official XML, including originals. Another 4,184 had a screened row for a named division and 3,210 had screened text only at item level. [Lean witnesses](Verified.lean) · [Official list and paging documentation](https://legislation.github.io/data-documentation/api/search.html)

The 104 additional gaps are listed by identifier and source in the gap register. The first audit already recovered sources for its 230 gaps. Those recovery results have their own receipt. A listing establishes that the item appears in the catalogue. Determining which provisions remain in force also requires checking the applicable version, commencement, subsequent changes and savings. The official archive describes gaps in its holdings for older legislation. [Gap register](without-screened-text.csv) · [Earlier recovery](../recovered-text/REPORT.md) · [Archive holdings and limitations](https://legislation.github.io/data-documentation/what-we-have.html)

## Older primary originals

The direct recovery obtained official original PDFs for all **81** missing registrations in the 1963–1987 primary listings. They include 78 local Acts, two Church Measures and one private Act. The 81 PDFs contain 4,954 pages. Seventy-eight are image-only and three contain embedded text. The three recovery receipts collectively provide a source for every registration in the 334-entry gap register. [Older primary source receipt](older-primary-recovery.json)

### Portsmouth harbour repeal and savings

The Mile End Gardens (Portsmouth) Act 1978 was repealed in full on **15 December 2025**. The official effects feed records the repeal as unapplied to the published text. The repeal follows from article 69 and Schedule 2 of S.I. 2025/1223. The audit matched all **21 Schedule 2 rows** to the 22 official repeal and revocation records. It distinguishes a whole Act, a named order inside an older Act, a range of sections and the exceptions for specific articles of a revoked order. [Commencement](https://www.legislation.gov.uk/uksi/2025/1223/article/1/made) · [Repeal schedule](https://www.legislation.gov.uk/uksi/2025/1223/schedule/2/made) · [Official changes record](https://www.legislation.gov.uk/changes/affected/ukla/1978/7) · [Source receipt](portsmouth-harbour.json)

Article 31 preserves qualifying directions, leases, licences and other listed Council instruments in force immediately before or on commencement day. The Lean model also checks the priority given to Dockyard directions or regulations over Council directions. A conflict internal to the Dockyard requires the governing Dockyard rules. For wreck costs, the model checks the effect of the Department's reading that article 52(2) reaches expenses incurred from commencement, including expenses related to an earlier incident. The other conditions for recovery require case evidence. [Article 31](https://www.legislation.gov.uk/uksi/2025/1223/article/31/made) · [Parliamentary scrutiny](https://publications.parliament.uk/pa/jt5901/jtselect/jtstatin/251/report.html#Statutory-Instrument-4) · [Lean model](../../../../UKLaw/Legislation/PortsmouthHarbour.lean)

## Northern Ireland original texts

The direct recovery obtained official originals for all **23** Northern Ireland Orders in Council absent from the screened corpus. Eight are whole original XML, two are PDFs with embedded text and 13 are image-only scans. The 15 PDFs together contain 798 pages. The receipt pins the original metadata and the file hashes. [Northern Ireland source receipt](northern-ireland-recovery.json)

OCR produced searchable drafts for all **13 scans**, with page and draft hashes for all 752 pages. Seventeen pages yielded no recognized letters or numbers. The drafts still require comparison with the printed source before their wording can support a legal reading. [OCR page receipts](../../../../.audit-cache/catalogue-2026-12-11/recovered-ocr/northern-ireland-recovery/ocr-receipt.json)

### Northern Ireland Rates Orders

The original 1972 Rates Order delegates commencement to a further order. The Lean model encodes the 59 rows of its four printed commencement tables and checks a scope query for each row. The first district council election supplies the third date. Hansard records that the general poll took place on 30 May 1973 and separately mentions a delayed poll in one electoral area. [Original Rates Order](https://www.legislation.gov.uk/nisi/1972/1633/pdfs/uksi_19721633_en.pdf#page=7) · [1973 appointment order](https://www.legislation.gov.uk/nisro/1973/47/pdfs/nisro_19730047_en.pdf#page=1) · [Parliamentary record of the election](https://api.parliament.uk/historic-hansard/commons/1973/jun/21/northern-ireland-assembly-election)

| Appointment | Day | Example from the table |
| --- | --- | --- |
| Schedule 1 | 27 February 1973 | The definition of “rate” in article 2(2) |
| Schedule 2 | 1 April 1973 | Article 41(5) and Schedule 15 for the Police Authority for Northern Ireland |
| Schedule 3 | 30 May 1973 | The definition of “rebate application”, the remaining part of article 2 |
| Schedule 4 | 1 October 1973 | Article 41(5) and Schedule 15 for the other bodies |

The companion order inserts paragraphs 4A and 16A into Schedule 18 Part I and paragraph 3A into Part III. Those are among the provisions appointed for 1 April. Its separate temporary modifications run for the six months ending 30 September. The model also checks the scope of the two dates for repeals. It requires review of the particular enactment and extent in the relevant appendix. [Printed commencement tables](https://www.legislation.gov.uk/nisro/1973/47/pdfs/nisro_19730047_en.pdf#page=3) · [Companion order](https://www.legislation.gov.uk/nisro/1973/48/pdfs/nisro_19730048_en.pdf)

The 1977 Order repealed the whole 1972 Order. The model derives **22 January 1978** from the one-month clause and compares it with the original's cover. It also checks selected provisions still printed in Schedule 16, including the handover of valuation functions, the conditions for earlier rating provisions to apply, and the protection of a payment or allowance required under section 7 of the 1932 Act. Its rules for older references distinguish the Department on levying matters from the Department and district councils on other matters. [1977 commencement clause](https://www.legislation.gov.uk/nisi/1977/2157/pdfs/uksi_19772157_en.pdf#page=7) · [Whole-order repeal](https://www.legislation.gov.uk/nisi/1977/2157/pdfs/uksi_19772157_en.pdf#page=78) · [Revised Schedule 16](https://www.legislation.gov.uk/nisi/1977/2157/schedule/16/2026-04-01) · [Lean model](../../../../UKLaw/Legislation/NorthernIrelandRates.lean) · [Source receipt](northern-ireland-rates.json)

## Replay

Run from the repository root with the archived sources and screened corpus used for this audit.

```bash
inventory=results/2026-12-11/published-inventory/expanded
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.published_inventory \
  --expect "$inventory/coverage.json" \
  --output .audit-cache/catalogue-2026-12-11/expanded-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.gap_recovery \
  --mode official --direct-series nisi --missing "$inventory/without-screened-text.csv" \
  --output .audit-cache/catalogue-2026-12-11/ni-recovery-replay.json
cmp "$inventory/northern-ireland-recovery.json" .audit-cache/catalogue-2026-12-11/ni-recovery-replay.json
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.gap_recovery \
  --mode official --direct-series ukcm --direct-series ukppa --direct-series ukla \
  --through-year 1987 --missing "$inventory/without-screened-text.csv" \
  --output .audit-cache/catalogue-2026-12-11/older-primary-replay.json
cmp "$inventory/older-primary-recovery.json" .audit-cache/catalogue-2026-12-11/older-primary-replay.json
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.northern_ireland_rates
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.portsmouth_harbour
lake build
```

The OCR drafts were produced with Poppler and Tesseract using the recovered original scans.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.local_act_ocr \
  --recovered results/2026-12-11/published-inventory/expanded/northern-ireland-recovery.json \
  --dpi 240 --workers 8
```
