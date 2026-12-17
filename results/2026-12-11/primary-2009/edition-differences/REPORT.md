# The 24 changes flagged for other characters

The [territory comparison](../territory-review/REPORT.md) found 24 addresses
where character differences remained after ignoring spacing and quote style.
**Eight distinct amendment instructions differ between the enacted and
revised publications.** The review leaves all 24 comparison results unchanged.

## Education (Additional Support for Learning) (Scotland) Act 2009

The [enacted text](https://www.legislation.gov.uk/asp/2009/7/enacted) and
printed Act say **insert** in the eight places below. Both the
[14 November 2010 edition](https://www.legislation.gov.uk/asp/2009/7/2010-11-14)
and the [11 December 2026 edition](https://www.legislation.gov.uk/asp/2009/7/2026-12-11)
say **substitute**. For example, section 1(2) says to insert words after
“authority” in the print. The revision keeps “after” but changes the verb.
All eight revised instructions are publication discrepancies. This review
finds no corresponding defect in those printed verbs.

| 2009 provision | Printed page | PDF page | 2004 provision affected |
| --- | ---: | ---: | --- |
| 1(2) | 1 | [3](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=3) | 1(3)(a) |
| 1(7)(b)(ii) | 2 | [4](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=4) | 18(3)(e) |
| 1(8)(b)(i) | 3 | [5](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=5) | 19(5)(b)(i) |
| 1(9)(c)(i) | 4 | [6](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=6) | Schedule 2 paragraph 6(1) |
| 1(9)(d)(i) | 5 | [7](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=7) | Schedule 2 paragraph 7(1) |
| 2(d) | 5 | [7](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=7) | 15(1) |
| 5(a) | 6 | [8](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=8) | 29(3) |
| 6(a) | 6 | [8](https://www.legislation.gov.uk/asp/2009/7/pdfs/asp_20090007_en.pdf#page=8) | 1(3)(a) |

[Section 26(3)](https://www.legislation.gov.uk/asp/2009/7/section/26/enacted)
supplies the appointment power. [SSI 2010/129](https://www.legislation.gov.uk/ssi/2010/129/article/2/made)
covers section 1(5) and sections 12, 16 and 20.
[SSI 2010/277](https://www.legislation.gov.uk/ssi/2010/277/article/2/made)
appoints the outstanding provisions on 14 November 2010, with special treatment
for sections 23 and 18(2). The eight instructions fall within that second order.

The [2004 Act for that date](https://www.legislation.gov.uk/asp/2004/4/2010-11-14)
has eight linked annotations describing insertions. The marked passages
contain the expected words. Six XML elements use `Addition`, while the
changes from sections 1(2) and 2(d) use `Substitution` despite the notes.
The test for section 1(7)(b)(ii) omits the enclosing commas when comparing
the marked words. These checks do not certify punctuation, placement or
the legal accuracy of the consolidation.

The [changes index](https://www.legislation.gov.uk/changes/affected/asp/2009/7)
has 25 commencement entries and one textual amendment concerning **section 9**.
The [resources listing](https://www.legislation.gov.uk/asp/2009/7/resources)
and three XML metadata sets list no correction slip. This does not exclude
an unrecorded change. A point-in-time edition retrieved now does not tell
us when the publisher first displayed a discrepancy.

## Other differences

- Two addresses at sections 1(9)(c)(ii) and 1(9)(d)(iii) gain literal quote
  marks around amendment blocks. The print has both pairs of marks.
- Eleven enclosing addresses repeat changes already counted in their children.
  Replacing the child strings accounts for their remaining character differences.
- [Budget (Scotland) Act 2009, Schedule 4](https://www.legislation.gov.uk/asp/2009/2/schedule/4/2026-12-11)
  moves four overall amounts before the two column headings, spanning two
  columns instead of one. The amounts remain £6,100,000, £100, £800,000 and
  £22,000,000 in the same order.
- [Financial Provisions Act (Northern Ireland) 2009, section 3](https://www.legislation.gov.uk/nia/2009/9/section/3/2026-12-11)
  and its subsection (3) change the markup for two items in the definition
  of social economy enterprise. The original specifies a parenthesised
  alphabetical list. The revision explicitly labels the items (a) and (b).

## Verification

The [reader](../../../../audit/edition_differences_2009.py) checks all 24
pairs against their saved full-element fingerprints. It uses whitespace and
quote-style normalization only to explain the remaining character differences.
The 21 Scottish education entries have matching text-run hashes across the
two revised editions. The [receipt](sources.json) retains the source identities,
article evidence and distinct child passages. The PDF comparison uses Poppler
and rendered pages were reviewed visually. Run
`python -m audit.edition_differences_2009 --expect` for offline byte comparison
or include `--download` to fill missing cache entries. No finding here decides
whether a provision remains in force.
