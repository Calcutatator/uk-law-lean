# Northern Ireland renewable heat scheme closure

The Assembly approved the draft closure regulations on **7 September 2026**. Regulation 1(2) makes the signed rules operative the following day. Lean checks **8 September 2026** against the official changes records, which give 7 September for 48 commencement entries and the whole revocations of the 2012, 2017 and 2025 rules checked here. The difference concerns the publisher's date. The powers in the enabling Act had commenced on 18 June 2026. [Assembly minutes, item 11.1](https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/session-2026---2027/monday-7-september-2026/) · [Signed regulations](https://www.legislation.gov.uk/nisr/2026/155/made?view=extent) · [Source receipts](sources.json)

Regulations 7–9 distinguish conversion from revocation of an accreditation. Subject to the statutory eligibility and compliance conditions, conversion is deemed effective the day after the final qualifying quarter ends. If there is no final quarter day, the Department can choose a day from 1 June to 31 August 2026. A confirmed non-conversion revokes the accreditation on commencement. Lean checks that a qualifying quarter ending 31 August can produce a conversion effective 1 September, and that non-conversion uses the later 8 September date. [Lean model](../../../UKLaw/Legislation/RenewableHeatClosure.lean) · [Proofs](Checked.lean)

Regulation 44 saves specified uses of the 2012 rules, including periodic payment entitlements that arose before commencement. Its payment saving excludes periods covered by annual closure payment entitlement. It also covers compliant pre-commencement ownership and relocation notices, prior review applications and certain debt recovery. The saving names **1 March 2027** as its cessation day. Regulation 45 saves the new review procedures for applications made before the regulations' expiry on **31 December 2038**. The proofs leave the exact instant within those ending days, individual eligibility and payment amounts open. [Transitional rules](https://www.legislation.gov.uk/nisr/2026/155/regulation/44/data.xht) · [Review saving](https://www.legislation.gov.uk/nisr/2026/155/regulation/45) · [Proofs](Checked.lean)

The Northern Ireland Court of Appeal reviewed the earlier changes to renewable heat tariffs in 2023. A separate Lean model checks when the court's property-rights test calls for a fair-balance finding. The court left future compliance open to the circumstances. [Judgment, scope and proofs](case-law/REPORT.md)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.renewable_heat_closure \
  --expect results/2026-12-11/ni-rhi-closure/sources.json \
  --output .audit-cache/ni-rhi-closure/replay
```
