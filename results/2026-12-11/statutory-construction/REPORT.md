# Statutory interpretation and the response to Mercer

## Drafting mistakes and Parliamentary statements

Lean checks the conditions from *Inco Europe* as applied in *Davies*. The court must have the required certainty about the purpose, the inadvertent failure to give effect to it, and the substance of the provision that would have been made. The change must also fit within the limits of interpretation. In *Enviroco*, the court found an odd result and a possible drafting mistake. It declined the requested change because the evidence did not establish the proposed reconstruction. [*Davies*, paras. 35–37](https://supremecourt.uk/uploads/uksc_2012_0048_judgment_a0af99eaa3.pdf#page=14) · [*Enviroco*, paras. 47–49](https://supremecourt.uk/uploads/uksc_2010_0008_judgment_679fc28137.pdf#page=16) · [Lean conditions](../../../UKLaw/Interpretation/StatutoryConstruction.lean)

The model also checks the gateway for relying on a Parliamentary statement under *Pepper v Hart*. It requires ambiguity, obscurity or absurdity on the conventional reading, a statement by a minister or the Bill's promoter, and clarity on the issue being construed. The current Northern Ireland holiday-pay finding establishes the printed mismatch. The substance of a possible court interpretation needs its own evidence. [*R (O)*, para. 32](https://supremecourt.uk/uploads/uksc_2021_0062_judgment_29f9f2297e.pdf#page=12) · [*Canada Square*, paras. 138–139](https://supremecourt.uk/uploads/uksc_2021_0139_judgment_f2cb397dbd.pdf#page=49) · [Northern Ireland source review](../holiday-pay/REPORT.md)

## Convention rights and declarations

The Human Rights Act model applies the duty to read legislation compatibly under section 3 where possible. It separately checks the conditions of section 4, including that primary legislation prevents removal of the incompatibility for the covered subordinate route. The examples check the dates of the House of Lords and Supreme Court change and the Court of Protection office substitution on 1 October 2026. A declaration records the incompatibility. Any amendment requires a separate legal step. [HRA s. 3](https://www.legislation.gov.uk/ukpga/1998/42/section/3/2026-12-11) · [HRA s. 4](https://www.legislation.gov.uk/ukpga/1998/42/section/4/2026-12-11) · [S.I. 2026/723 Sch. 1 para. 19](https://www.legislation.gov.uk/uksi/2026/723/schedule/1/paragraph/19/made) · [Lean model](../../../UKLaw/Interpretation/ConventionRights.lean)

The classification uses section 21's definitions. Devolved Acts and Measures fall under its definition of subordinate legislation. For instruments made under Welsh legislation the model requires evidence of the applicable instrument category. The literal wording of paragraph (g) names paragraphs (b) to (e) individually as (b), (c), (d) and (e), and the Welsh Acts and Measures appear in (ba) and (bb). Devolution competence and the effect of an incompatible instrument remain separate questions. [HRA s. 21](https://www.legislation.gov.uk/ukpga/1998/42/section/21/2026-12-11) · [Welsh amendment](https://www.legislation.gov.uk/ukpga/2006/32/schedule/10/paragraph/56)

## Industrial action from judgment to statutory protection

In *Mercer* the Supreme Court declared section 146 incompatible with Article 11 to the extent it failed to protect trade union members from being deterred or penalised through sanctions short of dismissal for taking part in lawful industrial action organised by their union. The court held that reworking section 146 to achieve compatibility would change a fundamental feature and require legislative choices. Lean checks the declaration route and the limits of the proposed reading. [*Mercer*, paras. 94–109, 121](https://supremecourt.uk/cases/judgments/uksc-2022-0080)

The Employment Rights Act 2025 provides a separate route through section 236A. The model checks the January regulation-making power, the February commencement of the remaining provision, and the protection that became available on **30 October 2026** when the instrument prescribed detriment. It covers the protected-inducement findings, the sole or main purpose test, the next-working-day limit on repudiation and the employee-dismissal exclusion. The regulations preserve common-law deductions of pay for industrial action. The original section 236B gives a six-month primary filing period, with adjustments for conciliation and the date of the last relevant act or failure. The facts about the particular worker, action, employer conduct and filing route still need evidence. [Commencement order](https://www.legislation.gov.uk/uksi/2026/3/made) · [Prescription](https://www.legislation.gov.uk/uksi/2026/1099/made) · [Section 236A](https://www.legislation.gov.uk/ukpga/1992/52/section/236A/2026-12-11) · [Section 236B](https://www.legislation.gov.uk/ukpga/1992/52/section/236B/2026-12-11) · [Lean model](../../../UKLaw/Legislation/IndustrialActionDetriment.lean)

## Replay

The archived UK Supreme Court judgments and CLML snapshots support the checked passages and dates. The replay verifies the source fingerprints and exhibits. [Source receipt](source-receipts.json)

```bash
uv run --python 3.12 python -m audit.statutory_construction
lake build
```
