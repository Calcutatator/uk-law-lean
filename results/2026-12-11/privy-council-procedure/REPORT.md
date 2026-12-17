# Privy Council appeal procedure

The 2024 Order was made on 2 October 2024. The Order’s ordinary start was 3 October. Its scheduled Rules came into force on 2 December, when article 3 revoked the 2009 Order subject to rule 63. The official changes feed records the qualified revocation of the 2009 Order and had no entries affecting the 2024 Order at capture. [2024 Order](https://www.legislation.gov.uk/uksi/2024/997/pdfs/uksi_20240997_en.pdf) · [2009 Order](https://www.legislation.gov.uk/uksi/2009/224/made) · [Source receipts](sources.json)

## What Lean checks

- Rule 63 carries forward the 2009 Rules for appeals already proceeding and for permission applications or notices filed under old rules 11 and 18 before the change. The Committee or Registrar can direct otherwise.
- Rule 13 ordinarily allows 56 days from the decision below, or from the lower court’s later refusal of permission. Under rule 20 a separate 56-day period runs from the grant of discretionary permission or final leave below.
- A Committee grant under rule 19 turns the application into the notice of appeal, limits the grounds to those allowed and requires a notice of intention to proceed within 14 days. The applicant must serve respondents and interveners from the court below. A non-portal applicant must file a certificate of service.
- The deadline model applies a verified Registry opening calendar and midnight in the place of filing. An individual variation, public funding extension or portal outage needs evidence of the resulting deadline. The ordinary filing rules distinguish tracked delivery from the date of sending.

[Rules 4, 6, 7, 13, 19, 20 and 63](https://www.legislation.gov.uk/uksi/2024/997/schedule/made/data.xht?view=snippet&wrap=true) · [Practice directions](https://jcpc.uk/appeal-process/practice-directions) · [Lean model](../../../UKLaw/Legislation/PrivyCouncilProcedure.lean) · [Checked examples](PrivyCouncilSourceChecks.lean)

## Public case records

The Committee granted permission to appeal in *Sinclair* on 10 December 2025, after the new Rules began. Lean computes 24 December as the ordinary last day for the notice of intention to proceed. Verifying actual compliance would require the filing record and evidence of any adjustment. The entry records the date of issue of the permission application, and the date of any earlier refusal below remains unverified. [*Sinclair* docket](https://jcpc.uk/cases/jcpc-2025-0066)

The anonymised Bermuda docket for *A and 6 others v C and 13 others* records issue on 19 November 2024 and judgment on 19 March 2026. Its dates straddle the transition. A determination of the applicable saving at judgment requires evidence of the qualifying filing or proceedings and any direction displacing the saving. [Official docket](https://jcpc.uk/cases/jcpc-2024-0094) · [Published judgment](https://caselaw.nationalarchives.gov.uk/ukpc/2026/11)

This model covers selected general appellate procedures under a UK statutory instrument. Rights of appeal from each originating jurisdiction, the merits of these cases and the Committee’s special jurisdictions are outside the verified coverage.

## Replay

The replay uses the pinned official XML, complete changes feeds and the two public dockets.

~~~bash
lake build UKLaw.Legislation.PrivyCouncilProcedure
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.privy_council_procedure \
  --output .audit-cache/privy-council-procedure/replay \
  --expect results/2026-12-11/privy-council-procedure/sources.json
~~~
