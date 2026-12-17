# Commencement by territory after the enterprise, finance and financial markets reviews

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

On the 11 December 2026 snapshot the new studies resolve **34,754** previously open combinations of an address and a territory. Across all reviews, 371,128 such questions have been resolved. There are 789,576 still open. These are historical start and extent questions. Neither a date nor an absence of flagged later effects establishes present legal force.

## Changes since the [earlier comparison](../territory-extensions/REPORT.md)

| Study | New exact starts | New upper bounds | New exclusions | Still open in these Acts |
| --- | ---: | ---: | ---: | ---: |
| [Enterprise reform](../primary-2013/enterprise-reform/REPORT.md) | 589 | 11,058 | 14 | 491 |
| [Finance (No. 2) Act 2017](../primary-2017/finance-no2/REPORT.md) | 5,340 | 4,788 | 0 | 1,120 |
| [Financial services and markets](../primary-2023/financial-markets/REPORT.md) | 12,753 | 212 | 0 | 492 |

The English, Welsh, Scottish and Northern Irish results are counted separately. A provision that started in stages may have a latest possible date for whole commencement without a known exact date. An exclusion says the published extent omits that territory. A future date does not settle the earlier position.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
| Exact whole start | 802,127 | +18,682 | 820,809 |
| Wholly started by a date | 209,771 | +16,058 | 225,829 |
| Future date | 5,388 | +0 | 5,388 |
| Outside published extent | 906,824 | +14 | 906,838 |
| Open | 824,330 | -34,754 | 789,576 |

## How many addresses have an answer?

Of **687,110 addresses in 1,097 primary registrations from 2010–2025**, 359,944 have no open territory. 327,166 still have at least one open result across 813 registrations. 361,799 have evidence of a past start somewhere, including 5,053 still open elsewhere. 1,101 require different historical start dates across territories. Each address represents a source record. A section and its subsections, earlier versions and renamed addresses may overlap.

| Open territories | Addresses |
| ---: | ---: |
| 0 | 359,944 |
| 1 | 110,176 |
| 2 | 86,019 |
| 3 | 16,522 |
| 4 | 114,449 |

The [reader](../../../audit/territory_extensions.py) requires a unique earlier open result, the same Act, territory, edition and extent reading, and a matching annual ledger. It preserves the annual warning about later effects on every dated result. It rejects overlaps and checks the aggregate against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) checks when the supplied constraints permit a common date. The generated examples cover 2,422 distinct combinations, their multiplicities and the transitions above. Python supplies the source mappings, calendar ordinals and grouping.

[Data format and earlier methodology](../territory-profiles/REPORT.md) · [Review hashes](../../../audit/territory_decisions.json)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_extensions --latest --expect results/2026-12-11/territory-decisions --output .audit-cache/territory-decisions
~~~
