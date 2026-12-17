# Original framework dates across all 91 registrations

Of **54,033 English provision addresses**, 27,168 have a calendar start for the statutory framework from an enacted rule or a statutory default. This is the first step before matching commencement orders. An address still open here may already have commenced under a later appointment. A start date alone cannot establish that the wording survives, applies to a particular person or applies in a particular territory.

| Original texts | Enacted clause | Default | Instant unknown | Other open | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| [33 public general Acts](../westminster-timing/REPORT.md) | 3,584 | 107 | 30 | 9,175 | 12,896 |
| [Tax rewrites and supply](../tax-rewrites/REPORT.md) | 18,482 | 163 | 0 | 4 | 18,649 |
| [Three Finance Acts](../finance-timing/README.md) | 6 | 2,188 | 0 | 443 | 2,637 |
| [Local Acts](../street-trading/REPORT.md) | 0 | 248 | 0 | 0 | 248 |
| [Scottish Acts](../scottish-timing/README.md) | 1,014 | 160 | 0 | 13,746 | 14,920 |
| [NI non-Budget Acts](../ni-timing/REPORT.md) | 584 | 43 | 0 | 1,789 | 2,416 |
| [NI Budget Acts](../ni-budget/REPORT.md) | 0 | 94 | 0 | 0 | 94 |
| [Church Measures](../church-appointments/REPORT.md) | 0 | 0 | 0 | 103 | 103 |
| [Welsh Measures](../welsh-timing/README.md) | 495 | 0 | 0 | 1,575 | 2,070 |
| **Total** | **24,165** | **3,003** | **30** | **26,835** | **54,033** |

## Boundaries

* The [immediate start on passing in chapter 2](https://www.legislation.gov.uk/ukpga/2010/2/section/3/enacted) leaves the precise instant open. Using the start of the day would change the rule.
* NI chapter 8 began on 26 March 2010. The conditions for the relevant financial powers were satisfied from 12 April. Local Acts 2 and 3 have a separate continuing resolution condition. These distinctions survive the calendar classification.
* The Scottish body review distinguishes subsections of sections 55 and 31 where their starts differ. The reader also takes whole-Act scopes and the express date for [Act 11 Schedule 3 paragraph 20](https://www.legislation.gov.uk/asp/2010/11/section/31/enacted). It leaves the limited insertion in Schedule 2 paragraph 14 open. A rule for part of a paragraph cannot date the whole.
* The 18 original addresses with multiple occurrences each count once. The receipt gives the multiplicity. Later insertions have no original address here. The eight Welsh originals contribute a single set of English addresses.

## How to verify

The [reader](../../../../audit/original_scope_2010.py) reopens all original XML, checks the hashes of the individual scope reviews and matches whole components of each canonical path. It rejects competing roots, unused roots and a change to the totals of any contributing address review. The binding number in a band selects the rule in that Act's list. A null selects the unbound category. The positions are zero-based, with the upper limit excluded.

The [general theorem](../../../../UKLaw/Interpretation/OriginalScope.lean) proves that a valid list of intervals assigns each position in range exactly once and assigns no position beyond it. The [91 proofs and totals](Checked.lean) verify these conditions for the generated lists. Source interpretation, XML extraction, path ordering and mapping roots to positions are external to Lean. The [receipt](coverage.json) records the source hashes, ordered path hashes and binding lists.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.original_scope_2010 --expect results/2026-12-11/primary-2010/original-scope --output .audit-cache/replay-original-scope-2010
~~~
