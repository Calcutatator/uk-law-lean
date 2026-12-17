# When the statutory definition includes an event as a flood

[Section 1 of the Flood and Water Management Act 2010](https://www.legislation.gov.uk/ukpga/2010/29/section/1) gives a sufficient test for inclusion and two express exclusions. The [Lean model](../../../../UKLaw/Legislation/Flood2010.lean) leaves the answer open if a case merely fails the inclusion test. The two causes printed as [(e)](../numbering/REPORT.md) retain distinct positions. Changing only that cause field never changes the result.

The examples assume that land ordinarily free of water becomes covered and the section applies. The precipitation test asks whether increased volumes entering or affecting the sewerage system caused the event at least in part. This can include snow.

| From a sewerage system | Increased precipitation contributed | Caused by a burst water main | Result under section 1 |
| --- | --- | --- | --- |
| Yes | Yes | No | Included |
| Yes | No | No | Excluded |
| Yes | Unknown | No | Unresolved |
| Yes | Yes | Yes | Excluded |
| No | Unknown | No | Included |

The [reader](../../../../audit/flood_2010.py) independently enumerates the possible completions of missing facts. The [generated Lean checks](Checked.lean) agree in all 81 combinations of the four three-valued findings. They also check the six printed labels, boundary dates, and selected pipe and risk examples. The combinations are synthetic tests.

## Sources and interpretation

* The enacted and dated text of sections 1 and 2 matches after normalizing spaces around quotation marks. [SI 2010/2169](https://www.legislation.gov.uk/uksi/2010/2169/made) began both sections on 1 September 2010 for one specified purpose and the remainder on 1 October 2010.
* A burst must involve a water main as defined in [Water Industry Act 1991 s.219](https://www.legislation.gov.uk/ukpga/1991/56/section/219). The model tests vesting, use and general supply purpose. Subsection (2) also covers a qualifying tunnel, conduit or accessory. Context, accessory status, supplier status, physical facts and causation need evidence.
* The [2014 Act](https://www.legislation.gov.uk/ukpga/2014/21/schedule/7/paragraph/120/enacted) replaced two expressions in the definition. Applying both to the October 2010 wording produces the review version. The [2016 Order](https://www.legislation.gov.uk/uksi/2016/465/schedule/1/made) appointed 1 April 2016 for the remainder of paragraph 120(2). This comparison does not imply identical licensing conditions in both eras.
* [Section 2](https://www.legislation.gov.uk/ukpga/2010/29/section/2) combines probability and potential consequences. The model tests the named considerations separately, including cultural heritage. No numerical risk formula, site-specific assessment or liability follows from this classification.

[Source receipt](sources.json) · [Print and orders](../westminster-timing/REPORT.md)
