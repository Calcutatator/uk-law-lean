# Northern Ireland commencement orders for 2011 Acts

The [reader](../../../../audit/ni_orders_2011.py) checks 50 made orders linked to 22 Acts. The [source inventory](../../../../audit/ni_orders_2011.json) records the enacted and made XML digests, enabling words, date clauses and making days. Seven orders need only the ordinary parser. The other 43 supply 103 additional readings, including supplements to partially parsed orders.

## Scope of the review

These counts describe the enacted addresses selected by the additional readings **before** the annual reader checks later changes to each order. They exclude the generic parser, territorial expansion, direct starts and endings. They cannot establish current operation.

| Strongest additional evidence for an enacted address | Readings | Distinct addresses |
| --- | ---: | ---: |
| Whole start | 58 | 4,286 |
| Started by the stated day | 12 | 4,079 |
| Limited purpose or application only | 33 | 35 |

A single reading can cover a range. Where two stages cover an address the table counts that address once, giving priority to a whole date and then an upper bound. The [tests](../../../../tests/test_ni_orders_2011.py) reproduce this partition and check for conflicting whole days among these additions.

The annual caller must provide a complete later-changes search for every order it accepts. Missing or unreviewed controls withhold that order. The only separate reconciliation here concerns the 2015 Planning amendment below.

## Material distinctions

* [Local Government Finance](https://www.legislation.gov.uk/nisr/2011/306/made) gives section 13 two limited stages, 10 September and 1 November 2011. The second refers to a financial year starting 1 April 2012. Article 2(3) separately supplies the remaining start by 1 April. [High Hedges](https://www.legislation.gov.uk/nisr/2012/20/made) distinguishes three early powers from the rest of sections 4 and 7.
* [Clean Neighbourhoods](https://www.legislation.gov.uk/nisr/2012/13/made) starts sections 41 and 59 in full on 18 January 2012. The other January entries have restrictions. Schedule 2 identifies the remaining April starts. The rules preserve the distinction between commencement and the saved treatment of certain places and vehicles. The [Sunbeds order](https://www.legislation.gov.uk/nisr/2012/90/made) excludes sections 8, 9 and 14.
* The [Planning Act](https://www.legislation.gov.uk/nia/2011/25/section/254/enacted) requires Assembly approval for Part 3. The [Assembly agreed the motion on 27 January 2015](https://aims.niassembly.gov.uk/officialreport/report.aspx?docID=220589&eveDate=2015%2F01%2F27). This is an external documentary check. [Order 2](https://www.legislation.gov.uk/nisr/2015/25/made) excludes section 63(1)(d). [Order 3](https://www.legislation.gov.uk/nisr/2015/49/made) omits Part 12 and Chapter 4 of Part 4. Its exceptions leave section 253 and Schedule 7 qualified. The February stages concern secondary legislation. The April transfer date supplies a bound. Schedule 1 of the Act is expressly listed in Order 3. The dated text separately identifies the earlier reference to Order 2 as relating to the provision giving the Schedule effect, section 34.
* The [official changes feed](https://www.legislation.gov.uk/changes/affected/nisr/2015/49/data.feed?results-count=100) records one substitution under [S.R. 2016/159](https://www.legislation.gov.uk/nisr/2016/159/made), operative 16 March 2016. The review matches the replacement text for Schedule 2 paragraphs 10 and 11 against the [dated order](https://www.legislation.gov.uk/nisr/2015/49/2026-12-11). Articles 1–3 and Schedule 1 agree after normalising spacing and list markers. The substitution affects transitional cases.
* The [Welfare of Animals first order](https://www.legislation.gov.uk/nisr/2011/245/made) starts parts of sections 5 and 6 on 11 July 2011. [The later section 5 appointment](https://www.legislation.gov.uk/nisr/2012/154/made) supplies a bound. The review leaves section 57(2) and Schedule 5 qualified because the orders limit particular repeals. The [Justice Act](https://www.legislation.gov.uk/nia/2011/24/section/111/enacted) directly starts Schedule 6 and section 109, although [the first order](https://www.legislation.gov.uk/nisr/2011/224/made) mentions Schedule 6 paragraph 5 again. That repetition remains a separate issue for the annual reader. No combination of limited court or offence categories is assumed to establish all of section 12.
* The Dogs orders [S.R. 2011/332](https://www.legislation.gov.uk/nisr/2011/332/made) and [S.R. 2012/131](https://www.legislation.gov.uk/nisr/2012/131/made) lack machine-linked enabling citations. The fallback checks the exact preamble, section 18, the linked footnote naming chapter 9 and both XML identifiers. [Tourism article 2](https://www.legislation.gov.uk/nisr/2011/106/made) appoints section 1(2) for 11 April 2011, supplying the trigger for [section 6(3)](https://www.legislation.gov.uk/nia/2011/3/section/6/enacted). The three-year calculation belongs to the annual reader.
* [Waste S.R. 2013/34](https://www.legislation.gov.uk/nisr/2013/34/made) uses article 2(a) and (b) in the made XML. The [Act changes feed](https://www.legislation.gov.uk/changes/affected/nia/2011/5/data.feed?results-count=100) labels them (1) and (2). The reader uses the actual limbs. No listed order supplies a date here for Housing section 1 or Civil Registration section 32. These observations do not establish statutory errors.

The reader checks source identities, powers, dates and enacted addresses. The annual Lean checks handle the supplied scopes. Actual case-specific application, procedural validity beyond the stated checks, and later legal effect require separate evidence.
