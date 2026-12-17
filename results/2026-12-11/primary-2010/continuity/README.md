# A second check of the 2010 primary legislation

The first pass selected 9,454 provision and territory pairs with
a historical start and no applicable ending located by that pass. Of these,
9,454 have two editions available across 38
registrations. The second pass checks the original and 2026-12-11 text in English.

| Result for selected pairs with two editions | Rows |
|---|---:|
| Matching displayed text at the same unique address | 7,056 |
| Different text at that address | 1,225 |
| Missing text, ambiguous address or alternate version | 888 |
| Dated display requires review | 16 |
| Overlapping or unresolved change before geographic filtering | 269 |

The reader rechecks changes without a territorial filter. It flags an overlapping
ancestor or descendant and any change with no resolved target. Those flags have
priority over display issues. An address must have a single non-alternate version
and the same identifier in both editions. A match also requires nonempty, equal
sequences of normalised text blocks. Differences can arise from presentation,
markup or edits and require investigation.

Of the rows classified as different, 982 agree after dropping
whitespace within each block. A further 212
agree after also treating straight and curly quotation marks alike. The remaining
rows differ in block count (12) or other characters
(19). This diagnostic leaves every such row classified
as different. Even a spacing change can alter the meaning.

## Original text only

Five local Acts have no captured dated edition. Each unqualified XML response
returns the enacted text with the original digest. Comparing it with itself
would incorrectly create matching text. A separate [ledger](unpaired.jsonl.gz)
marks all 992 territory rows at 248
addresses as having no comparison. Of these, 0 met
the first-pass selection. The two tables use different populations.

| Local Act | Original addresses | Territory rows |
|---|---:|---:|
| [Beverley Freemen Act 2010](https://www.legislation.gov.uk/ukla/2010/1/enacted) | 13 | 52 |
| [Bournemouth Borough Council Act 2010](https://www.legislation.gov.uk/ukla/2010/2/enacted) | 74 | 296 |
| [Manchester City Council Act 2010](https://www.legislation.gov.uk/ukla/2010/3/enacted) | 74 | 296 |
| [Kent County Council (Filming on Highways) Act 2010](https://www.legislation.gov.uk/ukla/2010/4/enacted) | 27 | 108 |
| [Allhallows Staining Church Act 2010](https://www.legislation.gov.uk/ukla/2010/5/enacted) | 60 | 240 |

The [paired ledger](pairs.jsonl.gz) records the display assessment, overlapping
change identifiers and text digests. The [Lean checks](Checked.lean) verify
the classification of each evidence combination, the grouped counts and the
separate outcome for an unavailable edition. The [receipt](coverage.json)
links those checks to the inputs. Matching endpoints cannot establish continuous
operation between dates or present legal force. The exercise does not assess
every saving, application condition, intervening amendment or Welsh-language text.
