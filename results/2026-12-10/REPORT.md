# UK statute book audit

Run on 10 December 2026. The audit uses the government's 6 December Lex export, six years recovered from the live Lex API, and two pinned archives for remaining gaps. It covers Westminster and devolved Acts, statutory instruments and rules, older legislation and EU-origin material held by the UK sources. The government export supplied 2,627,944 amendment records for screening. The [coverage file](coverage.json) gives the measured denominators and the [source ledger](bulk-sources.json) pins the inputs. [Lex bulk downloads](https://lex.lab.i.ai.gov.uk/#bulk-downloads) · [National Archives coverage](https://legislation.github.io/data-documentation/what-we-have.html)

## What turned up

| Published provision | Finding |
| --- | --- |
| [Keadby 3 Order 2022, Schedule 13 paragraph 19](https://www.legislation.gov.uk/uksi/2022/1396/schedule/13/paragraph/19/2026-12-06) | A marine licence condition bars piling through **31 November**. The made and 6 December revised editions both show the date. |
| [Countryside Access (Local Access Forums) (Wales) (Coronavirus) Regulations 2021, regulation 8](https://www.legislation.gov.uk/wsi/2021/399/made) | The operative rule for annual reports says **31 April 2021**. The explanatory note gives 30 April. Regulation 8 ceased to have effect at the end of 2021. |
| [Electricity (Non-Fossil Fuel Sources) (England and Wales) Order 1998, Schedule 1](https://www.legislation.gov.uk/uksi/1998/2353/schedule/1/made) | Six definitions give **31 November 2018** as the end of period 21. The register counts this as one drafting issue. |
| [Electricity and Gas (Energy Company Obligation) Order 2022, article 45(2)](https://www.legislation.gov.uk/uksi/2022/875/article/45/2026-12-06) | The application deadline reads **31 June 2023**. Ofgem administered it as **30 June 2023**. [Ofgem supplier guidance, paragraph 5.5](https://www.ofgem.gov.uk/sites/default/files/2025-12/eco4_guidance_supplier_administration_guidance.pdf#page=37) |
| [Bridlington Harbour Revision (Constitution) Order 2004, article 5(3)](https://www.legislation.gov.uk/uksi/2004/1426/made) | The first commissioners were appointed in three groups with terms ending on **31 September** in 2005, 2006 and 2007. This came from a year recovered through the live Lex API. |
| [Finance Act 2024, Schedule 9 paragraph 127(3)](https://www.legislation.gov.uk/ukpga/2024/3/schedule/9/paragraph/127) | The audit-date text includes **“the the application”** in the certification deadline. |
| [Health and Social Care Act (Northern Ireland) 2022, Schedule 1 paragraph 199](https://www.legislation.gov.uk/nia/2022/3/schedule/1/paragraph/199) | The audit-date text repeats **“the”** before naming the Health and Personal Social Services (Northern Ireland) Order 1991. |
| [Historic Environment (Wales) Act 2023, section 50(9)](https://www.legislation.gov.uk/asc/2023/3/section/50/enacted) | The enacted text says **“the the successor”** in the rule on revoking an easement or right. |
| [Stamp Duty Land Tax (Temporary Relief) Act 2020, section 1(6A)(b)](https://www.legislation.gov.uk/ukpga/2020/15/section/1/2026-12-06) | The published words cite [Finance Act 2025, section 51](https://www.legislation.gov.uk/ukpga/2025/8/section/51). The XML link points to a section 51 inside the 2020 Act. |
| [National Insurance Contributions Act 2022, section 2(2A)(b)](https://www.legislation.gov.uk/ukpga/2022/9/section/2/2026-12-06) | The published words cite [Finance (No. 2) Act 2023, section 332(4)(b)](https://www.legislation.gov.uk/ukpga/2023/30/section/332). The XML points inside the 2022 Act. |

The [reviewed evidence register](reviewed-evidence.json) establishes 14 wording defects across original and revised editions, two published link defects, two confirmed citations to an omitted section, and four controls. It counts the repeated Bridlington term-date pattern once. The exact edition and evidence hash accompany each case. The [Lean witnesses](Reviewed.lean) replay the extracted observations. The [earlier pilot](../2026-12-06/REPORT.md) also established three surviving references to omitted provisions in the Finance (No. 2) Act 2023.

The 6 December revised [NHS (Pharmaceutical Services) (Wales) Regulations 2020, regulation 2](https://www.legislation.gov.uk/wsi/2020/1073/regulation/2/2026-12-06) still cite section 8B(1)(a) of the Opticians Act 1989 in both prescribing definitions. The general text of [section 8B](https://www.legislation.gov.uk/ukpga/1989/44/section/8B/2026-12-06) was omitted on 31 December 2020. A specific saving continues the earlier provisions for some visiting opticians. The measured result is two literal citations to an omitted section, with the saving recorded alongside them. [Saving in S.I. 2019/593, Schedule 5 paragraph 26](https://www.legislation.gov.uk/uksi/2019/593/schedule/5/part/2/2026-12-06)

## Coverage

The pipeline screened **2,078,046 text units**. It associated **1,553,051** units with **157,806** domestic legislative identifiers and **207,022** units with **38,421** EU-origin identifiers. It also read **317,973** units whose source labels could not be tied to a canonical legislative identifier. Most of those were labelled OCR. The identifiers come from the assembled sources and can include multiple designations for an item. Units are distinct source records after the pipeline's eligibility and deduplication rules.

Of 166,023 domestic identifiers in the assembled metadata catalogue, 156,943 had matching text. A further 863 domestic text identifiers came without matching catalogue metadata.

| Legislative series | Identifiers with text |
| --- | ---: |
| Westminster Public General Acts | 11,512 |
| UK Statutory Instruments | 101,384 |
| Scottish Parliament Acts | 390 |
| Scottish Statutory Instruments | 10,576 |
| Senedd Acts, Assembly Acts and Assembly Measures | 97 |
| Welsh Statutory Instruments | 6,395 |
| Northern Ireland Assembly Acts | 280 |
| Northern Ireland Statutory Rules | 17,522 |
| Other domestic series, including historical legislation | 9,650 |
| EU-origin legislation | 38,421 |

The weekly export contained 220,093 metadata rows and 1,935,120 provision rows. All 628 published text partitions were fetched and checked against the manifest. The live API returned **159,846** rows across the six missing years. Sixteen of those rows had a reported year that disagreed with the query filter and were excluded from the supplement. Legalize UK and the 2025 Lex Graph added discovery text for further gaps. The coverage file records matches against the assembled metadata catalogue separately from text identifiers outside it. Each input has a version or capture receipt. [6 December manifest](https://lexdownloads.blob.core.windows.net/downloads/archive/2026-12-06/manifest.json) · [Lex API schema](https://lex.lab.i.ai.gov.uk/openapi.json) · [Legalize UK](https://github.com/legalize-dev/legalize-uk/tree/aaf22ec8518256cffb72bf0116d185746f0f1634) · [Lex Graph](https://huggingface.co/datasets/i-dot-ai/lex-graph)

## What Lean checked

The bulk text pass extracted **11,425,748** numbered-reference or Markdown-link occurrences. It derived a target key for **5,427,370** occurrences. The kernel checked 21,498 theorems over the exact outcome sets and weighted occurrence counts for the **2,149,543** distinct target keys. The target inventory and observations are drawn from the assembled sources. Each proof batch records the target URI, the nearest indexed division, the occurrence weight and the observed inventory values. A general Lean theorem ties the bit-packed implementation to the rule at each query position.

| Bulk outcome | Occurrences |
| --- | ---: |
| Target found in the index | 1,748,209 |
| Target or enclosing division is an ellipsis placeholder | 71,238 |
| Enclosing division found, subdivision unchecked | 1,212,298 |
| Target absent from the available index | 743,375 |
| Index unavailable for the division kind | 1,652,250 |
| Target key unresolved by the extractor | 5,998,378 |

The official markup pass used **231 complete dated CLML documents** and read **29,350 tagged endpoints**, including nested tags and both written ends of tagged ranges. Of the 27,540 endpoints for which a target key could be assigned, 23,956 reached a recorded target, 15 reached a placeholder, nine were absent from the available XML inventory and 3,560 reached documents beyond that inventory. The [tagged leads](tagged-leads.csv) retain the published words and context. Overlapping tags can generate several rows for one underlying citation.

The domestic text rules produced 131 impossible-date matches, 2,401 repeated-word matches, 9,245 repeated-pair matches and 1,203 date-ordering matches against available recorded enactment dates. These are review counts. The [text review queue](text-review-queue.csv) and [reference review queue](reference-review-queue.csv) provide locations and snippets. The complete local registers contain 24,743 distinct text leads and 944,131 distinct reference leads across the combined sources. Lex's amendment export provides removal leads. The dates and conditions that determine when the effect applies come from the official instruments.

## What the controls showed

- The Elections Act 2022 spells out two references to Schedule 6 paragraph 33. Paragraph 33 is present in the enacted edition and absent from the 6 December revised edition. The retained wording and the edition gap both have official evidence. [Section 66](https://www.legislation.gov.uk/ukpga/2022/37/section/66) · [Schedule 6 as enacted](https://www.legislation.gov.uk/ukpga/2022/37/schedule/6/enacted) · [Revised Schedule 6](https://www.legislation.gov.uk/ukpga/2022/37/schedule/6)
- The original Education Tribunal for Wales Regulations referred to an existing but wrong paragraph. The 2021 amending instrument changed the reference from regulation 13(2)(c) to 13(1)(b)(i). Both targets were in the original inventory. That case needs the correction evidence to establish the drafting error. [Regulation 17](https://www.legislation.gov.uk/wsi/2021/406/regulation/17) · [Amending regulation](https://www.legislation.gov.uk/wsi/2021/1121/regulation/2/made) · [Explanatory memorandum](https://senedd.wales/media/nemiiepp/sub-ld14533-em-e.pdf#page=2)
- The East Anglia TWO Order's apparent “74th March” joined a stage number to a real date in a flattened table. The official text places “Deadline 7” above “4th March 2021”. [Schedule 17 as made](https://www.legislation.gov.uk/uksi/2022/433/schedule/17/made)
- For Scottish private residential tenancy forms, the published revocation takes effect on 1 April 2027, with specific protection for earlier notices and referrals. The formal witness checks the date against the snapshot and the case record explains the saving. [Scottish S.I. 2026/279, regulations 1, 7 and 8](https://www.legislation.gov.uk/ssi/2026/279/made)

## Comparison and limits

The Dutch project's dated XML and exact kernel-checked lists supplied the model for the tagged pass. Its public release checks 581,242 tagged references for 22,377 instruments and records 1,079 dangling links. Its own plain-text sample found many incorrect inferred owners. The Italian project supplied the model for reviewing findings against official documents, separating likely from confirmed findings, and testing dates, repeated words and changes over time. Its inspected release reports 1,658 published findings, 1,054 in its certain category. [Dutch source at the reviewed revision](https://github.com/degrootruben/lean-dutch-law/tree/dd815581d799ddf934276f546d05bf74c836448b) · [Italian source at the reviewed revision](https://github.com/dg996/dvns-law/tree/14ce7ca3ed15100558aa08bd305fc2b5774129d6)

The bulk result is a census of acquired text records. The sources mix as-made, as-enacted, revised and transcribed text. Grounded point-in-time findings use identified editions of official CLML. The National Archives' collections have uneven historical and secondary-legislation coverage. Full bulk official CLML requires access to the Research service. The current public-data audit leaves gaps in the earliest Acts, local and private legislation, and print-only instruments. [Archival holdings](https://legislation.github.io/data-documentation/what-we-have.html) · [Official route to bulk CLML](https://www.nationalarchives.gov.uk/freedom-of-information/requests/cas-241528/)

An index miss can come from omitted source text, ambiguity in the citation, an unresolved amendment quote, or flattening and OCR. The classifier checks structural presence against the index where it has a record of the division kind. Dates, reversals, transitional savings, commencement, territorial versions and references redirected by re-enactment need provision-level evidence. The text patterns concentrate on English explicit provision designations and the written endpoints of ranges. The review queue is prioritised for inspection. It supplies no estimate of the number of UK drafting errors. [Interpretation Act 1978, sections 16 and 17](https://www.legislation.gov.uk/ukpga/1978/30/enacted#section-16) · [CLML versions and structure](https://legislation.github.io/data-documentation/formats/xml.html)

The legal corpus is statutory text and the recorded legislative effects. The method establishes structural facts about specific records and witnesses. Court decisions and substantive interpretation fall outside the scanned corpus.

Contains public sector information licensed under the Open Government Licence v3.0. Source legislation.gov.uk, The National Archives. [Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)
