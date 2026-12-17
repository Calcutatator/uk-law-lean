# Consumer goods contracts and remedies

The Lean model checks selected rules in Part 1, Chapter 2 of the Consumer Rights Act 2015. The rules cover contract scope, defects that trigger remedies, repair or replacement, rejection, price reduction, refunds, delivery, risk and guarantees. The commencement order starts the relevant provisions on **1 October 2015** and preserves former law for earlier contracts. The worked cases check a territorial exclusion for certain second-hand public auctions and the different rules for severable contracts. [Act as of 11 December 2026](https://www.legislation.gov.uk/ukpga/2015/15/part/1/chapter/2/2026-12-11) · [Commencement and savings order](https://www.legislation.gov.uk/uksi/2015/1630/made) · [Case proofs](Cases.lean)

Section 22 runs the short-term rejection period from the last required initial event. The model checks the effect of waiting for repair or replacement and the minimum seven-day period after a failed attempt where the statutory conditions are met. It checks the different starting points for the six-month presumption under section 19 and deductions for use under section 24. Fact-sensitive conditions and unsupported waiting-period combinations can remain unresolved. [Source wording and proof hashes](sources.json)

The former-law cases check section 35 of the Sale of Goods Act as it stood immediately before commencement. The *J & H Ritchie* example uses the House of Lords’ published reasoning about whether a repair request amounts to acceptance and the parties’ particular repair arrangement. The replay verifies the statute extract and the official *Durkin* judgment, including the reasoning on restricted-use credit tied to the rescinded supply agreement. [Former section 35](https://www.legislation.gov.uk/ukpga/1979/54/section/35/2015-09-30) · [*J & H Ritchie*](https://publications.parliament.uk/pa/ld200607/ldjudgmt/jd070307/ritch-1.htm) · [*Durkin*](https://www.supremecourt.uk/cases/uksc-2012-0135)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.consumer_goods \
  --expect results/2026-12-11/primary-2015/consumer-goods/sources.json \
  --output .audit-cache/consumer-goods/replay
```
