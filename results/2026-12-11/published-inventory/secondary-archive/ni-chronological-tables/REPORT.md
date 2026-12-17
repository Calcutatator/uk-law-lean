# Early Northern Ireland statutory rules

The source index now pins all **101** annual tables from 1923 through 2023. The captured pages contain 32,865 numbered entries. The coverage below describes the comparison with the early statutory-rule catalogue. [Complete annual source index](annual-table-source-index.json) · [2016–2023 comparison](../ni-modern-chronological-tables/REPORT.md)

The National Archives’ chronological tables list 101 annual parts from 1923 through 2023 and describe their coverage through **31 December 2023**. The audit joins the annual tables through 1947 to the checked secondary legislation catalogue by year and number. Lean checks the join and the publisher’s annotation for each of the **2,833** Northern Ireland-series catalogue entries. [Publisher’s scope](https://www.legislation.gov.uk/changes/chron-tables/ni/intro) · [Coverage and certificates](coverage.json)

| Published annotation or reconciliation result | Catalogue entries |
|---|---:|
| Revocation recorded | 1,276 |
| Spent | 1,034 |
| Expired | 275 |
| Italicised, with no recognised ending annotation | 60 |
| Local | 9 |
| No classified ending | 111 |
| Number unmatched in an available table | 4 |
| Year outside the tables, 1922 | 64 |
| **Total** | **2,833** |

The dated annotations identify material for review. Determining continuing force requires the text of the relevant instruments, operative dates and any applicable savings. One worked review verifies a sequence of eight revocations against the original prints. [Matched catalogue entries and notes](registrations-with-table-notes.json) · [Fire services revocations](../../../northern-ireland-fire-services/REPORT.md)

## What the original prints show

- **1925 No. 757.** The catalogue files the Public Health (Prevention of Tuberculosis) Regulations in the Northern Ireland series. The print puts them under *Public Health, England* and identifies the Minister of Health as the maker. [Catalogue](https://www.legislation.gov.uk/nisro/1925) · [Original print, PDF page 1](https://www.legislation.gov.uk/nisro/1925/757/pdfs/nisro_19250757_en.pdf#page=1)
- **1934 No. 725.** The catalogue files the River Medway order in the Northern Ireland series. The original specifies *Land Drainage, England and Wales* and identifies the two Medway drainage districts. [Catalogue](https://www.legislation.gov.uk/secondary/1934) · [Original print, PDF page 1](https://www.legislation.gov.uk/nisro/1934/725/pdfs/nisro_19340725_en.pdf#page=1)
- **1941 Nos. 192 and 193.** The catalogue assigns both the road vehicle leave permit title. The original No. 192 sets the Markethill Petty Sessions schedule from **1 January 1942**. The road vehicle amendment is No. 193, made on **24 November 1941** with stated retrospective application from **1 July 1941**. The chronological table gives the road vehicle title to No. 192 and has no separate No. 193. The original text of the cited 1945 No. 76 needs further checking. The 1947 expiry order separately fixes **31 December 1947** for expiry of the enabling permit power. Its preamble identifies the statutory saving for previous acts or omissions. [1941 table](https://www.legislation.gov.uk/changes/chron-tables/ni/19) · [Original No. 192](https://www.legislation.gov.uk/nisro/1941/192/pdfs/nisro_19410192_en.pdf) · [Original No. 193](https://www.legislation.gov.uk/nisro/1941/193/pdfs/nisro_19410193_en.pdf) · [1947 expiry order](https://www.legislation.gov.uk/nisro/1947/196/pdfs/nisro_19470196_en.pdf)
- **1941 No. 216.** The digitised print gives the trade scholarships amendment a stated effect date of **8 September 1941** and a making date of **19 December 1941**. A printer’s note says it was omitted in error from the 1941 volume. The registration appears in the catalogue and is missing from the chronological table. [Original No. 216](https://www.legislation.gov.uk/nisro/1941/216/pdfs/nisro_19410216_en.pdf)

[Print and catalogue receipts](print-review.json) · [Lean checks of the printed dates](PrintedDates.lean)

## Replay

~~~bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_chronological_tables \
  --snapshot .audit-cache/ni-chronological-tables/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_early_registry_review \
  --output .audit-cache/ni-chronological-tables/replay \
  --expect results/2026-12-11/published-inventory/secondary-archive/ni-chronological-tables/print-review.json
~~~
