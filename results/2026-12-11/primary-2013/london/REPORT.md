# London Local Authorities and Transport for London Act 2013

**The general start was 18 February 2014.** Section 1(2) counts two calendar months beginning with Royal Assent on 18 December 2013. The general date includes section 4(13), which requires publication of a joint committee code before a section 4 appointment. Section 1(3) leaves the rest of section 4, section 5 and Part 3 (sections 7–14) to separate appointments. [Original print, pp. 1–3](https://www.legislation.gov.uk/ukla/2013/5/pdfs/ukla_20130005_en.pdf#page=4) · [Section 4(13), p. 5](https://www.legislation.gov.uk/ukla/2013/5/pdfs/ukla_20130005_en.pdf#page=8)

Under [section 3](https://www.legislation.gov.uk/ukla/2013/5/section/3/enacted), TfL decides or a borough council resolves. Different provisions and areas can have different dates. The authority must give notice in a local newspaper and the London Gazette. A month must expire from Gazette publication. The model tests dates strictly beyond the corresponding calendar day and leaves boundary cases for review.

## Three published appointments

| Authority and scope | Gazette publication | Announced start | Evidence still needed |
| --- | --- | --- | --- |
| [TfL, attachment powers on roads for which it is highway authority](https://www.thegazette.co.uk/notice/2469308) | 29 January 2016 | 1 April 2016 | Independent decision record, prior code and local publication. The notice describes the attachment powers and mentions the code. No separate section 5 appointment is inferred. |
| [Hackney, sections 4 except (13) and 5](https://www.thegazette.co.uk/notice/2662990) | 12 December 2016 | 16 January 2017 | The [30 November council decision](https://hackney.moderngov.co.uk/ieListDocuments.aspx?CId=112&MId=3801) and [decision summary](https://hackney.moderngov.co.uk/documents/g3801/Decisions%20Wednesday%2030-Nov-2016%2019.00%20Council.pdf?T=2) give **15 January**. Reconcile this conflict and check local publication. The [officer report, paragraph 13.3](https://hackney.moderngov.co.uk/documents/s52190/London%20Local%20Authorities%20Transport%20for%20London%20Act%202013%20Report.pdf#page=6) records code publication in June 2015. The code itself remains unverified. |
| [Barnet, Part 3 throughout the borough](https://www.thegazette.co.uk/notice/4457179) | 5 October 2023 | 6 November 2023 | The [11 July council minutes, item 23](https://barnet.moderngov.co.uk/ieListDocuments.aspx?CId=162&MId=11444) agree. Local newspaper publication remains unverified. |

All three announced dates clear the one-month test. None establishes a fully verified local start in this review. A missing source leaves a question open, and gives no basis to conclude that an authority failed to publish.

## The page break in section 4(9)

The [enacted XML](https://www.legislation.gov.uk/ukla/2013/5/enacted/data.xml) contains “thestatutory” in one text node. The [original print](https://www.legislation.gov.uk/ukla/2013/5/pdfs/ukla_20130005_en.pdf#page=7) ends printed page 4 with “the” and begins page 5 with “statutory” (PDF pages 7–8). This is an XML transcription error. It is excluded from the count of errors in printed legislation.

## Verification

The [Lean model](../../../../UKLaw/Legislation/LondonAppointments2013.lean) checks scope and timing under the stated evidence assumptions. Its [53 checks](Checked.lean) include six hypothetical tests at the end. Python matches the original clauses, section inventory, print page break and three Gazette notices. The [capture](capture.json) includes two manual extracts from council decisions. Those dates are review inputs because the council servers returned HTTP 403 to the downloader. Replay checks those extracts against the [receipt](sources.json) and reads the five hash-pinned official sources from cache. It does not independently re-fetch the minutes.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.london_appointments_2013 \
  --expect results/2026-12-11/primary-2013/london/sources.json \
  --output .audit-cache/primary-cohorts/2013/london/replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m unittest tests.test_london_appointments_2013
```
