# When did section 82(1) first start?

**15 December 2011** is the supported first date for the introductory subsection of [section 82](https://www.legislation.gov.uk/ukpga/2011/13/section/82/enacted). The order names the same subsection again on 16 January 2012. A court ruling on that repetition is outside this review. The calculation assumes the two express appointments are valid and asks when each subsection first started.

The [printed order](https://www.legislation.gov.uk/uksi/2011/3019/pdfs/uksi_20113019_en.pdf) shows the first appointment on page 1, the transitional rule on page 4 and the second list on page 6. Article 2(c) covers subsections (1) and (12) in December. Article 3 and Schedule 1(ll) cover every subsection except (12) in January. Neither narrows the appointment of subsection (1) by territory or purpose. The order's amendments leave these provisions unchanged. [Interpretation Act 1978 section 4(a)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/enacted) sets the beginning of an appointed day. The first-day reading follows from the overlapping lists and the earlier unconditional appointment.

The [December edition](https://www.legislation.gov.uk/ukpga/2011/13/2011-12-15/data.xml) gives section 82(1) a version beginning on that day and ending on 16 January. The [January edition](https://www.legislation.gov.uk/ukpga/2011/13/2012-01-16/data.xml) begins a new version on 16 January with the same introductory wording and retains the December annotation. This explains why the later XML start attribute alone would give a misleading answer.

## Which amendments were operative?

| Date | Appointment and effect |
| --- | --- |
| 15 December 2011 | Section 82(1) introduces the amendments. Subsection (12) inserts [Police Act 1996 section 50(2A) and (2B)](https://www.legislation.gov.uk/ukpga/1996/16/section/50/2011-12-15). |
| 16 January 2012 | Subsections (2) to (11) start. The [published section 42](https://www.legislation.gov.uk/ukpga/1996/16/section/42/2012-01-16) incorporates ten textual changes. [Article 9(1) and (3)](https://www.legislation.gov.uk/uksi/2011/3019/article/9/made) keeps the prior text effective with two specified modifications pending commencement of section 1. |
| 22 November 2012 | The remaining Part 1 provisions start under [SI 2012/2892, article 2(a)](https://www.legislation.gov.uk/uksi/2012/2892/article/2/made). The evidence identifies no earlier appointment of section 1. Its [published commencement](https://www.legislation.gov.uk/ukpga/2011/13/section/1/2012-11-22) ends the article 9 transition. |

The [underlying receipt](../police-reform/sources.json) retains both section 82(1) readings. The annual calculation excludes just that subsection from the later whole-start evidence. The [Lean model](../../../../UKLaw/Legislation/PoliceRepetition2011.lean) proves that the intersection consists of subsection (1) and that removing the repeated occurrence preserves the first date for every subsection. The [23 checks](PoliceRepetition.lean) include all twelve subsection dates and transition boundaries. The [source checks](sources.json) verify XML and print evidence separately from the Lean proof. These checks cover historical timing only.

## Replay

The offline run uses the captured official XML and printed order. The optional `--download` flag can populate a missing cache.

```sh
d=results/2026-12-11/primary-2011/police-repetition
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -B -m audit.police_repetition_2011 --output "$t" --expect "$d/sources.json"
cmp "$d/sources.json" "$t/sources.json"
cmp "$d/PoliceRepetition.lean" "$t/PoliceRepetition.lean"
uv run --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_police_repetition_2011
```
