# When the London Olympic provisions ended

[Section 10 of the 2011 amendment Act](https://www.legislation.gov.uk/ukpga/2011/22/pdfs/ukpga_20110022_en.pdf#page=19) distinguishes the date the preceding provisions started, the end of sections 4–9 and the rules that survive. Lean checks the following dates from the reviewed inputs.

| Event | Date |
| --- | --- |
| Royal Assent | 14 December 2011 |
| Sections 1–9 started | 14 February 2012 |
| Olympic period began | 29 June 2012 |
| Final day of that period, including the day of repeal at its end | 14 September 2012 |
| First complete day after repeal | 15 September 2012 |

The [2006 Act](https://www.legislation.gov.uk/ukpga/2006/12/pdfs/ukpga_20060012_en.pdf#page=5) defines the period by reference to the opening and closing ceremonies. The ceremony dates in the [receipt](coverage.json) are factual inputs. The official change entry gives 14 September. Reading that date as the first day without the provisions would lose their final day.

The [model](../../../../UKLaw/Legislation/OlympicAmendment2011.lean) treats the English connection required for sections 4–8 separately from their extent. It checks the different locations required by the two traffic routes, the exclusion for specified overlapping enforcement and selected conditions for an expedited licensing process. An eligible case still requires a decision. A direction leaves incurred fees intact.

Section 10(3) preserves specified effects of sections 4–8 in the 2006 Act. The model keeps that test apart from the general saving in section 10(4) and does not extend the special rule to section 9. Individual facts, lawful exercise of discretion and later liability remain outside this assessment.

The [reader](../../../../audit/olympic_amendment_2011.py) checks the source passages and generates [46 tests](Checked.lean). The annual assessment applies the ending to 49 address and territory pairs even though the dated XML still displays text. The check covers the amending provisions. It cannot establish the continued effect of everything they introduced.
