# Finance Act 2013 timing rules

This case study uses the [Finance Act 2013 as enacted](https://www.legislation.gov.uk/ukpga/2013/29/enacted) from the offline 2013 primary cohort. The dates below describe the original provisions. Later legislation, individual liability, plan eligibility and tax calculations are outside the model.

| Authority | Rule checked |
| --- | --- |
| [Section 38(2)](https://www.legislation.gov.uk/ukpga/2013/29/section/38/enacted) | The inserted corporation tax exemption is deemed effective from 16 January 2012. Until 22 November 2012 it omits the chief constable paragraph, leaving the Metropolitan Police Commissioner paragraph in place. |
| [Section 181(2)](https://www.legislation.gov.uk/ukpga/2013/29/section/181/enacted) | The replacement tobacco duty table is deemed effective from 6 pm on 20 March 2013. A missing time on that day leaves the answer open. |
| [Section 215](https://www.legislation.gov.uk/ukpga/2013/29/section/215/enacted) | For qualifying tax arrangements, the original general anti-abuse rule applies from 17 July 2013 inclusive, using the entry date. For section 207(3), an earlier set of wider arrangements is ignored unless taking it into account would make the tax arrangements non-abusive. |
| [Schedule 49 paragraph 8](https://www.legislation.gov.uk/ukpga/2013/29/schedule/49/enacted) | For a relevant day on or after 11 December 2012 the amendments are deemed effective from that date. A relevant day from 11 December 2012 through 31 March 2013 inclusive substitutes a 31 March 2013 deadline in inserted TMA 1970 Schedule 3ZB paragraphs 1(4) and 4(3). |

The relevant day is the day after the nine calendar months beginning immediately after the accounting period. For a period ending 10 March 2012 those months run from 11 March to 10 December. The relevant day is 11 December, and the temporary deadline applies. For a period ending 30 June 2012 the relevant day is 1 April 2013. The ordinary deadline then happens to be 31 March 2013. The model tests the two routes separately. It uses the repository's calendar-period convention when a final month lacks the corresponding day.

Office status, relevant tax classification, whether arrangements qualify, the effect of considering a wider set, the migration accounting period, the effective application date and completeness of the required details come from external findings. The code models the specified timing rules given those facts. The section 215 result concerns one set of wider arrangements at a time. No abuse determination or tax advice follows from the checks.

[The receipt](sources.json) records official XML and Lean hashes, selected clauses and the two inserted application conditions. Python checks the text and generates [the replay proof](Checked.lean). Lean checks the resulting equalities and general properties of the encoded rules. The interpretation of the text remains subject to review.

Run the following from the repository root with the primary cohort XML cached.

```sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.finance_timing_2013 \
  --output .audit-cache/finance-timing-2013/replay \
  --expect results/2026-12-11/primary-2013/finance-timing/sources.json
```
