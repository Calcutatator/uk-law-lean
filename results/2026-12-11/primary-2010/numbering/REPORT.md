# Numbering in the 2010 legislation

**Three confirmed duplicate labels** appear in print and in the 11 December 2026 wording. Each counts once in the [wording register](../../wording-register/REPORT.md). Two statutes refer back to a label used twice. This establishes that a lookup by label alone can fail. The conclusion about which provision a court would apply requires further interpretation.

| Provision | What the sources establish |
| --- | --- |
| [Tobacco and Primary Medical Services (Scotland) Act 2010 s.14(4)](https://www.legislation.gov.uk/asp/2010/3/section/14) | A duty to notify and a duty to issue a revised certificate if appropriate both carry **(a)**. See [printed page 6, PDF page 9](https://www.legislation.gov.uk/asp/2010/3/pdfs/asp_20100003_en.pdf#page=9). Subsections (5)(b) and (6) refer back to (4)(a). [SSI 2010/345 article 2 and Schedule](https://www.legislation.gov.uk/ssi/2010/345/made) appoint 1 April 2011 with no purpose restriction for section 14. Later recorded amendments to the order concern articles 3 and 4. |
| [Flood and Water Management Act 2010 s.1(2)](https://www.legislation.gov.uk/ukpga/2010/29/section/1) | The last two causes of flooding both carry **(e)**. The section began in England and Wales on 1 September 2010 for the section 4(2)(f) power, and on 1 October for the remainder. [Print, correction slips and order](../westminster-timing/REPORT.md) |
| [Corporation Tax Act 2010 s.269ZY(9)](https://www.legislation.gov.uk/ukpga/2010/4/section/269ZY) | The overseas test refers to paragraph (a) and itself carries **(a)**, like the domestic test. The 2017 amending Act contains the duplicate. The insertion and the accounting periods to which it applies have different dates. [Print and modifications](../loss-relief-numbering/README.md) |

## What the scan counted

The [reader](../../../../audit/numbering_2010.py) checked 193 XML documents. These comprise 91 originals and 86 dated English texts, plus both Welsh editions of eight Measures. It retained every numbered sibling with an identifier at levels P1 to P7. The [24 flagged groups](sources.json) count each edition separately. They do not measure drafting errors.

| Explanation | Groups | Examples |
| --- | ---: | --- |
| Duplicate labels confirmed in print | 5 | Two editions each of the Scottish and flood provisions, one dated corporation tax provision |
| Publication discrepancies | 2 | [Scottish s.145(2)(c)](../double-jeopardy/REPORT.md) in the revised text and [Crime and Security Act s.21](../westminster-timing/REPORT.md) in the enacted XML |
| Repealed wording alongside its replacement or earlier text retained for some purposes | 7 | Corporation Tax Act ss.1, 534, 535, 543, 551 and 564 and the Scottish Act s.4(2)(b) |
| Territorial variants or amended versions | 2 | Equality Act s.1(3) and Crime and Security Act s.44(2) |
| Separate lists or quoted text in the same XML container | 8 | Equality Act Sch.17 para.11, Constitutional Reform and Governance Act Sch.6 para.44, Academies Act s.4 and Corporation Tax Act Sch.1 para.275 |

The [Lean model](../../../../UKLaw/Legislation/RegisterScotland2010.lean) proves when a label uniquely selects a limb and treats the two Scottish duties separately. The [generated checks](Checked.lean) reject a unique lookup for each flagged group. The source comparison and classification use the XML, print and editorial review outside Lean. A new search would be needed for duplicate labels in unnumbered markup or across distinct XML parents.
