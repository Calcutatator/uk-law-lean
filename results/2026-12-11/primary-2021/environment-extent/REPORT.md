# Environment Act 2021 section 56

**One Scottish row changes from an open start to outside extent.** The original annual ledger is unchanged. The English, Welsh and Northern Irish dates are preserved.

| Territory | Reviewed result | Authority |
| --- | --- | --- |
| England and Wales | 9 January 2022 | [Section 147(2)(f)](https://www.legislation.gov.uk/ukpga/2021/30/section/147/enacted) sets two months from assent on 9 November 2021 |
| Northern Ireland | 28 February 2022 | Section 147(6)(h) and [S.R. 2022/54 article 2(1)(h)](https://www.legislation.gov.uk/nisr/2022/54/article/2/made) |
| Scotland | Outside extent | [Section 146(3)(e)](https://www.legislation.gov.uk/ukpga/2021/30/section/146/enacted) and [Climate Change Act 2008 section 99(3)](https://www.legislation.gov.uk/ukpga/2008/27/section/99) |

## Reason for the change

[Section 56](https://www.legislation.gov.uk/ukpga/2021/30/section/56/enacted) consists of a single instruction inserting the registration power into Schedule 6 to the 2008 Act. The numbered material in the quotation belongs to that Schedule. The annual ledger accordingly contains just one section 56 address in each territory.

The express exceptions in section 146(3)(a)–(d) omit section 56. Paragraph (e) therefore gives this amendment the extent of its target. The target's own extent provision limits Schedule 6 to England, Wales and Northern Ireland. The 2014 [Northern Ireland terminology change](https://www.legislation.gov.uk/nia/2014/7/section/1/enacted) alters the description of carrier bags in section 99(3) and leaves the territorial words intact. The original and revised versions at assent, each territorial start and 11 December 2026 support this reading. [Paragraph 6A](https://www.legislation.gov.uk/ukpga/2008/27/schedule/6/paragraph/6A) matches the insertion, including numbered descendants.

The amending section's XML group displays UK-wide extent. The amended Schedule and the enacted rule supply the narrower extent. The ledger label `outsidePublishedExtent` here records that statutory reading despite the broader source tag. Absence of a Scottish appointment alone would be insufficient. No conclusion follows about current regulations, fees or liabilities.

## Verification and further review

The [reader](../../../../audit/environment_extent_2021.py) checks the source editions and the three complete affected-legislation feeds, containing 984, 82 and 0 entries respectively for the 2021 Act, the 2008 Act and the NI Order. The [receipt](coverage.json) preserves the later-effect flag and both appointment references. [Lean](Checked.lean) checks statutory inheritance given the reviewed targets and exceptions, the two-month date, and all four outcomes. Text extraction, address matching and legal interpretation remain separate checks.

The other Scottish rows listed in the receipt remain unchanged. Review of sections 59, 61, 65 and 67 requires the Northern Ireland waste instruments. Sections 57, 58, 64 and 69 need separate checks for each target. Section 72 and Schedule 11 concern air quality. Sections 78–88 and 94–96 require the water and drainage legislation, including exceptions to the normal extent and amendments to other Acts. These checks should cover existing starts as well as open rows.

To repeat offline with the official captures available, run

~~~sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.environment_extent_2021 --expect results/2026-12-11/primary-2021/environment-extent --output .audit-cache/environment-extent-replay
~~~
