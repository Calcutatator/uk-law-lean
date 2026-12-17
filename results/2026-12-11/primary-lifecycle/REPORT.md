# Legal start and ending of 2026 primary provisions

The assessment uses the 11 December 2026 snapshot of the 71 Acts and Measures in the captured primary catalogue. It combines express commencement clauses, statutory defaults and commencement instruments with the provision addresses, extents and later effects already captured. Its ledger retains the legal authority and the previous feed evidence for each provision and territory. [Coverage and proof receipts](coverage.json) · [Lifecycle ledger](lifecycle.jsonl.gz) · [Earlier feed assessment](../provision-assessment/REPORT.md)

The direct authorities add whole commencement dates for **9,763 provision-and-territory rows** that had no such date in the preceding assessment. Lean checked **30,852 scope decisions** and the classifications for all **177,404 rows**. [Lean witnesses](proofs/Timeline0000.lean)

| Commencement evidence on 11 December 2026 | Rows |
| --- | ---: |
| Whole commencement by the review day | 20,858 |
| Full commencement established by a remainder date | 854 |
| Whole commencement scheduled after the review day | 461 |
| Whole commencement authority not located | 80,713 |
| Extent unresolved | 1,588 |
| Outside the published extent | 72,930 |

## What the legal sources add

The Northern Ireland Budget Act 2026 and four Westminster Acts have whole-Act statutory default readings. The Westminster rule uses the beginning of Royal Assent day. In Northern Ireland, section 13 defines the passing day and section 14 supplies the default time of commencement. The Finance Act 2026 has its own commencement provisions, so its general default still requires checking the scope of the exceptions. [Westminster rule](https://www.legislation.gov.uk/ukpga/1978/30/section/4) · [Northern Ireland passing day](https://www.legislation.gov.uk/apni/1954/33/section/13) · [Northern Ireland commencement rule](https://www.legislation.gov.uk/apni/1954/33/section/14)

The Steel Industry (Nationalisation) Act 2026 supplies **15 July 2026** as its general commencement day. Section 63(2) makes section 60, which repeals the 2025 Act, depend on a separate appointment. The Biodiversity Beyond National Jurisdiction Act 2026 uses **12 February 2026** for the general rule and lists ten separately appointed sections. The ledger applies the exclusions to the section and its subdivisions. [Steel Act section 63](https://www.legislation.gov.uk/ukpga/2026/27/section/63) · [Biodiversity Act section 32](https://www.legislation.gov.uk/ukpga/2026/6/section/32)

Lean checks the scope of the authority against each relevant address. The proof uses the dictionary of slash-delimited address labels, with a theorem that an equality-preserving encoding preserves the ancestor and exclusion tests. The general operation reading flags 169 rows for review of later effects. The date findings concern commencement in the supported extent. Application to a particular purpose, place or person depends on the relevant provisions and their exceptions. A UK-wide inventory of provisions in force remains open. [Lean rules](../../../UKLaw/Interpretation/ProvisionLifecycle.lean) · [Address dictionary](address-segments.json)

## What can continue after ordinary expiry

### Scottish championship review

S.S.I. 2026/257 started sections 1 to 5 and Schedule 1 on **20 September 2026**. It appointed sections 17 to 32 to enforce sections 2 to 5, and sections 33 and 34 to enforce offences under those sections. Section 35 needs its own appointment, and the captured feed shows that appointment as outstanding. Once applicable, it requires the Scottish Ministers to review the Act after the Championship period, consult the named bodies and others they consider appropriate, and lay and publish their report. [Appointment order](https://www.legislation.gov.uk/ssi/2026/257/contents/made) · [Section 35](https://www.legislation.gov.uk/asp/2026/4/section/35?view=plain)

The Act specifies ordinary repeal on **31 December 2028**. Where section 35 applies and its duties are unfinished at that point, the special saving runs to the earlier of the end of publication day and **31 December 2030**. The model preserves the time question on a boundary stated only as a day. It checks the cases where a report is published during the saving, the duties were already completed or evidence of appointment or publication remains open. [Repeal and saving](https://www.legislation.gov.uk/asp/2026/4/section/40) · [Lean model](../../../UKLaw/Legislation/ChampionshipExpiry.lean) · [Scottish source receipt](scottish-expiry-sources.json)

### Scottish building-safety levy

The first order started section 9 and the financial-year rules in sections 10(3) and (4) on **1 December 2026**. The charging provision, the main calculation in section 10(1) and the expiry clause in section 53 still require commencement evidence. The 15-year clock counts from commencement of section 53. Extending the term requires regulations subject to the affirmative procedure and a statement of reasons laid with the draft. [Appointment order](https://www.legislation.gov.uk/ssi/2026/324/body/made) · [Expiry and extension power](https://www.legislation.gov.uk/asp/2026/14/section/53/enacted) · [Source receipt](scottish-expiry-sources.json)

The model verifies the appointment requirement, the initial calendar calculation, a chain of continuous extensions and the statutory saving for liabilities that accrued before expiry. Protection for an individual liability depends on the facts of accrual and any contrary provision. [Interpretation and Legislative Reform (Scotland) Act 2010 section 18](https://www.legislation.gov.uk/asp/2010/10/section/18) · [Lean model](../../../UKLaw/Legislation/BuildingSafetyLevyExpiry.lean)

### Pension consolidation and expiry

The consolidation report in Pensions Act 2008 section 28K began on **29 April 2026** and has a publication deadline of **28 April 2027**. The model checks the separate duty of the Pensions Regulator and the Financial Conduct Authority to provide information or assistance required for that report. [Report duty](https://www.legislation.gov.uk/ukpga/2008/30/section/28K/2026-12-11) · [Commencement](https://www.legislation.gov.uk/ukpga/2026/22/section/133/enacted)

The scale requirements named in section 133(5) cannot be appointed before **1 January 2030**. Section 133(6) gives an end-of-2032 test for the two asset-allocation insertions and leaves a question of statutory construction if only one begins by the cutoff. Section 40 provides a separate repeal at the end of **2035** and a five-year term for specified transition relief. The model requires evidence of the relevant appointments and preserves the power to make savings. [Pension Schemes Act 2026 section 40](https://www.legislation.gov.uk/ukpga/2026/22/section/40) · [Lean model](../../../UKLaw/Legislation/PensionSchemesSunsets.lean) · [Pension source receipt](pension-schemes-sources.json)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_lifecycle \
  --expect results/2026-12-11/primary-lifecycle/coverage.json \
  --output .audit-cache/primary-lifecycle-2026-12-11/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scottish_expiry \
  --expect results/2026-12-11/primary-lifecycle/scottish-expiry-sources.json \
  --output .audit-cache/primary-lifecycle-2026-12-11/scottish-expiry-replay.json
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.pension_schemes_sunsets \
  --expect results/2026-12-11/primary-lifecycle/pension-schemes-sources.json \
  --output .audit-cache/primary-lifecycle-2026-12-11/pension-schemes-replay.json
```
