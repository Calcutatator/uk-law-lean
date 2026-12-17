# Commencement by territory after four further studies

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

On the 11 December 2026 snapshot the new studies resolve **62,477** previously open combinations of an address and a territory. Across all reviews, 336,374 such questions have been resolved. There are 824,330 still open. These are historical start and extent questions. Neither a date nor an absence of flagged later effects establishes present legal force.

## Changes since the [earlier comparison](../territory-profiles/REPORT.md)

| Study | New exact starts | New upper bounds | New exclusions | Still open in these Acts |
| --- | ---: | ---: | ---: | ---: |
| [High Speed Rail Acts](../high-speed-rail/REPORT.md) | 11,508 | 0 | 0 | 0 |
| [Cross-border trade](../primary-2018/cross-border-trade/REPORT.md) | 3,612 | 10,984 | 0 | 120 |
| [Energy Act](../primary-2023/energy/REPORT.md) | 15,768 | 538 | 9 | 378 |
| [Digital markets and consumers](../primary-2024/digital-markets/REPORT.md) | 960 | 18,482 | 616 | 3,018 |

The English, Welsh, Scottish and Northern Irish results are counted separately. A provision that started in stages may have a latest possible date for whole commencement without a known exact date. An exclusion says the published extent omits that territory. A future date does not settle the earlier position.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
| Exact whole start | 770,279 | +31,848 | 802,127 |
| Wholly started by a date | 179,767 | +30,004 | 209,771 |
| Future date | 5,388 | +0 | 5,388 |
| Outside published extent | 906,199 | +625 | 906,824 |
| Open | 886,807 | -62,477 | 824,330 |

## How many addresses have an answer?

Of **687,110 addresses in 1,097 primary registrations from 2010–2025**, 350,603 have no open territory. 336,507 still have at least one open result across 813 registrations. 352,455 have evidence of a past start somewhere, including 5,050 still open elsewhere. 1,101 require different historical start dates across territories. Each address represents a source record. A section and its subsections, earlier versions and renamed addresses may overlap.

| Open territories | Addresses |
| ---: | ---: |
| 0 | 350,603 |
| 1 | 110,498 |
| 2 | 86,537 |
| 3 | 17,130 |
| 4 | 122,342 |

The [reader](../../../audit/territory_extensions.py) requires a unique earlier open result, the same Act, territory, edition and extent reading, and a matching annual ledger. It preserves the annual warning about later effects on every dated result. It rejects overlaps and checks the aggregate against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) checks when the supplied constraints permit a common date. The generated examples cover 2,396 distinct combinations, their multiplicities and the transitions above. Python supplies the source mappings, calendar ordinals and grouping.

[Data format and earlier methodology](../territory-profiles/REPORT.md) · [Review hashes](../../../audit/territory_extensions.json)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_extensions --expect results/2026-12-11/territory-extensions --output .audit-cache/territory-extensions
~~~
