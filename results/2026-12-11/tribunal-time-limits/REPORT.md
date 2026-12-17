# October 2026 tribunal filing transitions

The Schedule to S.I. 2026/954 has **37 relevant-date rows** across its two tables. The replay matches **23 primary legislation rows and 14 subordinate legislation rows** to the official XML and their reviewed triggers. Lean verifies the coverage and tests every listed trigger immediately before and on the 1 October cutoff for Schedule 12 to the Employment Rights Act 2025. [Commencement and transitional regulations](https://www.legislation.gov.uk/uksi/2026/954/made/data.html) · [Official tables](https://www.legislation.gov.uk/uksi/2026/954/schedule/made/data.html) · [Source rows](rows.json)

Several complaint types share a statutory provision and use different dates. A transfer consultation complaint uses completion of the transfer, while a complaint about unpaid tribunal-ordered compensation uses the tribunal's order. Agency workers' complaints about vacancies use the last date other people were informed. The pay-deduction rule uses the last qualifying payment or deduction where the complaint concerns an established series. The certificate exercises each distinction and the minimum wage records example where a 14-day period ends on 1 October. [Lean model](../../../UKLaw/Legislation/TribunalTimeLimits.lean) · [Verified table and examples](Transitions.lean)

The tables select which text of the filing rule governs. Each underlying enactment still supplies the filing period, any exceptions and the substantive conditions of the claim. The model takes evidence of the statutory event, the dates within the relevant series and any agreed alternative date. The connected holiday-pay model implements the filing periods and conciliation provisions for the reviewed routes. [Schedule 12](https://www.legislation.gov.uk/ukpga/2025/36/schedule/12/enacted) · [Holiday-pay model and receipts](../holiday-pay/REPORT.md)

```bash
uv run --python 3.12 python -m audit.tribunal_limits
lake build
lake env lean results/2026-12-11/tribunal-time-limits/Transitions.lean
```
