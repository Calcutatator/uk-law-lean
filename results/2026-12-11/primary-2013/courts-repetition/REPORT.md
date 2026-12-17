# Crime and Courts Act 2013, Schedule 8 paragraph 13

**8 May 2013** is the supported first commencement date in England, Wales, Scotland and Northern Ireland. The four unresolved rows in the [earlier review](../../primary-span-conflicts/REPORT.md) describe one provision. The [new receipt](coverage.json) preserves each row and adds `first_start`. It leaves the original annual ledgers and the earlier review unchanged.

## Why the May date stands

[Section 61(2)](https://www.legislation.gov.uk/ukpga/2013/22/section/61/enacted) permits different days for different purposes. The [first order, articles 2(g) and 2(n), printed pages 1–2](https://www.legislation.gov.uk/uksi/2013/1042/pdfs/uksi_20131042_en.pdf) appoints paragraphs 1–5 and 13 outright and separately starts section 15(3) for those paragraphs. Paragraph 13 supplies definitions used in the transfer provisions, including paragraphs 2 and 3. That appointment had already taken effect when the Secretary of State made the second order on 4 July.

The [second order, article 3(u) and (v), printed page 2](https://www.legislation.gov.uk/uksi/2013/1682/pdfs/uksi_20131682_en.pdf#page=2) includes paragraph 13 in a range for 7 October 2013. The range itself contains no exception for earlier starts. Both orders limit the purpose of the introducing section. Neither limits the appointment of paragraph 13 itself. Both later-change searches are complete in the capture and returned no entries.

Three checks support reading this as a repeated reference.

1. [Page 4 of the second order](https://www.legislation.gov.uk/uksi/2013/1682/pdfs/uksi_20131682_en.pdf#page=4) expressly lists paragraph 13 under 8 May. The explanatory note describes the October appointment as excluding provisions already in force. Both are non-operative evidence of the intended reading.
2. The [May selection](https://www.legislation.gov.uk/ukpga/2013/22/2013-05-08/data.xml) and [October selection](https://www.legislation.gov.uk/ukpga/2013/22/2013-10-07/data.xml) agree on the paragraph's wording, May start and UK extent. The publisher records 180 of the later range's 181 paragraphs for October, omitting only 13. The dated XML is the publisher's reconstruction of those dates.
3. Two later non-operative tables, in [SI 2017/4](https://www.legislation.gov.uk/uksi/2017/4/made) and [SI 2017/236](https://www.legislation.gov.uk/uksi/2017/236/made), explicitly split the October range around paragraph 13. Eighteen others reproduce the broad range. The legal reading rests on the appointments themselves.

In [the 2011 Police Reform comparison](../../primary-2011/police-repetition/REPORT.md), two dates appear in the same order and the publisher records both. Here the second order was made after the first appointment had taken effect, and its own table recognises that prior start.

## Northern Ireland and the defined event

Paragraph 13 is in Part 1 of Schedule 8. The [original Schedule 24, paragraphs 1 and 9](https://www.legislation.gov.uk/ukpga/2013/22/schedule/24/enacted) restricts the relevant provisions in Parts 2 and 3 concerning transferred matters. [SI 2013/2326, articles 1 and 3](https://www.legislation.gov.uk/uksi/2013/2326/made) extends those provisions on 7 October and removes the table entry. The later effect against Schedule 8 is retained in the evidence. It does not postpone paragraph 13.

The date a definition started and the date of the event it defines are separate questions. Section 1 started in stages. This review does not select a single date for “changeover”, decide later legal status or claim a judicial determination.

## Verification

The [Lean model](../../../../UKLaw/Legislation/CourtsRepetition2013.lean) proves that the two lists overlap exactly at 13 and that excluding its second occurrence preserves every first date from those two lists. The [20 checks](Checked.lean) compare the actual ranges and test the four territories against the encoded Schedule 24 restriction. The Python reader separately verifies text, controls, print, extent and the correspondence to the four prior rows.

The replay uses the existing official cache, including the four prints in `.audit-cache/primary-cohorts/2013/crime`.

```sh
d=results/2026-12-11/primary-2013/courts-repetition
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -B -m audit.courts_repetition_2013 --output "$t" --expect "$d/coverage.json"
cmp "$d/coverage.json" "$t/coverage.json"
cmp "$d/Checked.lean" "$t/Checked.lean"
uv run --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_courts_repetition_2013
```
