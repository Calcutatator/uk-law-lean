# Whole-provision comparison for the 2011 cohort

Of the **4,193 provision and territory pairs** whose directly extracted passages
matched in the [earlier comparison](../continuity/REPORT.md), **2,658** pass the
whole-element comparison. There are 3,188 distinct addresses across 33 entries.
An address may contribute up to four territory pairs. Parent and nested provisions can overlap.

| Result | Distinct addresses | Territory pairs |
|---|---:|---:|
| Matching structured text | 2,111 | 2,658 |
| Different structured text | 1,027 | 1,464 |
| Withheld for partial references | 50 | 71 |

## A table inside an amendment

[Section 4(3) of the Wildlife and Natural Environment Act (Northern Ireland) 2011](https://www.legislation.gov.uk/nia/2011/15/section/4/3/enacted)
and its [11 December 2026 edition](https://www.legislation.gov.uk/nia/2011/15/section/4/3/2026-12-11) both say “Before Schedule 1 insert—”.
The earlier check compared that instruction. Inside the inserted Schedule A1, the
original XML puts the column headings before a note. The dated XML puts the note
first and moves the headings into the table body. The six common and scientific bird
name pairs remain identical and in order. The [trace](trace.json) records every row.
This is a difference in XML ordering. It does not establish a change to the list of birds.

## What was compared

The [address ledger](addresses.jsonl.gz) retains all selected territories and both
edition digests for each address. Each earlier direct passage digest is reproduced
from the pinned XML before applying the [2010 comparison method](../../primary-2010/continuity-blocks/REPORT.md).

* A match requires a unique provision URI and XML identifier in both versions.
  Citations cannot supply the provision. Missing or multiple identifiers, alternate
  versions and partial references prevent a match. All 71 withheld
  pairs here have partial references.
* The ordered comparison retains all descendant elements and their text, inline
  boundaries, child tails, labels, punctuation, numbering and layout attributes.
  It includes 681 pairs with amendment blocks and 21 with table cells.
  The selected element's own tail and sibling headings belong outside the element.
  External targets are not followed. Link identifiers, editorial dates, extent
  attributes and power annotations are outside text equality.
* The main comparison ignores newline indentation in structural containers unless
  XML space preservation applies. It keeps inline whitespace and punctuation. The
  literal comparison including indentation gave **0** identical pairs.

## Diagnostic breakdown

These diagnostics include the review group. The weaker comparisons never promote
a result. The first matching step determines each row.

| Diagnostic | Pairs |
|---|---:|
| Same structured text | 2,658 |
| Same ordered text runs with structural or attribute differences | 453 |
| Equal only after joining text runs | 182 |
| Equal after also stripping all whitespace | 683 |
| Equal after also folding straight and curly quotes | 179 |
| Other character differences | 38 |

The final group covers 25 addresses. Changes in list numbering,
quotation markup and table order can create these differences. They do not establish statutory errors.

| Original | Revised | Pairs | XML element counts before and after |
|---|---|---:|---|
| [`asp/2011/16/schedule/paragraph/20`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/20/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/20/2026-12-11) | 1 | Number elements 5 → 7, List items 4 → 0, Inline amendments 0 → 1 |
| [`asp/2011/16/schedule/paragraph/20/b`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/20/b/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/20/b/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/20/b/i`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/20/b/i/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/20/b/i/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/16/schedule/paragraph/23`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/23/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/23/2026-12-11) | 1 | Number elements 24 → 26, List items 4 → 0, Inline amendments 0 → 5 |
| [`asp/2011/16/schedule/paragraph/23/g`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/23/g/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/23/g/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/23/g/i`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/23/g/i/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/23/g/i/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/16/schedule/paragraph/25`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/25/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/25/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/25/a`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/25/a/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/25/a/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/16/schedule/paragraph/27`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/27/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/27/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/27/a`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/27/a/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/27/a/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/16/schedule/paragraph/28`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/28/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/28/2026-12-11) | 1 | Number elements 11 → 13, List items 4 → 0, Inline amendments 0 → 1 |
| [`asp/2011/16/schedule/paragraph/28/b`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/28/b/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/28/b/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/28/b/i`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/28/b/i/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/28/b/i/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/16/schedule/paragraph/29`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/29/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/29/2026-12-11) | 1 | Number elements 10 → 12, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/29/a`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/29/a/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/29/a/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/29/a/i`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/29/a/i/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/29/a/i/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/16/schedule/paragraph/31`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/31/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/31/2026-12-11) | 1 | Number elements 3 → 5, List items 4 → 0 |
| [`asp/2011/16/schedule/paragraph/31/a`](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/31/a/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/31/a/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`asp/2011/7/schedule/1/paragraph/3`](https://www.legislation.gov.uk/asp/2011/7/schedule/1/paragraph/3/enacted) | [Dated](https://www.legislation.gov.uk/asp/2011/7/schedule/1/paragraph/3/2026-12-11) | 1 | Number elements 1 → 3, List items 3 → 0 |
| [`nia/2011/15/section/4/3`](https://www.legislation.gov.uk/nia/2011/15/section/4/3/enacted) | [Dated](https://www.legislation.gov.uk/nia/2011/15/section/4/3/2026-12-11) | 1 | See XML ordering |
| [`ukpga/2011/18/schedule/2/paragraph/5`](https://www.legislation.gov.uk/ukpga/2011/18/schedule/2/paragraph/5/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2011/18/schedule/2/paragraph/5/2026-12-11) | 4 | Number elements 1 → 3, List items 3 → 0 |
| [`ukpga/2011/18/schedule/3/paragraph/21`](https://www.legislation.gov.uk/ukpga/2011/18/schedule/3/paragraph/21/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2011/18/schedule/3/paragraph/21/2026-12-11) | 4 | Number elements 1 → 3, List items 3 → 0 |
| [`ukpga/2011/18/section/22/5`](https://www.legislation.gov.uk/ukpga/2011/18/section/22/5/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2011/18/section/22/5/2026-12-11) | 4 | Inline amendments 0 → 4 |
| [`ukpga/2011/18/section/22/5/b`](https://www.legislation.gov.uk/ukpga/2011/18/section/22/5/b/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2011/18/section/22/5/b/2026-12-11) | 4 | Inline amendments 0 → 2 |
| [`ukpga/2011/6/schedule/2/paragraph/6`](https://www.legislation.gov.uk/ukpga/2011/6/schedule/2/paragraph/6/enacted) | [Dated](https://www.legislation.gov.uk/ukpga/2011/6/schedule/2/paragraph/6/2026-12-11) | 2 | List items 1 → 0, Amendment blocks 1 → 0, Inline amendments 0 → 1 |

## Verification boundary

The [receipt](coverage.json) pins inputs, code, sources and output hashes. Python
reproduces the earlier selection, compares complete event sequences and reconciles
the ledger. The [Lean checks](Checked.lean) prove the guard for matching, check every
structured digest pair, reconcile grouped totals and compare the rows in the example.
The checks depend on the extracted data. This comparison covers previously selected
English-language evidence only. Two editions cannot establish uninterrupted operation
or current legal force.

With the captured cache and Lean, run `python -m audit.continuity_blocks_2011 --expect`
to rebuild the five files offline and compare each byte.
