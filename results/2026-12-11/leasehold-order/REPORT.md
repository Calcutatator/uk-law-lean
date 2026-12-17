# English leasehold commencement and proceedings savings

The [Lean model](../../../UKLaw/Legislation/LeaseholdStages.lean) encodes **41 appointment clauses and six saving clauses** in [S.I. 2026/1128 regs. 2–6, as made](https://www.legislation.gov.uk/uksi/2026/1128/made). The [official XML inventory](clauses.json) identifies each clause and its date. The [Lean witnesses](OperativeDates.lean) use that inventory to check that every modeled clause is in the source and that each date agrees. The conditions for the appointments and savings were transcribed from the order and checked with examples in [UKLawTests.lean](../../../UKLawTests.lean).

## The four appointments

| Date in relation to England | Scope of the appointment |
| --- | --- |
| 6 November 2026 | [Reg. 2](https://www.legislation.gov.uk/uksi/2026/1128/regulation/2/made) lists selected provisions for making regulations under named powers. It also brings in section 68 and Schedule 11 Part 1, with section 70 to the extent it relates to that Part. |
| 1 April 2027 | [Reg. 3](https://www.legislation.gov.uk/uksi/2026/1128/regulation/3/made) includes section 53, four sections insofar as they have yet to commence, specified parts of section 58, and associated provisions. |
| 1 November 2027 | [Reg. 4](https://www.legislation.gov.uk/uksi/2026/1128/regulation/4/made) brings specified remaining sections into force. It excepts the parts of sections 55, 56 and 58 that apply to social landlords. Associated provisions are tied to the parts due to start at this stage. |
| 1 November 2028 | [Reg. 5](https://www.legislation.gov.uk/uksi/2026/1128/regulation/5/made) brings sections 55, 56 and 58 into force insofar as they remain uncommenced, together with the specified associated provisions. |

For example, the model checks that [section 62(3)](https://www.legislation.gov.uk/ukpga/2024/22/section/62/enacted) is within the 6 November appointment for regulations under the provision it inserts. Section 62(5) is outside the list in regulation 2(h). A named power and a listed subsection can still need evidence that the part of the subsection under consideration relates to use of the particular power. Likewise, a residual appointment needs evidence about earlier commencement of the wording for that purpose. The order’s definition of social landlord includes a social housing provider and a qualifying joint venture landlord.

## Proceedings issued before 1 April 2027

[Regulation 6](https://www.legislation.gov.uk/uksi/2026/1128/regulation/6/made) preserves the position for earlier-issued English proceedings as regards the amendments made by sections 62 and 63 and the specified related provisions. Section 71 has a separate saving to the extent it relates to the same two sections. The Lean tests cover proceedings issued on 31 March, proceedings issued on the cutoff day and cases without an established issue date. The saving concerns the effect of the changes on a proceeding. The appointment of the commencement day remains separate.

The model applies this instrument as made. It takes evidence about territorial application, the particular provision and purpose, earlier commencement, the landlord, related amendments and the issue date where relevant. It covers the order's appointments and savings. The rest of the 2024 Act, other orders, and the final outcome of any individual dispute require further evidence.

## Replay

```bash
lake build
lake env lean results/2026-12-11/leasehold-order/OperativeDates.lean
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.leasehold_stages
```

The Python check compares the official cached XML, generated witnesses and pinned clause inventory. The source of legislation is The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
