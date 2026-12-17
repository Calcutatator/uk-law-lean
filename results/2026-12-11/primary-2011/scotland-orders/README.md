# Scottish commencement orders for 2011 Acts

The [scope ledger](coverage.json) follows 38 Scottish statutory instruments cited by the
commencement records of 13 Acts. The Property Factors Act is covered separately. The ledger contains
119 groups of provisions. Of these, 69 specify a date for the whole stated
scope, 19 give a day by which remaining provisions had started and 31 stay
out of whole-day findings. Each entry points to its article, date source and official XML edition.

These are conditional readings of the orders, assuming the tested address falls within the published
extent. The [Lean file](Checked.lean) checks 959 queries against those readings. It treats
England as outside this model's Scotland-only scope. A missing date here leaves open a direct start
under the Act, a different authority, or an earlier partial start. The model tests each address on its
own and never combines several child dates into a single day for their parent.

## Evidence boundary

The reader checks the enacted powers, made editions and original provision addresses. It compares
the set of dates for each instrument with the captured changes to its parent Act. The legal reading
of the text remains a human interpretation. This test assumes the orders as made except for the
Wildlife amendments reconstructed below. For use in the annual assessment, each other order must
independently pass a complete changes check. Unresolved subsequent changes block that order. This
report gives no totals for law in force. It does not determine individual application, validity,
later repeal or the effect of savings.

## Scope decisions

- [Forth Crossing](https://www.legislation.gov.uk/ssi/2011/38/made) appoints Parts, with a separate
  remainder in Part 10. Sections 1–7 share a day under section 80(3). No dates are inferred here
  for schedules from the sections introducing them.
- [Historic Environment No. 1](https://www.legislation.gov.uk/ssi/2011/174/made) limits six entries
  to making regulations. Section 29(1) appears, while [No. 2](https://www.legislation.gov.uk/ssi/2011/372/made)
  supplies no entry for section 29(2). Neither order gives a day for all of section 29.
- [Children’s Hearings No. 9](https://www.legislation.gov.uk/ssi/2013/195/made) excludes sections 122,
  187 and 188, with further qualifications on section 203 and Schedules 5 and 6. The two dates in
  [No. 10](https://www.legislation.gov.uk/ssi/2020/243/made) apply to different subsections of section 122.
  The legal aid purposes in [No. 3](https://www.legislation.gov.uk/ssi/2012/1/made) cannot start all of
  section 191. The [No. 8](https://www.legislation.gov.uk/ssi/2013/190/made) power is conditional on
  the timing of regulations. Neither limited start counts as an unconditional day.
- [Wildlife No. 2](https://www.legislation.gov.uk/ssi/2011/433/article/2) is checked against its
  original and dated texts and both amending instruments. [SSI 2011/437](https://www.legislation.gov.uk/ssi/2011/437/made)
  replaced 1 April 2013 with 1 January 2013. [SSI 2012/281](https://www.legislation.gov.uk/ssi/2012/281/made)
  restored 1 April before January arrived. It also commenced section 13(5) and a limited part of
  section 13(3) on 22 November 2012. The model leaves section 25 and individual repeal-table entries
  outside whole-start findings.
- [Reservoirs](https://www.legislation.gov.uk/asp/2011/9/section/116/enacted) section 116(1)
  uses the spelling “Scottish Minsters”. Section 114(2)(a) and all five orders identify the Scottish
  Ministers in connection with this power. See the [print comparison](reservoirs-print/README.md).
  The official editor reports the Schedule already in force under section 115. The purported
  2015 appointment stays qualified. Separate limits for 1975 Act reservoirs, regulation-making
  and section 58 remain explicit. The transitional capacity modification in
  [SSI 2016/42](https://www.legislation.gov.uk/ssi/2016/42/made) is outside the date calculation.
- [Private Rented Housing No. 6](https://www.legislation.gov.uk/ssi/2013/82/made) includes separate
  advertising and offence savings. [No. 7](https://www.legislation.gov.uk/ssi/2015/326/made) does not
  appoint section 35(3). The [Damages order](https://www.legislation.gov.uk/ssi/2011/268/made)
  contains transitional rules for earlier deaths. A date for a provision does not resolve those facts.

With the captured source cache, run `python -m audit.scotland_orders_2011 --expect` to validate the
inputs, regenerate these four files, check the proof with Lean and compare the files byte for byte.
