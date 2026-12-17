# Commencement by territory after reading commencement instrument clauses

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

On the 11 December 2026 snapshot the new studies resolve **116,896** previously open combinations of an address and a territory. Across all reviews, 515,124 such questions have been resolved. There are 732,532 still open. These are historical start and extent questions. Neither a date nor an absence of flagged later effects establishes present legal force.

## Changes since the [earlier comparison](../territory-reopenings/REPORT.md)

| Study | New exact starts | New upper bounds | New exclusions | Still open in these Acts |
| --- | ---: | ---: | ---: | ---: |
| [Commencement instrument clauses](../order-clauses/REPORT.md) | 17,014 | 72,918 | 0 | 334,299 |
| [Provisions with no start day appointed](../unstarted-provisions/REPORT.md) | 0 | 0 | 0 | 29,248 |
| [Limits on the devolved legislatures](../legislature-extent/REPORT.md) | 0 | 0 | 17,803 | 71,829 |

The English, Welsh, Scottish and Northern Irish results are counted separately. A provision that started in stages may have a latest possible date for whole commencement without a known exact date. An exclusion says the published extent omits that territory. A future date does not settle the earlier position.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
| Exact whole start | 783,900 | +17,014 | 800,914 |
| Wholly started by a date | 202,886 | +72,918 | 275,804 |
| Future date | 5,388 | +9,161 | 14,549 |
| Outside published extent | 906,838 | +17,803 | 924,641 |
| Open | 849,428 | -116,896 | 732,532 |

## How many addresses have an answer?

Of **687,110 addresses in 1,097 primary registrations from 2010–2025**, 387,845 have no open territory. 299,265 still have at least one open result across 813 registrations. 385,390 have evidence of a past start somewhere, including 6,899 still open elsewhere. 1,010 require different historical start dates across territories. Each address represents a source record. A section and its subsections, earlier versions and renamed addresses may overlap.

| Open territories | Addresses |
| ---: | ---: |
| 0 | 387,845 |
| 1 | 91,310 |
| 2 | 87,298 |
| 3 | 16,002 |
| 4 | 104,655 |

The [batch reader](../../../audit/territory_orders.py) reuses the [earlier reconciliation](../../../audit/territory_extensions.py). It requires a unique earlier open result, the same Act, territory, edition and extent reading, and a matching annual ledger. It preserves the annual warning about later effects on every dated result. It rejects overlaps and checks the aggregate against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) checks when the supplied constraints permit a common date. The generated examples cover 2,742 distinct combinations, their multiplicities and the transitions above. Python supplies the source mappings, calendar ordinals and grouping.

[Data format and earlier methodology](../territory-profiles/REPORT.md) · [Review hashes](../../../audit/territory_orders.json)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_orders --expect results/2026-12-11/territory-orders --output .audit-cache/territory-orders
~~~
