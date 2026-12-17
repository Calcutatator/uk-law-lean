# Charges for recognition of qualifications

**The two regulation 9 revocations together cover all four UK territories from 28 March 2025.** S.I. 2025/256 covers England, Wales and Northern Ireland. S.S.I. 2025/67 covers Scotland. Neither revocation alone covers the UK. The [Lean model](../../../../../../UKLaw/Legislation/QualificationCharges.lean) proves that the two territorial lists are complementary and that their union takes effect on the stated day. The [source checks](Checked.lean) compare each extent, commencement and tariff with the respective original instrument.

| Original instrument | Commencement in regulation 1 | Written extent | Schedule rows | Monetary amounts |
| --- | --- | --- | ---: | ---: |
| [S.I. 2024/942](https://www.legislation.gov.uk/uksi/2024/942/pdfs/uksi_20240942_en.pdf) | 4 October 2024 | UK | 35 | 40 |
| [S.I. 2025/256](https://www.legislation.gov.uk/uksi/2025/256/pdfs/uksi_20250256_en.pdf) | 28 March 2025 | England, Wales and Northern Ireland | 37 | 42 |
| [S.S.I. 2025/67](https://www.legislation.gov.uk/ssi/2025/67/made) | 28 March 2025 | Scotland | 37 | 42 |

## Charges and payment

The review covers all **109 rows** in the twelve operative schedules. It checks **124 prices** in pence, plus the four non-subscriber cells marked unavailable. The two replacement price lists agree. For example, an ordinary comparability statement changes from £49.50 to £58. The previous electronic-signature charge of £7.50 has no standalone row in either replacement. Under the replacements, five standard bundle statements cost £412, while five qualification reference statements in a bundle cost £410.

The tariff function takes an established service classification and the applicable territory. It uses exact bundle sizes, contracted subscription tiers and the two ancillary price columns. Conferences are priced per delegate. The earlier definitions of standard and refugee bundles use identical descriptive wording. Both replacements expressly identify refugee organisations in the latter definition. The model leaves the price unresolved when service classification is uncertain. It does not decide the territorial connection of a transaction, whether the service met a deadline or how to combine separate services.

Regulation 7 makes payment due on submission. The 2024 text names the provider acting for the Secretary of State. The 2025 England, Wales and Northern Ireland text allows the Secretary or a provider under the stated arrangements. The Scottish text names the Scottish Ministers and specifies the roles of the provider and Secretary under arrangements involving the Secretary acting for Scottish Ministers. The model checks payment time and recipient capacity. It leaves remedies for late payment open.

## Refunds and earlier charges

Both replacements give their specified actors discretion to refund all or part of a charge paid under the applicable replacement. Only [S.I. 2025/256, regulation 8(2)](https://www.legislation.gov.uk/uksi/2025/256/pdfs/uksi_20250256_en.pdf#page=3) expressly extends this power to payments under the 2024 instrument before 28 March 2025. The corresponding [Scottish provision](https://www.legislation.gov.uk/ssi/2025/67/regulation/8/made) contains no equivalent historical limb. The checks concern the power under these regulations. A claimant’s entitlement, other remedies and the outcome of an exercise of discretion remain open.

The [Department for Education memorandum, paragraphs 5.6 and 5.14](https://www.legislation.gov.uk/uksi/2025/256/pdfs/uksiem_20250256_en_001.pdf#page=3) records concerns about competence in Scotland. Written extent alone cannot resolve the lawfulness of individual historical charges. The [Border Security, Asylum and Immigration Act 2025, section 60](https://www.legislation.gov.uk/ukpga/2025/31/section/60) separately validates qualifying fees charged **before 2 December 2025**. The rule began on Royal Assent under [section 65(3)(d)](https://www.legislation.gov.uk/ukpga/2025/31/section/65). It requires the specified charging party and one of three service conditions, covering immigration or nationality, certain early years work, or qualifying international arrangements and associated services. The validation function tests the charging date. The historical refund limb separately tests payment date.

## Reproduction and limits

The [reader](../../../../../../audit/qualification_charges.py) verifies the three original XML sources, compares the Act as enacted with its 11 December 2026 text and checks both cohort ledger hashes against [coverage](../coverage.json). The completed searches return 13 commencement entries and two territorial revocations for the 2024 instrument. No incoming changes were recorded for either replacement in those searches. This is a review through **11 December 2026**. The review does not certify completeness of the publisher's record. Python supplies the legal text, its classification and parsed amounts to Lean. The [receipt](sources.json) records the source wording, identities, prices and hashes.

From the project root using the pinned local XML cache, replay to a separate directory.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.qualification_charges \
  --expect results/2026-12-11/published-inventory/secondary-archive/2024-2025-effects/qualification-charges/sources.json \
  --output .audit-cache/qualification-charges-replay
```
