# Coronavirus Act 2020 · historical commencement by territory

Of the **17,749** open address-by-territory rows for this Act in the [2020 assessment](../coverage.json), **11,544** have a supported whole commencement day and **4,508** are outside the express statutory extent. The [overlay](resolutions.jsonl.gz) leaves 1,697 open. Each change includes the original start array, proposed array and statutory citation. The unit is an address in one UK territory. Counts include both parents and descendants.

| Start reading | Annual ledger | With overlay |
| --- | ---: | ---: |
| Whole started | 107 | 11,651 |
| Outside published extent | 2,028 | 6,536 |
| Extent unresolved | 13,136 | 1,051 |
| No whole authority located | 4,613 | 646 |
| Total | 19,884 | 19,884 |

These are historical starts of original provisions. An amending provision's start gives no answer here about its target's wording or continued operation. Suspension, revival, expiry, repeal, saving provisions, the law applicable to an individual case and present force on 11 December 2026 are outside this result.

## Extent

The reader compares [enacted XML](https://www.legislation.gov.uk/ukpga/2020/7/enacted/data.xml), [25 March 2020 XML](https://www.legislation.gov.uk/ukpga/2020/7/2020-03-25/data.xml) and [11 December 2026 XML](https://www.legislation.gov.uk/ukpga/2020/7/2026-12-11/data.xml). Their respective address counts are 4,966, 4,660 and 1,687. Every proposed positive has an original address and territorial support in the first-day publication. Appearance there alone cannot establish commencement. All 306 original addresses absent there lie under deferred provisions.

The [official print](https://www.legislation.gov.uk/ukpga/2020/7/pdfs/ukpga_20200007_en.pdf) at printed pp. 54–56 and 69–71 (PDF pages 64–66 and 79–81) agrees with all three editions for ss.87 and 100 after comparing lowercase letters and digits. Section 100(4)(k)–(u) and (5)(k)–(n) sit outside the respective subsections in the XML hierarchy. The print puts them unambiguously within those lists. The replay separates all 77 lettered clauses using the six printed territorial headings. Four normalised addresses around (k)–(n) each conflate two distinct provision identifiers. Their own rows stay open.

The express [section 100](https://www.legislation.gov.uk/ukpga/2020/7/section/100/enacted) territory controls. In 27 original subaddresses the inherited UK annotation is broader than a specific limb, such as s.77(3) which extends to Great Britain only. [The receipt](sources.json) lists these under `broad_annotations`. Schedule Parts are checked against the original paragraph lists. The links from ss.54 and 55 to Schedules 24 and 25 are also checked by the named Acts. Sections 100(1)(i)–(j) extend Schedules 21 and 22 across the UK even though individual rules can apply in particular countries. The optional Isle of Man extension under s.101 lies outside the four-territory denominator.

## Whole starts added

[Section 87](https://www.legislation.gov.uk/ukpga/2020/7/section/87/enacted) starts the Act on passing subject to its deferred list. Its subsections (3)–(10) govern consent, devolved powers and different areas or purposes. The model accepts facially operative instruments and their recitals. It makes no independent finding about constitutional competence or validity. The 590 recorded effects include 112 commencement stages reconciled by instrument, clause, target and day. Each of the five instruments had a complete, empty incoming changes search in the captured evidence.

| Day in 2020 | New starts | Authority and limit |
| --- | ---: | --- |
| 25 March | 10,856 | s.87(1), after removing all s.87(2) subjects |
| 26 March | 307 | [SI 361 reg.2](https://www.legislation.gov.uk/uksi/2020/361/regulation/2/made), ss.18, 19, 21 and Sch.13 immediately after making. The exact clock time is unknown. |
| 27 March | 26 | [WSI 366 reg.2](https://www.legislation.gov.uk/wsi/2020/366/regulation/2/made), Wales at 9 am, s.10 within Welsh scope and Sch.8 Part 1 plus paras.11–13 |
| 31 March | 105 | [SI 388](https://www.legislation.gov.uk/uksi/2020/388/made), England, s.15 and Sch.12 Part 1. Made at 3.30 pm on the appointed day. |
| 1 April | 95 | [WSI 366 reg.3](https://www.legislation.gov.uk/wsi/2020/366/regulation/3/made), Wales, s.15 and Sch.12 Part 2 |
| 2 April | 122 | [SR 58 art.2](https://www.legislation.gov.uk/nisr/2020/58/article/2/made), Northern Ireland, whole scopes only. Sch.11 paras.1–10, 19 and 22 qualify. Section 10(4) and Sch.11 para.20 have purpose limits. |
| 5 April | 33 | [SSI 121 reg.2](https://www.legislation.gov.uk/ssi/2020/121/regulation/2/made), Scotland, ss.16–17 |

The day projection makes no inference of operation at midnight. The separate 16 feed records labelled “Appointed day(s)” concern period definitions in [s.82(12)](https://www.legislation.gov.uk/ukpga/2020/7/section/82/enacted) and [s.83(7)](https://www.legislation.gov.uk/ukpga/2020/7/section/83/enacted). Both sections started on 25 March. Their business-tenancy protection period began on 26 March. Its later end dates remain outside the check.

The retained rows comprise 1,611 without whole appointment support for that address and territory, 56 mixed-extent parent rows, 16 colliding-address rows and 14 open rows from five later insertions. Six other territory rows for those insertions already had exclusions. Lack of a whole appointment here leaves the question open.

## Verification

Python pins the annual ledger and source manifests, verifies publication identities, reads and cross-checks the print, assigns address scopes and joins all 19,884 rows. The [Lean proof](Checked.lean) independently transcribes territorial and commencement rules. It checks all 902 weighted combinations representing the 17,749 open rows, their partition, the calendar projection into the existing lifecycle model and the separate tenancy boundary. It proves that only unresolved readings can change, exclusions require a known area that omits the territory, and deferred provisions cannot default to assent. Document authenticity, extraction, legal interpretation and grouping remain external inputs.

Run from the repository root with the project built, Poppler's `pdftotext` available and the pinned official captures cached. The first command checks source hashes, runs Lean and compares the four generated artifacts byte for byte before writing a separate replay. `--download` permits fetching missing official inputs under the shared request lock.

```sh
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.coronavirus_followup_2020 --expect --output .audit-cache/primary-cohorts/2020/coronavirus-followup/replay
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_coronavirus_followup_2020
```
