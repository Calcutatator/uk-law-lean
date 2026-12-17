# Equality Act 2010 and refusal of employment

For one ordinary domestic job refusal on **11 December 2026**, the model asks whether a particular ground establishes direct discrimination and, separately, whether the refusal falls within [section 39(1)(c)](https://www.legislation.gov.uk/ukpga/2010/15/section/39/2026-12-11). It covers England, Wales and Scotland. [Section 217](https://www.legislation.gov.uk/ukpga/2010/15/section/217/2026-12-11) extends only specified provisions to Northern Ireland. The offshore provision is among them, but the model excludes offshore, maritime, cross-border and other special settings. An employer, a covered domestic employment relationship and the refusal must be established separately.

## What the proof checks

- [Section 13](https://www.legislation.gov.uk/ukpga/2010/15/section/13/2026-12-11) requires a causal finding. A valid comparison can involve an actual or hypothetical person. An unsuitable comparator leaves another comparison open. [Sections 23 and 24](https://www.legislation.gov.uk/ukpga/2010/15/part/2/2026-12-11) require attention to abilities in disability comparisons, disregard specified marriage and civil partnership differences for sexual orientation, and make the decision-maker's own protected status irrelevant. The model proves this last result for every input.
- The model distinguishes preference for disabled people in section 13(3), the applicant's own marital or civil partnership status in subsection (4), and racial segregation under subsection (5). For breastfeeding it still checks less favourable treatment. A man's comparison relying solely on special treatment connected to pregnancy, childbirth or maternity cannot succeed on that basis. [Section 18(7)](https://www.legislation.gov.uk/ukpga/2010/15/section/18/2026-12-11) and section 25(5) route specified matters to pregnancy and maternity discrimination. That separate claim remains undecided.
- The [Supreme Court in Seldon, [2012] UKSC 16](https://supremecourt.uk/uploads/uksc_2010_0201_judgment_a171983743.pdf) considered the predecessor regulations. Paragraph 51 expressly addresses section 13(2). Following paragraphs 55 and 59–62, the model tests the public-interest objective, consistency with social policy, actual pursuit, legitimacy in context, appropriateness and reasonable necessity. These are findings about the employer's justification taken together. An accepted objective with failed necessity gives a different result from one with necessity still unknown. Paragraphs 68–70 dismissed the appeal while leaving the proportionality of age 65 open on remittal. No hiring or retirement age is presumed justified.
- [Schedule 9 paragraph 1](https://www.legislation.gov.uk/ukpga/2010/15/schedule/9/paragraph/1/2026-12-11) and [section 159](https://www.legislation.gov.uk/ukpga/2010/15/section/159/2026-12-11) are exceptions at the prohibition stage. Reasonable grounds for doubt alone do not suffice for a sex requirement. A general preferential recruitment policy prevents reliance on section 159. The model tests each exception against the specific treatment. Other exceptions must be independently excluded before a prohibition is returned.

Reasons, materiality, statutory status, protected periods, leave rights, the evidence of proportionality and the existence of other exceptions are inputs. An unverified finding is distinct from a failed showing. The model addresses one aspect of treatment and one ground at a time. It does not decide alternative claims, burdens of proof, remedies or compliance with other enactments. The formal guarantee concerns the supplied rules and facts. Courts decide contested applications.

## Evidence and time

The [enacted Act](https://www.legislation.gov.uk/ukpga/2010/15/enacted) and [Part 2 on 1 October 2010](https://www.legislation.gov.uk/ukpga/2010/15/part/2/2010-10-01) agree on 34 selected passages after normalisation. Under section 216(3), [SI 2010/2317 article 2](https://www.legislation.gov.uk/uksi/2010/2317/article/2/made) appoints that day for the relevant provisions, subject to articles 3–25 and express remainder qualifications. Its article 1(2) places it immediately after [SI 2010/2279](https://www.legislation.gov.uk/uksi/2010/2279/article/1/made). Article 15 excludes wholly earlier acts. The section 159(3) appointment covered only section 158(4)(a). [SI 2011/96 article 3](https://www.legislation.gov.uk/uksi/2011/96/article/3/made) brought the remainder of section 159 into force on 6 April 2011.

The reader reconstructs the reviewed text from 96 selected enacted passages. It checks all 98 resulting passages against seven dated XML extracts. The reconstruction covers the following changes.

- [2013 Act, Schedule 7 paragraph 43](https://www.legislation.gov.uk/ukpga/2013/30/schedule/7/paragraph/43/enacted) changed section 23 on 13 March 2014 under [SI 2014/93 article 3](https://www.legislation.gov.uk/uksi/2014/93/article/3/made). [SI 2019/1458](https://www.legislation.gov.uk/uksi/2019/1458/schedule/3/paragraph/32/made) changed it again on 2 December 2019 under regulation 1(2). The second amendment withdrew words inserted in subsection (3) and expanded both references in subsection (4).
- [SI 2023/1425](https://www.legislation.gov.uk/uksi/2023/1425/made) took effect on 1 January 2024. The reader checks sections 13, 18 and 23 and the new Schedule 9 paragraph 1(2)(h). Regulation 2(11) focuses on treatment from that day irrespective of when the protected period ended. The former section 13(7) work exclusion for breastfeeding has gone. Section 39(1)(c) remains within paragraph 1(2)(a).

Passages are addressed XML text units, including nested paragraphs. Normalisation handles whitespace, apostrophes, spaces before commas and the identified omission marker in section 23(3). The reader checks six instruments' complete captured changes searches. The three effects beyond their own commencement concern articles 10 and 11(5) of SI 2010/2317 and Schedule 3 paragraph 58 of SI 2019/1458. This targeted comparison does not certify every effect on the Act, unapplied changes, or continuous operation between snapshots.

## Reproduction

[The Lean model](../../../../UKLaw/Legislation/EqualityDirect2010.lean) contains 13 universal theorems. [Checked.lean](Checked.lean) adds 60 kernel checks. [The reader](../../../../audit/equality_direct_2010.py) processes the sources outside Lean. [capture.json](capture.json) pins 23 legislation XML and feed responses plus the court docket and judgment PDF. [sources.json](sources.json) records per-passage hashes, dates, court paragraph references, changes and proof hashes.

With the pinned legislation and court caches, Poppler and the project toolchain installed, the following offline replay produced byte-identical receipts and proofs.

```sh
d=results/2026-12-11/primary-2010/equality-direct
t=$(mktemp -d)
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.equality_direct_2010 --output "$t" --expect "$d/sources.json"
cmp "$t/sources.json" "$d/sources.json"
cmp "$t/Checked.lean" "$d/Checked.lean"
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_equality_direct_2010
```
