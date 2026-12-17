# Ecclesiastical Offices (Terms of Service) Measure 2009

**Three published commencement records give 11 June 2009 where the instrument appoints 1 July.** They concern sections 2, 10 and 13. The [first instrument](https://www.legislation.gov.uk/ukci/2009/1/made/data.xml) bears the June date and names the July day in its operative clause. The [second instrument’s recital](https://www.legislation.gov.uk/ukci/2009/2/sld/created/data.htm) confirms both dates. The [revised Measure](https://www.legislation.gov.uk/ukcm/2009/1/2026-12-11/data.xml) still labels these three sections with the June date in commencement notes and publication start metadata. This is a discrepancy between official records and the published appointment text. No original signed copy was independently authenticated.

## What the four instruments cover

[Section 13(2)](https://www.legislation.gov.uk/ukcm/2009/1/enacted/data.htm) authorises joint appointments by the Archbishops of Canterbury and York. The [incoming changes feed](https://www.legislation.gov.uk/changes/affected/ukcm/2009/1/data.feed?results-count=500) has 57 effects, including 35 commencement entries. Thirty-two dates agree with the appointment wording. The two ranges in section 11 expand the 35 entries to 41 distinct original targets.

| Instrument | Appointed day | Targets | Entries |
| --- | --- | --- | ---: |
| [2009 No. 1](https://www.legislation.gov.uk/ukci/2009/1/made/data.xml) | 1 July 2009 | Sections 2, 10 and 13 | 3 |
| [2009 No. 2](https://www.legislation.gov.uk/ukci/2009/2/made/data.xml) | 24 November 2009 | Section 8 | 1 |
| [2010 No. 5](https://www.legislation.gov.uk/ukci/2010/5/sld/created) | 27 September 2010 | Section 11(1)–(3) | 1 |
| [2010 No. 8](https://www.legislation.gov.uk/ukci/2010/8/sld/created/data.htm) | 31 January 2011 | Remaining provisions except Schedule 2 paragraphs 6, 10, 12 and 13 | 30 |

The first three instruments name seven expanded targets. The fourth supplies an upper bound for 34 targets, including section 11(4)–(8). The model treats that day as a new start only where earlier operation is ruled out. It leaves the whole of section 11 split. No conclusion follows about earlier preparatory exercise of powers.

Both 2010 instruments repeat the June date in non-operative tables. The [2010 No. 5 note](https://www.legislation.gov.uk/ukci/2010/5/note/sld/created) introduces its table with the name of a different Measure. The 2010 No. 8 XML also spells the name “Ecclesisatical” in the citation. Its preamble and definition identify the intended Measure. These publication observations are separate from the three date discrepancies.

A further feed entry attaches 11 June 2009 to the retrospective insertion of section 2(2A). [The 2018 amending Measure](https://www.legislation.gov.uk/ukcm/2018/7/enacted/data.xml), sections 6(7), 6(12) and 17(2)(b), treats the amendment as always having had effect. It supplies no express June appointment. That entry falls outside the 35.

The four exceptions in Schedule 2 remain unappointed by these instruments. Paragraphs 2–18 were later included in the repeal under [Mission and Pastoral Measure 2011 section 111 and Schedule 9](https://www.legislation.gov.uk/ukcm/2011/3/enacted/data.xml), subject to Schedule 8. The [2012 instrument](https://www.legislation.gov.uk/ukci/2012/1/made/data.xml) names 1 July 2012. Its preamble and definition identify the 2011 Measure despite a [separate citation issue](../../primary-2011/church-print/REPORT.md). The dated repeal markers corroborate the event. The model leaves savings open.

## Application and proof limits

[The Lean model](../../../../UKLaw/Legislation/ChurchAppointments2009.lean) checks three enacted routes into Common Tenure for a continuing holder. Paragraphs (a), (g) and (h) of section 1(1) have one timing rule. A residentiary canon appointed for a term of years has a separate opening-day rule. Other qualifying holders already in post need a written declaration received by the appropriate bishop or archbishop. Section 11(6)–(7) can delay application during an enquiry and pending the specified written notice. Section 9(4) excludes Royal Peculiars and the specified Oxford offices. Section 13(3) requires separate island evidence. Facts about an office, receipt, enquiry and notice remain inputs. The model also distinguishes a freehold office vacant at opening from one whose holder becomes subject later.

Section 11(3) limits laying draft orders before the General Synod for five years beginning with commencement of “this section”. The power and limit started separately from the remaining subsections. Under an inclusive calendar calculation the last day is 26 September 2015 on the first assumption, or 30 January 2016 on the second. A 1 October 2015 example distinguishes them. The proof leaves the choice of legal trigger open.

The four incoming searches for the Church Instruments returned HTTP 404. [The observations](controls.json) preserve that gap. Later changes to those instruments remain unverified. These results concern original appointment evidence and conditional enacted rules. They do not determine present force or the position of an individual office holder. Python checks the XML, records and scope expansion. Lean checks the supplied models, including 13 theorems and [58 generated checks](Checked.lean). [The receipt](sources.json) pins 14 official captures.

## Replay

The first command rechecks the local official captures, runs Lean and compares all four generated artifacts byte for byte. Use `--download` for missing official inputs. `--recheck-instrument-searches` separately repeats the unsuccessful searches online.

```sh
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.church_appointments_2009 --expect --output .audit-cache/primary-cohorts/2009/church-appointments/replay
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_church_appointments_2009
```
