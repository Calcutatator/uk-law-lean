# A second check on potentially surviving wording

The 2011 [annual assessment](../REPORT.md) found 5,677 address and territory pairs with a supported historical start and no applicable ending identified by its first pass. We checked every one again. **4,193 pairs have matching extracted passages in both editions** after the additional checks below. That is a comparison of two snapshots. Even identical passages could have changed in between or become inapplicable.

| First reason to withhold a match, in check order | Pairs |
| --- | ---: |
| A change overlaps the address or lacks a resolved target when geographic filters are removed | 120 |
| The dated XML has a date restriction that excludes the review date | 64 |
| One or both passages are unavailable or the address cannot be matched unambiguously | 581 |
| Extracted passage blocks differ | 719 |
| Matching extracted blocks with none of the preceding flags | 4,193 |
| **Total** | **5,677** |

The first pass uses the intersection of recorded geographic restrictions when screening changes. Extent describes where a provision forms part of the law. Application describes which circumstances it governs. A Wales-only application field can therefore hide a change from the English rows for a provision extending to England and Wales. The second pass disregards all such filters. It can flag changes that ultimately prove irrelevant.

The 120 include 38 English rows in [sections 26–30 of the Education (Wales) Measure](https://www.legislation.gov.uk/mwa/2011/7/section/26) and 82 in the Education Act. In the 38 Welsh Measure rows the dated XML shows five omissions and lacks the other 33 addresses. The [bilingual omission review](../measure-omission/REPORT.md) confirms the 38 addresses were omitted on 1 October 2013, subject to specific savings. The 64 date restrictions concern the [Safety on Learner Transport Measure](../REPORT.md#comparing-the-welsh-texts). All 102 pairs without a displayed passage fail the second check.

The [reader](../../../../audit/continuity_2011.py) checks original and dated hashes, one row per territory, overlapping or unresolved changes and the displayed reading. It compares the ordered blocks that the text reader assigns directly to the address. It requires the same nonempty identifier and a single non-alternate variant on each side. It does not recursively compare every descendant of a heading. Formatting and XML segmentation can change the extracted blocks. A difference does not establish an amendment or a drafting error.

The [comparison of complete XML elements](../block-comparison/README.md) accounts for all 719 different rows through spacing, typography, block boundaries and placement of text in the XML. It also finds 28 of the 4,193 matching rows where the wider XML differs in list labels or a table heading. The initial result describes only the directly extracted passage blocks.

The [Lean model](../../../../UKLaw/Interpretation/Continuity.lean) proves that a match requires every test to pass. The [generated checks](Checked.lean) verify the distinct decisions and their counts. Text extraction, the identity of the source and the linking of effects to addresses are external inputs. [Per-pair ledger](pairs.jsonl.gz) · [Receipt](coverage.json)

Replay with the cached sources from the repository root.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.continuity_2011 --expect results/2026-12-11/primary-2011/continuity --output .audit-cache/replay-continuity-2011
~~~
