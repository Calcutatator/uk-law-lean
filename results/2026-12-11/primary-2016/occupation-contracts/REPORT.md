# Welsh occupation contracts in Lean

The audit verifies the 2016 Act's original text and both language editions dated 11 December 2026. It checks all 1,168 entries in the Act's changes feed and all 147 entries in the electrical safety and supplementary-provisions feeds. The Lean model checks 11 groups of worked cases. [Dated English Act](https://www.legislation.gov.uk/anaw/2016/1/2026-12-11) · [Dated Welsh Act](https://www.legislation.gov.uk/anaw/2016/1/2026-12-11/welsh) · [Source receipt](sources.json) · [Lean cases](WelshOccupationCases.lean)

## Conversion and notices

The appointed day was **1 December 2022**. The model checks eligibility, the ordinary and notice-based routes to an occupation contract, selected exclusions and special timing for homelessness and supported accommodation. It checks why a qualifying earlier assured agricultural occupancy can convert without rent or other consideration, and why some 16- and 17-year-old licensees can hold a converted contract. A notice in the initial transition period may determine the contract's status as of the appointed day. The last day of that period was **31 January 2023**. [Commencement order](https://www.legislation.gov.uk/wsi/2022/906/article/2/made) · [Occupation contracts and exclusions](https://www.legislation.gov.uk/anaw/2016/1/section/7) · [Conversion schedule](https://www.legislation.gov.uk/anaw/2016/1/schedule/12)

The model distinguishes community and private landlords, secure and standard contracts, and the change when a community landlord takes over a standard contract. It checks which existing and supplementary terms carry into a converted contract, the six-month written-statement period ending **31 May 2023**, and the later written-statement deadline for a new contract-holder or a qualifying substitute contract. For a converted fixed-term contract, it checks eligibility and the timing restrictions on the landlord's notice at the end of the term. The detailed statutory classifications, prior contractual terms and qualifying circumstances are inputs to those checks. [Written statements](https://www.legislation.gov.uk/anaw/2016/1/section/31) · [2023 written-statement amendment](https://www.legislation.gov.uk/wsi/2023/556/made) · [Converted fixed-term contracts](https://www.legislation.gov.uk/anaw/2016/1/schedule/12/paragraph/25B) · [Lean model](../../../../UKLaw/Legislation/WelshOccupationContracts.lean)

## Electrical reports and rent

For the converted contracts in *Coastal Housing*, the model derives **14 December 2023** as the last day to give the first electrical condition report. The 2022 amending regulations extended the delivery period to fourteen days before the regime started. The court held that late delivery cured the failure from delivery. During the period of deemed unfitness, the applicable contract term removed the rent obligation. The communal installation check requires evidence of service to the dwelling and the landlord's interest or control. [Fitness regulations](https://www.legislation.gov.uk/wsi/2022/6/regulation/6) · [Converted contracts](https://www.legislation.gov.uk/wsi/2022/6/regulation/7) · [Fourteen-day amendment](https://www.legislation.gov.uk/wsi/2022/1076/regulation/2/made) · [*Coastal Housing*, paragraphs 127, 160 and 249](https://caselaw.nationalarchives.gov.uk/ewhc/ch/2024/2831)

*Beacon Cymru* addressed the tenants' subsequent claims to recover rent they had already paid. The court found they would have paid even if they had understood their rights. The Lean case checks the consequence of that finding for recovery based on a claimed mistake. [*Beacon Cymru*, paragraphs 34 and 71](https://caselaw.nationalarchives.gov.uk/ewhc/ch/2025/2477)

## Confirmed defects in the Welsh text

The original bilingual prints and the dated Welsh Act show three defects in Schedule 12. Paragraph 2(6)(a) prints **“fe pe bai”**, with the **l** missing from **“fel”**. Paragraph 2A(1) has an extra closing parenthesis. Paragraph 25C prints **“fel be bai”** in place of **“fel pe bai”**. The provisions commenced on 1 December 2022. The corresponding English provisions and the phrasing of adjacent Welsh provisions support the intended readings. [Dated Welsh Schedule 12](https://www.legislation.gov.uk/anaw/2016/1/schedule/12/2026-12-11/welsh) · [2022 original print, PDF page 7](https://www.legislation.gov.uk/wsi/2022/795/pdfs/wsi_20220795_mi.pdf#page=7) · [2021 original print, PDF page 76](https://www.legislation.gov.uk/asc/2021/3/pdfs/asc_20210003_mi.pdf#page=76)

The dated English edition also repeats paragraph **4(c)** of Schedule 2, the definition of a care institution. Both entries have the same text and substitution identifier. The amending instrument has one paragraph (c) in each language, and the dated Welsh edition has one. The repeated English paragraph is a consolidation error. [Dated English XML](https://www.legislation.gov.uk/anaw/2016/1/schedule/2/paragraph/4/2026-12-11/data.xml) · [Dated Welsh XML](https://www.legislation.gov.uk/anaw/2016/1/schedule/2/paragraph/4/2026-12-11/welsh/data.xml) · [Amending regulation](https://www.legislation.gov.uk/wsi/2018/195/regulation/56/made)

## Replay

Run from the repository root with the archived XML, judgment pages and original prints present in the audit cache.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_occupation_contracts \
  --expect results/2026-12-11/primary-2016/occupation-contracts/sources.json \
  --output .audit-cache/primary-cohorts/2016/occupation-replay
```
