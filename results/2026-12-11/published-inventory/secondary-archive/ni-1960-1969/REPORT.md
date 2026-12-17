# Northern Ireland chronological tables, 1960–1969

Lean compared **2,318** Northern Ireland statutory rule and order registrations with ten annual tables in 63 proof files. It matched **2,316** on year and rule number. The table entries include 1,422 revocation annotations, 415 marked spent and 56 marked expired. These are publication annotations. [Source coverage and proof receipts](coverage.json) · [Registration ledger and table notes](registrations-with-table-notes.json)

The two unpaired catalogue entries are the Baking Wages Regulation (No. 3) Order, 1963 No. 141, and the Road Vehicles (Period Licensing) Order, 1968 No. 107. The 1963 table cites No. 141 as the revoking authority for No. 72 and gives No. 142 for No. 73. The original No. 141 explicitly ends both No. 72 and No. 73. The original No. 142 names a different set, including No. 74. Lean checks both lists and the changeover day. The ordinary specified day was **8 August 1963**. Workers paid at intervals of seven days or less whose pay period did not start on that day used the beginning of their next pay period. [1963 table](https://www.legislation.gov.uk/changes/chron-tables/ni/41) · [Original No. 141, page 1](https://www.legislation.gov.uk/nisro/1963/141/pdfs/nisro_19630141_en.pdf#page=1) · [Original No. 142, page 1](https://www.legislation.gov.uk/nisro/1963/142/pdfs/nisro_19630142_en.pdf#page=1) · [Source checks](printed-orders.json) · [Lean proof](PrintedOrders.lean)

The 1968 table moves from No. 106 to No. 108. The print confirms No. 107 and substitutes **eight pounds** for **four pounds** in article 4(2) of the 1960 period licensing order. The print gives the making date as 1 May 1968. The review establishes the text and leaves the commencement rule open. [1968 table](https://www.legislation.gov.uk/changes/chron-tables/ni/46) · [Original No. 107, page 1](https://www.legislation.gov.uk/nisro/1968/107/pdfs/nisro_19680107_en.pdf#page=1)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_chronological_tables \
  --years 1960 1969 \
  --catalogue results/2026-12-11/published-inventory/secondary-archive/1960-1969 \
  --snapshot .audit-cache/secondary-catalogue/replay/ni-1960-1969
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_1960s_orders \
  --expect results/2026-12-11/published-inventory/secondary-archive/ni-1960-1969/printed-orders.json \
  --output .audit-cache/secondary-catalogue/replay/ni-1960s-prints
```
