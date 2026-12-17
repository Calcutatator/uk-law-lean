# Banking Act 2009, section 26(3)

**Include one confirmed numbering discrepancy.** Both paragraphs carry **(a)** in the
[section as enacted](https://www.legislation.gov.uk/ukpga/2009/1/section/26/enacted) and the [11 December 2026 text](https://www.legislation.gov.uk/ukpga/2009/1/section/26/2026-12-11).
The introductory words are on printed page 12. Both labels appear at the top of
[printed page 13, PDF page 23](https://www.legislation.gov.uk/ukpga/2009/1/pdfs/ukpga_20090001_en.pdf#page=23). I inspected the rendered page.
The [official resources](https://www.legislation.gov.uk/ukpga/2009/1/resources) list no correction slip for this Act.

The first paragraph describes a transfer of previously untransferred securities issued
before the original instrument. The second refers to the kind of provision authorised
by [section 15(1)(b)](https://www.legislation.gov.uk/ukpga/2009/1/section/15/2026-12-11). Both have the XML short identifier
`section-26-3-a`. The full identifiers end in `an1` and `an2`. These preserve order,
but citing “section 26(3)(a)” alone fails to select one paragraph. The adjacent
section 27(3) uses (a) and (b) for supplemental orders. The evidence supports a
duplicate label. It does not settle the intended correction, the relationship between
the two descriptions or the validity of any instrument.

## Commencement and extent

* Royal Assent was 12 February 2009. [Section 263(1)–(3)](https://www.legislation.gov.uk/ukpga/2009/1/section/263/enacted)
  authorises Treasury commencement orders. The exception for section 254 does not
  cover section 26. [Section 264](https://www.legislation.gov.uk/ukpga/2009/1/section/264/enacted) gives UK extent.
* The Treasury made [S.I. 2009/296](https://www.legislation.gov.uk/uksi/2009/296/made) on 16 February.
  [Article 2](https://www.legislation.gov.uk/uksi/2009/296/article/2/made) permits an earlier start on 17 February
  only for the specified purpose of making subordinate legislation and codes. It
  prevents them taking effect before 21 February. The audit makes no finding that
  either paragraph in subsection (3) independently met that condition.
* [Article 3](https://www.legislation.gov.uk/uksi/2009/296/article/3/made) and [Schedule paragraph 1](https://www.legislation.gov.uk/uksi/2009/296/schedule/paragraph/1/made)
  bring sections 1–89 into general force on **21 February 2009**. This follows from
  the order itself. The [first general version](https://www.legislation.gov.uk/ukpga/2009/1/section/26/2009-02-21) and commencement
  note corroborate it. The feed marks the date wholly in force but carries an unusual
  extent string. The review uses the express Act and order text for scope.

## Later legislation

The [Act changes feed](https://www.legislation.gov.uk/changes/affected/ukpga/2009/1) returned 1,651
entries. Four target section 26, including the original appointment. The 11 outstanding
effects in the dated XML concern other sections. The two commencement orders have no
recorded subsequent effects in their respective feeds.

| General version | Change to section 26 | Source |
|---|---|---|
| [21 February 2009](https://www.legislation.gov.uk/ukpga/2009/1/section/26/2009-02-21) | Subsection (1) refers to section 11(2). Subsection (5) lists the FSA and Treasury. | [S.I. 2009/296](https://www.legislation.gov.uk/uksi/2009/296/made) |
| [1 April 2013](https://www.legislation.gov.uk/ukpga/2009/1/section/26/2013-04-01) | Subsection (5) replaces the FSA with the PRA and FCA. Treasury consultation remains. | [2012 c.21 Sch.17 para.14](https://www.legislation.gov.uk/ukpga/2012/21/schedule/17/paragraph/14/enacted) and [S.I. 2013/423 art.3 and Schedule](https://www.legislation.gov.uk/uksi/2013/423/made) |
| [1 January 2015](https://www.legislation.gov.uk/ukpga/2009/1/section/26/2015-01-01) | Subsections (1) and (6) add section 12(2). Sections 4–83 become Part 1 Chapter 3. | [S.I. 2014/3329 arts.1, 2, 7 and 31](https://www.legislation.gov.uk/uksi/2014/3329/made) |

The 2014 amending order was [revoked](https://www.legislation.gov.uk/ukpga/2023/29/schedule/1/part/2/enacted) on
29 August 2023 under [S.I. 2023/779 reg.3 and Schedule](https://www.legislation.gov.uk/uksi/2023/779/made).
[Section 1(4)](https://www.legislation.gov.uk/ukpga/2023/29/section/1/enacted), brought into force by regulation 2(b),
expressly preserves amendments to other legislation as they stood immediately before
revocation. The [2012 correction slip](https://www.legislation.gov.uk/ukpga/2012/21/pdfs/ukpgacs_20120021_en.pdf) concerns
section 50(2)(b) and the [2023 slip](https://www.legislation.gov.uk/ukpga/2023/29/pdfs/ukpgacs_20230029_en_001.pdf) concerns
Schedule 2 paragraph 33. Neither changes this finding.

The Act-wide [clearing house substitution](https://www.legislation.gov.uk/uksi/2013/504/regulation/25/made)
has no matching phrase in section 26. A [Part 1 amendment power](https://www.legislation.gov.uk/ukpga/2013/33/section/17/2026-12-11)
and [power to apply legislation with modifications](https://www.legislation.gov.uk/ukpga/2023/29/schedule/11/paragraph/165/enacted)
do not themselves change the labels. [S.I. 2010/35 art.2](https://www.legislation.gov.uk/uksi/2010/35/article/2/made)
restricts the definition of bank in specified insurance cases. Territorial extent
alone cannot establish application to any institution.

## Scope of verification

The [replayable checks](Checked.lean) compare the actual words and labels across
four captures. Lean checks the general appointment, the two subsection (3) descriptions
separately, the original-instrument routes, and the changing consultation checklist.
Each consultation input means legally sufficient prior consultation, including any
permitted reliance under section 263(4). The checklist requires independent support
that the duty applies. Special applications, savings and the full financial resolution
regime remain outside this fragment.

The [source journal](sources.json) records the source hashes, changes, dates and
correction checks. With the captured cache, Lean and Poppler, run
`python -m audit.banking_numbering_2009 --expect` to regenerate the three files offline
and compare every byte.
