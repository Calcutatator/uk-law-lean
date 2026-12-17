# Territorial review of the 2009 legislation

The [56 registrations](../REPORT.md) have 66,295 distinct English provision addresses across the
original and 11 December 2026 editions. Each is paired with all four territories, including where the
answer is outside the recorded extent. Of **265,180 pairs**, **135,278** have a historical date or
upper bound under the reviewed scope and **80,347** remain unresolved. The endpoints and the
start of the original text do not establish the present legal effect of later wording.

| Reading | England | Wales | Scotland | Northern Ireland | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Exact historical day | 30,131 | 30,129 | 25,531 | 23,109 | 108,900 |
| Whole address started by the given day | 6,853 | 6,853 | 6,433 | 6,239 | 26,378 |
| Expressly never commenced | 14 | 14 | 14 | 14 | 56 |
| Outside the recorded extent | 6,639 | 6,847 | 16,221 | 19,792 | 49,499 |
| Missing or conflicting extent | 3,478 | 3,478 | 3,593 | 4,130 | 14,679 |
| Identifier or variant needs review | 37 | 37 | 15 | 16 | 105 |
| Only in the dated English edition | 13,448 | 13,426 | 11,735 | 10,572 | 49,181 |
| Church appointments without a complete changes search | 184 | 0 | 0 | 0 | 184 |
| No whole start established | 5,511 | 5,511 | 2,753 | 2,423 | 16,198 |
| **Total** | **66,295** | **66,295** | **66,295** | **66,295** | **265,180** |

## What a date means

This is a projection of [original timing](../original-timing/REPORT.md) onto recorded extent.
The default evidence is the territory label in the dated edition. Where the address is absent,
[historical evidence](../historical-extent/REPORT.md) supplies scope for 4,405 original-only
addresses. The review holds 767 specific address and territory combinations open where the
two scopes differ. Other changes in extent, application, purpose or locality may still need review.
A Welsh Measure can extend to England and Wales and operate only in relation to Wales.
The [language comparison](../REPORT.md#coverage-of-the-editions) keeps Welsh-only differences separate.

A later-only address receives no date from its parent. The review also withholds dates for ambiguous
or changed identifiers and Church appointments supported only by the instruments as made.
The 14 original addresses expressly recorded as never commenced are counted by territory only
when scope and identity permit. A shared identifier can still have been reused.
Each date concerns the original address, including any earlier or phased appointments identified in the
underlying study. A later text's own start needs its own authority.

## What survives the later checks

The [changes review](../effects/REPORT.md) contains 4,892 commencement records and
8,223 other records. The latter include 9 whose stages all fall after the
snapshot. For the rest the reader flags changes at an address, its ancestors and its descendants.
The 1,264 records with no usable target cause a flag across the registration.
It retains a flag across all territories even when the change may apply in only one.
This precaution and the separate categories above make the figures distinct from the
[2010–2025 assessment](../../primary-followups/REPORT.md).

| Check on pairs with dates | Pairs |
| --- | ---: |
| Potential later effect needs review | 133,178 |
| Dated wording absent or not plainly displayed | 2 |
| Full element needs an identity or variant check | 0 |
| Full element differs | 638 |
| Full element matches | 1,460 |
| **Dated pairs** | **135,278** |

The last three rows come from **1,295 distinct addresses**. At 853 of them the complete
provision element matches at both dates. The [comparison](../../../../audit/continuity_blocks_2010.py)
checks identifiers, structural elements, text runs, inserted blocks, tables and punctuation.
It disregards specified machine attributes and structural indentation. A matching provision may be
spent, saved for particular cases, affected by case law or subject to a change outside this check.
There is no count of law currently in force.

Of the 442 differing elements, 24 have character differences even
after a diagnostic comparison ignoring whitespace and standardising quotation marks.
The others differ in structure, attributes, text boundaries, spacing or quotation marks.
All remain in the differing group. The [case notes](../REPORT.md#edition-differences)
explain why one address missing in the dated index does not establish repeal.

## Evidence and reproduction

[Address evidence](addresses.jsonl.gz) links the editions and the [later effects](effects.jsonl.gz) by official
effect key. The [receipt](coverage.json) records unallocated effects by registration.
The [territory ledger](territories.jsonl.gz) records every pair. The [full-element comparisons](comparisons.jsonl.gz)
contain both source fingerprints and diagnostic reasons. The [reader](../../../../audit/territory_2009.py)
checks identity and coverage. [Lean](Checked.lean) checks the conditional rules for every distinct combination
of inputs with its multiplicity. The XML parsing, linkage, source readings, scope labels and allocation
of rows to those combinations are outside the kernel.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_2009 --expect results/2026-12-11/primary-2009/territory-review
~~~
