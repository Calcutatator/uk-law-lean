# Historical primary legislation catalogue audit

The 11 December 2026 run reconciled the **37,684 registrations** returned by the official primary legislation feed for 1200–1962. It followed all 76 pages and matched the counts advertised by the publisher for each series. The run preserves the publisher's identifiers, including 37,404 regnal identifiers, three Scottish session identifiers and 277 calendar-year identifiers. The combined receipt adds these records to the 8,241 previously reconciled listings. Lean checks the evidence classifications and counts for all **45,925 registrations** in the combined run. [Official feed](https://www.legislation.gov.uk/primary/1200-1962/data.feed?results-count=500&sort=created) · [Earlier catalogue check](../expanded/REPORT.md) · [Coverage receipt](coverage.json) · [Lean witnesses](Verified.lean)

## Text evidence for the 1200–1962 listings

The feed advertised the following strongest matching edition link for each registration. The ledger retains the individual links and the source page hashes. [Registration ledger](registrations.jsonl)

| Strongest matching edition link | Registrations |
| --- | ---: |
| Dated XML edition | 2,083 |
| Other whole XML edition | 632 |
| Original print PDF | 34,961 |
| No link with a matching identifier | 8 |

Eighteen entries have a link whose address differs from the catalogue identifier. All eight entries in the last row advertise an original PDF under a calendar-year address. The ledger retains those addresses for checking against the regnal registrations.

The screened corpus contains text for **5,985** of these registrations, including **3,145** with a row for a named division such as a section or schedule. The remaining **31,699** have neither a screened row nor captured official XML in this run. Of those, 31,693 have an original print link with the same identifier. The link classifications measure what the publisher advertises. The separate text classifications measure what was acquired. [Gap register](without-screened-text.csv) · [National Archives guide to its holdings](https://legislation.github.io/data-documentation/what-we-have.html)

## Dated XML after repeal

The catalogue advertises a 1 December 1994 XML edition of the Shops (Airports) Act 1962. The service also returns a whole XML edition dated 11 December 2026 with the short-title wording and a note recording the repeal. Schedule 17 to the Deregulation and Contracting Out Act 1994 repealed the whole Act. Articles 2 and 3(e)(ii) of S.I. 1994/3037 brought the entry into force on **1 December 1994**. An inventory of provisions in force needs the operative legislation, dates, territorial scope and applicable savings. [1994 XML edition](https://www.legislation.gov.uk/ukpga/Eliz2/10-11/35/1994-12-01/data.xml) · [2026 XML edition](https://www.legislation.gov.uk/ukpga/Eliz2/10-11/35/2026-12-11/data.xml) · [Repeal schedule](https://www.legislation.gov.uk/ukpga/1994/40/schedule/17/enacted/data.xml) · [Commencement order](https://www.legislation.gov.uk/uksi/1994/3037/made)

## Replay

Run from the repository root with the archived feed pages, XML captures and screened corpus listed in the coverage receipt. The replay checks independent batches in parallel and writes the combined Lean file.

```bash
inventory=results/2026-12-11/published-inventory/historical
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.published_inventory \
  --expect "$inventory/coverage.json" \
  --output .audit-cache/catalogue-2026-12-11/historical-replay
```
