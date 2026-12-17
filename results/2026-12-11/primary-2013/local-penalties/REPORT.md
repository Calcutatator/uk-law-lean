# Local fixed penalties under four 2013 Acts

**Scope.** These are selected rules in the original enacted versions. The audit makes no finding about current force, council implementation, actual penalty amounts, the validity of any individual notice or the liability of any person.

| Official enacted text | Offer | Notices | Levels and reserve powers | Training | Additional issuers |
| --- | ---: | ---: | ---: | ---: | --- |
| [Canterbury City Council Act](https://www.legislation.gov.uk/ukla/2013/1/enacted) | 5 | 6 | 7–8 | 12 | Constable or qualifying community support officer under section 13 |
| [Leeds City Council Act](https://www.legislation.gov.uk/ukla/2013/2/enacted) | 5 | 6 | 7–8 | 12 | None in this offer provision |
| [Nottingham City Council Act](https://www.legislation.gov.uk/ukla/2013/3/enacted) | 6 | 7 | 8–9 | 13 | None in this offer provision |
| [Reading Borough Council Act](https://www.legislation.gov.uk/ukla/2013/4/enacted) | 7 | 8 | 9–10 | 14 | Constable or qualifying community support officer under section 15 |

## What the rules establish

* Section 2 in each Act defines the relevant offence by reference to paragraph 10 of Schedule 4 to the Local Government (Miscellaneous Provisions) Act 1982, including the specified forms of participation. The conduct must be on or after commencement. Section 3 independently requires a council resolution under section 3 of the 1982 Act to remain in force. Commencement and resolution status are inputs.
* An authorised council officer requires written authorisation and council satisfaction as to training. A community support officer needs the applicable local designation and paragraph 1 power. An offer requires the officer to find the person with reason to believe a qualifying offence occurred locally on that occasion. The model does not determine underlying guilt.
* The power and notice provisions depend on the first lawful operation of the penalty levels. For council-set levels, notification to the Secretary of State starts a calendar month including that day unless a shorter interval is allowed. A timely objection on the statutory excessiveness ground blocks **the challenged level** until withdrawal. The model checks these conditions on the asserted activation date and requires evidence that the levels were otherwise lawfully brought into force. Expiry alone cannot prove activation. The local newspaper publication duty is tracked separately. The model draws no automatic conclusion of invalidity from a publication failure.
* The reserve power includes a cap at the notified amount and a separate 12-month restriction on further council setting after regulations are made. The model checks the stated conditions and dates. It does not decide the validity, extent or parliamentary history of any regulations.
* For a compliant, qualifying notice given on its stated date, the bar on instituting proceedings lasts through the fourteenth day following that date. Timely payment independently bars conviction. A qualifying prepaid letter counts at ordinary delivery time. Missing particulars, a doubtful form or an unresolved payment may require further evidence or interpretation. The model leaves those questions open. The end of a particular bar supplies no affirmative authority to prosecute.

The calendar-month calculation uses the shared [period rule](../../../../UKLaw/Interpretation/Periods.lean), including the missing corresponding day at month end. The examples use hypothetical dates. Facts about order of events within a day and the validity of service must be established separately.

## Reading’s distinct scope question

[Section 6](https://www.legislation.gov.uk/ukla/2013/4/section/6/enacted) addresses touting. The model checks supplied findings on place, advertising, posting, the objection opportunity of at least 28 days, the resolution after consideration of objections, a second notice and the separate minimum 28 days before the stated start. It distinguishes the land-related exceptions from the prohibited conduct.

[Section 7](https://www.legislation.gov.uk/ukla/2013/4/section/7/enacted) permits an offer for a section 6 offence and directs application of section 8. [Section 9(3)(b)](https://www.legislation.gov.uk/ukla/2013/4/section/9/enacted) also expressly covers section 6. Yet [section 8(1)–(2)](https://www.legislation.gov.uk/ukla/2013/4/section/8/enacted) describes notices for a relevant offence, which [section 2](https://www.legislation.gov.uk/ukla/2013/4/section/2/enacted) defines by reference to the 1982 Act. Where the only allegation is touting, the model can establish permission to offer while leaving the availability of the two section 8 safeguards unresolved. This is a question of construction. The audit does not count it as a confirmed error.

## Separate publication finding

Two raw XML text nodes join the words “A relevant”. Both official prints separate them.

| XML clause | Printed page and PDF page | Gap after “A” and after “relevant” |
| --- | --- | --- |
| [Canterbury 13(2)](https://www.legislation.gov.uk/ukla/2013/1/enacted/data.xml) | [Printed 8, PDF 12](https://www.legislation.gov.uk/ukla/2013/1/pdfs/ukla_20130001_en.pdf#page=12) | 2.092 and 1.992 pt |
| [Reading 15(2)](https://www.legislation.gov.uk/ukla/2013/4/enacted/data.xml) | [Printed 9, PDF 13](https://www.legislation.gov.uk/ukla/2013/4/pdfs/ukla_20130004_en.pdf#page=13) | 1.793 and 1.793 pt |

Visual inspection and PDF word coordinates agree. The two occurrences of “Arelevant” are classified as **XML-only spacing discrepancies**. Neither counts as a printed legislative error.

## Reproduction and limits

The [reader](../../../../audit/local_penalties_2013.py) checks four originals against [the 2013 source manifest](../primary-sources.json), verifies selected phrases at 142 provision paths and records two PDF checks in [sources.json](sources.json). The [Lean module](../../../../UKLaw/Legislation/LocalPenalties2013.lean) proves conditional rules. [Checked.lean](Checked.lean) supplies 13 generated examples using the verified sections and periods. The extraction, legal interpretation and correspondence of the rules with the text remain reviewable human and software inputs outside Lean.

From the repository root with the cached catalogue, XML, original PDFs, Poppler, project Python dependencies and Lean available, run

```sh
out=results/2026-12-11/primary-2013/local-penalties
python -m audit.local_penalties_2013 --expect "$out/sources.json" --output .audit-cache/local-penalties-2013/replay
python -m unittest discover -s tests -p test_local_penalties_2013.py
```

The default replay is offline. Adding `--download-prints` retrieves either missing official PDF through the shared request clock.
