# Care Act charging and emergency savings in England

## Ordinary charging and the care-cost cap

The Care Act 2014 makes commencement of Part 1 depend on an appointment. The 2014 order brought section 14(5)–(8) into force for specified regulation-making purposes on **1 October 2014**. The 2015 order brought section 14(1) and (3)–(8) into force as far as they remained uncommenced on **1 April 2015**. Its appointment excludes section 14(2), which points to the care-cost cap. The complete Care Act search contains **321 commencement records** and shows no appointment for sections 15 and 16. The dated XML displays both provisions as prospective. [Care Act s. 127](https://www.legislation.gov.uk/ukpga/2014/23/section/127) · [2014 order](https://www.legislation.gov.uk/uksi/2014/2473/pdfs/uksi_20142473_en.pdf#page=1) · [2015 order](https://www.legislation.gov.uk/uksi/2015/993/pdfs/uksi_20150993_en.pdf#page=1) · [Source receipts](sources.json)

Article 7(2) of the 2014 order gives section 17(8) a transitory reading until section 15(1) commences. Under that reading, the contribution reference is to the cost of providing care and support to the adult. The enacted text introduces an accrued-cost distinction that changes the contribution reference once the cap applies. Lean checks the transitory reading using the appointment evidence in this audit. [2014 order, art. 7](https://www.legislation.gov.uk/uksi/2014/2473/article/7/made) · [Lean checks](Checked.lean)

## Financial assessments for pandemic-era care

The English emergency arrangements started on **31 March 2020**. S.I. 2021/856 sets **17 July 2021** as the expiry day for the general dispensation from section 17 assessments. Section 89(2)(r) preserves paragraphs 3(2)–(3) and 10 of schedule 12 for earlier emergency-period services. A local authority must have carried out a section 17 assessment before charging for care covered by paragraph 3(2), even if it had made no eligibility determination under section 13. Paragraph 10 permits a later assessment where the authority began to meet the relevant needs during the emergency, would otherwise have been entitled to charge and had decided to defer the assessment. [2020 appointment](https://www.legislation.gov.uk/uksi/2020/388/regulation/2/made) · [2021 expiry](https://www.legislation.gov.uk/uksi/2021/856/pdfs/uksi_20210856_en.pdf#page=2) · [Coronavirus Act s. 89(2)(r)](https://www.legislation.gov.uk/ukpga/2020/7/section/89) · [Schedule 12](https://www.legislation.gov.uk/ukpga/2020/7/schedule/12)

## Reablement and the personal expenses allowance

Regulation 3(1)(b) protects qualifying intermediate care and reablement services from charges for the first six weeks, or the specified period if shorter. Under regulation 6, the weekly personal expenses allowance for the care-home residents covered by that regulation increased from **£30.65 to £31.80** on **6 April 2026**. Lean checks the date change, the boundary of the free period and whether a charge would leave less than a given statutory floor. The result for a particular person depends on the applicable rules and assessed income. [Regulation 3](https://www.legislation.gov.uk/uksi/2014/2672/regulation/3?view=plain) · [Original 2026 amendment](https://www.legislation.gov.uk/uksi/2026/213/made/data.xht?view=snippet&wrap=true) · [Lean model](../../../../UKLaw/Legislation/CareCharging.lean) · [Proofs](Checked.lean)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.care_charging \
  --expect results/2026-12-11/primary-2014/care-charging/sources.json \
  --output .audit-cache/primary-cohorts/2014/care-charging/replay
```
