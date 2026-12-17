# UK primary legislation of 2013

**All 73 registrations in the [official 2013 catalogue](https://www.legislation.gov.uk/primary/2013) have an original text and a complete search for published changes affecting the Act or Measure.** The review uses an 11 December 2026 cutoff. It covers 33 UK public general Acts, seven UK local Acts, 14 Scottish Acts, seven Welsh Acts, ten Northern Ireland Acts and two Church Measures.

The [original text manifest](primary-sources.json) and [timing evidence](primary-timing/coverage.json) record the sources. The searches returned **7,855 entries**, including 6,065 labelled as coming into force. These are publisher records, often several for one provision. The review identified 136 external instruments from the main secondary series and three Church instruments. The review obtained all 136 originals and completed the 136 searches for changes affecting those instruments. Those searches returned 150 entries. The separate limits on the three Church instruments are described below.

The [dated-source inventory](dated-sources.json) identifies 66 complete-document XML editions for the audit day. Requests for the remaining seven local Acts returned HTTP 404. The original texts remain available. A dated edition can contain an expired provision or a stub, and a missing edition cannot establish repeal.

## Provision coverage

The [assessment](provision-assessment/coverage.json) compares 42,019 original and 43,298 dated addresses. Their union has **44,901 addresses**. The four territory readings per address give **179,604 rows**. An address can denote a section, a subdivision or a structural heading. A parent and its children are distinct addresses. Welsh translations do not increase the count.

| Historical start evidence | Territory rows |
| --- | ---: |
| A whole commencement date | 27,779 |
| A date by which the remainder had started | 15,521 |
| No whole commencement established | 78,785 |
| Territorial extent unresolved | 6,412 |
| Competing whole dates | 4 |
| Outside the published extent | 51,103 |

Of the 43,300 rows with a date or bound, 32,477 require review of later changes. A reviewed ending applies in 17. The other 10,806 have no applicable ending identified by these checks. This last result leaves purpose, local operation, savings, overlapping legislation and case law open. It cannot establish an in-force total. The 85,201 unresolved rows include addresses for which only a limited purpose, partial appointment or uncertain extent is known.

The annual reader checks the Act, the cited instrument, its later changes and the dated edition separately. A published commencement entry alone cannot establish a legal start. The general ledger withholds instruments that have unreviewed changes. It keeps temporary windows, deemed dates and the individual case studies separate. The seven Welsh Acts have both original and dated Welsh editions. [Bilingual comparison](welsh-consent/REPORT.md)

[Original and dated sources](provision-assessment/sources.json) · [Instrument searches](provision-assessment/order-changes.json) · [Welsh sources](provision-assessment/welsh-editions.json) · [Provision readings](provision-assessment/provisions.jsonl.gz) · [Territorial readings](provision-assessment/lifecycle.jsonl.gz) · [Generated Lean checks](provision-assessment/proofs)

## What Lean checked

The initial text reader missed all timing readings in 11 registrations. Reviewing those Acts exposed a split appointment power, retrospective appropriations, local conditions and provisions governed by statutory defaults. Another review examined the unresolved passages individually. The [supplementary reader](../../../audit/reviewed_timing_2013.py) applies those readings only to the reviewed original files. The [receipt](primary-timing/coverage.json) retains replaced readings and the source passages.

| Result | Readings | Meaning |
| --- | ---: | --- |
| Commencement date | 86 | Includes 13 statutory default readings, some only for named sections. |
| Delegated appointment | 57 | A named authority can determine commencement. The instrument and scope require separate checks. |
| Deemed commencement | 23 | A legislative direction to treat the change as effective at a specified date. Some readings carry further conditions. |
| Temporal application | 12 | A date determines which events, payments or cases are covered. |
| Earliest appointment | 1 | A constraint on the power to appoint a date. |
| Event still required | 12 | No event date established in the annual timing file. |
| Unresolved wording | 2 | Two Northern Ireland periods have competing calendar readings. |
| **Total** | **193** | Each registration has at least one entry. A reading can concern only part of an Act. |

Ten generated Lean files contain the 193 timing checks, 34 Scottish checks, eight Church checks and four conditional Northern Ireland date calculations. The annual counts exclude additional case-study proofs. The original XML, manual interpretation and identification of provisions are inputs to the proofs. No completeness claim follows from finding one reading per registration. The original-only manifest does not supply a dated comparison for each clause. An empty differences list alone gives no evidence that wording survived unchanged.

## Wording and legislative effect

The [Public Audit (Wales) Act review](public-audit/REPORT.md) confirms the omission of “to” in the English text of Schedule 3 paragraph 13(3). The saving began on 4 July 2013. It expressly preserves the effect of an earlier rule for qualifying sums after the earlier rule was omitted on 1 April 2014. The omission of the preposition contributes one entry to the [wording register](../wording-register/REPORT.md). The reference to the older rule is deliberate.

| Case | What the model distinguishes |
| --- | --- |
| [Serious harm and *Lachaux*](serious-harm/REPORT.md) | The statutory threshold depends on the court’s finding about actual or likely harm. The model distinguishes the outcome of the appeal from the reasoning the Supreme Court rejected. |
| [Welsh consent and amendments](welsh-consent/REPORT.md) | A two-year waiting period, an external commencement condition and two unappointed exceptions. Section 15(3)(a) and (c) contain quotation errors in both languages. The latter also misquotes the words replaced. Count each site once. |
| [Food hygiene ratings](food-hygiene/REPORT.md) | A valid Welsh paragraph has no separate XML identifier. Section 2 began in part in 2013 and the last paragraph started in 2014. Both order searches returned zero changes. |
| [Compensation limits](enterprise-appointments/REPORT.md) | The wording of a July order overlaps an earlier statutory commencement. A different power governs variation of compensation limits. |
| [Special advisers](special-advisers/REPORT.md) | A one-day difference can affect which termination rule applies and whether a payment rule is engaged. |
| [Social housing fraud](social-housing/REPORT.md) | Section 12 began on 31 January. The English appointment was 15 October and the Welsh appointment 5 November. The prosecution time limits have separate conditions. |
| [Local fixed penalties](local-penalties/REPORT.md) | Four Acts began on 28 February. Implementation depends on local resolutions and penalty levels. Canterbury and Reading each have a joined word in XML that is correctly spaced in print. |
| [London appointments](london/REPORT.md) | The general date, exceptions and individual notices differ. The Hackney council record and the Gazette differ by one day. Council extracts were transcribed for review. The evidence leaves the three local starts open. |
| [Finance Act timing](finance-timing/REPORT.md) | A change effective at 6 pm, a transitional exclusion, wider arrangements under the anti-abuse rule and a nine-month accounting period. |

The separate [appointed-date order](https://www.legislation.gov.uk/uksi/2013/759/made) fixes 6 April 2013 for [Finance Act 1995 section 55(9)](https://www.legislation.gov.uk/ukpga/1995/4/section/55/2013-07-17). The annual reader follows that date through [Finance Act 2013 Schedule 9 paragraph 6](https://www.legislation.gov.uk/ukpga/2013/29/schedule/9/paragraph/6/enacted).

## Scottish dates and rules

The original XML preliminaries, the printed Acts and the Scottish Parliament bill histories agree on both Royal Assent dates. The specific review preserves the original structured field. It checks the SHA-256 digest of each historical PDF and records the differences between the XML size fields and the files actually served.

- **Freedom of Information (Amendment) (Scotland) Act 2013**. The [original XML](https://www.legislation.gov.uk/asp/2013/2/enacted/data.xml) has no structured date. [Parliament](https://www.parliament.scot/bills-and-laws/bills/s4/freedom-of-information-amendment-scotland-bill) and the [print, page 1, PDF page 5](https://www.legislation.gov.uk/asp/2013/2/pdfs/asp_20130002_en.pdf#page=5) give 19 February. Sections 6–8 began the following day. [S.S.I. 2013/136 articles 2–3](https://www.legislation.gov.uk/ssi/2013/136/made) brought the remainder into force on 31 May and excluded earlier section 65 offences from the section 5 change. The model tests the six-month knowledge period and the three-year outer limit given the legal dates as inputs. It leaves straddling conduct and uncertain anniversaries for review.
- **Scottish Independence Referendum (Franchise) Act 2013**. The [original XML](https://www.legislation.gov.uk/asp/2013/13/enacted/data.xml) field gives 29 July. [Parliament](https://www.parliament.scot/bills-and-laws/bills/s4/scottish-independence-referendum-franchise-bill) and the [print, page 1, PDF page 5](https://www.legislation.gov.uk/asp/2013/13/pdfs/asp_20130013_en.pdf#page=5) give 7 August. The Act began on 8 August. Applications to register young voters could first be made on 1 October. Section 5 separately tests the relevant date, local registration, other eligibility and age. Section 14 set cessation on 1 January 2015. The model reserves the exact instant that day and concludes that the Act had expired by the audit date.

[Scottish model](../../../UKLaw/Legislation/ScottishAssent2013.lean) · [Generated checks](primary-timing/ScottishAssent.lean)

## Church instruments and a publication error

The [Diocese in Europe Measure section 2 note](https://www.legislation.gov.uk/ukcm/2013/1/section/2/2026-12-11) and changes feed attribute the 1 July 2013 date to article 2. In [the instrument as made](https://www.legislation.gov.uk/ukci/2013/3/made), article 3 appoints that date for section 2. Article 2 appoints 1 January 2014 for section 1. The affected Measure search returned just the section 2 entry. The count of statutory wording defects excludes this annotation.

The [first clergy instrument](https://www.legislation.gov.uk/ukci/2013/2/made) appointed section 9(1) for the purpose of Schedule paragraph 10 on 1 July 2013. The [second](https://www.legislation.gov.uk/ukci/2014/1/made) appointed the remainder on 1 February 2014. The three individual instrument change searches returned HTTP 404. Subsequent instrument histories remain unverified.

[Church model](../../../UKLaw/Legislation/ChurchAppointments2013.lean) · [Generated checks](primary-timing/ChurchAppointments.lean)

## Two different overlaps in the Crime and Courts Act

[The first order, article 2(n), printed page 2](https://www.legislation.gov.uk/uksi/2013/1042/pdfs/uksi_20131042_en.pdf#page=2) names paragraph 13 of Schedule 8 for 8 May 2013. [The second order, article 3(v), printed page 2](https://www.legislation.gov.uk/uksi/2013/1682/pdfs/uksi_20131682_en.pdf#page=2) includes the same paragraph in a range for 7 October. Only paragraph 13 occurs in both lists. The publisher records the May date and 180 of the later list’s 181 paragraphs, excluding paragraph 13. The four literal conflicts represent this single address across four territories. They do not establish that the provision legally started twice.

[The third order, article 3(b), printed page 2](https://www.legislation.gov.uk/uksi/2013/1725/pdfs/uksi_20131725_en.pdf#page=2) appointed 1 October for section 22. [The fourth order, articles 5 and 6, printed page 2](https://www.legislation.gov.uk/uksi/2013/2200/pdfs/uksi_20132200_en.pdf#page=2) omitted that appointment and set 1 November. The effects record dates the omission to 4 September, before the first appointment could operate. The third order's non-operative table contains 33 instances of “2013/NUMBER 2” across PDF pages 3–5. Neither the table nor the competing Schedule dates enter the wording register.

[Lean checks](../../../UKLaw/Legislation/CrimeAppointments2013.lean) · [Source checks](../../../audit/crime_appointments_2013.py) · [Per-Act evidence](provision-assessment/coverage.json)

## Temporary operation in Northern Ireland

[Section 13 of the Criminal Justice Act (Northern Ireland) 2013](https://www.legislation.gov.uk/nia/2013/7/section/13) provides for renewed periods. The [first](https://www.legislation.gov.uk/nisr/2013/162/article/2/made), [second](https://www.legislation.gov.uk/nisr/2013/192/article/2/made) and [third](https://www.legislation.gov.uk/nisr/2015/296/article/2/made) appointments each cover a one-month period containing five Sundays under either treatment of the last day. The [Lean model](../../../UKLaw/Legislation/CriminalJusticeWindows2013.lean) keeps these periods separate. It cannot establish that a court sat or that every factual prerequisite was met.

## Open calendar question

The [Civil Service (Special Advisers) Act (Northern Ireland) 2013](https://www.legislation.gov.uk/nia/2013/8/body) says that specified provisions start at the end of one or two months after the assent day. Section 2's annotation gives 8 August and 8 September. Counting the first day of each period as 9 July, after excluding 8 July, gives 9 August and 9 September as the first days after those periods. The review records [Interpretation Act (Northern Ireland) 1954 section 39](https://www.legislation.gov.uk/apni/1954/33/section/39/2013-07-08). The [conditional proofs](primary-timing/AlternativeDates.lean) establish the calculations. Neither date pair is selected as the legal answer or counted as a publication error.

## Offline replay

The proof replay needs cached official XML, both Scottish parliamentary records, the two Scottish original PDFs and four Crime and Courts orders in print. The annual command also reruns the original timing checks. The receipt pins the reviewed inputs. The separate reports above describe their own replays.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2013/primary-sources.json \
  --expect results/2026-12-11/primary-2013/primary-timing/coverage.json \
  --output .audit-cache/replay-primary-2013
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.annual_assessment \
  --source-dir results/2026-12-11/primary-2013/provision-assessment \
  --expect results/2026-12-11/primary-2013/provision-assessment/coverage.json \
  --output .audit-cache/replay-annual-2013
```
