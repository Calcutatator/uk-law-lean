# Three whole-enactment repeals from 2011

The dates below concern the end of each enactment as a whole. A provision may already have ceased to operate. Savings can preserve earlier effects.

| Enactment | Repeal took full effect | First complete civil day after repeal |
| --- | --- | --- |
| [European Union Act](https://www.legislation.gov.uk/ukpga/2011/12) | 31 December 2020 at 23:00 GMT | 1 January 2021 |
| [Fixed-term Parliaments Act](https://www.legislation.gov.uk/ukpga/2011/14) | Beginning of 24 March 2022 | 24 March 2022 |
| [Domestic Fire Safety (Wales) Measure](https://www.legislation.gov.uk/mwa/2011/3) | Beginning of 10 September 2025 | 10 September 2025 |

## European Union Act

[Section 23(8)](https://www.legislation.gov.uk/ukpga/2018/16/section/23/enacted) gives effect to the whole-Act entry in [Schedule 9](https://www.legislation.gov.uk/ukpga/2018/16/schedule/9/enacted). Section 24(2) follows the extent of the repealed legislation. Section 25(4) permits appointments in stages.

* On **4 July 2018**, [SI 2018/808 regulations 2 and 3(i)(iii)](https://www.legislation.gov.uk/uksi/2018/808/made) brought the repeal into force for sections 1–13, 14(1), 15(1) and Schedule 1. Comparing [3 July](https://www.legislation.gov.uk/ukpga/2011/12/2018-07-03) with [4 July](https://www.legislation.gov.uk/ukpga/2011/12/2018-07-04) verifies the loss of 168 of 237 addresses bearing text. Both indents at XML addresses section/14/a and section/14/b belong with subsection (1). Sections 14(2), 14(3), 15(2), 16–22 and Schedule 2 account for all 69 remaining addresses. These counts measure text passages, without implying that each was in operation.
* [Regulation 4](https://www.legislation.gov.uk/uksi/2018/808/regulation/4/2020-12-31) covers the balance. [SI 2020/74 regulation 3(3)](https://www.legislation.gov.uk/uksi/2020/74/made) changed its operative reference from exit day to IP completion day. The later [SI 2020/1622 regulations 2 and 3](https://www.legislation.gov.uk/uksi/2020/1622/made) name other Acts in their repeal lists.
* [Section 39(1)–(2) of the 2020 Act](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted) fixes the instant. [The Interpretation Act 1978](https://www.legislation.gov.uk/ukpga/1978/30/2020-12-31) supplies the Schedule 1 definition through sections 5 and 23(1). The publisher's final change carries a calendar date. Treating the entire date as repealed would remove an extra 23 hours.

[Regulation 8](https://www.legislation.gov.uk/uksi/2018/808/regulation/8/made) protects the validity of acts or omissions relating to parliamentary approvals or exemptions within its scope. The repeal record also refers to section 19 and [Schedule 8 paragraph 37](https://www.legislation.gov.uk/ukpga/2018/16/schedule/8/paragraph/37). The latter is subject to other provisions. This audit leaves individual continuity questions open.

## Fixed-term Parliaments Act

[The 2022 Act](https://www.legislation.gov.uk/ukpga/2022/11/enacted) repeals the Act in section 1 and takes effect on Royal Assent under section 6(3). Section 6(2) follows the prior extent. Section 5(2) explicitly preserves the amendments and repeals made by the 2011 Schedule, even though the changes feed has an empty savings list. Section 2 separately revives specified prerogative powers. Both UK cases retain the general qualifications of [Interpretation Act sections 15 and 16](https://www.legislation.gov.uk/ukpga/1978/30/section/16).

Five other recorded effects remain separate. The feed records section 5 omitted on 17 February 2015, a substitution in section 3(1), an application of section 2 and exclusions concerning sections 1(5) and 2(7). The whole-Act check does not resolve those provisions' earlier histories.

## Domestic Fire Safety (Wales) Measure

[Schedule 1 paragraph 26](https://www.legislation.gov.uk/asc/2025/3/schedule/1/paragraph/26/enacted) repeals the Measure. The [Welsh text](https://www.legislation.gov.uk/asc/2025/3/enacted/welsh) agrees. Both versions give Royal Assent as 10 July 2025. [Section 9(2)(b) and (d)](https://www.legislation.gov.uk/asc/2025/3/section/9/enacted) give section 4 and Schedule 1 a two-calendar-month period beginning with that day. Section 9(3) singles out paragraph 22(2)(a)(i). The order power in subsections (4) and (5) covers other provisions.

The recorded extent is England and Wales and territorial application is Wales. The [Legislation (Wales) Act 2019](https://www.legislation.gov.uk/anaw/2019/4/2025-09-10) supplies the interpretation and savings rules in sections 3–6, 29 and 33–34. Earlier changes to section 6 under SI 2013/2723 and SI 2018/195 and qualified commencements remain separate. Repealing this Measure alone says nothing conclusive about present building requirements.

## Verification boundary

The [reader](../../../../audit/repeals_2011.py) checks texts, amendments, complete affected-legislation feeds, operative references and dated annotations. The [receipt](sources.json) records official URLs and hashes. [Lean](Checked.lean) checks the encoded periods, instants, partition and examples of general savings conditional on the stated facts. The mapping from source text to legal categories remains a reviewed input. The checks do not establish all prior starts, all consequential amendments or the outcome of any individual claim.

Offline replay uses the cached official XML and feeds.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.repeals_2011 --expect results/2026-12-11/primary-2011/repeals/sources.json
~~~
