# Rent repayment orders in England

The Lean model checks selected rules in Part 2 Chapter 4 of the Housing and Planning Act 2016. The receipt pins the statutory wording on 30 April, 1 May and 11 December 2026, the commencement and saving clauses, and the two judgments used for worked cases. [Source receipt](sources.json) · [Lean model](../../../../UKLaw/Legislation/RentRepaymentOrders.lean) · [Source date proofs](SourceDates.lean) · [Worked proofs](Cases.lean)

## Which rules apply

The tribunal gained power for rows 1–6 on **6 April 2017** and for breach of a banning order on **6 April 2018**. The first order preserves the former Housing Act 2004 rules for qualifying unlicensed HMO and unlicensed house offences wholly before the first appointment or continuously from before it through no later than **5 April 2018**. The model routes those cases to the former Act. Other unreviewed patterns spanning the earlier appointments remain open. [First appointment and savings](https://www.legislation.gov.uk/uksi/2017/281/made) · [Remaining appointment](https://www.legislation.gov.uk/uksi/2018/393/regulation/2/made)

The Renters’ Rights Act 2025 changes the scheme from **1 May 2026**. For a continuous offence in rows 3–7 that crosses the date, the earlier wording governs the pre-May period and the amended wording governs the remainder. For a qualifying offence in that remainder, any superior landlord who committed it can fall within the scheme. The earlier wording limited orders to the immediate landlord under the relevant tenancy, as the Supreme Court held in *Rakusen*. The case concerned the tribunal’s power on the assumed tenancy facts. [Former section 40](https://www.legislation.gov.uk/ukpga/2016/22/section/40/2026-04-30) · [Amended section 40](https://www.legislation.gov.uk/ukpga/2016/22/section/40/2026-12-11) · [Saving regulation](https://www.legislation.gov.uk/uksi/2026/421/regulation/11/made) · [*Rakusen*, paragraphs 6–11 and 24–33](https://caselaw.nationalarchives.gov.uk/uksc/2023/9)

The May appointment added rows 2A–2C for the specified tenancy-reform offences. Rows 8–10 were excluded. The next order appoints **15 December 2026** for rows 9 and 10, which cover the specified database offences. On 11 December those rows and row 8 were still unavailable. For row 10 the underlying database duty depends on its own commencement and scope. [May appointment](https://www.legislation.gov.uk/uksi/2026/421/regulation/3/made) · [Database appointment](https://www.legislation.gov.uk/uksi/2026/1231/regulation/3/made)

## Application and award

The checks cover the change from 12 to 24 months for tenant applications and authority notices, the limited exception to having been the tenant at the time of the offence, and the authority’s notice and representation requirements. *Moh* fixes a whole-day tenant filing window. The case’s 4 May 2023 application window began on 5 May 2022. A duly made and effective HMO licence application supplied the defence on 4 May 2022 itself. [Application and notice provisions](https://www.legislation.gov.uk/ukpga/2016/22/part/2/chapter/4/2026-12-11) · [*Moh*, paragraphs 36–40 and 66–69](https://caselaw.nationalarchives.gov.uk/ukut/lc/2024/324)

The model also checks the recovery period by offence, rent and Universal Credit caps, the circumstances requiring the maximum award, and the rules about multiple landlords and overlap with a prior order. The corporate-landlord provision treats consent or connivance differently from neglect, which applies to specified offences. The model takes the evidence of the offence, the tenancy, the qualifying payments and any exceptional circumstances as inputs. It leaves disputed leap-day boundaries open and represents the tribunal’s power and statutory limits on its award. [Offence and award provisions](https://www.legislation.gov.uk/ukpga/2016/22/part/2/chapter/4/2026-12-11) · [Corporate liability commencement](https://www.legislation.gov.uk/uksi/2026/421/regulation/3/made)

## Replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.rent_repayment_orders \
  --expect results/2026-12-11/primary-2016/rent-repayment-orders/sources.json \
  --output .audit-cache/rent-repayment-orders/replay
```
