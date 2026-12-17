# Northern Ireland chronological tables, 1948–1959

Lean matched all **2,251** Northern Ireland statutory rule and order registrations in the catalogue cohort against the twelve annual tables. The comparison checks the year, rule number and publication annotation in 62 proof files. [Coverage and proof receipts](coverage.json) · [Registration ledger and table notes](registrations-with-table-notes.json)

| Publication annotation | Registrations |
| --- | ---: |
| Revocation recorded | 1,399 |
| Spent | 504 |
| Expired | 140 |
| Italicised without a classified ending | 25 |
| Local | 1 |
| No classified ending | 182 |

The annual annotations give leads for checking the original instruments, their operative dates and any continuing savings. [Publisher’s scope](https://www.legislation.gov.uk/changes/chron-tables/ni/intro)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_chronological_tables \
  --years 1948 1959 \
  --catalogue results/2026-12-11/published-inventory/secondary-archive/1948-1959 \
  --snapshot .audit-cache/secondary-catalogue/replay/ni-1948-1959
```
