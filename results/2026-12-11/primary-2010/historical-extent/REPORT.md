# Historical extent of 2010 originals

The [edition comparison](../editions/dated-sources.json) found 5,576 original addresses missing from the 11 December 2026 versions of 44 Acts and Measures. This review recovers UK territorial evidence for **5,464 addresses**. It leaves 112 unresolved. A further 248 original addresses belong to five local Acts with no dated comparison.

| Outcome | Addresses |
| --- | ---: |
| Matching earlier wording displayed in a dated edition | 4,302 |
| Express enacted extent clause | 1,162 |
| Earlier wording matched but failed the display test | 72 |
| No unique earlier address | 22 |
| Unmatched wording or identity | 14 |
| Repeated original address | 4 |
| Compared cohort total | 5,576 |
| Additional unpaired local addresses, all unresolved | 248 |

The [reader](../../../../audit/historical_extent_2010.py) pins the [original manifest](../originals/coverage.json) and comparison. It checks 44 historical editions across 38 Acts and Measures, including one alternate date each for six instruments. Six further Acts use only express provisions. Each recovered entry is keyed by the full address in [coverage.json](coverage.json). The reader can supply only missing historical extent. The dated text, commencement, subsequent repeal, physical application and present force remain separate questions.

## Evidence controls

- The earlier-edition comparison requires a unique address, no alternate branch, a matching URI and nonempty matching wording. For 416 of the 4,302 matches the comparison normalises typographic apostrophes or spacing next to quotation marks. Each remaining territory must be outside extent. Prospective, suppressed, retained and out-of-date text cannot establish extent through this check. Conflicting readings cannot be merged.
- The enacted route checks exceptions individually. [Corporation Tax Act section 1183](https://www.legislation.gov.uk/ukpga/2010/4/section/1183/enacted) and [Taxation (International and Other Provisions) Act section 380](https://www.legislation.gov.uk/ukpga/2010/8/section/380/enacted) preserve the extent of specified amendments, repeals and revocations. Those schedules receive no blanket UK assignment. [Section 53 of the Terrorist Asset-Freezing etc. Act](https://www.legislation.gov.uk/ukpga/2010/38/section/53/enacted) makes section 28(1) an England and Wales exception. [Equality Act section 217](https://www.legislation.gov.uk/ukpga/2010/15/section/217/enacted) separates England and Wales, Scotland and specific Northern Ireland provisions.
- Four repeated original addresses stay open. These are Corporation Tax Act Schedule 1 paragraph 275(3), Equality Act Schedule 17 paragraph 11(a) and (b), and Crime and Security Act section 21(2). Another 64 unresolved addresses belong to the [Welfare Reform Act (Northern Ireland) 2010](https://www.legislation.gov.uk/nia/2010/13/2011-06-20), where the earlier XML flags them as prospective.
- The five local Acts returned 404 for the dated editions. Their unqualified selectors delivered enacted material again. Territorial metadata and an express national extent clause were unavailable for these addresses. A council name or a geographical restriction on application supplies no replacement.

## Proof and replay

The external reader handles source identity, text extraction, clause interpretation and the assignment of addresses to clauses. [Checked.lean](Checked.lean) checks 5,572 earlier-edition decisions in 66 distinct grouped cases using [HistoricalExtent](../../../../UKLaw/Interpretation/HistoricalExtent.lean), then checks the disposition totals. An empty observation list yields no earlier-edition result. The separate express-clause route is reviewed in Python. The four repeated addresses and 248 unpaired addresses are excluded from the observation decision.

Using the pinned local cache, [sources.json](sources.json), [coverage.json](coverage.json) and [Checked.lean](Checked.lean) replayed byte for byte. Six focused tests passed.

```sh
d=results/2026-12-11/primary-2010/historical-extent
t=$(mktemp -d)
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.historical_extent_2010 --output "$t" --expect "$d"
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_historical_extent_2010
```
