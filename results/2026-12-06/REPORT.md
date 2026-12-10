# UK legislation cross-reference audit

The citing corpus is the 230 UK Public General Acts enacted from 2020 through 2025. The snapshot is dated 6 December 2026. A reference can point to an older Act, a statutory instrument or legislation from a devolved legislature. [National Archives catalogue](https://www.legislation.gov.uk/ukpga/2020-2025) · [National Archives coverage](https://legislation.github.io/data-documentation/what-we-have.html)

## Coverage

| Act year | Acts with dated official XML | Source units with scanned text | Extracted reference occurrences |
|---|---:|---:|---:|
| 2020 | 29 | 1,230 | 18,901 |
| 2021 | 35 | 1,159 | 12,817 |
| 2022 | 48 | 1,787 | 19,800 |
| 2023 | 57 | 2,405 | 29,560 |
| 2024 | 25 | 723 | 10,067 |
| 2025 | 36 | 1,199 | 14,848 |
| **Total** | **230** | **8,503** | **105,993** |

- The dated XML contained 9,357 inventoried sections and schedules. The scan read eligible passages in 8,503 source units. It extracted 25,757 reference occurrences from XML tags and 80,236 from plain text.
- The scanner evaluated 50,549 occurrences against dated official CLML and 4,783 against Lex indexes. It left 47,186 occurrences without a resolved target address and 3,475 with an address but without enough target data to check it. Some older target years have no sections partition in this Lex export.
- The candidate queue contains 4,711 distinct source, target and passage combinations. Of these, 3,009 had a target absent from the checked CLML inventory and 243 cited an omission visible in CLML. The other 1,459 came from the Lex section or amendment indexes. [Coverage data](coverage.json) · [Candidate CSV](candidates.csv) · [Input hashes](sources.json)

## Confirmed publication discrepancies

In the three in-cohort provisions below, the dated revised XML retains wording that the King's Printer corrected. The online as-enacted XML incorporates the corrections. Lean checked each difference using the two downloaded XML versions.

| Provision | Revised XML dated 6 December 2026 | Published correction |
|---|---|---|
| Energy Act 2023 s232(8) | The definition of communal heat network points to **s217(2)**, which concerns the regulator. | **s216(2)** is the definition. [Revised XML](https://www.legislation.gov.uk/ukpga/2023/52/section/232/2026-12-06/data.xml) · [Definition](https://www.legislation.gov.uk/ukpga/2023/52/section/216) · [Correction slip](https://www.legislation.gov.uk/ukpga/2023/52/pdfs/ukpgacs_20230052_en_001.pdf) |
| Energy Act 2023 s248(7) | The amendment uses paragraph letters **(i), (j), (k)**. | The instructions and inserted paragraph should use **(j), (k), (l)** respectively. [Revised XML](https://www.legislation.gov.uk/ukpga/2023/52/section/248/2026-12-06/data.xml) · [Correction slip](https://www.legislation.gov.uk/ukpga/2023/52/pdfs/ukpgacs_20230052_en_001.pdf) |
| Levelling-up and Regeneration Act 2023 s188(2)(d) | The provision inserted by the amendment refers to the commencement of section 188 of the **Bill**. | The intended reference is to the **Act 2023**. [Revised XML](https://www.legislation.gov.uk/ukpga/2023/55/section/188/2026-12-06/data.xml) · [Correction slip](https://www.legislation.gov.uk/ukpga/2023/55/pdfs/ukpgacs_20230055_en_002.pdf) |

One related discrepancy sits outside the citing corpus. Finance Act 2025 s38 inserted section 41X into the Income Tax (Earnings and Pensions) Act 2003. The revised 2003 Act still displays **s41V(7)**. The cited section ends at subsection (5), and the correction slip for the 2025 Act specifies **s41W(7)**. [Revised s41X XML](https://www.legislation.gov.uk/ukpga/2003/1/section/41X/2026-12-06/data.xml) · [s41V](https://www.legislation.gov.uk/ukpga/2003/1/section/41V) · [Correction slip](https://www.legislation.gov.uk/ukpga/2025/8/pdfs/ukpgacs_20250008_en_001.pdf)

These are differences in published text. The published correction slips already identify the correct wording. Energy s232 also illustrates a limit of checking for missing targets, since both section numbers exist. The discrepancies above came from source review of corrections.

## References to omitted text

The corpus scan found **two surviving references to s220(2) of the Finance (No. 2) Act 2023**. Section 214(4)(b) directs readers to it and s220(1) says the calculation is subject to it. Finance Act 2025 Schedule 4 paragraph 66 omitted s220(2) and added Step 9 inside s220(1). Under paragraph 72(1)(f) the change applies to accounting periods commencing on or after 31 December 2023, the same start date as Part 3 under s264. Lean checked both remaining citations against the omitted subsection in the dated XML. This is the strongest drafting issue surfaced by the scan. [s214](https://www.legislation.gov.uk/ukpga/2023/30/section/214) · [s220](https://www.legislation.gov.uk/ukpga/2023/30/section/220) · [s264](https://www.legislation.gov.uk/ukpga/2023/30/section/264) · [Omitting amendment](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/66/enacted) · [Application date](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/72/enacted)

The same Act’s s225(3)(b) retains a reference to s201(4). The Finance Act 2025 omitted that subsection on a different application timetable. The Lean check verifies the literal reference and omission in the revised snapshot. The application date depends on the accounting period and any retrospection election under paragraph 72. [s225](https://www.legislation.gov.uk/ukpga/2023/30/section/225) · [s201](https://www.legislation.gov.uk/ukpga/2023/30/section/201) · [Omitting amendment](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/49/enacted) · [Transitional rules](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/72/enacted)

- **Pre-commencement review.** Schedule 1 paragraph 15(1)(f) of the Terrorism (Protection of Premises) Act 2025 cites four subparagraphs under sections 31 and 32 of the Learning and Skills Act 2000. Both sections were omitted on 1 April 2026. The dated XML still marks the citing provision prospective. Sections 93 and 95 of the Tertiary Education and Research (Wales) Act 2022 now address the corresponding duties. Whether the old citations are read through to the new provisions requires checking the applicable interpretation and savings rules. [Citing Schedule](https://www.legislation.gov.uk/ukpga/2025/10/schedule/1) · [Omission annotations](https://www.legislation.gov.uk/ukpga/2000/21/body/2026-04-01?view=plain) · [Welsh commencement order and notes](https://www.legislation.gov.uk/wsi/2026/62/made/data.html) · [Interpretation Act 1978 s17](https://www.legislation.gov.uk/ukpga/1978/30/section/17)
- **Time-limited duty.** Energy Act 2023 s158(6) cites article 3(1B) of the Renewable Transport Fuel Obligations Order 2007, omitted on 1 January 2025. The citation sits in a provision about a single consultation and progress report with statutory deadlines. [Citing section](https://www.legislation.gov.uk/ukpga/2023/52/section/158) · [Omission annotation](https://www.legislation.gov.uk/uksi/2007/3072/article/3/data.htm)
- **Transitional reference.** Sentencing Act 2020 s317(4) retains a reference to the omitted s313(3)(b) alongside its successor s313(3A)(a). Section 317(2B) limits the relevant certificate route to proceedings instituted before the end of the EU exit implementation period. The neighbouring burglary reference to s314(3)(b) remains textually present. [Citing provision](https://www.legislation.gov.uk/ukpga/2020/17/part/10/england?timeline=false) · [Omission and insertion](https://www.legislation.gov.uk/ukpga/2020/17/section/313) · [Burglary provision](https://www.legislation.gov.uk/ukpga/2020/17/section/314)

The Lean checks establish the citations and the state of their targets in the dated XML. The application of each provision depends on the governing dates and wording.

## Reproducible checks

Lean checked all 12 certificates without axioms. [Certificate source](Certificates.lean)

- The historical control for S.I. 2021/770 finds a plain-text reference to the missing regulation 9. HMRC confirmed the mistake. [Parliamentary report](https://publications.parliament.uk/pa/jt5802/jtselect/jtstatin/89/8903.htm)
- The original tumble-dryer regulation cites missing subparagraphs in S.I. 2026/318. The checker detects both written endpoints and verifies the replacement text dated 27 July 2026. [Parliamentary report](https://publications.parliament.uk/pa/jt5902/jtselect/jtstatin/10/report.html) · [Dated revision](https://www.legislation.gov.uk/uksi/2026/318/regulation/2/2026-07-27/data.xml)
- The 1947 Statutory Instruments Regulations retain a citation to the Interpretation Act 1889. Section 25 of the 1978 Act explicitly redirects it, which supplies a control for a valid legacy reference. [Regulation 1](https://www.legislation.gov.uk/uksi/1948/1/regulation/1) · [Interpretation Act 1978 s25](https://www.legislation.gov.uk/ukpga/1978/30/section/25)
- An existence check will miss some confirmed errors. The 2025 correction of the Taxation (Post-transition Period) Act 2020 replaced a reference to an existing section 42 with section 47. [Correcting Act](https://www.legislation.gov.uk/ukpga/2025/8/section/85) · [Minister's explanation](https://hansard.parliament.uk/Commons/2025-01-30/debates/9c2ce534-2916-493a-9645-ddef3bfc70b2/FinanceBill%28FourthSitting%29)

## Interpreting the count

The audit checks recorded text and amendment data. The candidate file includes unresolved legal context, incomplete indexes and parser uncertainty. An `absent_from_clml` row means the target identity is missing from the checked XML inventory. An `omission_effect_in_index` row means the bulk amendment index records a potentially relevant effect. The date and application of those indexed effects require independent verification. Candidate rows include the source excerpt and reason. They are a review queue.

The review found valid references whose IDs omitted an ancestor number, a missing web endpoint for an inserted prospective provision, and references deliberately retained for commencement, territorial extent or historical cases. The parser now checks the XML nesting as well as the published identifiers. The audit checks the written endpoints of citation ranges and excludes quoted amendments, editorial notes and prospective source text from the main XML screen. The pre-commencement example above was checked separately.

The dated XML for the Stamp Duty Land Tax (Temporary Relief) Act 2020 also illustrates a markup error. Its text expressly names Finance Act 2025 sections 50 and 51. The inline XML links identify sections 50 and 51 of the 2020 Act itself. Reviewing the words around a tag avoids treating those flags as statutory drafting defects. [2020 Act XML](https://www.legislation.gov.uk/ukpga/2020/15/2026-12-06/data.xml) · [Finance Act 2025 s50](https://www.legislation.gov.uk/ukpga/2025/8/section/50) · [Finance Act 2025 s51](https://www.legislation.gov.uk/ukpga/2025/8/section/51)

A manual review of 30 unflagged sections, five per year, found at least one clearly missed numbered target in 18 sections. The review counted untagged Parts and Chapters, references in amendment instructions, and intermediate members of ranges as omissions from the scan. Abbreviated Act names and context-dependent references also caused misses. The sample measures gaps in this set of sections. [Sample and extracted targets](sample.json) · [Manual labels and examples](sample-review.csv)

Contains public sector information licensed under the Open Government Licence v3.0. [National Archives legislation data](https://legislation.github.io/data-documentation/) · [Government Lex export](https://lex.lab.i.ai.gov.uk/#bulk-downloads)
