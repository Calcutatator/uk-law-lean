# Provision-level commencement in the recovered orders

We linked all **10 instruments with commencement wording in the title** in the [source recovery](../REPORT.md) to their official original XML and the parent Acts as enacted. The [ledger](appointments.json) identifies the cited power, the date of making, the appointment clauses, and the provision addresses they cover. It records restrictions by purpose and case, territorial limits, and exceptions for parts that were already in force.

| Checks in this pass | Count |
| --- | ---: |
| Appointment readings in the 10 recovered orders | 61 |
| Readings with a stated or calculated date by 11 December 2026 | 33 |
| Readings with a future date | 28 |
| Readings expressly qualified by purpose or case | 19 |
| Readings applying to a remainder | 4 |
| Additional readings in two related orders | 5 |
| Lean checks of dates, selection and conditions | 224 |
| Lean checks that the enabling provision commenced before the order was made | 12 |

The readings record what the appointments schedule for the specified provision and circumstances. A single appointment can address a range of sections, and a single provision can have several readings. The dates do not settle whether a provision later ceased to apply. The model checks dates and scope in the captured sources. The legal validity of each order and the effect of every later change remain separate questions. [Lean data](../../../../../UKLaw/Legislation/RecoveredAppointments.lean) · [Lean checks](Verified.lean)

## Why provision scope matters

| Source | Result |
| --- | --- |
| [S.R. 2026/217](https://www.legislation.gov.uk/nisr/2026/217/made) and [S.R. 2026/220](https://www.legislation.gov.uk/nisr/2026/220/made) | The first order schedules the Dilapidation Act's main provisions for 24 February 2027 and section 30 for 1 September 2027. The second started Part 2 of the Redress Scheme Act on 11 December 2026. These findings extend the earlier source recovery with provision-level checks. |
| [S.S.I. 2026/136, regs. 2–3](https://www.legislation.gov.uk/ssi/2026/136/made) | The Scottish witness rule starts on 30 March 2026 for qualifying sheriff court hearings. A petition-based case has a 30 March cutoff. If no accused appeared on petition, the indictment route has a 30 December cutoff. Age is assessed at the first event specified in regulation 2. |
| [S.S.I. 2026/368, regs. 2–3 and Schedule](https://www.legislation.gov.uk/ssi/2026/368/made) | Five table rows start parts of the Land Reform (Scotland) Act 2025 on 1 February 2027 solely for the specified regulation-making purposes. The sixth row starts section 7 with the exception of two inserted commissioner functions. A temporary rule for membership disqualification concerns only land that section 67H(2) covers. |
| [S.I. 2026/1293, regs. 3–4](https://www.legislation.gov.uk/uksi/2026/1293/made) | Employment Rights Act 2025 section 38 and Schedule 4 started on 9 December 2026 for the specified school support staff regulation-making powers. Their other purposes start on 4 January 2027. Section 58 had limited starts in January 2026 under [S.I. 2026/3 reg. 2(18)](https://www.legislation.gov.uk/uksi/2026/3/regulation/2/made). The new order schedules its remainder for 1 January 2027. |
| [S.I. 2026/1297, regs. 1–2](https://www.legislation.gov.uk/uksi/2026/1297/made) | Fifteen youth diversion appointments for England and Wales are dated 7 January 2027. Three concern the remainder of an earlier start. In particular, section 229 already commenced for England, Wales and Scotland on 29 June 2026 under [S.I. 2026/689 reg. 2(1)(z5)](https://www.legislation.gov.uk/uksi/2026/689/regulation/2/made). |
| [S.I. 2026/14 regs. 3–5](https://www.legislation.gov.uk/uksi/2026/14/made) and [S.I. 2026/1067 reg. 2](https://www.legislation.gov.uk/uksi/2026/1067/regulation/2/made) | The appointments for the Armed Forces Commissioner Act 2025 came in three stages. Schedule 2 paragraph 22 was excluded from the April stage and covered by the November appointment for the remainder. The model keeps relevant earlier applications, investigations, acts, records and transfers separate. |
| [S.I. 2026/262 reg. 2](https://www.legislation.gov.uk/uksi/2026/262/regulation/2/made) | The 7 April 2026 stage for the Online Safety Act 2023 limits eight listed readings to their relation to regulated user-to-user services. Three of these also specify a relation to section 69. |
| [S.I. 2026/292 reg. 2](https://www.legislation.gov.uk/uksi/2026/292/regulation/2/made) | The electric vehicle charge point provision starts the day after the regulations were made. The XML metadata and printed preliminaries agree on the making date. Lean calculates 13 March 2026. |
| [W.S.I. 2026/78 arts. 2–5](https://www.legislation.gov.uk/wsi/2026/78/made) | Section 28(1)(b) of the Welsh Language and Education (Wales) Act 2025 starts on 1 August 2027. The rest of the specified section 28 material starts on 1 April 2026. A separate April start brings Part 3 into effect for interpretation under section 37(e). It does not activate the duties in Part 3. Section 24 has a temporary reading for a qualifying draft strategy until section 1 is fully commenced. |

The [transition evidence](transitions.json) adds 19 operative passages, eight dates, six earlier appointments and five dated provision captures. The [worked Lean cases](../../../../../UKLaw/Legislation/AppointmentTransitionTests.lean) apply the date and scope rules to concrete facts. The Scottish witness examples give the model the relevant appearance or service dates and a verified age boundary. Welsh and Scottish temporary readings leave the endpoint unresolved without evidence of full commencement.

## Where published dates can mislead

The captured changes feeds have **79 records** for appointments affecting the parent Act across five orders. There are no matching parent-Act records for the other five orders in those feeds. The orders themselves supply the appointment evidence in those cases. The absence of a feed entry is recorded as a publication coverage gap. [Official changes feed documentation](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation)

The [dated XML for section 219](https://www.legislation.gov.uk/ukpga/2026/20/section/219/2026-12-11/data.xml) contains the text of the surrounding subsections alongside subsection (3) and its explicit June commencement marker. [The June order](https://www.legislation.gov.uk/uksi/2026/689/regulation/2/made) appoints subsection (3). We used the operative text and the qualification in the published commencement note to recover that distinction. The broader presence of text at the same date does not establish that it was all in force.

## Correction to an employment tribunal transition

The as-made [Schedule to S.I. 2026/954](https://www.legislation.gov.uk/uksi/2026/954/schedule/made) gives a payment-date alternative in a row about refusal to permit a railway worker to exercise a working-time right. [S.I. 2026/1293 reg. 5(2)](https://www.legislation.gov.uk/uksi/2026/1293/regulation/5/made) expressly directs deletion of that phrase. The first cell identifies the complaint, and the directive addresses its date rule in the second cell. Both the [original](https://www.legislation.gov.uk/uksi/2008/1660/regulation/17/made) and [dated](https://www.legislation.gov.uk/uksi/2008/1660/regulation/17/2026-12-11) complaint wording describe refusal of a right. Lean checks the wording after the specified deletion and the 1 October 2026 cutoff under regulation 4 of S.I. 2026/954. The undated schedule endpoint still returns the as-made version. We have left the correcting provision's own effective date unresolved. This finding is separate from the [15 confirmed defects](../../../REPORT.md) in commenced wording or references.

## Wider 2026 inventory

The [candidate inventory](candidate-inventory.json) locates 184 items in the captured 2026 official secondary listing with `(Commencement` in their titles. It includes amendment orders and other instruments that share the title pattern. Appointments made under different titles are outside this selection. Of the 184, 174 already had screened text and the recovery supplied copies for the other 10. Forty-eight had screened rows at a named division. Official original XML is cached for 26. The inventory links 13 items to checked appointments from this work and the separate leasehold model, and lists the remainder individually. This is a source inventory, with designation and current legal effect still to verify outside the checked cases.

## Replay

Run the following from the repository root with the archived official captures in `.audit-cache/official`. The last command checks the inventory against the current cache. If new originals have been acquired, that command reports the change.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.recovered_appointments
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.appointment_transitions
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.appointment_inventory
```
