# Commencement by territory after the investigatory powers, national security and online safety reviews

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

On the 11 December 2026 snapshot the new studies resolve **27,100** previously open combinations of an address and a territory. Across all reviews, 398,228 such questions have been resolved. There are 762,476 still open. These are historical start and extent questions. Neither a date nor an absence of flagged later effects establishes present legal force.

## Changes since the [earlier comparison](../territory-decisions/REPORT.md)

| Study | New exact starts | New upper bounds | New exclusions | Still open in these Acts |
| --- | ---: | ---: | ---: | ---: |
| [Investigatory Powers Act 2016](../primary-2016/investigatory-powers/REPORT.md) | 9,628 | 460 | 0 | 4,892 |
| [National Security Act 2023](../primary-2023/national-security/REPORT.md) | 9,600 | 8 | 0 | 484 |
| [Online Safety Act 2023](../primary-2023/online-safety/REPORT.md) | 6,916 | 488 | 0 | 2,064 |

The English, Welsh, Scottish and Northern Irish results are counted separately. A provision that started in stages may have a latest possible date for whole commencement without a known exact date. An exclusion says the published extent omits that territory. A future date does not settle the earlier position.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
| Exact whole start | 820,809 | +26,144 | 846,953 |
| Wholly started by a date | 225,829 | +956 | 226,785 |
| Future date | 5,388 | +0 | 5,388 |
| Outside published extent | 906,838 | +0 | 906,838 |
| Open | 789,576 | -27,100 | 762,476 |

## How many addresses have an answer?

Of **687,110 addresses in 1,097 primary registrations from 2010–2025**, 366,717 have no open territory. 320,393 still have at least one open result across 813 registrations. 368,580 have evidence of a past start somewhere, including 5,061 still open elsewhere. 1,101 require different historical start dates across territories. Each address represents a source record. A section and its subsections, earlier versions and renamed addresses may overlap.

| Open territories | Addresses |
| ---: | ---: |
| 0 | 366,717 |
| 1 | 110,176 |
| 2 | 86,019 |
| 3 | 16,530 |
| 4 | 107,668 |

The [batch reader](../../../audit/territory_reviews.py) reuses the [earlier reconciliation](../../../audit/territory_extensions.py). It requires a unique earlier open result, the same Act, territory, edition and extent reading, and a matching annual ledger. It preserves the annual warning about later effects on every dated result. It rejects overlaps and checks the aggregate against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) checks when the supplied constraints permit a common date. The generated examples cover 2,442 distinct combinations, their multiplicities and the transitions above. Python supplies the source mappings, calendar ordinals and grouping.

[Data format and earlier methodology](../territory-profiles/REPORT.md) · [Review hashes](../../../audit/territory_reviews.json)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_reviews --expect results/2026-12-11/territory-reviews --output .audit-cache/territory-reviews
~~~
