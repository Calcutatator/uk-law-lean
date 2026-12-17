# What differed in the 2011 passage comparison?

The [continuity screen](../continuity/coverage.json) found **719 territory rows with different extracted passage blocks**. They represent 511 distinct addresses across 28 Acts. In every case the corresponding original and dated XML elements contain the same sequence of letters and digits, including case, when all descendant text is read in document order. This narrower diagnostic identifies how the extraction differs. It cannot establish that two legal texts have the same meaning.

This review covers all 719 different rows and all 4,193 matching rows, a total of 4,912 rows at 3,699 addresses across 33 Acts. It leaves out the 765 rows the first screen referred for other checks. A row is one provision address in one territory. An address can contain child addresses.

## Different extracted blocks

The categories are exclusive. The reader tests block boundaries, then spacing and typography, then specific structural differences. It verifies the complete descendant letter-and-digit comparison independently.

| Observed difference | Addresses | Territory rows |
| --- | ---: | ---: |
| Identical after joining the blocks with a space | 4 | 4 |
| Spacing with the same letter-and-digit tokens | 296 | 449 |
| Encoded en space at a word boundary | 1 | 4 |
| Apostrophe style, sometimes with spacing differences | 194 | 225 |
| Dotted leaders in the two Appropriation Act schedules | 2 | 8 |
| Quotation marks and spacing | 1 | 4 |
| A quoted amendment moves from block to inline markup | 12 | 21 |
| A qualification moves from a text block to appended text | 1 | 4 |
| **Total** | **511** | **719** |

Three examples show why the screen can report different passages.

- In the National Insurance Contributions Act 2011, section 10(2), [the original XML](https://www.legislation.gov.uk/ukpga/2011/3/enacted/data.xml) represents the space between “P” and “or” as a `Character` element named `EnSpace`. The [dated XML](https://www.legislation.gov.uk/ukpga/2011/3/2026-12-11/data.xml) uses the Unicode character U+2002. The original extraction joins the words even though the source encodes a space.
- In the Sports Grounds Safety Authority Act 2011, Schedule 2 paragraph 1, the [original](https://www.legislation.gov.uk/ukpga/2011/6/enacted/data.xml) places inserted wording inside `BlockAmendment`. The [dated edition](https://www.legislation.gov.uk/ukpga/2011/6/2026-12-11/data.xml) includes it inside `InlineAmendment`. The passage reader excludes the block and retains the inline text.
- In the Armed Forces Act 2011, Schedule 2 paragraph 7, the qualification that paragraph 8 applies appears in a separate `Text` element in the [original](https://www.legislation.gov.uk/ukpga/2011/18/enacted/data.xml). The [dated edition](https://www.legislation.gov.uk/ukpga/2011/18/2026-12-11/data.xml) carries that wording in `AppendText`. It disappears from the selected blocks while remaining in the XML.

## Matching extracted blocks

For 4,165 of the 4,193 matching rows, covering 3,166 addresses, the complete descendant letter-and-digit sequences also match. The remaining **28 rows at 22 addresses** expose the limits of comparing selected text blocks.

| Additional check | Addresses | Territory rows |
| --- | ---: | ---: |
| The original uses an alphabetically numbered list. The dated XML makes “a” and “b” explicit. Expanding those labels reconciles the sequences. | 21 | 27 |
| A table heading moves relative to its footnote in XML document order. Accounting for that move reconciles the sequences. | 1 | 1 |

The table is in [section 4(3) of the Wildlife and Natural Environment Act (Northern Ireland) 2011](https://www.legislation.gov.uk/nia/2011/15/section/4/enacted). Document order and rendered order can differ.

## What was verified

The [reader](../../../../audit/block_comparison_2011.py) checks the source hashes, unique XML addresses and original passage hashes for the selected rows. It compares all text under each corresponding XML element after retaining only characters accepted by Python's `str.isalnum`. This loses word boundaries, punctuation, formatting and some information encoded in attributes. For example, the same digit sequence can represent different amounts if decimal points move. The reader applies further checks for the specific differences above. It reports no conclusion about legal equivalence, intermediate amendments, territorial application or continuing force.

[Lean](Checked.lean) checks the arithmetic of the supplied groups, including the two totals and the 28 matching-row exceptions. Python performs XML parsing, selection and classification. [The receipt](coverage.json) records the inputs. [The compressed address ledger](addresses.jsonl.gz) records territories, passage hashes, descendant sequence hashes and diagnostics for each address.

## Offline replay

The replay requires the original official cache and the pinned continuity results. It compares the regenerated receipt, address ledger and Lean file byte for byte.

```sh
d=results/2026-12-11/primary-2011/block-comparison
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -B -m audit.block_comparison_2011 --output "$t" --expect "$d"
uv run --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_block_comparison_2011
```
