# Northern Ireland horse competitions

The official changes feed attributes the same two amendments to both S.R. 2020 No. 328 and No. 329. The Assembly Examiner reported a duplicate registration on 14 December 2020 and identified **No. 328** as the rule laid before the Assembly. Its signed print matches the original XML. Lean checks that the two recorded numbers refer to one amending rule. [Examiner’s report, printed p. 8](https://www.niassembly.gov.uk/globalassets/documents/legislation/examiner-statutory-rules/2020-2021/twenty-first-report-of-the-examiner-of-statutory-rules-2020---2021.pdf#page=9) · [Signed rule](https://www.legislation.gov.uk/nisr/2020/328/pdfs/nisr_20200328_en.pdf) · [Evidence and hashes](sources.json)

The original rules started on **1 January 1993**. The 2020 Northern Ireland rule adds the power to reserve up to **20%** of prize money or profits at the start of **31 December 2020**. It covers competitions reserved for breed improvement, regional selection competitions and historic or traditional events. Those categories remain outside the non-discrimination and written-refusal-reason rules in regulations 4 and 5. The reservation must be made through a body recognised by the Department for the purpose specified in regulation 6. [Original 1992 regulations](https://www.legislation.gov.uk/nisr/1992/540/made) · [Prize reservation amendment](https://www.legislation.gov.uk/nisr/2020/328/regulation/2/made) · [Interpretation Act (Northern Ireland) s. 14](https://www.legislation.gov.uk/apni/1954/33/section/14/2026-12-11)

S.I. 2019/347 separately changes the wording in regulations 4(1) and 5 from “another” to “any” Member State. Its original trigger refers to exit day. Schedule 5 paragraph 1 of the Withdrawal Agreement Act moves that commencement to **11 p.m. on 31 December 2020**. Lean checks the earlier prize reservation start, the wording immediately before and at the later instant, and worked cases for eligibility, written reasons and the 20% cap. These are readings of the domestic provisions. Their application to an individual horse or event depends on the specified factual conditions. [Exit amendment reg. 3](https://www.legislation.gov.uk/uksi/2019/347/regulation/3/made) · [Commencement deferral](https://www.legislation.gov.uk/ukpga/2020/1/schedule/5/paragraph/1) · [Lean model](../../../../../../UKLaw/Legislation/NorthernIrelandHorseCompetitions.lean) · [Checked cases](Checked.lean)

## Replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_horse_competitions \
  --expect results/2026-12-11/published-inventory/secondary-archive/ni-all-chronological-tables/horse-competitions/sources.json \
  --output .audit-cache/ni-chronological-tables/horse-competition-replay
```
