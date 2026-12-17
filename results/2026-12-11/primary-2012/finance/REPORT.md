# Finance Act 2012 commencement

The [source review](sources.json) supports **17 July 2012** as the default commencement day for **4,450 of 6,435 distinct original provision addresses**. The [reader](../../../../audit/finance_scope_2012.py) supplies 226 rules covering 200 sections and all or part of 26 schedules. The annual assessment tests the resulting 17,800 territory cases against extent, later changes and dated editions. This count establishes neither present operation nor liability for a particular taxpayer.

## What the date means

[Interpretation Act 1978 section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2012-07-17) sets the start of the Royal Assent day as the default when no commencement provision applies. Sections 22 and 26 establish the relevant time scope. Both the printed assent date and metadata in the [original Act](https://www.legislation.gov.uk/ukpga/2012/14/enacted) give 17 July. The [edition for that day](https://www.legislation.gov.uk/ukpga/2012/14/2012-07-17) independently shows that start date at each accepted root and ordinary displayed wording at the selected addresses.

The distinction between commencement and application is a legal reading supplied to the model. For example, [section 1(6)](https://www.legislation.gov.uk/ukpga/2012/14/section/1/enacted) first applies certain amendments to the 2013–14 tax year. Although headed “Commencement”, [section 148](https://www.legislation.gov.uk/ukpga/2012/14/section/148/enacted) and [section 178](https://www.legislation.gov.uk/ukpga/2012/14/section/178/enacted) identify company accounting periods beginning on or after 1 January 2013. We read this as an application threshold. Sections 149 and 179 close straddling periods on 31 December 2012. Section 148(2) preserves earlier operation under Schedule 17. The [explanatory notes, paragraphs 76–77 and 99–100](https://www.legislation.gov.uk/ukpga/2012/14/pdfs/ukpgaen_20120014_en.pdf#page=265) support the accounting-period reading. Commencement of an amending provision alone cannot settle when a change to an earlier Act took effect.

## Limits and checks

The receipt lists all 29 withheld sections and 13 withheld schedules, including deemed, delegated, treaty-dependent and mixed provisions. In [Schedule 24](https://www.legislation.gov.uk/ukpga/2012/14/schedule/24/enacted), paragraph 25 was prospective, paragraphs 28 and 37 depend on commencement elsewhere and paragraph 66 combines application with a deemed date for provisions of another Act. The four paragraphs, their descendants and the whole-schedule claim stay outside these rules.

The reader checks the Act's own wording separately from quoted amendments. Of 57 commencement-related passages, the only three retained describe transitions in sections 147, 177 and Schedule 17 paragraph 37(1). The [publisher's changes feed](https://www.legislation.gov.uk/changes/affected/ukpga/2012/14) contained 359 entries. All 84 commencement records concern reserved Schedules 7, 8, 22, 26 or 38. Absence of a feed entry alone cannot establish commencement.

The [printed Act, p. 622, PDF page 638](https://www.legislation.gov.uk/ukpga/2012/14/pdfs/ukpga_20120014_en.pdf#page=638) distinguishes Schedule 32 paragraph 21(2)(a) and (b) from (3)(a) and (b). Enacted, assent-day and 11 December 2026 XML flatten the four items into two repeated short identifiers while retaining distinct full identifiers. This explains 6,437 original records at 6,435 addresses. It is an XML indexing issue. The print and explanatory notes are manual cross-checks outside the automated replay.

A separate manual check illustrates the risk of carrying an original date across amendments. [Section 102(5)](https://www.legislation.gov.uk/ukpga/2012/14/section/102/2026-12-11) appears as both a deletion marker and a later insertion. The [2014 Act](https://www.legislation.gov.uk/ukpga/2014/26/schedule/1/paragraph/18/enacted) omitted the original subsection. The [2021 Act](https://www.legislation.gov.uk/ukpga/2021/26/schedule/1/paragraph/32/enacted) inserted a new subsection with that number. The default here covers only the original.

## Replay from the cached official sources

```bash
d=results/2026-12-11/primary-2012/finance
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.finance_scope_2012 --expect "$d/sources.json" --output "$t"
cmp "$d/sources.json" "$t/sources.json"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_finance_scope_2012.py
```
