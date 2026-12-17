# Scottish alcohol expiry clause with missing references

**One historical drafting defect in section 1 of the Alcohol etc. (Scotland) Act 2010.** The original contains two incomplete references. The only appointment order found omitted section 1. Its repeal took effect on **1 May 2018**. This finding contributes no example of defective wording in force at the 11 December 2026 review.

## What was enacted

The [printed Act, printed page 1, PDF page 3](https://www.legislation.gov.uk/asp/2010/18/pdfs/asp_20100018_en.pdf#page=3) and [enacted XML](https://www.legislation.gov.uk/asp/2010/18/enacted/data.xml) agree on the heading and all five subsections after whitespace normalisation.

| Location | Printed words | Consequence |
| --- | --- | --- |
| Heading | “Section: duration of amendments” | No number accompanies the heading. |
| Section 1(1) | “amendments made by section expire” | No section identifies the amendments that would expire. |
| Section 1(5) | “day on which section comes fully into force” | No section supplies the start of either period. |

The Scottish Government explained the omission twice. The [2010 explanatory notes, paragraph 4](https://www.legislation.gov.uk/asp/2010/18/pdfs/aspen_20100018_en.pdf#page=1) and the [2012 explanatory notes, paragraph 22, printed page 5, PDF page 7](https://www.legislation.gov.uk/asp/2012/4/pdfs/aspen_20120004_en.pdf#page=7) say that the section which would have made the amendments was absent and the expiry clause had no practical effect. Those notes corroborate the reading. The statutory text controls the timing.

## What happened to section 1

1. [Section 18(1)–(2)](https://www.legislation.gov.uk/asp/2010/18/section/18/enacted) leaves commencement of section 1 to an order. The Act received Royal Assent on 15 December 2010.
2. [SSI 2011/149, article 2 and Schedule](https://www.legislation.gov.uk/ssi/2011/149/made) contains 21 rows covering sections 2–16. It skips section 1 deliberately, as its explanatory note confirms. Column 4 qualifies the entries for sections 9, 11(2)(a), 11(3) and 11(4). The reader preserves those restrictions. The [changes search](https://www.legislation.gov.uk/changes/affected/asp/2010/18) recorded no appointment for section 1. This is a bounded search of the captured record.
3. [The 2012 Act, sections 4 and 5](https://www.legislation.gov.uk/asp/2012/4/enacted) repealed the entire 2010 section subject to commencement by order. [SSI 2017/402, article 2](https://www.legislation.gov.uk/ssi/2017/402/article/2/made) appointed only a limited purpose of the **2012** section 1. [SSI 2018/88, article 2](https://www.legislation.gov.uk/ssi/2018/88/article/2/made) commenced the remaining provisions, including section 4, on 1 May 2018. The effect on the 2010 Act and the commencement of section 4 independently identify the same date and article.

The [1 October 2011 XML](https://www.legislation.gov.uk/asp/2010/18/2011-10-01/data.xml) already displays dots and a note referring to the later repeal. The [review edition](https://www.legislation.gov.uk/asp/2010/18/2026-12-11/data.xml) shows the same. Dating the repeal from the first display would precede the enactment of its statutory authority.

## What the proof establishes

[The Lean model](../../../../UKLaw/Legislation/AlcoholExpiry2010.lean) proves that the two blank references cannot yield an identifiable expiry for any supplied commencement dates or orders. The expiry of amendments and the repeal of the clause itself are separate operations. The latter follows section 4 of the 2012 Act, using the [existing commencement model](../../../../UKLaw/Legislation/ScottishMinimumPrice2012.lean). The 2012 minimum pricing regime has its own [duration and continuation rule](../../primary-2012/minimum-price/REPORT.md).

Synthetic controls exercise the rule assuming an operative clause with a known target and full commencement. A continuation requires a ministerial instrument made after the five-year period and before the end of the six-year period, with a draft laid before and approved by the Scottish Parliament. A consequential order cannot continue the amendments. Unknown approval or an incomplete order record can leave expiry unresolved. The model does not decide the content or validity of consequential provisions, reconstruct a missing section number, or supply an actual expiry date.

[The reader](../../../../audit/alcohol_expiry_2010.py) extracts the XML, feeds and PDF text outside Lean. [capture.json](capture.json) pins 15 inputs. [sources.json](sources.json) records the findings and hashes. [Checked.lean](Checked.lean) contains 32 generated checks alongside the model's six general proofs. Six Python tests passed. Offline replay with the pinned cache and Poppler produced identical bytes.

```sh
d=results/2026-12-11/primary-2010/alcohol-expiry
t=$(mktemp -d)
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.alcohol_expiry_2010 --output "$t" --expect "$d/sources.json"
cmp "$t/sources.json" "$d/sources.json"
cmp "$t/Checked.lean" "$d/Checked.lean"
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_alcohol_expiry_2010
```
