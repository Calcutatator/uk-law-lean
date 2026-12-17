# Welsh curriculum changes and retained words

**The three addresses found only in the dated Welsh edition are the children of Schedule paragraph 22.** In the [Welsh edition](https://www.legislation.gov.uk/mwa/2009/1/schedule/2026-12-11/welsh) the XML retains (a) and (b) within repeal markup and shows dots for (c). The [English edition](https://www.legislation.gov.uk/mwa/2009/1/schedule/2026-12-11) shows dots for the entire paragraph. Counting elements would give a misleading answer about legal effect.

## Which changes apply to a pupil?

[Regulation 1(3)](https://www.legislation.gov.uk/wsi/2022/744/regulation/1/made) sets five dates for Schedule 2. The [Welsh text](https://www.legislation.gov.uk/wsi/2022/744/regulation/1/made/welsh) sets the same dates. [Paragraph 11](https://www.legislation.gov.uk/wsi/2022/744/schedule/2/paragraph/11/made) and [its Welsh counterpart](https://www.legislation.gov.uk/wsi/2022/744/schedule/2/paragraph/11/made/welsh) remove the fourth key stage definition in the insertion in section 35, the section 116E reference in section 43(2)(a), a heading and Schedule paragraphs 21 and 22.

| Date | Additional cases covered by the commencement provision |
| --- | --- |
| 1 September 2022 | Nursery education, reception, years 1–6 and year 7 with the relevant curriculum under the 2021 Act |
| 1 September 2023 | Years 7 and 8 without that curriculum condition |
| 1 September 2024 | Year 9 |
| 1 September 2025 | Year 10 |
| 1 September 2026 | Years 11–13 |

For a year 7 pupil on 1 September 2022 the curriculum matters. Missing curriculum evidence leaves the answer open. On 1 September 2023 that condition no longer matters for year 7. The [Lean model](../../../../UKLaw/Legislation/WelshCurriculum2009.lean) fixes the pupil's circumstances at the time in question. It does not infer a pupil's year or decide cases outside the listed classes.

A separate change matters before the last stage. [The 2025 Act, Schedule 1 paragraph 60](https://www.legislation.gov.uk/asc/2025/3/schedule/1/paragraph/60/enacted) omits paragraph 22(c). Under [section 9](https://www.legislation.gov.uk/asc/2025/3/section/9/enacted) this took effect on 10 September 2025, two months after assent. For a year 11 case on that date these changes remove (c) while the 2022 instrument has yet to remove the whole paragraph for that class.

## What the sources show

* [The 2009 order, article 2(1)(n) and (r)](https://www.legislation.gov.uk/wsi/2009/3174/article/2/made) started section 43 and Schedule paragraphs 11–22 on 7 December 2009. [The 2011 order, article 2(1)(j)](https://www.legislation.gov.uk/wsi/2011/97/article/2/made) started section 35 on 19 January 2011.
* The changes feed records all five stages as applied in both languages for all five targets. The dated English notes checked at four provisions reach September 2026. The corresponding Welsh notes stop at September 2025 and the XML explicitly retains text within repeal elements. This includes the definition in [section 35](https://www.legislation.gov.uk/mwa/2009/1/section/35/2026-12-11/welsh), where a comparison of publication flags alone missed the difference inside the inserted text.
* Of the **28 differences in publication flags** across both Measures, 24 arise where the Welsh XML marks a provision or ancestor with a false Match attribute. Three involve retained repeal text. The last concerns Schedule 3 of the Local Government (Wales) Measure 2009. Only its Welsh container has an explicit repealed status. Both editions show all nine paragraphs as dots. [The repealing Act](https://www.legislation.gov.uk/anaw/2015/2/schedule/4/paragraph/23/enacted) and [appointment order](https://www.legislation.gov.uk/wsi/2016/86/article/3/made) establish the 1 April 2016 repeal.

The [reader](../../../../audit/welsh_curriculum_2009.py) checks the source passages, XML markers and 543 effects in six feeds. The [receipt](sources.json) includes the four Welsh annotations. The [Lean checks](Checked.lean) cover each boundary, the unknown group and the earlier omission of (c). These findings concern publication practice and conditional dates. No additional wording error enters the register. [Replay instructions](../REPORT.md#reproduction)
