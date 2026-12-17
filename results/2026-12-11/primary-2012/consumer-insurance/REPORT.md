# Consumer insurance and misrepresentation

The [2012 Act](https://www.legislation.gov.uk/ukpga/2012/6/2026-12-11) defines
the consumer duty. Sections 1 and 12 started on 8 March 2012. The Treasury made
[SI 2013/450](https://www.legislation.gov.uk/uksi/2013/450/made) on 27 February
2013 and appointed 6 April 2013 for sections 2–11 and both schedules. The
one-year restriction in section 12(3) limits the appointed day. The earlier
making date passes this particular check.

## Which transaction counts

Section 12(4) looks at entry or agreement to vary, including an entry, variation
or extension providing group cover. A claim date alone cannot establish
application. This model reads “after” strictly relative to the beginning of the
appointed day under [Interpretation Act 1978 section 4(a)](https://www.legislation.gov.uk/ukpga/1978/30/section/4).
It excludes the exact starting instant. A date alone on 6 April remains
unresolved. The extent exceptions concern section 11(3) and (4).

The official changes feed records 31 appointments and two later omissions.
The [Insurance Act 2015](https://www.legislation.gov.uk/ukpga/2015/4/enacted)
removed sections 2(5) and 11(1)–(2) from the revised text on 12 August 2016.
Sections 22(1), (3) and 23(2) require separate attention to contract and
variation dates. The reader checks the remaining extracted passages against
the edition for 11 December 2026, the group substitution and the premium
fraction in both MathML representations. Feed coverage has publication limits.

## How the remedy is selected

The insurer must show an underwriting difference in addition to the consumer's
breach. A missed confirmation request can amount to a misrepresentation.
That conclusion and the assessment of reasonable care need evidence.
Dishonesty establishes lack of care. The deliberate or reckless category
requires both limbs in section 5(2). The insurer bears the burden subject to
rebuttable presumptions. Missing evidence in this audit leaves the branch open.

| Established case | Statutory option under [Schedule 1](https://www.legislation.gov.uk/ukpga/2012/6/schedule/1) |
| --- | --- |
| Deliberate or reckless | Avoid and refuse claims. Return premiums to the extent retention would be unfair. |
| Careless, cover would be declined | Avoid and refuse claims with all premiums returned. |
| Careless, different non-premium terms | Apply those terms if required by the insurer. |
| Careless, higher premium | Optionally multiply the amount otherwise payable by actual premium charged divided by the higher premium. Apply any required changed terms first. |

Variation scope depends on reasonable separability. Group remedies concern C’s
cover. Fairness in retaining premiums is assessed for the payer. Notices under
paragraph 9(4) and (6) concern A. The life insurance restriction prevents the
insurer's paragraph 9 termination while preserving the other party's option
after notice. Outstanding claims, earlier claims, unused premiums and separate
contractual rights must be distinguished.

## A published calculation

[Financial Ombudsman decision DRN-3444940](https://www.financial-ombudsman.org.uk/decision/DRN-3444940.pdf), PDF pages 3–4,
treats a misrepresentation as careless and accepts that the insurer would
have charged more. On those findings the reader supplies a premium of
£170.93 and an alternative premium of £246.96.
The payment on the £14,955 repair estimate before the excess is exactly
85,208,605/8,232 pounds. This reconciles to the reported £10,351
and £4,604 reduction at whole-pound precision. Using the displayed
30.8% reduction as an intermediate calculation
would change the result. Lean checks the rounding intervals separately.
This example supplies no general rule about rounding or applying an excess.

## Boundaries and replay

The findings in this particular decision are inputs. It is an ombudsman
decision, with no claim here of judicial precedent or ultimate payment.
The model leaves reasonable care, knowledge, attribution, agency circumstances,
whether a variation can be separated, necessary modifications, underwriting,
premium allocation, fairness and reasonable notice to external findings.
It leaves any application of Marine Insurance Act 1906 section 84, contractual
rights, third-party claims and choice of law outside the calculation. It does
not decide an individual's cover. The Python reader validates sources and
maps them to explicit premises. Lean verifies the encoded implications.

[Source receipts](sources.json) and [kernel checks](Checked.lean) accompany the
[Lean definitions](../../../../UKLaw/Legislation/ConsumerInsurance2012.lean).
From the repository root, an offline replay with cached XML, feeds, the
published decision and Poppler uses the following command.

```sh
python -m audit.consumer_insurance_2012 --expect results/2026-12-11/primary-2012/consumer-insurance/sources.json --output /tmp/consumer-insurance-replay
```
