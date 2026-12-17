# Commencement of 2025 Acts and Measures

The audit follows the 68 entries in the official 2025 primary legislation catalogue. It reconciles the original Acts, their dated editions, the official changes feeds and the cited commencement instruments against the law on 11 December 2026. A start can cover a whole provision, only its uncommenced remainder, or a particular purpose, territory or class of case. The ledger records those distinctions and keeps open the cases that need further legal or factual evidence.

| Coverage | Count |
| --- | ---: |
| Original Acts and Measures | 68 |
| Whole dated editions in the default language | 66 |
| Additional Welsh originals and dated editions | 10 |
| Official effects records across the 68 Acts and Measures | 6,948 |
| Published commencement stages | 6,728 |
| Commencement instruments with changes feeds checked | 92 |
| Commencement instrument readings checked in Lean | 993 |
| Direct statutory timing readings checked in Lean | 200 |
| Provision addresses | 36,114 |
| Provision and territory rows | 144,456 |

The two local Acts have original text and complete changes feeds. Their date-specific whole-text requests returned 404. The audit matched Welsh-language commencement wording for 14 readings and located the corresponding clause for another two. It records unresolved scopes and dates in the main ledger, including 104 passages in the appointment orders. [Proof and coverage receipt](coverage.json) · [Provision assessment](provisions.jsonl.gz) · [Legal start and ending assessment](lifecycle.jsonl.gz)

| Commencement evidence on 11 December 2026 | Provision and territory rows |
| --- | ---: |
| Whole commencement established by the review day | 17,830 |
| Full commencement established by a remainder appointment | 11,331 |
| Whole or remainder commencement scheduled after the review day | 3,720 |
| Whole commencement authority not located | 49,485 |
| Extent unresolved | 1,328 |
| Outside the recorded or reviewed extent | 60,762 |

A commencement date establishes when the supported part of the law started. Continuing force also depends on repeal, expiry, subsequent amendments and applicable savings. The audit records 220 later effects, including 57 with an unresolved target. The UK-wide count of provisions in force remains open. [Effects ledger](changes.jsonl.gz)

## Confirmed problems in the published records

- **Two incorrect dates for the Planning and Infrastructure Act 2025.** The changes feed records 18 December 2026 for sections 48(1), (4) and (5) and 58(4) to (8). Royal Assent was 18 December 2025. Both commencement clauses specify the end of two months beginning with that day, which gives **18 February 2026**. The clauses match in the original and the 11 December edition. The online annotation for section 58 also gives February. [Enacted Act](https://www.legislation.gov.uk/ukpga/2025/34/enacted) · [Dated commencement clauses](https://www.legislation.gov.uk/ukpga/2025/34/section/118/2026-12-11) · [Section 58 annotation](https://www.legislation.gov.uk/ukpga/2025/34/section/58) · [Changes records](https://www.legislation.gov.uk/changes/affected/ukpga/2025/34)
- **An overstated start for a Welsh planning amendment.** The changes feed marks all of Schedule 1 paragraph 22 of the Legislation (Procedure, Publication and Repeals) (Wales) Act 2025 as in force on 10 September 2025. Section 9(3) delays paragraph 22(2)(a)(i) until the linked UK planning amendment starts. S.I. 2026/169 started that amendment on **25 March 2026**. A separate changes record correctly lists the parts of paragraph 22 that started in September. [Welsh commencement clauses](https://www.legislation.gov.uk/asc/2025/3/section/9) · [Linked UK provision](https://www.legislation.gov.uk/ukpga/2023/55/schedule/8/paragraph/29) · [Appointing instrument](https://www.legislation.gov.uk/uksi/2026/169/regulation/3/made)
- **A future consultation duty shown with operative text.** The dated Welsh Language and Education (Wales) Act 2025 XML shows section 28(1)(b) as ordinary text and supplies no future-start annotation for that paragraph. Article 3 of the commencement order appoints **1 August 2027** for consulting the National Institute for Learning Welsh. Other parts of section 28 started on 1 April 2026. [Dated section](https://www.legislation.gov.uk/asc/2025/2/section/28/2026-12-11) · [Appointing order](https://www.legislation.gov.uk/wsi/2026/78/article/3/made)
- **Four future visitor registration provisions shown with operative text.** The Visitor Accommodation (Register and Levy) Etc. (Wales) Act 2025 XML displays sections 6(5), 11(4), 16(4) and 25(c) as ordinary text. The commencement order and the changes feed both give **1 April 2027**. The four provisions concern the registration penalty and related register powers and definitions. [Dated Welsh Act](https://www.legislation.gov.uk/asc/2025/5/2026-12-11) · [Appointing order](https://www.legislation.gov.uk/wsi/2025/1305/article/3/made) · [Edition evidence](edition-review.json)

The source receipts preserve the original and dated clauses, the exact effects records and the Lean checks. [Dates and scope evidence](cohort-events.json) · [Event and date witnesses](EventDates.lean) · [Edition witnesses](EditionReview.lean)

The Child Support Enforcement Act (Northern Ireland) 2025 illustrates the difficulty of interpreting a marker on a mixed-status section. The 11 December XML marks section 1 as prospective and the marker covers subsection (2) in the inherited view. Its own commencement note correctly records 24 June 2025 for subsection (2). The Act puts subsection (1) on an appointed-day rule. [Commencement clause](https://www.legislation.gov.uk/nia/2025/3/section/2/enacted) · [Dated section and notes](https://www.legislation.gov.uk/nia/2025/3/section/1/2026-12-11)

## Later changes to commencement orders

- **Scottish elections.** S.S.I. 2025/260 took effect on 30 September and removed the appointments of sections 47 to 57 and 59 that were set for 1 October 2025. It appointed those twelve sections for **17 November 2025**. The audit checks the retained rows in the first order, the two replacement tables and the original rows that the later instrument removed. [First order as revised](https://www.legislation.gov.uk/ssi/2025/106/2026-12-11) · [Amending and appointing regulations](https://www.legislation.gov.uk/ssi/2025/260/made)
- **Scottish victims and witnesses.** S.S.I. 2026/66 replaced **23 March 2026** with **11 February 2026** for sections 55 and 56. The five January appointments in the same order retain their original date. Both the dated order and the Act’s official changes feed give the February date for the revised appointments. [Order as revised](https://www.legislation.gov.uk/ssi/2025/393/regulation/2/2026-12-11) · [Amending instrument](https://www.legislation.gov.uk/ssi/2026/66/made)

## Renters’ Rights Act 2025

The main tenancy reform begins on **1 May 2026** for the assured tenancies covered by regulation 2 of S.I. 2026/421. The Lean model distinguishes that class from social housing assured tenancies, which require their own appointment. It checks the continuation of qualifying section 21 notices, including an earlier claim still pending and a claim requested by the last day of the transition. It also checks the two-month Ground 4A period for qualifying notices served from 1 May through 30 July and the 52-week limit following a qualifying earlier rent increase. [Act and savings](https://www.legislation.gov.uk/ukpga/2025/26/schedule/6/enacted) · [Commencement and transition regulations](https://www.legislation.gov.uk/uksi/2026/421/made)

The private rented sector database has two nine-region date tables. In the West Midlands, the landlord and dwelling entry provisions start on **15 December 2026** and the regional restriction on letting starts on **15 March 2027**. The London dates are **15 July and 15 October 2027**. The Act’s appointment and the database regulations use the same local authority areas and entry dates. The model also checks the **15 September 2027** phase for intended landlords and dwellings and the separate supported exempt accommodation rule for Chapter 3. [Commencement order](https://www.legislation.gov.uk/uksi/2026/1231/made/data.html) · [Database regulations](https://www.legislation.gov.uk/uksi/2026/1246/contents/made/data.html) · [Source receipt](renters-rights-sources.json) · [Lean model](../../../UKLaw/Legislation/RentersRights.lean)

The dated XML has conflicting inherited extent tags for the Scottish chapter. The legal ledger applies the express Scotland-only extent in section 144(2) and the replacement order’s **1 May 2026** appointment for sections 50 to 55. The edition ledger preserves the XML readings. [Territorial extent](https://www.legislation.gov.uk/ukpga/2025/26/section/144/enacted) · [Replacement appointment](https://www.legislation.gov.uk/ssi/2026/125/regulation/2/made) · [Edition evidence](edition-review.json)

## General Cemetery Act 2025

The general start was **24 November 2025**, 28 days after Royal Assent. Sections 5 and 6 and the specified schedule provisions have a separate company registration trigger. Repeals of the old byelaw power and the specified nuisance offences wait for the first byelaws under section 14 to take effect. Section 15 requires confirmation and provides a fallback period of one month from confirmation when no date is fixed. The model uses the ordinary corresponding-date approach to that period. Companies House labels the General Cemetery Company an unregistered company. The audit leaves both event dates open pending evidence of the qualifying registration and the first operative section 14 byelaws. [Commencement clause](https://www.legislation.gov.uk/ukla/2025/2/section/1/enacted) · [Byelaw procedure](https://www.legislation.gov.uk/ukla/2025/2/section/15/enacted) · [Calendar-month judgment](https://www.bailii.org/ew/cases/EWHC/Admin/2011/34.html) · [Companies House entry](https://find-and-update.company-information.service.gov.uk/company/ZC000136) · [Lean model](../../../UKLaw/Legislation/PrimaryCohortEvents.lean)

## Replay

Use the pinned XML in the shared official-source cache and the Companies House HTML from the original capture. The archived scope and dates use the 11 December XML selectors. The changes feeds were collected around the end of the review day and include recorded dates both before and after the snapshot.

```bash
audit_python() { uv run --python 3.12 --with 'duckdb==1.4.4' python "$@"; }
receipt=results/2026-12-11/primary-2025
replay=.audit-cache/primary-cohorts/2025/replay

lake build
audit_python -m audit.primary_cohort_events \
  --capture "$receipt/source-capture.json" --expect "$receipt/cohort-events.json" --output "$replay"
audit_python -m audit.primary_cohort_publication \
  --expect "$receipt/edition-review.json" --output "$replay"
audit_python -m audit.renters_rights \
  --expect "$receipt/renters-rights-sources.json" --output "$replay/renters-rights-sources.json"
audit_python -m audit.primary_cohort \
  --capture "$receipt/source-capture.json" --order-changes "$receipt/order-changes.json" \
  --welsh-editions "$receipt/welsh-editions.json" --events "$receipt/cohort-events.json" \
  --expect "$receipt/coverage.json" --output "$replay"
```
