# Police Reform and Social Responsibility Act 2011

## One overlapping appointment

The [printed order, pages 1 and 6](https://www.legislation.gov.uk/uksi/2011/3019/pdfs/uksi_20113019_en.pdf) gives two dates covering section 82(1). Article 2(c) appoints section 82(1) and (12) on **15 December 2011**. Article 3 and Schedule 1(ll) appoint section 82 except subsection (12) on **16 January 2012**. The official XML at the [second date](https://www.legislation.gov.uk/uksi/2011/3019/2012-01-16/data.xml) preserves both. [Section 82(1)](https://www.legislation.gov.uk/ukpga/2011/13/section/82/enacted) introduces the amendments in the rest of the section. The reader retains both dates and flags the conflict. It makes no finding of invalidity, continuing defect or practical harm. A later remainder clause cannot tell us which earlier date to select. The [separate review of both appointments](../police-repetition/REPORT.md) supports 15 December as the first date and explains the January transition.

## Four errors corrected before the January appointment

[SI 2012/75, article 2 and explanatory note](https://www.legislation.gov.uk/uksi/2012/75/made) identifies three incorrect cross-references and an omitted exclusion in Schedule 1 of SI 2011/3019. The [12 January selection](https://www.legislation.gov.uk/uksi/2011/3019/2012-01-12/data.xml) and 16 January selection both contain all four changes. The reader applies them before reading the 68 article 3 appointment limbs.

| Schedule 1 limb | As made | At the appointed day |
| --- | --- | --- |
| (yy) | (kkk) | (lll) |
| (bbb) | (lll) | (mmm) |
| (ccc) | (mmm) | (nnn) |
| (iii) | Excludes Schedule 11 paragraph 4 | Excludes paragraphs 2(2) and 4 |

The change feed also records [SI 2012/2892, article 8](https://www.legislation.gov.uk/uksi/2012/2892/article/8/made) changing transitional articles 7 and 8. The 14 November 2012 and 11 December 2026 selections retain the January appointment text. The recorded amendment dates come from the feed and dated XML. [Interpretation Act 1978 section 23(1)](https://www.legislation.gov.uk/ukpga/1978/30/section/23) excludes the Act-specific section 4(b) default for subordinate legislation.

## Coverage and limits

The [receipt](sources.json) records 847 commencement entries from seven orders, complete searches for later order changes and the additional correcting instrument. Each instrument's appointment days agree with the corresponding set of dates in the captured feed. This check compares calendars. The article and schedule readings supply the scope.

There are 123 readings, including 82 whole, eight remainder and 33 qualified. Across 4,157 original addresses, 2,508 have a unique whole date and a further 1,567 have a remainder bound before applying separate extent checks. Section 82(1) has conflicting dates, section 150(2) has a qualified reading only and 80 addresses lack an order reading covering the entire address in this model. Those include container provisions with separately appointed children and the direct starts in [section 157(3)](https://www.legislation.gov.uk/ukpga/2011/13/section/157/enacted). These figures describe historical order text, without deciding whether a provision continues in force.

- [Order No. 1](https://www.legislation.gov.uk/uksi/2011/2515/made) excludes section 79(2) from its first date. [Order No. 2](https://www.legislation.gov.uk/uksi/2011/2834/made) splits section 141 and limits section 150(2) to byelaws made by English local authorities. The Welsh power is separate under section 157(4).
- [Order No. 3](https://www.legislation.gov.uk/uksi/2011/3019/made) contains metropolitan district and purpose limits. They remain qualified. The Schedule 16 lists expand to 38, 11 and 253 cited subjects across the three Parts.
- [Order No. 4](https://www.legislation.gov.uk/uksi/2012/896/made) covers regulation-making purposes. [Order No. 5](https://www.legislation.gov.uk/uksi/2012/1129/made) excludes sections 119 and 121 and Schedule 10 paragraph 12 from the respective appointments. [Order No. 6](https://www.legislation.gov.uk/uksi/2012/2670/made) separately appoints section 119.
- [Order No. 7](https://www.legislation.gov.uk/uksi/2012/2892/made) supplies a remainder bound for Part 1 and selected schedules. The reader excludes section 58, already expressly commenced under section 157(3)(a). It does not infer a start for section 121 or Schedule 10 paragraph 12, resolve application to individual cases, or determine the effect of savings.

## Replay

The offline check requires the captured official sources. The unit tests use the published receipt.

```sh
d=results/2026-12-11/primary-2011/police-reform
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -B -m audit.police_reform_orders_2011 --output "$t" --expect "$d/sources.json"
cmp "$d/sources.json" "$t/sources.json"
uv run --python 3.12 --with duckdb==1.4.4 python -B -m unittest discover -s tests -p test_police_reform_orders_2011.py
```
