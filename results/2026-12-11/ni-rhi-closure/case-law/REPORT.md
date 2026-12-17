# Northern Ireland renewable heat appeals

In **[2023] NICA 13**, the Northern Ireland Court of Appeal dismissed challenges to the 2017 renewable heat regulations and to the statutory tariff changes in 2019. The Court treated public interest, lawfulness and freedom from arbitrariness as prerequisites to the fair-balance inquiry under Article 1 of Protocol No. 1. Its assessment considered whether the individual bore an excessive burden. Compensation can inform that assessment. The Court left the compliance of future changes open at paragraph 177. [Court of Appeal judgment, para. 143](https://www.judiciaryni.uk/files/judiciaryni/decisions/The%20Renewable%20Heat%20Association%20and%20Another%20Application%20for%20Judicial%20Review.pdf#page=55) · [Conclusions, paras. 175–178](https://www.judiciaryni.uk/files/judiciaryni/decisions/The%20Renewable%20Heat%20Association%20and%20Another%20Application%20for%20Judicial%20Review.pdf#page=61)

Lean checks that a confirmed public interest leaves fair balance to be established, that arbitrary interference fails the threshold, and that an excessive burden fails the balance test. The precedence model applies the holding in the Northern Ireland High Court when the point is relevant and the holding has continuing authority. Applying it to the 2026 closure would require evidence about the new measure and affected interests. [Lean model](../../../../UKLaw/Judgments/RenewableHeatAppeals.lean) · [Proofs](Checked.lean)

The Supreme Court refused permission to appeal in both applications on **4 July 2023**. The proof records the refusals as decisions disposing of the permission applications. [Supreme Court permission decisions](https://supremecourt.uk/news/permission-to-appeal-june-2023) · [Source receipts](sources.json)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.renewable_heat_appeals \
  --expect results/2026-12-11/ni-rhi-closure/case-law/sources.json \
  --output .audit-cache/ni-rhi-closure/case-replay
```
