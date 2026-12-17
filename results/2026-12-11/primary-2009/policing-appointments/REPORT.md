# Policing and Crime Act 2009 appointments

The [supplement](timing.jsonl.gz) assigns 562 exact starts and 72 upper bounds among 1,087 original addresses previously open. It preserves all 172 [previously dated addresses](../late-timing/REPORT.md) outside the file. 453 remain open. The dates concern historical commencement alone. There is no current in-force denominator.

[Section 116](https://www.legislation.gov.uk/ukpga/2009/26/section/116/enacted) separates ministerial powers, territory, consent and purpose. The reader matches 172 stages against the 357 recorded commencement entries. It checks seven orders, their authority recitals and recorded later changes using the offline cache.

| Date | Authority and reviewed scope |
| --- | --- |
| 30 November 2009 and 25 January 2010 | [SI 2009/3096 arts.2–3](https://www.legislation.gov.uk/uksi/2009/3096/made), including the named sections and Schedule 7 paragraphs 12–17, 25 and 117. Article 4 limits application in specified cases. |
| 25 January 2010 | [Treasury SI 2010/52 art.2](https://www.legislation.gov.uk/uksi/2010/52/made) for ss.98, 99 and 101. |
| 29 January and 15 March 2010 | [SI 2010/125 arts.2 and 4](https://www.legislation.gov.uk/uksi/2010/125/made), including Schedule 4 and Schedule 7 Parts 4 and 5. Article 3 is purpose-limited. |
| 12 March and 1 April 2010 | [SI 2010/507 arts.4–5](https://www.legislation.gov.uk/uksi/2010/507/made), including Schedule 1 and named Schedule 7 material. The preamble records Scottish consent for ss.104–105. Article 6 limits the effect of ss.17–18 for periods falling wholly or partly before April. |
| By 1 April 2010 | Sections 79–80 and Schedule 6 combine the two preceding orders for Great Britain and Northern Ireland. Section 108(4)–(5) had an earlier regulation-making purpose on 2 March under article 3. Article 5(p) completes the remainder. The parent section receives the same bound. |
| 19 April, 1 September and 6 November 2010 | [SI 2010/999 arts.2 and 4](https://www.legislation.gov.uk/uksi/2010/999/made) and [SI 2010/1986 arts.2–3](https://www.legislation.gov.uk/uksi/2010/1986/made) cover ss.3–4, 2(2) and 109 respectively. The amendment on 2 August narrowed the September appointment to s.2(2). |
| 31 January 2011 | [SI 2010/2988 art.2](https://www.legislation.gov.uk/uksi/2010/2988/made) covers Part 4 and Schedule 5. The ledger contains original addresses only, excluding later insertions. |

The reader reserves the other orders and the remaining territorial, purpose-specific and incomplete scopes, including ss.21, 27 and 84, the uncompleted limbs of s.112 and the mixed Schedule 8. Later changes to the appointing power and intervening amendments remain distinct questions. The review relies on the stated authority of the orders and makes no wider finding about competence, savings or application. No appointment of a subset is extended to its parent.

[Lean](Checked.lean) checks the 312 subject groups, split dates and disjointness with earlier starts against [the model](../../../../UKLaw/Legislation/PolicingAppointments2009.lean). Python checks original addresses, textual anchors and stage references. See [coverage](coverage.json) for source and output digests.

Offline replay

    python -m audit.policing_appointments_2009 --output .audit-cache/policing-appointments/replay --expect results/2026-12-11/primary-2009/policing-appointments
