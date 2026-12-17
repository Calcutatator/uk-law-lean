# Commencement by territory after reopening amending provisions

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Reopened results](reopenings.jsonl.gz) · [Confirmed results](confirmations.jsonl.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

This step withdraws **86,952** historical dates across 29,470 addresses of 132 Acts. It adds no answer. Each of these Acts says that an amendment or repeal it makes has the same extent as the enactment it changes. The [rule table](../../../audit/amendment_extent_rules.json) quotes that sentence for 162 Acts and records which parts of the Act it covers. The annual review dated amending provisions by the territorial label published for the amending Act. The enactments amended can apply in only part of the United Kingdom, so that label does not show where an amendment started. The appointed days are not in doubt.

Each amending provision was then traced to the provision it changes. Where the enactment and provision could be identified with certainty, the published extent of the provision amended was read from the dated contents listing on legislation.gov.uk. **8,325** dates across 4,382 addresses are kept because every provision amended carries a published label naming a single jurisdiction (England and Wales, Scotland or Northern Ireland) that includes the territory. The rest are open again: 2,937 where the single jurisdiction published for a provision amended does not include the territory, and 84,015 where the provision amended or its extent could not be established.

| Earlier result | Pairs reopened |
| --- | ---: |
| Exact whole start | 63,053 |
| Wholly started by a date | 23,899 |

| Act (largest 15) | Pairs reopened |
| --- | ---: |
| [ukpga/2013/22](https://www.legislation.gov.uk/ukpga/2013/22/enacted) | 9,535 |
| [ukpga/2010/4](https://www.legislation.gov.uk/ukpga/2010/4/enacted) | 6,397 |
| [ukpga/2012/7](https://www.legislation.gov.uk/ukpga/2012/7/enacted) | 5,057 |
| [ukpga/2011/20](https://www.legislation.gov.uk/ukpga/2011/20/enacted) | 3,472 |
| [ukpga/2020/17](https://www.legislation.gov.uk/ukpga/2020/17/enacted) | 3,468 |
| [ukpga/2011/13](https://www.legislation.gov.uk/ukpga/2011/13/enacted) | 2,930 |
| [ukpga/2016/19](https://www.legislation.gov.uk/ukpga/2016/19/enacted) | 2,679 |
| [ukpga/2023/56](https://www.legislation.gov.uk/ukpga/2023/56/enacted) | 2,644 |
| [ukpga/2022/32](https://www.legislation.gov.uk/ukpga/2022/32/enacted) | 2,444 |
| [ukpga/2012/10](https://www.legislation.gov.uk/ukpga/2012/10/enacted) | 2,409 |
| [ukpga/2022/37](https://www.legislation.gov.uk/ukpga/2022/37/enacted) | 2,395 |
| [ukpga/2010/8](https://www.legislation.gov.uk/ukpga/2010/8/enacted) | 2,394 |
| [ukpga/2011/21](https://www.legislation.gov.uk/ukpga/2011/21/enacted) | 2,385 |
| [ukpga/2011/5](https://www.legislation.gov.uk/ukpga/2011/5/enacted) | 1,955 |
| [ukpga/2015/20](https://www.legislation.gov.uk/ukpga/2015/20/enacted) | 1,867 |

The 74,525 addresses held are every enacted address inside the rule's stated reach whose text carries amending wording, together with its parts. Where a rule names a Part or Chapter, the whole Act is treated as inside its reach. The scan is deliberately broad, and some transitional provisions that only mention a repeal are held too.

| Reading of a held address | Addresses |
| --- | ---: |
| Target identified, but no provision-specific extent label is published for it | 37,301 |
| Every provision amended identified with one single-jurisdiction label | 9,922 |
| Heading names an enactment that is not identified | 7,916 |
| Extent section states its own extent | 6,362 |
| Earlier sub-provision names another enactment | 4,616 |
| Names an enactment that is not identified | 3,938 |
| Parent names an enactment that is not identified | 1,529 |
| Earlier paragraph names another enactment | 1,201 |
| Earlier heading names another enactment | 839 |
| Names an enactment without words that amend it | 527 |
| No enactment named | 372 |
| No single enacted text | 2 |

A target is accepted only when the instruction names it, or sits under a heading or an unbroken opening paragraph that names it. Any enactment named without being identified stops the reading. Where the Act's extent section states its own extent for an amendment, the section or Schedule concerned is left unverified. The extent used is the label published for the provision amended on 11 December 2026 from 804 contents listings. A label covering several jurisdictions is not used: it can be the Act's own label or the union of a section's subsections, and independent checks of sampled dates found two of 38 Scottish and Northern Irish dates wrong on such labels. No sampled date resting on a single-jurisdiction label was wrong. A kept date is not a finding that the label is right and makes no claim about the other territories.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
| Exact whole start | 846,953 | -63,053 | 783,900 |
| Wholly started by a date | 226,785 | -23,899 | 202,886 |
| Future date | 5,388 | +0 | 5,388 |
| Outside published extent | 906,838 | +0 | 906,838 |
| Open | 762,476 | +86,952 | 849,428 |

Across all reviews 398,228 previously open questions have been answered. That count is unchanged. The 86,952 reopened pairs were dated by the annual review and were never counted as answers. There are 849,428 open pairs.

| Open territories | Addresses |
| ---: | ---: |
| 0 | 337,498 |
| 1 | 110,543 |
| 2 | 99,224 |
| 3 | 18,943 |
| 4 | 120,902 |

Four limits remain. A provision not published as extending to a territory is left open, not recorded as outside it. Acts with no such sentence were not changed, although their amendments may also reach only part of the United Kingdom. A further 19,879 dates at held addresses came from Act reviews, not the annual review, and are left as those reviews gave them. Future dates at held addresses are also unchanged.

The [reader](../../../audit/territory_reopenings.py) checks each quoted rule against the enacted text, requires each withdrawn result to match its annual ledger, changes no result from another review and checks the totals against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) rechecks the 2,451 distinct combinations and the transitions above.

[Earlier comparison](../territory-reviews/REPORT.md) · [Baseline hash](../../../audit/territory_reopenings.json)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_reopenings --expect results/2026-12-11/territory-reopenings --output .audit-cache/territory-reopenings
~~~
