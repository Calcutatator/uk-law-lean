# Northern Ireland fire services

## Historical appointments and revocations

The original S.R. & O. 1947 No. 206 appoints **1 January 1948** for section 29(3) and section 30 of the Fire Services Act (Northern Ireland) 1947. The Lean reading covers those two provision addresses. [Signed 1947 print, PDF page 2](https://www.legislation.gov.uk/nisro/1947/206/pdfs/nisro_19470206_en.pdf#page=2)

Regulations 3 and 4 of S.R. & O. 1951 No. 63 revoke seven instruments from **19 April 1951**. The seven targets are 1947 Nos. 207, 208 and 209, 1949 No. 25, and 1950 Nos. 4, 5 and 6. The printed footnotes identify each number. S.R. & O. 1957 No. 77 then revokes the 1951 instrument from **1 June 1957**. The checked dates come from the operative clauses, with the printed signatures and the publisher’s chronological tables as supporting records. [1951 print, PDF page 3](https://www.legislation.gov.uk/nisro/1951/63/pdfs/nisro_19510063_en.pdf#page=3) · [1957 print, PDF page 2](https://www.legislation.gov.uk/nisro/1957/77/pdfs/nisro_19570077_en.pdf#page=2) · [1947 table](https://www.legislation.gov.uk/changes/chron-tables/ni/25)

## The 2006 Order and its pension saving

Lean checks the appointment of articles 3–24 and 53–63 on **1 July 2006**, and articles 25–52 on **15 November 2010**. Schedule 2 transfers statutory functions that the former authority could exercise immediately before the change, provided the enabling provision continues in effect. It also provides for existing acts and proceedings. [First appointment](https://www.legislation.gov.uk/nisr/2006/257/article/2/made) · [Second appointment](https://www.legislation.gov.uk/nisr/2010/328/article/2/made) · [Transfer provisions](https://www.legislation.gov.uk/nisi/2006/1254/schedule/2/2026-12-11)

Article 60 preserves article 10 of the 1984 Order and orders made under it, subject to the power to amend or repeal them. It also protects qualifying benefits granted or accrued before repeal. The 2014 pension amendment expressly identifies that saving, and the 2014 scheme amendment order cites the continued authority. The model checks the separate 2014 restrictions on benefits for later service, including the 31 March 2015 closing date, injury and compensation exceptions, and the exception for qualifying remediable service. An individual determination still needs evidence of the scheme, service and applicable exceptions. [Article 60](https://www.legislation.gov.uk/nisi/2006/1254/article/60/2026-12-11) · [2014 amendment](https://www.legislation.gov.uk/nia/2014/2/schedule/8/paragraph/16/enacted) · [2014 scheme order](https://www.legislation.gov.uk/nisr/2014/57/introduction/made) · [Section 18](https://www.legislation.gov.uk/nia/2014/2/section/18/2026-12-11)

## Current assessment and equipment duties

- Articles 25 and 26 cover workplace assessments and duties arising from control, ownership in the specified circumstances, and contractual or tenancy obligations. The model uses the statutory exclusions for relevant premises and checks the overlap between an employer’s assessment and another premises assessment.
- Regulation 3 requires regular review and a further review where there is reason to suspect the assessment has become invalid or where the circumstances have changed significantly.
- Regulation 16 can require maintenance of qualifying equipment provided under legislation repealed or revoked by the 2006 Order. For equipment supplied under other legislation, the fire safety connection must be established.
- Regulations 23 and 24 cover equipment for firefighters’ use or protection. The specific safeguarding duty can extend to the common areas of private dwellings and apply to an owner or controller.

[Dated 2006 Order](https://www.legislation.gov.uk/nisi/2006/1254/2026-12-11) · [Dated 2010 Regulations](https://www.legislation.gov.uk/nisr/2010/325/2026-12-11) · [Lean model](../../../UKLaw/Legislation/NorthernIrelandFireServices.lean) · [Source receipts](sources.json) · [Checked examples](FireServicesSourceChecks.lean)

## Replay

The replay uses the pinned official prints, chronological tables, dated XML and effects feeds.

~~~bash
lake build UKLaw.Legislation.NorthernIrelandFireServices
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_fire_services \
  --output .audit-cache/ni-fire-services/replay \
  --expect results/2026-12-11/northern-ireland-fire-services/sources.json
~~~
