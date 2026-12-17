# Houses in multiple occupation in Northern Ireland

The assessment checks the original and 11 December 2026 versions of the 2016 Act. Lean verifies the **1 April 2019** start of the selected provisions against the commencement order and 17 matching effects records, including the amendment that connects the Act’s definition to the Fire and Rescue Services Order. [Dated Act](https://www.legislation.gov.uk/nia/2016/22/2026-12-11) · [Commencement and transition order](https://www.legislation.gov.uk/nisr/2019/39/made) · [Source receipts](sources.json)

## Classification and fire safety

The definition requires living accommodation, at least three people who occupy it as their only or main residence, more than two households among those residents, and rent or other consideration for occupation by at least one of them. The model applies the Schedule 1 exceptions and allows for purpose-specific changes made by regulations. It checks the statutory treatment of term-time students, seasonal workers, qualifying refuges and live-in carers. Establishing these facts for a particular property requires evidence about its occupants and arrangements. [Sections 1–4](https://www.legislation.gov.uk/nia/2016/22/part/1/2026-12-11) · [Schedule 1](https://www.legislation.gov.uk/nia/2016/22/schedule/1/2026-12-11)

The checked examples apply the resulting classification to the Fire and Rescue Services Order’s domestic-premises exception from the date of the amendment. The worked property has three residents, with the result changing if they form two households instead of three. [Fire Order definitions](https://www.legislation.gov.uk/nisi/2006/1254/part/III/chapter/V/2026-12-11) · [Fire service model](../../northern-ireland-fire-services/REPORT.md)

## Notices and existing licences

The evidence period for a household notice or continuation notice includes the day of service. The model checks the four-month continuation period, the statutory list of purposes for which it has no effect, and expiry of the treatment if the council ceases to hold the specified belief. A qualifying pre-2019 registration carries its existing conditions and expiry into the deemed licence from 1 April 2019. [Household notices](https://www.legislation.gov.uk/nia/2016/22/section/5/2026-12-11) · [Continuation notices](https://www.legislation.gov.uk/nia/2016/22/section/6/2026-12-11) · [Deemed licences](https://www.legislation.gov.uk/nisr/2019/39/article/3/made)

[Lean model](../../../../UKLaw/Legislation/NorthernIrelandHMOs.lean) · [Checked examples](HMOSourceChecks.lean)

## Replay

~~~bash
lake build UKLaw.Legislation.NorthernIrelandHMOs
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.northern_ireland_hmos \
  --output .audit-cache/primary-cohorts/2016/hmo-replay \
  --expect results/2026-12-11/primary-2016/houses-in-multiple-occupation/sources.json
~~~
