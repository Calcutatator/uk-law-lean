# High Speed Rail Acts

The [reader](../../../audit/high_speed_rail.py) dates **11,508 previously open address and territory pairs**. It finds 48 [pairs of addresses](aliases.json) for the same printed material in Schedules 1 and 18. Both keys remain searchable. These counts measure historical records, not independent provisions or active powers.

| Act | Origin in Lean | Earlier question | Start | Pairs |
| --- | --- | --- | --- | ---: |
| ukpga/2017/7 | amendmentByCrewe | noWholeAuthorityLocated | 2021-02-11 | 16 |
| ukpga/2017/7 | amendmentBySchedule14 | noWholeAuthorityLocated | 2017-02-24 | 100 |
| ukpga/2017/7 | atPassage .london | extentUnresolved | 2017-02-23 | 296 |
| ukpga/2017/7 | atPassage .london | noWholeAuthorityLocated | 2017-02-23 | 10,792 |
| ukpga/2017/7 | section11OrSchedule14 | noWholeAuthorityLocated | 2017-02-24 | 96 |
| ukpga/2021/2 | atPassage .crewe | extentUnresolved | 2021-02-11 | 104 |
| ukpga/2021/2 | atPassage .crewe | noWholeAuthorityLocated | 2021-02-11 | 104 |

## Source checks

[Section 70 of the 2017 Act](https://www.legislation.gov.uk/ukpga/2017/7/section/70/enacted) sets the assent date as the default. [SI 2017/209 regulation 2](https://www.legislation.gov.uk/uksi/2017/209/regulation/2/made) appoints the day after making for section 11 and Schedule 14. The reader checks the making date, eleven commencement entries, suppression at assent and appearance on 24 February. New addresses from [Schedule 14](https://www.legislation.gov.uk/ukpga/2017/7/schedule/14/enacted) are matched to the text inserted or substituted in the receiving Act. The 2021 Act starts on assent under [section 64](https://www.legislation.gov.uk/ukpga/2021/2/section/64/enacted). Its sections 5(7), 45(10) and Schedule 9 paragraph 5 account for four more addresses in the 2017 Act.

The checks compare visible characters after removing whitespace and normalising quotes, and compare the nesting and printed labels of numbered provisions. A table note moves in Schedule 4 of the 2017 Act and Schedule 5 of the 2021 Act. Its full text is checked separately. For the two paragraph-one families in each Act, the enacted parent has suffix 1n1 while child URIs already use 1. A unique matching subtree is required for every alias. The [2017 notes, paragraph 14](https://www.legislation.gov.uk/ukpga/2017/7/pdfs/ukpgaen_20170007_en.pdf#page=12) explain why UK extent can coexist with a geographically limited project. Extent here is from the relevant historical edition.

## Legal rules tested

The [Lean model](../../../UKLaw/Legislation/HighSpeedRail.lean) covers the time limit on serving notices to treat and executing vesting declarations in [2017 section 10](https://www.legislation.gov.uk/ukpga/2017/7/section/10/enacted) and [2021 section 9](https://www.legislation.gov.uk/ukpga/2021/2/section/9/enacted). The ordinary final days are 22 February 2022 and 10 February 2026. A land-specific extension needs separate evidence. Its validity and parliamentary procedure are inputs. An attempted second extension leaves the effect of any earlier order open.

The expiry rule has a specific limit. The 2017 Act Schedule 6 paragraph 2(4) and the 2021 Act Schedule 7 paragraph 2(5) adapt [section 22 of the Compulsory Purchase Act 1965](https://www.legislation.gov.uk/ukpga/1965/56/section/22). For an accidentally omitted interest after entry the model checks the separate protection of undisturbed possession. Its six-month deadline runs from notice or, for a dispute, final establishment of the right in the claimant’s favour. The payment procedure, compensation and recoverable mesne profits are inputs.

Both [2017 Schedule 13](https://www.legislation.gov.uk/ukpga/2017/7/schedule/13/enacted) and [2021 Schedule 13](https://www.legislation.gov.uk/ukpga/2021/2/schedule/13/enacted) are checked for matching rules. The model tests the interest when notice is given, exclusive deep subsurface use, a three-calendar-month window following receipt and loss of powers for that interest. A timely agreement for part can satisfy the response duty. Actual partial acquisition ends the powers over the remainder. The day model excludes receipt day and clips a missing corresponding date. Supply a consistent event history, with withdrawal and partial acquisition assessed through the query date. It does not infer a real order, decide service or adjudicate any parcel.

[2021 section 59](https://www.legislation.gov.uk/ukpga/2021/2/section/59/enacted) is modelled separately for the annual publication deadline and omitted information per phase. Subsequent deadlines run from actual publication. Work history and the Secretary of State’s specifications are inputs.

[Lean checks](Checked.lean) · [Ledger](resolutions.jsonl.gz) · [Source hashes](coverage.json)

Python joins the XML, changes feeds and previous results. Lean checks the supplied dates, rule properties, boundary cases and grouped totals. To repeat with the captured sources, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.high_speed_rail --expect results/2026-12-11/high-speed-rail --output .audit-cache/rail-replay
~~~
