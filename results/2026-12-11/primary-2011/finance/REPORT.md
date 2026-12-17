# Finance Act 2011 commencement

The [source comparison](sources.json) supports historical commencement rules for **3,575 of 3,960 distinct original provision addresses**. It leaves 385 addresses open. The annual assessment applies territorial scope separately. The counts concern provisions in the Finance Act itself. They establish neither current operation nor the tax treatment of a particular transaction.

| Authority | Day | Original addresses |
| --- | --- | ---: |
| [Interpretation Act 1978 s. 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2011-07-19) where no commencement provision applies | 19 July 2011 | 3,133 |
| [Section 84(4)](https://www.legislation.gov.uk/ukpga/2011/11/section/84/enacted), first Sunday after passage | 24 July 2011 | 7 |
| [SI 2011/2280 art. 2](https://www.legislation.gov.uk/uksi/2011/2280/article/2/made), section 43 | 15 September 2011 | 16 |
| [SI 2011/2459 art. 2](https://www.legislation.gov.uk/uksi/2011/2459/article/2/made), section 42 | 13 October 2011 | 15 |
| [Schedule 23 para. 65(1)(a)](https://www.legislation.gov.uk/ukpga/2011/11/schedule/23/paragraph/65/enacted) | 1 April 2012 | 404 |

The [reader](../../../../audit/finance_scope_2011.py) checks Royal Assent against the [enacted Act](https://www.legislation.gov.uk/ukpga/2011/11/enacted), reviews the host provisions separately from text inserted into earlier enactments and checks 417 published changes. Both Treasury appointments match the generic reader exactly and count once. Each order has its own verified making date, enabling power and complete changes search with zero entries.

## What remains separate

Sections 42(7)–(8) and 43(13) apply tax rules to earlier periods or expenditure. Schedule 23 paragraph 65 preserves limits on data notices and saves earlier cases. Schedule 19 paragraphs 4(8) and 5(4) cover periods ending on or after 1 January 2011. Those thresholds answer different questions from commencement.

The receipt reserves 15 sections and parts of seven schedules. These include amendment-only, delegated and deemed dates, the 6 pm times in sections 16 and 19, and sections 24, 68 and 79. [Section 88(9)](https://www.legislation.gov.uk/ukpga/2011/11/section/88/enacted) concerns amendments. The published appointment is qualified. [Schedule 5 paragraph 7](https://www.legislation.gov.uk/ukpga/2011/11/schedule/5/paragraph/7/enacted) omits section 29 of this same Act subject to timing and saving rules. The reader withholds section 29.

The assent-day XML request failed. The [20 July selection](https://www.legislation.gov.uk/ukpga/2011/11/2011-07-20/data.xml) has a document end of 24 July but a schedules container starting 14 December 2011. It incorporates bank levy changes attributed to [SI 2011/3015](https://www.legislation.gov.uk/uksi/2011/3015/made). The reader keeps those date restrictions intact, checks individual start annotations and withholds Schedule 19 paragraphs 16, 18, 20, 22 and 25. These account for all 20 original addresses missing in both comparison editions. The [1 April 2012 edition](https://www.legislation.gov.uk/ukpga/2011/11/2012-04-01/data.xml) displays every retained address. Publication metadata alone does not establish a legal start.

## Offline replay

```bash
d=results/2026-12-11/primary-2011/finance
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.finance_scope_2011 --output "$t" --expect "$d/sources.json"
cmp "$d/sources.json" "$t/sources.json"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_finance_scope_2011.py
```
