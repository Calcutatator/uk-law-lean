# Appointed days for the 2010 Church Measures

The three Measures received Royal Assent on 18 March 2010. The official XML records five joint instruments made by the Archbishops of Canterbury and York. They account for **30 commencement records** among the 47 effects indexed against the three Measures. All 30 have matching target and date evidence. One commencement has an important qualification that the index does not preserve.

| Measure and provision | Appointment | Original instrument |
| --- | --- | --- |
| [Miscellaneous Provisions](https://www.legislation.gov.uk/ukcm/2010/1/enacted), sections 3, 4, 9, 10(1), 10(3), 13 | 1 July 2010 | [No. 2, article 2 and Schedule 1](https://www.legislation.gov.uk/ukci/2010/2/sld/created/data.html) |
| Same Measure, sections 1, 2, 5, 6, 7, 10(2), 11, 12 and Schedules 1 and 2 | 1 September 2010 | [No. 2, article 3 and Schedule 2](https://www.legislation.gov.uk/ukci/2010/2/sld/created/data.html) |
| [Vacancies in Suffragan Sees](https://www.legislation.gov.uk/ukcm/2010/2/enacted), sections 1 and 3 | 1 June 2010 | [No. 1, article 2](https://www.legislation.gov.uk/ukci/2010/1/sld/created/data.htm) |
| Same Measure, section 4 **so far as not already in force** | 11 June 2010 | [No. 3, article 2](https://www.legislation.gov.uk/ukci/2010/3/sld/created/data.html) |
| Same Measure, section 2 | 1 January 2011 | [No. 6, article 2](https://www.legislation.gov.uk/ukci/2010/6/made/data.xml) |
| [Crown Benefices](https://www.legislation.gov.uk/ukcm/2010/3/enacted), both sections | 1 January 2011 | [No. 7, article 2](https://www.legislation.gov.uk/ukci/2010/7/made/data.xml) |

The index groups sections 10(1) and 10(3) in one row. Lean checks them separately, giving 31 target checks. Each of the 30 rows carries the England code. The Measures specify the provinces of Canterbury and York and provide distinct rules for the Isle of Man and the Channel Islands. The model separates express extent, exclusion and the need for local legislation. It makes no finding that a local instrument was made.

## Qualifications and publication discrepancies

- No. 3 was made on 10 June. Its explanatory note gives that day for commencement. Article 2 specifies **11 June**. The official changes entry agrees with the date but calls the start whole. The proof preserves the operative remainder qualification. A purpose already in force gets no second start, and unknown earlier operation stays unresolved.
- The [made XML of No. 1](https://www.legislation.gov.uk/ukci/2010/1/made/data.xml) contains stray wording about a 2009 Measure and April 2009 assent in the preamble after the commentary reference. Its commentary cites 2010 No. 2. The power, title and operative appointment all identify the 2010 Measure. No. 6 uses a plural noun for the single numbered section 2. Its note and the changes entry agree on the target. These are observations about the published text. The check did not establish the wording on a separately printed or signed original.
- Neither schedule to No. 2 lists section 8. The [2014 Measure, Schedule 2 paragraph 18(1)](https://www.legislation.gov.uk/ukcm/2014/1/schedule/2/paragraph/18/enacted) repealed it. [SI 2014/1369 article 2](https://www.legislation.gov.uk/uksi/2014/1369/article/2/made) covered that paragraph on 19 May 2014. The record includes an earlier prospective entry as well as a dated, applied stage. The later repeal does not establish whether section 8 ever commenced.
- The model separates the 31 March 1995 threshold for relevant chancellor appointments in section 5(2) from the section's 2010 commencement. For section 9 gifts it tests the effective date, description and absence of contrary intention. Express trusts and conditions remain. For Crown Benefices section 1(2), the specified notice sent **before** 1 January 2011 triggers an exclusion. A notice on that day does not trigger it.

## Evidence and replay

[The reader](../../../../audit/church_appointments_2010.py) verifies the original Measure and instrument XML, signatures as displayed, tables, commencement feeds and repeal evidence outside Lean. [capture.json](capture.json) pins 15 XML and feed inputs. The separate affected-legislation searches for all five Church Instruments returned HTTP 404. Those observations are recorded separately and can be repeated online with `--recheck-instrument-searches`. Offline replay verifies the record of those failed requests. Later changes to those instruments remain unverified. These results concern original appointment evidence only.

[The Lean model](../../../../UKLaw/Legislation/ChurchAppointments2010.lean) contains six universal theorems. [Checked.lean](Checked.lean) adds 69 kernel checks derived from [the receipt](sources.json). With the pinned cache and project toolchain installed, the following commands reproduced the proof and receipt byte for byte.

```sh
d=results/2026-12-11/primary-2010/church-appointments
t=$(mktemp -d)
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.church_appointments_2010 --output "$t" --expect "$d/sources.json"
cmp "$t/sources.json" "$d/sources.json"
cmp "$t/Checked.lean" "$d/Checked.lean"
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_church_appointments_2010
```
