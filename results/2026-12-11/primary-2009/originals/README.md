# Original UK primary legislation for 2009

The [annual catalogue](https://www.legislation.gov.uk/primary/2009/data.feed?results-count=200) returned 56 registrations across six series. The reader verified an original English XML file for each registration and all five Welsh counterparts, 61 XML editions in total. The catalogue includes later repeals.

| Series | Registrations |
|---|---:|
| UK Public General Acts | 27 |
| UK Local Acts | 1 |
| Acts of the Scottish Parliament | 12 |
| Acts of the Northern Ireland Assembly | 9 |
| Church Measures | 2 |
| Measures of the National Assembly for Wales | 5 |

The reader found 52,076 distinct original English provision addresses and 1,354 Welsh addresses. The five bilingual pairs share 1,354 addresses, with 0 English-only and 0 Welsh-only. Matching addresses do not establish equivalent wording. Across both languages, the index reported 0 unidentified provision elements and 174 additional entries at already counted addresses.

## Where the index merges distinct identifiers

The English index maps 52,250 distinct provision identifiers to 52,076 normalized addresses. [Coverage](coverage.json) preserves every collision in `repeated_address_uris`. The 174 additional entries break down as follows.

| Reason | Additional entries |
|---|---:|
| Letters repeated across different Parts of an appropriation schedule | 165 |
| Labels repeated in the same parent in both original print and XML | 2 |
| Labels repeated in XML where print has consecutive numbers | 4 |
| Nested letters beneath one of those XML repeats | 3 |

In the [Appropriation (No. 2) Act 2009, Schedule 2](https://www.legislation.gov.uk/ukpga/2009/9/schedule/2/enacted), Parts 1–54, 56 and 57 each use the labels (a), (b), (c). The normalized path drops the Part, collapsing 168 identifiers to three addresses. This concerns the index. The official identifiers retain the distinct Parts.

### Duplicates present in both original formats

The [Health and Social Care (Reform) Act (Northern Ireland) 2009, Schedule 6 paragraph 3](https://www.legislation.gov.uk/nia/2009/1/schedule/6/paragraph/3/enacted) has 51 direct numbered subparagraphs. Both the original XML and [printed p. 46, PDF p. 48](https://www.legislation.gov.uk/nia/2009/1/pdfs/nia_20090001_en.pdf#page=48) show the sequence (8), (9), (9), (10). The first (9) concerns Article 18 and the second concerns Article 19. The XML distinguishes their identifiers with `9n1` and `9n2`. Both collapse to one normalized address in the provision index.

The [Banking Act 2009, section 26(3)](https://www.legislation.gov.uk/ukpga/2009/1/section/26/enacted) has two different paragraphs labelled (a) in the XML and on [printed p. 13, PDF p. 23](https://www.legislation.gov.uk/ukpga/2009/1/pdfs/ukpga_20090001_en.pdf#page=23). The XML identifiers end in `an1` and `an2`.

The `duplicate_label` records retain both entries for each case. Lean checks the duplicated labels. A bare reference to that label provides insufficient evidence to choose a unique target. This comparison concerns the original publications only. It does not determine the effect of later changes or corrections.

### Differences between XML and original print

* **Local Democracy, Economic Development and Construction Act 2009, Schedule 4 paragraph 28.** The XML uses (3) twice. [Printed pp. 112–113, PDF pp. 120–121](https://www.legislation.gov.uk/ukpga/2009/20/pdfs/ukpga_20090020_en.pdf#page=120) use (3) and (4). A separate [XML check of paragraph 28 on 2026-12-11](https://www.legislation.gov.uk/ukpga/2009/20/schedule/4/paragraph/28/2026-12-11/data.xml) found both (3) labels with the same word and punctuation tokens as the enacted XML. Whitespace was ignored. This is the only dated excerpt in this check. It does not establish legal status.
* **Marine and Coastal Access Act 2009.** Schedule 7 paragraph 6 repeats (2) in XML, with three corresponding nested letter collisions. [Printed p. 255, PDF p. 270](https://www.legislation.gov.uk/ukpga/2009/23/pdfs/ukpga_20090023_en.pdf#page=270) shows (2) and (3). Schedule 7 paragraph 13 and Schedule 10 paragraph 9 each repeat (5) in XML. The prints show (5) and (6) on [printed p. 259, PDF p. 274](https://www.legislation.gov.uk/ukpga/2009/23/pdfs/ukpga_20090023_en.pdf#page=274) and [printed pp. 274–275, PDF pp. 289–290](https://www.legislation.gov.uk/ukpga/2009/23/pdfs/ukpga_20090023_en.pdf#page=289).

## Welsh approval dates

Under the [Government of Wales Act 2006, section 93(2)](https://www.legislation.gov.uk/ukpga/2006/32/section/93/enacted), enactment involved passage by the Assembly and approval in Council. [Section 102(5) and (8)](https://www.legislation.gov.uk/ukpga/2006/32/section/102/enacted) made the written approval date part of the Measure and protected validity even in case of failure to comply with that recording duty. The comparison below concerns evidence of the date. It does not decide competence, validity or commencement.

| Measure and original | Passed | Approval | Catalogue | XML metadata EN | XML metadata CY | Shared addresses |
|---|---|---|---|---|---|---:|
| [Learning and Skills (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/1/enacted) · [CY](https://www.legislation.gov.uk/mwa/2009/1/enacted/welsh) | 2009-03-17 | 2009-05-13 | 2009-06-08 | 2009-06-08 | 2009-06-08 | 215 |
| [Local Government (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/2/enacted) · [CY](https://www.legislation.gov.uk/mwa/2009/2/enacted/welsh) | 2009-04-28 | 2009-06-10 | 2009-07-23 | 2009-07-23 | 2009-07-23 | 683 |
| [Healthy Eating in Schools (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/3/enacted) · [CY](https://www.legislation.gov.uk/mwa/2009/3/enacted/welsh) | 2009-07-08 | 2009-10-15 | 2009-10-28 | 2009-10-28 | 2009-10-28 | 74 |
| [National Assembly for Wales Commissioner for Standards Measure 2009](https://www.legislation.gov.uk/mwa/2009/4/enacted) · [CY](https://www.legislation.gov.uk/mwa/2009/4/enacted/welsh) | 2009-10-14 | 2009-12-09 | 2009-12-15 | 2009-12-15 | 2009-12-15 | 199 |
| [Education (Wales) Measure 2009](https://www.legislation.gov.uk/mwa/2009/5/enacted) · [CY](https://www.legislation.gov.uk/mwa/2009/5/enacted/welsh) | 2009-11-03 | 2009-12-09 | 2010-03-08 | 2010-03-08 | 2010-03-08 | 183 |

All five catalogue `CreationDate` and XML `EnactmentDate` values fall after the evidenced approval date. Four pairs of original XML preambles give matching full approval dates. The reader handles two publication differences explicitly.

* **Local Government (Wales) Measure 2009.** The English XML contains `[10 June 2009]:,`. The [English print, printed p. 1, PDF p. 4](https://www.legislation.gov.uk/mwa/2009/2/pdfs/mwa_20090002_en.pdf#page=4) gives the same date with a comma. The Welsh XML also supports that date.
* **Education (Wales) Measure 2009.** Both XML preambles omit the approval year after 9 December or 9 Rhagfyr. Their March 2010 metadata is retained. The [English print](https://www.legislation.gov.uk/mwa/2009/5/pdfs/mwa_20090005_en.pdf#page=3) and [Welsh print](https://www.legislation.gov.uk/mwa/2009/5/pdfs/mwa_20090005_we.pdf#page=3), both printed p. 1, PDF p. 3, give 9 December 2009. Both prints must agree with the passage dates and the XML month and day. The [Senedd archive](https://senedd.wales/archive/third-assembly-2007-2011/legislation-third-assembly/education-wales-measure-2009/) independently records that full date. The archive is contextual and outside the replay.

## Evidence boundary and replay

[Sources](sources.json) records the official XML captures and seven print controls. [Coverage](coverage.json) stores each original address count and a SHA-256 digest of sorted addresses, one per line with a final newline. The common index walks provision nodes and can reconstruct nested addresses. A distinct address may refer to a subsection, paragraph or enclosing provision. The count cannot measure separate legal rules or establish how many are in force on 2026-12-11.

Python checks the catalogue, file digests, selectors, titles, metadata, approval preambles, original print extracts and provision addresses. [Lean](Checked.lean) checks the supplied registration lists, uniqueness, address totals, bilingual partitions, valid calendar dates and date comparisons. It proves the conditions for accepting concordant date evidence and the inability of the two incomplete approval fragments alone to supply a date. Extraction and the legal interpretation of those inputs remain outside Lean. No commencement, amendment, repeal or current-law assessment follows.

From the repository root with the official cache, Poppler and the project Lean toolchain installed, replay offline into a fresh output directory.

```sh
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.originals_2009 \
  --expect results/2026-12-11/primary-2009/originals --output .audit-cache/primary-cohorts/2009/replay
```

The optional `--collect` switch fills missing source inputs under the shared request lock. It is separate from strict replay.
