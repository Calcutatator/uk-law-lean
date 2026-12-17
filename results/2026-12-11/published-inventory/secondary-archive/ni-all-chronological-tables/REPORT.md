# Northern Ireland chronological table reconciliation

Lean checked **26,747 registrations** across the official S.R. and S.R. & O. catalogue for 1922–2023. The audit pinned all **101** years listed in the publisher's chronological tables, from 1923 through 2023. It found a table heading with the same year and number for **26,673** registrations. The 64 entries from 1922 lie before the publisher’s first table year. Ten other catalogue numbers lack a matching heading in a captured year. [Official chronological tables](https://www.legislation.gov.uk/changes/chron-tables/ni) · [Coverage and proof hashes](coverage.json) · [Joined records](registrations-with-table-notes.json)

| Publisher annotation | Registrations |
| --- | ---: |
| Revocation recorded | 11,752 |
| Spent | 2,287 |
| Expired | 523 |
| Italicised, with another or no ending label | 403 |
| Local label | 19 |
| No classified ending | 11,689 |
| Year present, number unmatched | 10 |
| Year outside the tables | 64 |

The table gives a source lead for **5,021 registrations** whose operative text had yet to be captured at catalogue reconciliation. The run checks year and number matches and the classification of the published annotations in **721 Lean files**. Determining the correct subject, the legal date and whether any effects survive still requires the original rule and its later authorities. [Example proof](proofs/Table2020.lean) · [Secondary catalogue baseline](../REPORT.md)

The original-source follow-up confirms four incorrect headings where the year and rule number match, including a health-and-safety rule shown under arable area payments. The original authority establishes the 2003 revocation and preserves recordkeeping duties. A further case follows a double registration through the Assembly and checks the resulting horse competition rules and transition dates in Lean. [Subject review and proof](subject-review/REPORT.md) · [Horse competition sources and proof](horse-competitions/REPORT.md)

The [recordkeeping review](recordkeeping/REPORT.md) cross-checks the earlier table entries against the regulations themselves. It identifies five revocations missing from the completed feeds and verifies a conditional example of a 40-year retention duty continuing through the 2003 transition.

## Replay

```bash
lake build UKLaw.Interpretation.HistoricalRuleTables
archive=results/2026-12-11/published-inventory/secondary-archive
set --
for cohort in "$archive"/[0-9][0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]; do
  if [ "${cohort##*/}" != 2024-2025 ]; then
    set -- "$@" --catalogue "$cohort"
  fi
done
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_chronological_tables \
  --years 1922 2023 "$@" --snapshot .audit-cache/ni-chronological-tables/replay-1922-2023
```
