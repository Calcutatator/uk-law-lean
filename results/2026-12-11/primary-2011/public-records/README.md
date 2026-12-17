# Scottish public records and the Keeper’s duties

The [Lean model](../../../../UKLaw/Legislation/PublicRecords2011.lean) checks selected duties in
the [Public Records (Scotland) Act 2011](https://www.legislation.gov.uk/asp/2011/12/enacted).
It separates a duty from the evidence that a person or authority has met it.

- The appointment power in section 16 started on 21 April 2011, the day after Royal Assent.
  [SSI 2012/42](https://www.legislation.gov.uk/ssi/2012/42/made) added the Schedule to
  [SSI 2012/21](https://www.legislation.gov.uk/ssi/2012/21/article/2) before the appointed day.
- From 24 February 2012 the Keeper had to issue guidance and prepare and publish a model plan.
  Guidance requires consultation on a draft with authorities the Keeper considers affected.
  For the first model plan the test covers every authority. Both require consulting other persons
  considered appropriate and considering responses. A revised model uses the affected-authority test.
- [SSI 2012/247](https://www.legislation.gov.uk/ssi/2012/247/made) commenced the remaining provisions
  of Parts 1 and 2 on 1 January 2013. A covered authority must prepare its plan, submit it for agreement
  and manage its public records under the agreed plan. Preparing a plan requires regard to the guidance
  and model. The same individual can be responsible for records management and compliance.
- [Section 4](https://www.legislation.gov.uk/asp/2011/12/section/4) lets the Keeper set the submission
  date, form and manner. Only a qualifying filing counts as submitted. A filing on the deadline is timely.
  Missing evidence of a date cannot establish lateness. A request for more time establishes no new date.
  Considering return triggers notice, reasons and an opportunity to make representations, even if the
  Keeper ultimately agrees the plan. Actual return requires reasons and resubmission by a date the Keeper sets.
- The Mental Welfare Commission must keep a separate plan for public records created in exercising
  National Confidential Forum functions. [Section 30 of the 2014 Act](https://www.legislation.gov.uk/asp/2014/1/section/30/enacted)
  introduced the rule through section 4ZD(2) from [1 July 2014](https://www.legislation.gov.uk/ssi/2014/117/made).
  [Schedule 2 of the 2021 Act](https://www.legislation.gov.uk/asp/2021/15/schedule/2/enacted) replaced that
  route on [28 June 2021](https://www.legislation.gov.uk/ssi/2021/234/made). The Forum dissolved, while the
  separate plan duty continued for its earlier records. A general discretionary agreement cannot override it.

The [receipt](sources.json) compares 101 passages from sections 1–4, 8, 13 and 16 of the original and
11 December 2026 texts after apostrophe normalization. It checks the Commission’s Schedule entry in both.
Other Schedule membership on a particular date, delegation, proper arrangements and actual compliance
require independent evidence. The checks do not determine individual cases, enforcement, later plan
reviews or all amendments to the authorities list. The [examples](Checked.lean) and universal theorems
test the encoded rules. Human interpretation connects the wording to the model.

Run `python -m audit.public_records_2011 --expect` with the captured cache to replay the checks offline.
