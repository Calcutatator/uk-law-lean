# Co-operative and Community Benefit Societies Act 2014

The 2014 consolidation began on **1 August 2014**. Section 1 of the 2010 Act took effect first and was repealed immediately afterwards. This explains why a date-only search can show the same date for commencement and repeal. The two entries are consistent. [2010 Act, section 1](https://www.legislation.gov.uk/ukpga/2010/7/section/1/2014-08-01) · [2014 Act, section 154](https://www.legislation.gov.uk/ukpga/2014/14/section/154)

## Confirmed wording defect in Great Britain

[Section 150(4)](https://www.legislation.gov.uk/ukpga/2014/14/section/150/2026-12-11) reads “Schedule 3 contain provisions”. The singular subject takes “contains”, as in all three adjacent references in section 151. The same wording appears on [printed page 80, PDF page 90](https://www.legislation.gov.uk/ukpga/2014/14/pdfs/ukpga_20140014_en.pdf#page=90), in the [enacted text](https://www.legislation.gov.uk/ukpga/2014/14/section/150/enacted) and in the [first-day edition](https://www.legislation.gov.uk/ukpga/2014/14/section/150/2014-08-01). The [official resources page](https://www.legislation.gov.uk/ukpga/2014/14/resources) lists no associated documents or correction slips.

Section 150 extends to England, Wales and Scotland under [section 153](https://www.legislation.gov.uk/ukpga/2014/14/section/153). No entry in the complete 91-record changes search changes section 150. The grammar defect remains in the 11 December 2026 edition. Schedule 3 exists and its heading refers back to section 150. The cross-reference works. Lean checks the captured words. The grammatical judgment is editorial.

## Order on 1 August 2014

| Order | Authority | Legal event |
| ---: | --- | --- |
| 1 | [S.I. 2014/183, article 3](https://www.legislation.gov.uk/uksi/2014/183/article/3/made) | Section 1 of the 2010 Act starts in Great Britain. |
| 2 | [2014 Act, section 154](https://www.legislation.gov.uk/ukpga/2014/14/section/154) and [Schedule 7](https://www.legislation.gov.uk/ukpga/2014/14/schedule/7/enacted) | The 2014 Act starts immediately afterwards. It repeals the 1965 Act and sections 1, 2 and 4 of the 2010 Act, subject to savings. |
| 3 | [S.I. 2014/1815, regulation 1(2)](https://www.legislation.gov.uk/uksi/2014/1815/regulation/1/made) | Consequential amendments start immediately after the 2014 Act. |
| 4 | [S.I. 2014/1822, article 1(2)](https://www.legislation.gov.uk/uksi/2014/1822/article/1/made) | The amendment to the arrangements, reconstructions and administration order starts immediately after those regulations. |

Lean checks the sequence and rejects missing predecessor links and reversed ordering. No elapsed time between the legal events is assumed. The replay checks the Treasury's cited powers, both dated 2010 editions, the two-row repeal entry for the 2010 Act, its ten changes entries and the complete changes searches for all three instruments.

## Extent and commencement

The [territory ledger](starts.json) covers all 2,153 original addresses under 155 sections and seven schedules, with four UK territory readings per address. Lean checks each root in every territory. The source replay checks that each classified address agrees with both the first-day and review-day published extents. It reports separately the 23 additional addresses appearing in the review edition.

| Classification of original text | Provision and territory rows |
| --- | ---: |
| Commenced 1 August 2014 | 4,946 |
| Outside extent | 1,734 |
| Extent unresolved | 1,932 |
| Total | 8,612 |

Section 152 has a distinct rule for extending legislation to the Channel Islands. Schedules 4, 6 and 7 need checks against the affected provisions and transitory conditions. These four roots remain unresolved in this ledger. A commencement date alone cannot establish that the wording remained in force or applied in a particular case. The ledger supplements the [general assessment](../provision-assessment/coverage.json) and overlaps its rows.

## Rules and limits

The [Lean model](../../../../UKLaw/Legislation/Societies2014.lean) checks selected rules from sections 1–4, 14, 67, 150–154 and Schedule 5. Examples cover the two-member route for registered societies, paper and electronic applications, the conditional seal requirement, the FCA's duties, existing registrations and whether an earlier act continues under a corresponding provision. The registration model concerns ordinary societies. Registration as a credit union has separate rules. The finding on the banking exception alone cannot establish a banking business.

[Schedule 5](https://www.legislation.gov.uk/ukpga/2014/14/schedule/5) can preserve an earlier legal act or redirect a reference. Context, a corresponding provision and specific savings can change the outcome. The model accepts these as findings. It leaves disputed factual and legal questions open. The source replay compares 84 selected clause texts across the three editions, normalising whitespace and apostrophes. The remaining provisions, target-by-target amendment effects and case law require further work.

[Source capture](capture.json) · [Proof receipt](sources.json) · [Lean checks](Checked.lean) · [Replay script](../../../../audit/societies_2014.py)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.societies_2014 \
  --expect results/2026-12-11/primary-2014/societies/sources.json \
  --output .audit-cache/primary-cohorts/2014/societies-replay
```

The replay uses the pinned official source cache. The optional `--download` flag obtains missing sources and verifies their hashes. A publisher update to a feed or resources page can require the original cached response for an exact match.
