# Orders affecting commencement of the 2009 legislation

**213 secondary instruments** have an original XML text and a complete search for published changes.
The [ledger](changes.jsonl.gz) contains 352 changes from 213 feed pages.
For 18 instruments, at least one entry is something other than the instrument bringing itself into force.
A recorded change requires checking the affected words, scope and day.
Four entries in the [S.I. 2011/3019 history](https://www.legislation.gov.uk/changes/affected/uksi/2011/3019/data.feed?results-count=100)
lack an effect URI. The review matches their official effect keys to the unique Atom entries and preserves the missing fields.

The [primary ledger](../effects/REPORT.md) names 181 instruments in 4,348 commencement records.
Twelve further records amend or revoke earlier appointments. Eight of their source instruments are additional.
A search of 39 “Commencement Order” and five “Appointed Day(s)” entries added a further 24 instruments
in the four secondary series and [one Church instrument](https://www.legislation.gov.uk/ukci/2012/1/made/data.xml).
The latter is reserved to the [Church study](../church-appointments/REPORT.md).
The [receipt](coverage.json) stores every link, edition and source hash. Of the 4,403 links to secondary
instruments, 4,359 have an exact match for every supplied reference identifier in the original XML
and 4,157 cite the target in the tagged preamble or associated footnotes.
Missing tags and references to other enabling legislation require interpretation.

## Four reasons to check the operative text

* [Saving Gateway Accounts](https://www.legislation.gov.uk/uksi/2010/921/article/2/made) has 28 entries for
  1 July 2010. The order also names 1 March 2011 for general operation of section 2(1).
  [S.I. 2010/1640](https://www.legislation.gov.uk/uksi/2010/1640/article/2/made) revoked the entire order
  on 22 June 2010, before either day. A separate earlier order is unaffected by this revocation.
* [Ofqual’s duty](https://www.legislation.gov.uk/ukpga/2009/22/section/155/2026-12-11) to review school
  performance valuation systems was appointed for [1 July 2010](https://www.legislation.gov.uk/uksi/2010/1151/article/3/made).
  [S.I. 2010/1702](https://www.legislation.gov.uk/uksi/2010/1702/article/2/made) revoked only article 3
  on 28 June 2010. The dated XML has a prospective marker. The enacted duty requires the relevant system
  and purpose. Its text cannot prove it was operative. No conclusion about a different appointment follows.
* [Study and training](../education-appointments/REPORT.md) has 17 entries for an expansion to smaller employers
  on 6 April 2011. [S.I. 2011/882](https://www.legislation.gov.uk/uksi/2011/882/article/2/made) removed both
  article 7 and Schedule 6 of the earlier order on 21 March. The earlier stage in article 4 remains separate.
* [Rates (Amendment) Act (NI) 2009 s.6(5)](https://www.legislation.gov.uk/nia/2009/8/section/6/enacted)
  had already started on 3 November 2009 under the [default and exception](../ni-timing/REPORT.md).
  The day appointed by [S.R. 2011/377](https://www.legislation.gov.uk/nisr/2011/377/article/2/made),
  1 November 2011, **ends** an interim extension to properties on the capital value list.
  The feed reports a whole dated stage. Its direction is supplied by the statutory word “Until”.
  The underlying power has its own conditions.

These 46 withdrawn commencement records and one end date qualify the published evidence. They add
no wording defects. The model assumes the published dates of withdrawal and no overriding saving for these
appointments. It checks each change independently of any later withdrawal of a different article.

## Earlier appointment changes matched in both directions

| Primary target | Earlier order | Changing order | Entries on earlier order from that source |
| --- | --- | --- | ---: |
| ukpga/2009/10 | [uksi/2014/3269](https://www.legislation.gov.uk/uksi/2014/3269/made) | [uksi/2014/3346](https://www.legislation.gov.uk/uksi/2014/3346/made) | 5 |
| ukpga/2009/10 | [uksi/2011/702](https://www.legislation.gov.uk/uksi/2011/702/made) | [uksi/2014/3269](https://www.legislation.gov.uk/uksi/2014/3269/made) | 1 |
| ukpga/2009/10 | [uksi/2011/701](https://www.legislation.gov.uk/uksi/2011/701/made) | [uksi/2011/2401](https://www.legislation.gov.uk/uksi/2011/2401/made) | 2 |
| ukpga/2009/21 | [uksi/2010/1068](https://www.legislation.gov.uk/uksi/2010/1068/made) | [uksi/2011/1255](https://www.legislation.gov.uk/uksi/2011/1255/made) | 3 |
| ukpga/2009/22 | [uksi/2010/303](https://www.legislation.gov.uk/uksi/2010/303/made) | [uksi/2011/882](https://www.legislation.gov.uk/uksi/2011/882/made) | 2 |
| ukpga/2009/22 | [uksi/2010/303](https://www.legislation.gov.uk/uksi/2010/303/made) | [uksi/2010/1891](https://www.legislation.gov.uk/uksi/2010/1891/made) | 2 |
| ukpga/2009/22 | [uksi/2010/1151](https://www.legislation.gov.uk/uksi/2010/1151/made) | [uksi/2010/1702](https://www.legislation.gov.uk/uksi/2010/1702/made) | 1 |
| ukpga/2009/22 | [uksi/2010/303](https://www.legislation.gov.uk/uksi/2010/303/made) | [uksi/2010/1151](https://www.legislation.gov.uk/uksi/2010/1151/made) | 1 |
| ukpga/2009/25 | [uksi/2010/816](https://www.legislation.gov.uk/uksi/2010/816/made) | [uksi/2011/722](https://www.legislation.gov.uk/uksi/2011/722/made) | 1 |
| ukpga/2009/25 | [uksi/2010/145](https://www.legislation.gov.uk/uksi/2010/145/made) | [uksi/2010/186](https://www.legislation.gov.uk/uksi/2010/186/made) | 1 |
| ukpga/2009/26 | [uksi/2010/999](https://www.legislation.gov.uk/uksi/2010/999/made) | [uksi/2010/1986](https://www.legislation.gov.uk/uksi/2010/1986/made) | 1 |
| ukpga/2009/8 | [uksi/2010/921](https://www.legislation.gov.uk/uksi/2010/921/made) | [uksi/2010/1640](https://www.legislation.gov.uk/uksi/2010/1640/made) | 1 |

The match uses both instrument identities. A source may affect several provisions, so this is not a one-to-one
matching of individual amendments. [The reader](../../../../audit/appointments_2009.py) checks identities,
operative text for the four examples and all reported stage results.
[Lean model](../../../../UKLaw/Legislation/AppointmentChanges2009.lean) · [Examples and totals](Checked.lean) ·
[Stage proofs](proofs/Stages0000.lean). Broader appointment scope, later savings and current force are separate questions.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.appointments_2009 --expect results/2026-12-11/primary-2009/appointments --output .audit-cache/replay-2009-orders
~~~
