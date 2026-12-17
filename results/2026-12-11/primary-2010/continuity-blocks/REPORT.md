# Whole-provision comparison for the 2010 cohort

Of the **7,056 provision and territory pairs** whose directly extracted passages
matched in the [earlier comparison](../continuity/README.md), **3,938** pass the
stricter test below. This covers 2,457 distinct addresses across 35 entries.
An address can contribute up to four pairs. Parent and nested provisions can overlap.

| Result | Distinct addresses | Territory pairs |
|---|---:|---:|
| Matching structured text | 1,440 | 3,938 |
| Different structured text | 997 | 3,046 |
| Withheld for review | 20 | 72 |

## Worked example

[Financial Services Act 2010 Schedule 2 paragraph 32 as enacted](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/paragraph/32/enacted)
and the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/paragraph/32/2026-12-11) both say “After section 425 insert—”.
That was the entire passage compared by the earlier check. In the original XML the
following amendment block contains two numbered sections, **425A and 425B**.
The dated block contains **425A** alone. The comparison therefore changes for all
four territories. The [trace](trace.json) records both sequences, text blocks, hashes
and source addresses. The finding concerns the versions of the amending paragraph.
It does not establish what happened to section 425B in the amended Act.

## Comparison rules

The [address ledger](addresses.jsonl.gz) binds the original comparison digest and
all selected territories to each address. The reader rechecks both official sources
offline and reproduces the earlier direct passage digest before comparing the whole
element. The earlier cohort and its classifications remain unchanged.

* The same unique provision URI and XML identifier must locate the element in each
  edition. Links referring to a provision cannot serve as its definition. A missing,
  multiple or inconsistent identifier blocks a match. Alternate versions and partial
  references at, above or within the element are held for review. These account for
  8 and 64 pairs respectively.
* The ordered comparison retains all descendant elements, text, inline boundaries,
  child tails, labels, punctuation, numbering and layout attributes. It includes
  1,189 pairs with amendment blocks and 45 with table cells.
  The selected element's own tail and sibling headings belong outside that element.
  External targets are not followed. Identifiers, link targets, editorial dates,
  extent attributes and power annotations are outside text equality.
* The main comparison ignores newline-only indentation between structural elements
  unless XML space preservation applies. It keeps inline whitespace and punctuation.
  The stricter literal comparison including indentation gave **0**
  identical pairs. Source digests cover the original bytes.

## Diagnostic breakdown

These diagnostics cover all selected pairs, including the review group. They describe
the first equality obtained by relaxing the test. They never upgrade a result.

| Diagnostic | Pairs |
|---|---:|
| Same structured text | 3,938 |
| Same ordered text runs with structural or attribute differences | 787 |
| Equal only after joining text runs | 966 |
| Equal after also stripping all whitespace | 1,101 |
| Equal after also folding straight and curly quotes | 248 |
| Other character differences | 16 |

The last group contains 7 addresses. Changes in list numbering and table
representation can produce character differences. No statutory defect follows from
this comparison alone.

| Original | Revised | Pairs | XML element counts before and after |
|---|---|---:|---|
| [`asp/2010/18/section/11/5`](https://www.legislation.gov.uk/asp/2010/18/section/11/5/enacted) | [Dated](https://www.legislation.gov.uk/asp/2010/18/section/11/5/2026-12-11) | 1 | Number elements 1 → 3, List items 4 → 0 |
| [`nia/2010/14/schedule/2/paragraph/5`](https://www.legislation.gov.uk/nia/2010/14/schedule/2/paragraph/5/enacted) | [Dated](https://www.legislation.gov.uk/nia/2010/14/schedule/2/paragraph/5/2026-12-11) | 1 | Dash cells 6 → 0 |
| [`nia/2010/16/schedule/paragraph/4/12`](https://www.legislation.gov.uk/nia/2010/16/schedule/paragraph/4/12/enacted) | [Dated](https://www.legislation.gov.uk/nia/2010/16/schedule/paragraph/4/12/2026-12-11) | 1 | List items 1 → 0, Amendment blocks 2 → 0, Inline amendments 0 → 2 |
| [`nia/2010/16/schedule/paragraph/4/15`](https://www.legislation.gov.uk/nia/2010/16/schedule/paragraph/4/15/enacted) | [Dated](https://www.legislation.gov.uk/nia/2010/16/schedule/paragraph/4/15/2026-12-11) | 1 | Number elements 3 → 25, Inline amendments 0 → 1, Table cells 66 → 44 |
| [`ukpga/2010/24/section/43/2`](https://www.legislation.gov.uk/ukpga/2010/24/section/43/2/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2010/24/section/43/2/2026-12-11) | 4 | Number elements 1 → 5, List items 8 → 0 |
| [`ukpga/2010/28/schedule/2/paragraph/32`](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/paragraph/32/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/paragraph/32/2026-12-11) | 4 | Number elements 19 → 16 |
| [`ukpga/2010/28/section/21/6`](https://www.legislation.gov.uk/ukpga/2010/28/section/21/6/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2010/28/section/21/6/2026-12-11) | 4 | Number elements 1 → 3, List items 2 → 0 |

## Verification boundary

The [receipt](coverage.json) pins inputs, outputs and the code used. Python parses XML,
compares event sequences and reconciles every territory. The [Lean checks](Checked.lean)
prove the guard for equality, check the decision on each pair of structured digests,
reconcile the grouped totals and compare the inserted section numbers in the worked
example. They rely on the extracted data.
Two matching snapshots cannot establish uninterrupted operation or current legal force.
The comparison covers only the previously selected English-language pairs.

Run `python -m audit.continuity_blocks_2010 --expect` with the original cache and Lean
to rebuild all five outputs offline and check each byte.
