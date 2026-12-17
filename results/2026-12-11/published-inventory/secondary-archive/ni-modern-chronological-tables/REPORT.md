# Northern Ireland chronological tables, 2016–2023

Lean checked **2,321** catalogue registrations against the eight published annual tables in 62 proof files. It matched **2,319**. The tables record revocation for 299 matches and use italics without a classified ending for 120. The other 1,900 matches have no classified ending. The table publisher’s cutoff is 31 December 2023. [Coverage and proof receipts](coverage.json) · [Registration ledger and table notes](registrations-with-table-notes.json)

The reconciliation uses the statutory rule number before the separate commencement number in the 95 matched entries that display both. The proof files use the exact rule numbers and the parts of each note needed to check the status classification. The ledger retains the full notes.

## Two omitted headings

The official catalogue and original instruments establish two Northern Ireland Statutory Rules omitted as standalone entries from their annual tables. Lean checked each number against the complete key list for its catalogue year and the corresponding published table. [Source receipts](source-review.json) · [Lean proofs](MissingEntries.lean)

| Rule | Original instrument | Chronological table |
| --- | --- | --- |
| S.R. 2020 No. 70 | Regulation 1 brings it into operation on 25 April 2020. Regulation 2 applies the normal weekly earnings amendments to the specified statutory payments whose payment period starts on or after that day. [Original](https://www.legislation.gov.uk/nisr/2020/70/made) | The headings go from 69 to 71. [2020 table](https://www.legislation.gov.uk/changes/chron-tables/ni/98) |
| S.R. 2022 No. 303 | Regulation 1 brings it into operation on 1 January 2023. It amends S.R. 2022 No. 292, concerning fishing in marine protected areas. [Original](https://www.legislation.gov.uk/nisr/2022/303/made) | The entry for No. 292 identifies six changes made by No. 303. No. 303 has no heading of its own. [2022 table](https://www.legislation.gov.uk/changes/chron-tables/ni/100) · [Assembly scrutiny record](https://www.niassembly.gov.uk/assembly-business/committees/2022-2027/agriculture-environment-and-rural-affairs/minutes-of-proceedings/session-2023---2024/22-february-2024/) |

These are publication-table omissions. Establishing continuing application requires the operative text and later effects.

## Replay

```bash
lake build UKLaw.Interpretation.HistoricalRuleTables
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_chronological_tables \
  --years 2016 2023 \
  --catalogue results/2026-12-11/published-inventory/secondary-archive/2016-2019 \
  --catalogue results/2026-12-11/published-inventory/secondary-archive/2020-2023 \
  --snapshot .audit-cache/ni-chronological-tables/replay-2016-2023
```
