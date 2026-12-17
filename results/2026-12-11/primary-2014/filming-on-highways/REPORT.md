# Filming on highways in Hertfordshire and Buckinghamshire

The audit checks all six sections of each 2014 local Act and the six subsections they insert. The Acts have the same operative wording after substituting the council and county names. Lean checks the default start of **30 January 2014** for Hertfordshire and **17 December 2014** for Buckinghamshire under section 4(b) of the Interpretation Act 1978. The publisher serves each original whole Act and returned zero entries in both complete incoming changes searches. [Hertfordshire Act](https://www.legislation.gov.uk/ukla/2014/1/enacted) · [Buckinghamshire Act](https://www.legislation.gov.uk/ukla/2014/2/enacted) · [Interpretation Act s. 4](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2026-12-11) · [Source capture](capture.json)

## The Buckinghamshire transfer

Buckinghamshire Council became the sole principal authority for the new district on **1 April 2020**, when the county and district councils were dissolved. Regulation 3(3) of S.I. 2008/2867 reads the named predecessor as its related single-tier successor. Regulation 3(4) preserves the area to which the provisions previously applied. The model checks both sides of the transfer date and leaves the application to a particular road dependent on evidence about its location and traffic authority. Milton Keynes had already become a separate non-metropolitan county on **1 April 1997**. The 1996 amendment to that order inserted map definitions and changed four ward descriptions. [Structural Changes Order arts. 3–4](https://www.legislation.gov.uk/uksi/2019/957/2026-12-11) · [Continuity regulations reg. 3](https://www.legislation.gov.uk/uksi/2008/2867/regulation/3/2026-12-11) · [Milton Keynes boundary order](https://www.legislation.gov.uk/uksi/1995/1769/article/8/made) · [1996 boundary map amendment](https://www.legislation.gov.uk/uksi/1996/446/article/8/made)

The publication feeds identify 11 edits to the structural order, all from the 2020 election instrument. Its edits to article 2 concern election or shadow-period definitions. It inserts article 3(5)–(7) for electoral and quorum arrangements. The 2026 saving of the continuity regulations applies for specified local planning purposes. Hertfordshire County Council remains the named authority in its 2014 Act at the cutoff. The Government withdrew the 2026 Hertfordshire reorganisation decision before a transfer of those powers. [Electoral edits](https://www.legislation.gov.uk/uksi/2020/426/made) · [Local planning saving](https://www.legislation.gov.uk/uksi/2026/169/schedule/1/paragraph/2/made) · [Hertfordshire programme](https://www.gov.uk/government/collections/hertfordshire-local-government-reorganisation)

## Traffic restrictions and equipment

| Rule | Lean checks |
| --- | --- |
| Authority over a particular road | A council's own road, another local authority's road with consent and another affected road under the first council's authority, and the national-authority consent route. Local section 3(4) applies the second route to film notices. The national-authority route in section 16A(6) applies to orders. |
| Film orders | The statutory purposes, alternative routes, the practicability of filming away from a road, pedestrian access, the additional motor and cycle event requirements and the ordinary seven-day ceiling. A longer initial period is checked separately from a later national-authority direction for up to three further days. |
| Repeated orders | The written cap allows six film orders affecting the same length of road in the same calendar year. Both a traffic restriction and a suspension of a statutory traffic provision can count. Lean checks an order from another year, incomplete evidence near the limit and a sixth prior order. |
| Film notices | The authority's judgment that the restriction should operate without delay, posting as soon as reasonably practicable and at least 24 hours before the start at both ends, and a maximum duration of 24 hours. Lead time uses elapsed seconds at each end. |
| Speed limits and offences | The express exempt-vehicle requirement for section 16A orders imposing a speed limit, the qualifying driver and use conditions, and the statutory offence for contravention or use or permitted use of a vehicle in breach of an operative order or notice. |
| Filming equipment | The highway authority's discretion, reasonable expenses of granting permission, rail undertaker consent at the specified bridges and approaches, and the duty to protect road traffic and protected undertakers' access and use. |

The underlying sources include section 121A for the road’s traffic authority and section 122 for the general traffic duty. Evidence about the actual road, the authority’s decision and the order or notice supplies the case facts. The worked examples check the rules as read for the cutoff of **11 December 2026**. [Road Traffic Regulation Act s. 16A](https://www.legislation.gov.uk/ukpga/1984/27/section/16A/2026-12-11) · [Traffic authorities](https://www.legislation.gov.uk/ukpga/1984/27/section/121A/2026-12-11) · [General duty](https://www.legislation.gov.uk/ukpga/1984/27/section/122/2026-12-11) · [Speed limit exemption regulations](https://www.legislation.gov.uk/uksi/2011/935/regulation/3/made) · [Lean model](../../../../UKLaw/Legislation/FilmingOnHighways2014.lean) · [Checked cases](Checked.lean)

The Hertfordshire Bill memorandum describes the six-order cap as subject to Secretary of State consent. The enacted subsection 16B(6A) states the six-order limit. The express consent wording is in subsection (6). The Lean calculation tracks the limit as written. The interaction of the two subsections in a proposed seventh-order case remains a question of construction. [Bill memorandum](https://publications.parliament.uk/pa/privbill/201314/hertsfilm/029563/2013001.htm) · [Enacted s. 4](https://www.legislation.gov.uk/ukla/2014/1/section/4/enacted) · [Underlying s. 16B(6)](https://www.legislation.gov.uk/ukpga/1984/27/section/16B/2026-12-11)

## Replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.filming_on_highways \
  --expect results/2026-12-11/primary-2014/filming-on-highways/sources.json \
  --output .audit-cache/primary-cohorts/2014/filming/replay
```
