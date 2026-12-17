# Bribery Act 2010

**An overseas act can meet the corporate prevention test even when the individual lacks a close connection with the UK.** [Section 7(3)(b)](https://www.legislation.gov.uk/ukpga/2010/23/section/7) directs the reader to omit the connection requirement in [section 12(2)(c) and (4)](https://www.legislation.gov.uk/ukpga/2010/23/section/12) for this comparison. The other elements still matter.

Consider a foreign partnership doing part of its business in the UK. An employee acting entirely abroad meets the underlying section 1 conditions, would also meet them if the conduct occurred here, and intends to secure a business advantage for that partnership. Assume the employee has no UK connection within section 12(4), no individual defence succeeds and the evidence leaves the employee presumption unrebutted.

| Change to the facts | Result under the model |
| --- | --- |
| The employee was never prosecuted | The absence of prosecution has no effect on the corporate test |
| The partnership proves adequate preventive procedures | The section 7 defence succeeds |
| The adequacy of the procedures is still being assessed | The outcome remains open |
| The evidence establishes the employee did no services for the partnership or on its behalf | The association condition fails |
| The only underlying conduct is receiving a bribe under section 2 | The section 7(3) predicate fails |
| The foreign partnership carries on no part of its business in the UK | It falls outside the section 7(5) definition |

These are conditional examples. No actual individual or partnership is assessed.

## What was formalized

The [Lean model](../../../../UKLaw/Legislation/Bribery2010.lean) and [68 generated examples](Checked.lean) separate the following questions.

* [Sections 1 and 2](https://www.legislation.gov.uk/ukpga/2010/23/section/1) distinguish the six giving and receiving cases. The giving cases allow an intermediary. For receiving, Case 6 allows anticipation. Cases 4 to 6 do not require the recipient to appreciate impropriety. [Receiving provisions](https://www.legislation.gov.uk/ukpga/2010/23/section/2)
* [Sections 3–5](https://www.legislation.gov.uk/ukpga/2010/23/section/3) distinguish relevant activity, expectations of good faith or impartiality, and trust. A failure to act can itself breach an expectation. The [local custom test](https://www.legislation.gov.uk/ukpga/2010/23/section/5) concerns when to disregard a custom. Whether a reasonable person in the UK expected a particular performance is an input.
* [Section 6](https://www.legislation.gov.uk/ukpga/2010/23/section/6) requires both official influence and business intent. The model selects the applicable written-law source, including the priority of UK law over an international organisation's rules. Section 13(6) excludes the section 1 route to that particular defence where the offence would also fall under section 6.
* [Sections 7–8](https://www.legislation.gov.uk/ukpga/2010/23/section/8) distinguish the organisation's form, business, the services assessment, the employee presumption, intent for the organisation and the defence. The association assessment must disregard the alleged bribe itself. The model treats failure to rebut an employee presumption separately from a pending assessment.
* [Section 19(5)–(7)](https://www.legislation.gov.uk/ukpga/2010/23/section/19) preserves specified earlier liabilities and proceedings. One constituent act before 1 July 2011 can suffice for this saving even when another comes later. An act on 1 July alone fails the earlier-date test. This assumes a qualifying former offence and a complete list of constituent acts or omissions. General savings remain separate.

Liability requires more than these predicates. The predicates rely on findings of fact, including intentions, trust, business presence, adequate procedures, the absence or success of any other applicable defence and the legal status of the actors. The model does not resolve disputed evidence, statutory attribution to the organisation in other offences, consent to prosecution, sentence, forum or the full meaning of the Act under case law.

## Sources and replay

[The reader](../../../../audit/bribery_2010.py) compares numbered provisions under sections 1–8, 12, 13, 17(1) and 19 in the [enacted](https://www.legislation.gov.uk/ukpga/2010/23/enacted) and [11 December 2026](https://www.legislation.gov.uk/ukpga/2010/23/2026-12-11) texts. After XML text extraction, 145 of 158 passages agree directly. The other 13 agree after removal of spaces just inside curved double quotes. These are nested passages. They count neither independent rules nor distinct offences. Internal links are excluded from the numbered provisions.

[SI 2011/1418 article 2](https://www.legislation.gov.uk/uksi/2011/1418/made) appoints 1 July 2011 for the remainder. The evidence checks 12 relevant entries among 32 starts, the other 15 changes, the earlier exceptions under section 19(2) and the separate search for amendments to the order. The [receipt](sources.json) records the source and text hashes. The source selection, material correspondence and reading of the statute are reviewed outside Lean. Reproduce the proof and receipt with the cached inputs.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.bribery_2010 --expect results/2026-12-11/primary-2010/bribery --output .audit-cache/bribery-replay
~~~
