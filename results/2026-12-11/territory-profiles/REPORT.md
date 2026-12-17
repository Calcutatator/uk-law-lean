# Commencement by territory, 2010–2025

**[Search by Act, provision or address](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json)

The comparison covers **687,110 addresses in 1,097 primary registrations** on 11 December 2026. Each address has four results. A section, its numbered children and provisions found only in an earlier edition can all have addresses. They are not independent legal rules.

**352,331 addresses have an open question in at least one territory.** For 5,042 of them the evidence already supports a historical start somewhere else. Across 815 registrations at least one question remains open. No inference of current legal effect follows from a past start.

| Result across the four territories | Addresses |
| --- | ---: |
| Past whole start or bound somewhere, no open territory | 331,581 |
| Past whole start or bound somewhere, another territory open | 5,042 |
| Only open questions or exclusions from extent | 347,289 |
| Only scheduled starts or bounds and exclusions from extent | 3,198 |
| **Total** | **687,110** |

## What changed after comparing territories

The [earlier series](../primary-followups-2/REPORT.md) left 887,053 pairs open. Three reviews of the Environment Act 2021 identify 364 exclusions from extent. Of these, 246 previously lacked a start date and 118 had a historical date or bound. The [carrier bag amendment](../primary-2021/environment-extent/REPORT.md) illustrates the difference. Section 56 amends a Schedule whose extent excludes Scotland. The [waste and air quality](../primary-2021/waste-extent/REPORT.md) and [water amendments](../primary-2021/water-extent/REPORT.md) also follow the law they amend where the Act directs this. Mixed provisions require a separate check.

The [Localism Act review](../primary-2011/localism-start/REPORT.md) also replaces an English upper bound with an exact date. That improves the evidence without reducing the unresolved count.

| Historical finding | Before | Updated pairs |
| --- | ---: | ---: |
| Exact whole start | 770,394 | 770,279 |
| Whole by a known day | 179,770 | 179,767 |
| Scheduled | 5,388 | 5,388 |
| Outside extent | 905,835 | 906,199 |
| Unresolved | 887,053 | 886,807 |

## When dates differ

**1,292 addresses** have at least two different dates for past starts or bounds. For **1,101**, the recorded constraints rule out a common start. For the other **191**, the dates allow one. Different territorial dates are expected in legislation with separate commencement powers.

An exact date fixes the only possible common day. An upper bound requires the day to fall on or before that date. Where there are only upper bounds, no lower bound is assumed. The calculation does not choose an actual date in such cases. It compares only historical whole starts. A pending question or future appointment adds no past-date constraint.

Examples from the ledgers

* [Flood and Water Management Act 2010, Schedule 2 paragraph 1](https://www.legislation.gov.uk/ukpga/2010/29/schedule/2/paragraph/1) has exact starts on 19 July 2011 in England and 1 October 2011 in Wales.
* [Welsh Language (Wales) Measure 2011, Schedule 1 paragraph 13](https://www.legislation.gov.uk/mwa/2011/1/schedule/1/paragraph/13) has a Welsh start of 28 June 2011 and an English upper bound of 1 April 2012. Those two pieces of evidence allow a common day.
* [Localism Act 2011 section 46](https://www.legislation.gov.uk/ukpga/2011/20/section/46) now has the same exact date in England and Wales, 1 April 2012. The annual reader previously gave only an upper bound for England. The two appointments were separate.

## Counts by territory

| Territory | Exact | By a day | Scheduled | Outside | Authority missing | Extent unresolved |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| England | 211,840 | 48,869 | 1,770 | 171,850 | 233,244 | 19,537 |
| Wales | 213,867 | 49,209 | 1,770 | 179,897 | 222,852 | 19,515 |
| Scotland | 186,297 | 47,381 | 1,670 | 228,828 | 203,459 | 19,475 |
| Northern Ireland | 158,275 | 34,308 | 178 | 325,624 | 149,285 | 19,440 |

| Open territories per address | Addresses | Open pairs |
| ---: | ---: | ---: |
| 0 | 334,779 | 0 |
| 1 | 110,487 | 110,487 |
| 2 | 86,536 | 173,072 |
| 3 | 17,984 | 53,952 |
| 4 | 137,324 | 549,296 |

## What was checked

The [reader](../../../audit/territory_profiles.py) applies the [30 conflict decisions](../primary-span-conflicts/REPORT.md) and [four later decisions](../primary-2013/courts-repetition/REPORT.md) at their original addresses. It then applies [45,310 first reviews](../primary-followups/REPORT.md) and [228,341 additional reviews](../primary-followups-2/REPORT.md). It checks every annual ledger against its receipt, verifies one row per territory, rejects duplicate or unused decisions and recovers the annual and combined totals. The 34 conflict decisions were already counted in the published series.

The annual edition column records what the earlier reader found. A later territorial decision can override inherited XML extent. The separate later-effects column retains the annual assessment or uses the corresponding review with the annual warning flag. A remainder scheduled after the cutoff leaves the earlier position open. Even where no ending was located, unexamined changes, qualifications, savings and case law may affect operation.

The [Lean model](../../../UKLaw/Interpretation/TerritoryProfiles.lean) proves for arbitrary lists that a common ordinal day is possible exactly when one day satisfies every recorded historical constraint. [Generated checks](Checked.lean) apply that test to all 2,364 distinct combinations of start evidence after projecting out dates of future appointments. The proof checks grouped multiplicities and sums. Python supplies Gregorian ordinals, groups identical inputs and links them to addresses. Legal interpretation, extraction and the browser interface are outside the kernel proof.

The lookup runs locally in a modern browser. Its embedded gzip document matches the linked data. Each row holds an address and an index into the profile table. Each profile indexes four results in the order England, Wales, Scotland, Northern Ireland. Each result records the start type, ISO date where present, later-effects assessment, original edition reading and review source. Indices start at zero.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_profiles --expect results/2026-12-11/territory-profiles --output .audit-cache/territory-comparison
~~~
