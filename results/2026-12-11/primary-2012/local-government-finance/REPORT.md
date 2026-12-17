# Local Government Finance Act 2012

**Sections 1–12, 14–22 and Schedules 1–4 began at the start of 31 October 2012.** [Interpretation Act 1978 section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2012-10-31) supplies the Royal Assent date where a provision has no commencement rule. The [assent-day edition](https://www.legislation.gov.uk/ukpga/2012/17/2012-10-31) corroborates those 21 sections and four schedules. [Section 22](https://www.legislation.gov.uk/ukpga/2012/17/section/22/enacted) gives England and Wales as the general extent. Section 17 also extends to Scotland and sections 18 and 20 extend across the UK.

**Section 13 remains outside that default.** [Section 13(2)](https://www.legislation.gov.uk/ukpga/2012/17/section/13/2026-12-11) requires an order for the section as a whole. The publisher marks it prospective. Both proposed changes to [the 1992 Act, section 6(2)](https://www.legislation.gov.uk/ukpga/1992/14/section/6/2026-12-11) are recorded as prospective, undated and unapplied. The target still contains the conjunction after paragraph (e) and has no paragraph (ea). The proposed mortgagee rule concerns dwellings in England. No appointed day was established. [Interpretation Act section 13](https://www.legislation.gov.uk/ukpga/1978/30/section/13/2012-10-31) permits some preparatory steps without establishing that the substantive amendment has commenced.

## Application and later changes

Of [243 published effects made by the Act](https://www.legislation.gov.uk/changes/affecting/ukpga/2012/17), 241 carry the assent date. Of these, 193 refer to financial-year conditions in sections 1–7. They concern 2013–14 onwards. [Section 10(4)–(5)](https://www.legislation.gov.uk/ukpga/2012/17/section/10/enacted) sets an initial scheme deadline of 31 January 2013 and allows amendment. Sections 11 and 12 limit the financial years for regulations and determinations. The review period in section 9(2) is a separate duty.

The one recorded later change affecting this Act concerns [Schedule 3 paragraph 31](https://www.legislation.gov.uk/ukpga/2012/17/schedule/3/paragraph/31/2026-12-11). [The 2014 repeal table](https://www.legislation.gov.uk/ukpga/2014/2/schedule/1/part/2/enacted) and [the appointing order](https://www.legislation.gov.uk/uksi/2015/841/article/3/made) support 1 April 2015, subject to transitional provisions and savings. The model leaves individual saved cases open.

The [reader](../../../../audit/local_government_finance_2012.py) verifies the statutory words, dates and [source receipts](sources.json). [Lean](Checked.lean) checks the default and delegation rules, every section and schedule boundary and the effect totals. This is a historical commencement assessment.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.local_government_finance_2012 --expect results/2026-12-11/primary-2012/local-government-finance/sources.json --output .audit-cache/local-government-finance-replay
```
