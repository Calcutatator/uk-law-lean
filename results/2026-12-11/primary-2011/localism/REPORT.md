# Localism Act 2011 commencement orders

The [Act as passed](https://www.legislation.gov.uk/ukpga/2011/20/section/240/enacted) allocates appointment powers by subject and territory. The captured effects feed lists 1,028 commencement records across 15 instruments. All 15 have complete captured searches for later changes. The reader checks the dates against the articles and the making dates, then independently compares each instrument's set of days with the feed. A matching calendar does not establish a match for every provision.

Of 116 selected appointment scopes, 41 appoint a whole start, 58 supply a latest date by which the remainder starts, and 17 retain a qualification that prevents a whole date. Two aliases for the date in the first Welsh order add no new scope. Counting each of 5,082 original addresses once before the separate extent checks, 1,326 have an exact order date in at least one territory, a further 2,287 have an upper bound and 222 have only a qualified reading. This review supplies no order reading for 1,247 addresses. These totals exclude direct statutory commencement and say nothing about survival at the cut-off.

## Territorial and purpose limits

- [WSI 2012/193, articles 1 and 2](https://www.legislation.gov.uk/wsi/2012/193/made) limits the 31 January 2012 appointment of sections 38–43 and 69 to Wales. The reader corrects both article 2 limbs and both generic date references. Section 69(8) in England started under [SI 2011/2896, article 2(f)](https://www.legislation.gov.uk/uksi/2011/2896/made), read with section 240(3)(d). The English part of sections 38–43 follows section 240(1)(b).
- [WSI 2012/887](https://www.legislation.gov.uk/wsi/2012/887/made) article 2 uses the separate section 240(4) power for England and Wales. Fire authority and delegated power restrictions stay qualified. Article 3 is limited to Wales. The saving in article 4 turns on the previous tenant's death and is separate from the 1 April 2012 start.
- [SI 2012/2420, article 2](https://www.legislation.gov.uk/uksi/2012/2420/article/2/made) applies only to England. The reader excludes all six exceptions and sections 103–104. For two exceptions inside definitions without finer addresses, it withholds the entire containing subsection. [SI 2012/2599](https://www.legislation.gov.uk/uksi/2012/2599/made) also applies only to England. Article 3 preserves certain earlier cases.
- [Section 239](https://www.legislation.gov.uk/ukpga/2011/20/section/239/enacted) and [SI 2012/628, article 7](https://www.legislation.gov.uk/uksi/2012/628/article/7/made) permit a Scottish upper bound for section 128(1) and (3)–(6). Section 129 retains a cross-border pipeline condition. The reader does not combine the separately restricted Schedule 4 appointments into a single whole date.

## Later changes

The comparison checks the text of the made order against the selections for the day of the change and 11 December 2026. All retained commencement clauses match. [SI 2012/2029, article 4](https://www.legislation.gov.uk/uksi/2012/2029/article/4/made) revoked article 12 of SI 2012/628 on 3 August 2012. [SI 2013/797](https://www.legislation.gov.uk/uksi/2013/797/made) revoked article 5 of SI 2012/2029 on 6 April 2013. Its article 2 supplies the remaining-purpose bound for sections 116 and 121 and Schedules 9–12. [SI 2012/1714](https://www.legislation.gov.uk/uksi/2012/1714/made) inserted paragraphs (2A) and (2B) into transitional article 7 of SI 2012/1463 on 3 July 2012.

The selection omits finer text fragments, including Schedule 25 table entries, where a whole address could overstate the start. It uses English-language XML. The reader checks historical timing only. Application to individual cases, savings and the legal effect of amendments remain separate questions.

## Replay

The [receipt](sources.json) contains the orders, dates, source hashes and three later effects. Replay with the original official cache, then run the independent tests.

```sh
d=results/2026-12-11/primary-2011/localism
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -B -m audit.localism_orders_2011 --output "$t" --expect "$d/sources.json"
cmp "$d/sources.json" "$t/sources.json"
uv run --python 3.12 --with duckdb==1.4.4 python -B -m unittest discover -s tests -p test_localism_orders_2011.py
```
