# Perpetuities and Accumulations Act 2009

[Section 22](https://www.legislation.gov.uk/ukpga/2009/18/section/22/enacted) starts sections 22–24 on
12 November 2009. [Article 2 of SI 2010/37](https://www.legislation.gov.uk/uksi/2010/37/article/2/made)
starts sections 1–21 and the Schedule on **6 April 2010**. The Act extends to England and Wales.

## One Schedule with two addresses

The [territorial review](../territory-review/REPORT.md) found the [original Schedule](https://www.legislation.gov.uk/ukpga/2009/18/schedule/enacted)
absent at its old address. Its changes record even marks the target missing. The dated XML has a single
[Schedule under a different identifier](https://www.legislation.gov.uk/ukpga/2009/18/schedule/n1/2026-12-11).
Both point to section 21 and have the same title. All 15 cells in eight rows match after grouping
the header with the main rows and reading the footer separately. The footer subjects the repeals to
section 15. All 24 sections match after ignoring whitespace and normalising apostrophes.

This explains the two missing displays and the two corresponding later-only readings for England
and Wales. The raw union of 153 addresses in this Act corresponds to 152 after this one specific match.
The [annual figures](../REPORT.md) preserve the raw paths for reproducibility. No general renumbering
rule or second appointment is inferred.

## What changes at the boundary

The [Lean model](../../../../UKLaw/Legislation/Perpetuities2009.lean) separates the temporal test in
[section 15](https://www.legislation.gov.uk/ukpga/2009/18/section/15/enacted) from the classification
of an interest and the exceptions. These examples assume no other displacing rule.

| Facts | Result under the model |
| --- | --- |
| Will signed 5 April 2010, testator dies in 2020 | The ordinary provisions in section 15(1) do not apply. The earlier-instrument route may be available. |
| Will signed 6 April 2010, same death, no special power | The ordinary timing test passes. The will takes effect at death. |
| A later non-will instrument exercises a special power created by an instrument effective 5 April 2010 | Neither the ordinary timing test nor the section 12 gateway is met. |
| A qualifying earlier trust refers to lives in being and the trustees make the prescribed deed | The model gives 100 years, the specified retrospective rules and an irrevocable election. |
| An ordinary covered interest specifies 80 years | Section 5 gives 125 years. Section 6 can move the starting point to the creation of a power or pension membership. |
| A covered charitable accumulation exceeds 21 years | The limit starts on the first day accumulation is required or permitted, subject to court, Commission and specified death exceptions. |

The checks also cover dual powers, charity and pension exclusions, prior acts and the exception
for exclusion of an entire class. Facts about the trust, the terms of a power, the existence of
an exception order, Crown limits and the conditions for relief are inputs. Further work includes
remoteness in a particular disposition, the full earlier law, section 9 acceleration, section 10
and the treatment of non-charitable purpose trusts. The examples determine no personal rights.

[Source comparison](sources.json) · [Lean examples](Checked.lean) · [Reader](../../../../audit/perpetuities_2009.py)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.perpetuities_2009 --expect results/2026-12-11/primary-2009/perpetuities
~~~
