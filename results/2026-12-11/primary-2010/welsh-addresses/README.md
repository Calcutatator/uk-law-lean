# Welsh Assembly Measures of 2010 in both languages

All **2,070 original addresses** pair exactly. On 11 December 2026 there are 1,820 English
addresses and 1,818 Welsh addresses. The 1,818 exact pairs include 138 differences in the
reader’s interpretation of publication flags. The two English-only paths both occur in
one provision of the Waste (Wales) Measure. The original and dated counts describe two
views of the same legislation.

| Measure | Original pairs | Dated English | Dated Welsh | Dated pairs | Pairs with different flags |
|---|---:|---:|---:|---:|---:|
| [1](https://www.legislation.gov.uk/mwa/2010/1) | 796 | 712 | 712 | 712 | 7 |
| [2](https://www.legislation.gov.uk/mwa/2010/2) | 186 | 19 | 19 | 19 | 0 |
| [3](https://www.legislation.gov.uk/mwa/2010/3) | 232 | 232 | 232 | 232 | 0 |
| [4](https://www.legislation.gov.uk/mwa/2010/4) | 171 | 169 | 169 | 169 | 0 |
| [5](https://www.legislation.gov.uk/mwa/2010/5) | 64 | 12 | 12 | 12 | 0 |
| [6](https://www.legislation.gov.uk/mwa/2010/6) | 34 | 34 | 34 | 34 | 0 |
| [7](https://www.legislation.gov.uk/mwa/2010/7) | 423 | 422 | 422 | 422 | 131 |
| [8](https://www.legislation.gov.uk/mwa/2010/8) | 164 | 220 | 218 | 218 | 0 |

## Waste (Wales) Measure 2010, section 9(3)

The [English XML](https://www.legislation.gov.uk/mwa/2010/8/2026-12-11/data.xml) has subparagraphs (b)(i) and (b)(ii).
The [Welsh XML](https://www.legislation.gov.uk/mwa/2010/8/2026-12-11/welsh/data.xml) has an undivided paragraph (b).
Paragraph (a) illustrates why the same address can still carry different wording.

The reader compares each language to the two instructions in that same language.
It extracts the complete lettered paragraphs, including the text of nested amendments,
and joins XML text fragments with single spaces. It preserves case and punctuation.

| Dated language | Both (a) and (b) match | Paragraph (b) |
|---|---|---|
| English | [2020 replacement](https://www.legislation.gov.uk/wsi/2020/1339/regulation/2/2/a/made) | Two subparagraphs including the extractive waste wording |
| Welsh | [2019 wording](https://www.legislation.gov.uk/wsi/2019/414/regulation/6/2/made/welsh) | One omission from Article 3(2) |

Both the [Welsh replacement](https://www.legislation.gov.uk/wsi/2020/1339/made/welsh/data.xml) and its
[English counterpart](https://www.legislation.gov.uk/wsi/2020/1339/made/data.xml) have (b)(i) and (ii).
Both dated annotations cite that replacement. The [official changes feed](https://www.legislation.gov.uk/changes/affected/mwa/2010/8)
marks the replacement entry as applied and the [original regulation 6(2)](https://www.legislation.gov.uk/wsi/2019/414/regulation/6/2/made)
entry as unapplied. The former is linked to the English insertions, the latter to the Welsh
ones. Each entry gives 31 December 2020. The feed separately records commencement of section 9
on 15 February 2011.

This is a confirmed discrepancy between published consolidations. The comparison does
not resolve the governing text, exercise of powers, timing of amendments or present legal
effect. It adds no finding to an in-force drafting-error register.

## Differences in publication flags

* [Children and Families](https://www.legislation.gov.uk/mwa/2010/1/section/70/2026-12-11/welsh) has a Welsh-only
  `Match="false"` on the section 70 group. Seven paired addresses differ.
* [Mental Health](https://www.legislation.gov.uk/mwa/2010/7/2026-12-11/data.xml) has English-only suppression on
  17 section groups, covering 131 paired addresses. Removing those attributes alone leaves
  34 differences
  in sections 12–13 and 19–21. Their two enclosing crossheadings also carry the flag.

In copies held in memory, removing just the identified group and crossheading attributes
eliminates all 138 flag differences without changing the address sets. The original inputs
and the reported observations are retained. The labels “inactive” and “displayed wording”
describe this reader’s treatment of CLML in England and Wales. They do not determine
commencement or repeal. Scotland and Northern Ireland show no flag disagreement.

## Replay

The [receipt](coverage.json) retains each language’s sorted paths, unmatched paths,
territorial flags at differing addresses, paragraph fingerprints, edition URLs and hashes.
The [Lean checks](Checked.lean) compare the supplied path strings, check the partitions
and totals and distinguish the two fingerprints in each language. XML extraction, matching
source instructions to their targets and hashing are performed by the reader. No general
semantic equivalence between translations is asserted.

Run `python -m audit.welsh_addresses_2010 --expect` with the captured cache and Lean
to regenerate and compare the files byte for byte.
