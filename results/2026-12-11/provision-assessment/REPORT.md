# Commencement and later effects for 2026 primary legislation

The assessment covers **44,351 provision addresses** across all **71 Acts and Measures** in the captured 2026 primary catalogue. The run used 71 original XML captures, 69 whole revised editions dated 11 December 2026 and all 71 published changes feeds. Lean verified **7,307 comparisons** between commencement records and reviewed clauses, including comparisons for individual members of tagged ranges and lists. It also checked the resulting classifications for **177,404 provision-and-territory rows**. [Coverage, sources and proof receipts](coverage.json) · [Earlier review of the governing clauses](../primary-commencement/REPORT.md)

## What the sources establish

| Published commencement stages and additional effects | Count |
| --- | ---: |
| Stages in the published feeds | 7,235 |
| Stage comparisons after expanding tagged ranges and lists | 7,307 |
| Comparisons with a matching whole commencement date and scope | 810 |
| Comparisons where only a remainder appointment was corroborated | 60 |
| Comparisons that flagged a conflicting date | 1 |
| Additional effects, including removals and applications of other rules | 239 |

| Provision and territory on 11 December 2026 | Rows |
| --- | ---: |
| Corroborated date by the review day and wording displays | 11,159 |
| Later date supported by prospective wording | 278 |
| Wording displays with a corroborating future date annotation | 8 |
| Wording displays before a corroborated future date with no matching annotation | 3 |
| Later effects require review | 108 |
| Outside the published extent | 72,903 |
| Whole commencement date uncorroborated | 92,945 |

Each comparison uses the exact official clause link and the affected address, verified against the structure of the original or revised Act. It distinguishes legal extent from territorial application. A Wales-only application record supplies evidence for the Wales row. Findings for the whole and for a remainder are recorded independently, and conditions and savings are retained. The analysis treats unknown or undated changes as requiring further review when they could affect the provision. [Commencement stages](commencement-stages.jsonl.gz) · [Other effects](later-effects.jsonl.gz) · [Provision and territory ledger](provisions.jsonl.gz) · [National Archives changes feeds](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation)

These results describe the agreement between captured sources and reviewed commencement clauses. Continuing force also depends on the applicable wording, later legal changes, purpose and transitional rules. Two Acts have only an original edition in this capture. The force and application of provisions in older and subordinate legislation remain open. [Formalization status](../../../research/formalization-status.md)

## Finance Act 2026 date discrepancy

The captured changes feed records Finance Act 2026 section 106 as wholly in force on **18 March 2026**. It links to section 107(2)(b), which gives **1 April 2027**. The revised section’s annotation gives the April date as well. The model uses that statutory date. The earlier, purpose-limited commencement at Royal Assent applies to section 105’s regulation-making provisions and related amendments. This finding concerns the publication feed and leaves the count of defects in statutory wording or references unchanged. [Section 106 and annotation](https://www.legislation.gov.uk/ukpga/2026/11/section/106/2026-12-11) · [Section 107](https://www.legislation.gov.uk/ukpga/2026/11/section/107) · [Official changes feed](https://www.legislation.gov.uk/changes/affected/ukpga/2026/11/data.feed?results-count=100&sort=modified&page=3) · [Pinned evidence](recycling-source-receipt.json)

The Lean model applies section 106 to the definition of recovered material in the Finance Act 2021. A qualifying pre-consumer input can meet the reviewed definition before 1 April 2027. From that date it has to qualify through the post-consumer route. The model preserves the requirements that the material replace a primary input and would otherwise become waste or be used for energy recovery. [Receiving provision](https://www.legislation.gov.uk/ukpga/2021/26/section/49/2026-12-11) · [Lean model](../../../UKLaw/Legislation/RecyclingCommencement.lean)

## Published text awaiting commencement

The revised Sovereign Grant Act shows sections 1(1) and 2(1) alongside provisions that started at Royal Assent. Its annotations place both changes on **1 April 2027**, in agreement with section 4(2). The Act starts the reporting and review exemptions in sections 1(2) and 2(2) earlier. [Sections 1 and 2](https://www.legislation.gov.uk/ukpga/2026/28/body/2026-12-11) · [Section 4](https://www.legislation.gov.uk/ukpga/2026/28/section/4)

The revised Tobacco and Vapes Act shows three amendments in Schedule 9 paragraph 15(a), (b) and (d) without a corresponding future date annotation in the captured XML. S.S.I. 2026/210 appoints **29 April 2027** for those three changes and starts paragraph 15(c) in October 2026 immediately after the alignment of the vaping-product definition. The model checks the separate October and April scopes, the treatment of pending applications and legacy banning orders, and the continued use of the former business definition for section 20(1) until the April change. [Appointment](https://www.legislation.gov.uk/ssi/2026/210/regulation/2/made) · [Savings](https://www.legislation.gov.uk/ssi/2026/210/regulation/3/made) · [Receiving offence](https://www.legislation.gov.uk/asp/2010/3/section/20/2026-12-11) · [Source receipt](scottish-registration-source-receipt.json) · [Lean model](../../../UKLaw/Legislation/ScottishRetailerRegistration.lean)

## Replay

The replay uses the archived National Archives XML and checks the ledger hashes and Lean witnesses against the checked receipt.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.provision_assessment \
  --expect results/2026-12-11/provision-assessment/coverage.json \
  --output .audit-cache/provision-assessment-2026-12-11/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.recycling_commencement \
  --expect results/2026-12-11/provision-assessment/recycling-source-receipt.json \
  --output .audit-cache/provision-assessment-2026-12-11/recycling-replay.json
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scottish_retailer_registration \
  --expect results/2026-12-11/provision-assessment/scottish-registration-source-receipt.json \
  --output .audit-cache/provision-assessment-2026-12-11/scottish-registration-replay.json
```
