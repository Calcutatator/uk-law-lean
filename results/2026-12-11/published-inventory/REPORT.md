# Published legislation and text coverage

On 11 December 2026, we reconciled **4,685 registrations** from 40 complete annual listings on legislation.gov.uk against the December audit corpus and cached official XML. Lean checked the distinct ordered identifiers, evidence classifications and counts in 55 proof batches. [Proofs](Verified.lean) · [Coverage and source hashes](coverage.json) · [Item-level ledger](registrations.jsonl)

The [expanded catalogue check](expanded/REPORT.md) includes the 1963–1987 annual primary listings and the separate Northern Ireland Orders in Council listing. It verifies text coverage for 8,241 registrations.

| Captured official listing | Registered items | At least one record screened | No record screened |
| --- | ---: | ---: | ---: |
| Annual primary listings, 1988–2026 | 2,666 | 2,663 | 3 |
| Annual secondary listing, 2026 | 2,019 | 1,792 | 227 |
| Combined | 4,685 | 4,455 | 230 |

These are publication cohorts. The primary listings include Westminster Acts, devolved primary legislation and Church Measures. Northern Ireland Orders in Council are listed in a separate series and are outside this run. The secondary cohort covers only 2026 to the capture date. [Official lists and filters](https://legislation.github.io/data-documentation/api/search.html) · [Holdings by series](https://legislation.github.io/data-documentation/what-we-have.html)

## What we have for each item

| Strongest recorded source | Primary | Secondary |
| --- | ---: | ---: |
| Whole revised XML dated 11 December | 8 | 1 |
| Other whole official XML, including original editions | 229 | 13 |
| Screened rows at a named division | 2,062 | 456 |
| Screened item text only | 364 | 1,323 |
| No text in the checked corpus or XML cache | 3 | 226 |

Each item appears once in this table. A division may be a section, article, regulation, rule, schedule, part, chapter or annex. The presence of a row at that level establishes some text coverage. Verifying every provision would require checking each division and edition. One item with no screened rows already had other whole official XML in the cache. [Items without screened rows](without-screened-text.csv)

The [recovery follow-up](recovered-text/REPORT.md) locates source copies for all 230 registrations that lacked screened text. It checks commencement readings for the recovered secondary instruments and documents legal effects from selected provisions. Those sources are recorded separately from the baseline table above.

The 2026 secondary listing includes the Greater Cambridge Development Corporation (Establishment) Order 2026 under its ISBN, `9780348283952`. Its entry has no SI number. The corpus contains item text for the order. The official as-made text and Parliament’s procedure history establish that it came into force on 23 July 2026 after approval by both Houses. [Official order](https://www.legislation.gov.uk/uksi/2026/9780348283952/made/data.xht) · [Parliament’s procedure history](https://api.parliament.uk/procedure/WorkPackages/7926)

## Three original local Act prints recovered

The three primary entries without screened text had official original PDF links in their enacted XML. We recovered all three scans, checked the cover titles and chapters, and verified the files and page counts. The scans total 130 pages and have no embedded text. This recovery is separate from the screened corpus and does not establish which provisions remain in force. [Original print receipts](original-local-acts.json)

| Act | Official original | Pages |
| --- | --- | ---: |
| Whitchurch Bridge Act 1988 | [Print](https://www.legislation.gov.uk/ukla/1988/6/pdfs/ukla_19880006_en.pdf) | 9 |
| South Yorkshire Light Rail Transit Act 1988 | [Print](https://www.legislation.gov.uk/ukla/1988/27/pdfs/ukla_19880027_en.pdf) | 69 |
| River Tees Barrage and Crossing Act 1990 | [Print](https://www.legislation.gov.uk/ukla/1990/19/pdfs/ukla_19900019_en.pdf) | 52 |

Later instruments can change scanned Acts even when the official page has only an original print. For example, article 4 of the [Tinsley Chord Order 2015](https://www.legislation.gov.uk/uksi/2015/1876/pdfs/uksi_20151876_en.pdf#page=3) repeals section 9(5)(b) of the South Yorkshire Act and incorporates relevant provisions of Part II. The [official changes feed](https://www.legislation.gov.uk/changes/affected/ukla/1988/27/data.feed?results-count=50) records four effects. Its editorial status marks each as unapplied to the published text.

## Limits and replay

The overall official catalogue reports 20,171 UK local Acts, compared with 5,270 identifiers for that series in the staged local catalogue. The respective figures are 17,561 and 13,148 for UK Public General Acts, and 109,599 and 103,328 for UK statutory instruments. These are aggregate comparisons across dates and editions. Only the annual cohorts above were matched item by item. The separately captured [OpenLegislation index](https://openlegislation.uk/browse.json) is derived from the same official source. [Official catalogue facets](https://www.legislation.gov.uk/all/data.feed?results-count=1)

An anonymous query to the official linked-data endpoint returned HTTP 401 with an invitation-only authentication realm. The work reported here used public feeds and existing local text. The receipt leaves the number of provisions in force unset. Establishing that number requires evidence of commencement, later changes, expiry, territorial application and any conditions that continue to apply. This pass did not add confirmed defects. [Linked-data documentation](https://legislation.github.io/data-documentation/api/linked-data.html) · [Main defect audit](../REPORT.md)

From the repository root, with the archived corpus and matched official captures available locally, replay the coverage receipt and regenerate the Lean checks. The print replay also requires `pdfinfo` and `pdftotext`.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.published_inventory \
  --expect results/2026-12-11/published-inventory/coverage.json \
  --output .audit-cache/catalogue-2026-12-11/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.local_act_prints \
  --expect results/2026-12-11/published-inventory/original-local-acts.json \
  --output .audit-cache/catalogue-2026-12-11/replay/original-local-acts.json
```
