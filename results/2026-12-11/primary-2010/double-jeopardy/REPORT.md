# Section 145 and the repeated Scottish subparagraph

**One numbering error in the revised publication.** The third limb of
[Criminal Justice and Licensing (Scotland) Act 2010 s 145(2)(c)](https://www.legislation.gov.uk/asp/2010/13/section/145/2026-12-11)
is displayed as a second (ii). The [amending Act](https://www.legislation.gov.uk/asp/2011/16/schedule/paragraph/22/enacted)
directs insertion of (iii). The three substantive links agree with the amending text.

| Subparagraph | Basis in s 141 | Conditions in s 145 | Display on 2026-12-11 |
| --- | --- | --- | --- |
| (i) | (2) | (3) | (i) |
| (ii) | (3) | (4) | (ii) |
| (iii) | (3A) | (4A) | (ii) |

The [2010 print, page 165, PDF page 174](https://www.legislation.gov.uk/asp/2010/13/pdfs/asp_20100013_en.pdf#page=174)
had only (i) and (ii). The [2011 print, page 20, PDF page 21](https://www.legislation.gov.uk/asp/2011/16/pdfs/asp_20110016_en.pdf#page=21)
contains both the instruction in paragraph 22(a)(ii) and the inserted (iii).
Neither [2010 resources](https://www.legislation.gov.uk/asp/2010/13/resources) nor [2011 resources](https://www.legislation.gov.uk/asp/2011/16/resources)
listed a correction slip. The revised 2010 text uses the same editorial change identifier on
the displayed second (ii) and the commentary identifying that limb as (iii). The error appears
in the publisher’s [28 November 2011 edition](https://www.legislation.gov.uk/asp/2010/13/section/145/2011-11-28) and the review edition.
This comparison identifies a discrepancy in the revised text and establishes no defect in
either printed Act. It does not date the publisher's first introduction of the discrepancy.

## Timing and transitions

[SSI 2011/178 articles 2–3 and Schedule](https://www.legislation.gov.uk/ssi/2011/178/made)
commenced sections 141–149 on 6 June 2011 for specified proceedings. Article 3 looks to
the initial solemn appearance or recorded summary plea of not guilty on or after that date
and includes appellate proceedings arising from qualifying criminal proceedings.
A changes-feed description of a whole start cannot dispense with this qualification.

[SSI 2011/365 articles 3–5](https://www.legislation.gov.uk/ssi/2011/365/made)
began the remaining provisions of the Double Jeopardy (Scotland) Act 2011 on 28 November 2011.
Its article 4 supplies an assumption for section 140B(3) where the respondent first appeared
in the original proceedings before 6 June 2011. Article 5 qualifies the prior-disclosure
exception for an original conviction or acquittal before 28 November 2011. Reliance
on prior disclosure must then be consistent with a fair hearing. Whether sections 141–145
apply in a particular proceeding is a separate premise.

## Conditional disclosure rules

[Sections 141–145](https://www.legislation.gov.uk/asp/2010/13/part/6/2026-12-11) create a respondent route.
On a qualifying disclosure duty, if the information is unlikely to form part of the evidence
and the prosecutor considers the statutory risk test met, the prosecutor must apply to the court.
Once an application is made and ancillary applications are resolved, the court must consider
the item and offer the prosecutor an opportunity to be heard. It must offer the respondent
the same opportunity unless excluded. Sections 142(8) and 143(11) extend the relevant references to the respondent
and a fair hearing.

The court separately determines the five conditions in s 145(4A). When those are met, the court
must determine whether a form of full or partial disclosure would remove the risk while
preserving fairness. The model proves that the powers under subsections (6) and (7)
cannot both be established on the same findings. It leaves the exercise of discretion,
the underlying duty of disclosure, contested facts and other possible remedies open.

## Verification

The [reader](../../../../audit/double_jeopardy_2010.py) checks 519 captured effects for the 2010 Act,
54 for the 2011 Act and zero for each order. It retains the relevant records, four dated
readings of s 145, print receipts and source digests in [sources.json](sources.json).
The [Lean model](../../../../UKLaw/Legislation/DoubleJeopardy2010.lean) checks the ordered
triples, transition boundaries and decision rules. Source parsing and legal interpretation
are reviewed inputs. The limb comparison concerns labels and substantive links only.
Punctuation and conjunctions are outside the comparison.

~~~sh
python -m audit.double_jeopardy_2010 --output .audit-cache/double-jeopardy-2010/replay --expect results/2026-12-11/primary-2010/double-jeopardy/sources.json
~~~
