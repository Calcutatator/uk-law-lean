# Welsh Assembly Measures of 2011

The [annual catalogue](https://www.legislation.gov.uk/primary/2011) contains 7 Measures. The capture holds 28 original and dated CLML editions across English and Welsh, with 0 missing. The dated selector was 2026-12-11.

The two original preambles agree on passage and approval for 7 Measures. Under [section 93(2)](https://www.legislation.gov.uk/ukpga/2006/32/section/93/enacted) of the Government of Wales Act 2006 as enacted, enactment required Assembly passage and approval in Council. [Section 102(5)](https://www.legislation.gov.uk/ukpga/2006/32/section/102/enacted) made the recorded approval date part of the Measure. The table keeps these events separate from catalogue CreationDate and original CLML EnactmentDate values.

| Measure | Passed | Approved in Council | CreationDate | EnactmentDate EN | EnactmentDate CY | Entries |
|---|---|---|---|---|---|---:|
| mwa/2011/1 · [EN](https://www.legislation.gov.uk/mwa/2011/1/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/1/enacted/welsh) | 2010-12-07 | 2011-02-09 | 2011-02-21 | 2011-02-21 | 2011-02-21 | 660 |
| mwa/2011/2 · [EN](https://www.legislation.gov.uk/mwa/2011/2/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/2/enacted/welsh) | 2011-01-18 | 2011-03-16 | 2011-03-23 | 2011-03-23 | 2011-03-23 | 17 |
| mwa/2011/3 · [EN](https://www.legislation.gov.uk/mwa/2011/3/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/3/enacted/welsh) | 2011-02-16 | 2011-04-07 | 2011-04-14 | 2011-04-14 | 2011-04-14 | 33 |
| mwa/2011/4 · [EN](https://www.legislation.gov.uk/mwa/2011/4/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/4/enacted/welsh) | 2011-03-15 | 2011-05-10 | 2011-05-17 | 2011-05-17 | 2011-05-17 | 522 |
| mwa/2011/5 · [EN](https://www.legislation.gov.uk/mwa/2011/5/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/5/enacted/welsh) | 2011-03-22 | 2011-05-10 | 2011-05-17 | 2011-05-17 | 2011-05-17 | 230 |
| mwa/2011/6 · [EN](https://www.legislation.gov.uk/mwa/2011/6/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/6/enacted/welsh) | 2011-03-22 | 2011-05-10 | 2011-05-17 | 2011-05-17 | 2011-05-17 | 18 |
| mwa/2011/7 · [EN](https://www.legislation.gov.uk/mwa/2011/7/enacted) · [CY](https://www.legislation.gov.uk/mwa/2011/7/enacted/welsh) | 2011-03-29 | 2011-05-10 | 2011-05-17 | 2011-05-17 | 2011-05-17 | 71 |

For 7 Measures, at least one XML metadata date differs from the approval date. These differences concern publication data. No drafting error follows from this comparison.

## Edition checks

- [mwa/2011/3 · dated](https://www.legislation.gov.uk/mwa/2011/3/2026-12-11) has an omitted preamble.
- [mwa/2011/3 · dated_cy](https://www.legislation.gov.uk/mwa/2011/3/2026-12-11/welsh) has an omitted preamble.
- [mwa/2011/4 · original](https://www.legislation.gov.uk/mwa/2011/4/enacted) uses the other language’s abbreviation in the CLML number (2011 mccc 4).
- [mwa/2011/4 · original_cy](https://www.legislation.gov.uk/mwa/2011/4/enacted/welsh) spells the Assembly name “Cendlaethol” in the preamble and “Cenedlaethol” in the long title.
- [mwa/2011/4 · dated_cy](https://www.legislation.gov.uk/mwa/2011/4/2026-12-11/welsh) spells the Assembly name “Cendlaethol” in the preamble and “Cenedlaethol” in the long title.

## Verification boundary

The reader checks the roster against official Atom pages, verifies each XML identity, language and version, and reads passage and approval dates independently from each original preamble. [Lean](Checked.lean) checks the registration route, agreement and chronological order of those dates, and their comparison with metadata. The XML reader and the interpretation of the preamble wording remain outside the proof.

The 20 changes pages contain 1,551 entries, including 1,219 labelled coming into force. Those are publication records, including any entries with future dates. The reader does not determine appointment powers, commencement, repeal, the legal effect of an amendment, translation equivalence or how much legislation is in force.

With the captured official XML cache available, run `python -m audit.welsh_measures --year 2011 --offline --expect` to regenerate the bundle in a temporary directory and compare every file. The [manifest](sources.json) records the source hashes and the [review](coverage.json) gives the per-edition evidence.
