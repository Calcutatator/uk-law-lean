# Financial Services Act 2010, Schedule 2 paragraph 32

**One missing subject is visible in the original print and in the amending Act on 11 December 2026.** The phrase “or if does not have one” in paragraph (b) of the inserted section 425A(7) definition of “credit institution” is grammatically incomplete. “It” is the apparent missing subject. The [official print, printed p. 58, PDF p. 60](https://www.legislation.gov.uk/ukpga/2010/28/pdfs/ukpga_20100028_en.pdf#page=60), [original XML](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/paragraph/32/enacted) and [dated amendment](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/paragraph/32/2026-12-11) agree. The printed page was inspected visually. Neither the [2010 Act](https://www.legislation.gov.uk/ukpga/2010/28/resources) nor the [2000 Act](https://www.legislation.gov.uk/ukpga/2000/8/resources) listed a correction slip.

The wording register can count this once at the original amendment. The receiving Act lost that definition in 2020. A proposed correction cannot by itself determine how a court would have read the former provision.

## Two texts with different histories

[Section 24](https://www.legislation.gov.uk/ukpga/2010/28/section/24/enacted) and [Schedule 2](https://www.legislation.gov.uk/ukpga/2010/28/schedule/2/enacted) identify the Financial Services and Markets Act 2000 as the receiving Act. Sections [25](https://www.legislation.gov.uk/ukpga/2010/28/section/25/enacted) and [26(1)(g)(i) and (l)](https://www.legislation.gov.uk/ukpga/2010/28/section/26/enacted) cover all four UK territories and bring paragraph 32 into force on Royal Assent, 8 April 2010. The official changes search for the 2010 Act has 25 entries. None targets paragraph 32.

| Material | 2010 amendment as printed | Receiving Act on 8 April 2010 | 2010 amendment on 11 December 2026 | Receiving Act on 11 December 2026 |
|---|---|---|---|---|
| Section 425A(7), defective phrase | Present | [Present](https://www.legislation.gov.uk/ukpga/2000/8/section/425A/2010-04-08) | Present | [Definition omitted](https://www.legislation.gov.uk/ukpga/2000/8/section/425A/2026-12-11) |
| Section 425B | Present | [Present](https://www.legislation.gov.uk/ukpga/2000/8/section/425B/2010-04-08) | Absent from the inserted block | [Present](https://www.legislation.gov.uk/ukpga/2000/8/section/425B/2026-12-11) |

The two receiving editions of section 425B match the original inserted section by word and punctuation tokens after normalising whitespace and apostrophes. Its absence from the revised amending block is a publication discrepancy. That absence supplies no evidence of repeal. The [continuity comparison](../continuity/README.md) extracted the direction to insert text at section 425. This separate check opens the quoted block itself.

## When the receiving definition changed

* The [Capital Requirements Regulations 2013, Schedule 2 paragraph 28](https://www.legislation.gov.uk/uksi/2013/3115/schedule/2/paragraph/28/made) changed the directive in limb (a) under regulations [1](https://www.legislation.gov.uk/uksi/2013/3115/regulation/1/made) and [46](https://www.legislation.gov.uk/uksi/2013/3115/regulation/46/made). The special dates in Schedule 1 exclude paragraph 28 from their list. The [31 December 2013](https://www.legislation.gov.uk/ukpga/2000/8/section/425A/2013-12-31) and [1 January 2014](https://www.legislation.gov.uk/ukpga/2000/8/section/425A/2014-01-01) extracts both retain the defect in limb (b).
* [SI 2019/632, regulation 91(3)(a)](https://www.legislation.gov.uk/uksi/2019/632/regulation/91/made) omits the entire definition. [Regulation 1(3)](https://www.legislation.gov.uk/uksi/2019/632/regulation/1/made) initially referred to exit day. The instrument was made on 22 March 2019, before the [31 January 2020 exit day](https://www.legislation.gov.uk/ukpga/2018/16/section/20). [SI 2020/75, regulation 3(b)](https://www.legislation.gov.uk/uksi/2020/75/regulation/3/made) commenced the [deferral in Schedule 5 paragraph 1](https://www.legislation.gov.uk/ukpga/2020/1/schedule/5/paragraph/1/enacted) immediately before exit day.
* Subject to the exceptions in that paragraph, [section 39](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted) puts the change at **11 pm UK time on 31 December 2020**. [SI 2020/56, regulation 1(2)](https://www.legislation.gov.uk/uksi/2020/56/regulation/1/made) disapplies the rule for that separate instrument. The published commencement record for regulation 91 and both Acts’ relevant timing evidence support the ordinary timeline. The [30 December 2020](https://www.legislation.gov.uk/ukpga/2000/8/section/425A/2020-12-30) text contains the phrase and the [1 January 2021](https://www.legislation.gov.uk/ukpga/2000/8/section/425A/2021-01-01) text lacks the definition.

The SI 2019/632 changes search includes a separate prospective revocation with no effective date supplied. The receiving Act’s dated XML lists 37 unapplied effects. None specifically names section 425A or 425B. Two Act-wide entries concern powers of application. This study checks selected receiving editions and authorities. It does not reconstruct every modification, disapplication, saving or application to individual cases.

## What Lean checks

The [model](../../../../UKLaw/Legislation/ConsumerInsert2010.lean) treats the original consumer definition as it stood on insertion. It distinguishes regulated activity, qualifying ancillary services and appointed representatives. It models direct use, relevant interests, trustee beneficiaries and dealings in the course of service provision. An incomplete list of services cannot support a negative finding by exhaustion. The provisions applying the definition, external regulatory qualifications and facts are inputs. Section 425B requires the counterfactual assessment under section 425A. The model leaves the disputed grammatical reading open unless supplied.

The [checks](Checked.lean) distinguish the two documents and test the instant before and at the ordinary omission boundary. The [reader](../../../../audit/consumer_insert_2010.py) handles XML, original print, changes records and token comparisons outside Lean. The [receipt](sources.json) pins the inputs and model dependencies. The proofs do not establish statutory meaning, present-day consumer status or general continuity between sample dates.

With the official cache, Poppler and the project Lean toolchain installed, replay the evidence receipt and proof byte for byte.

~~~sh
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.consumer_insert_2010 --expect
~~~
