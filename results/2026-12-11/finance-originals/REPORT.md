# Original provisions in ten Finance Acts

Evidence supports the assent-day start for **65,764 additional provision and territory pairs**. The counts describe the enacted provisions. A later amendment may change their application or wording.

| Act and official text | Assent | Open before | Historical starts | Remaining | Later effects flagged on new starts |
| --- | --- | ---: | ---: | ---: | ---: |
| [ukpga/2015/11](https://www.legislation.gov.uk/ukpga/2015/11/enacted) | 2015-03-26 | 8,916 | 7,712 | 1,204 | 7,712 |
| [ukpga/2015/33](https://www.legislation.gov.uk/ukpga/2015/33/enacted) | 2015-11-18 | 5,902 | 2,340 | 3,562 | 92 |
| [ukpga/2017/10](https://www.legislation.gov.uk/ukpga/2017/10/enacted) | 2017-04-27 | 5,416 | 1,524 | 3,892 | 1,524 |
| [ukpga/2018/3](https://www.legislation.gov.uk/ukpga/2018/3/enacted) | 2018-03-15 | 4,552 | 3,176 | 1,376 | 80 |
| [ukpga/2019/1](https://www.legislation.gov.uk/ukpga/2019/1/enacted) | 2019-02-12 | 13,092 | 10,312 | 2,780 | 10,312 |
| [ukpga/2020/14](https://www.legislation.gov.uk/ukpga/2020/14/enacted) | 2020-07-22 | 11,112 | 9,020 | 2,092 | 9,020 |
| [ukpga/2022/3](https://www.legislation.gov.uk/ukpga/2022/3/enacted) | 2022-02-24 | 13,280 | 12,008 | 1,272 | 12,008 |
| [ukpga/2024/12](https://www.legislation.gov.uk/ukpga/2024/12/enacted) | 2024-05-24 | 1,048 | 888 | 160 | 56 |
| [ukpga/2024/3](https://www.legislation.gov.uk/ukpga/2024/3/enacted) | 2024-02-22 | 10,424 | 9,424 | 1,000 | 9,424 |
| [ukpga/2025/8](https://www.legislation.gov.uk/ukpga/2025/8/enacted) | 2025-03-20 | 10,964 | 9,360 | 1,604 | 9,360 |

## Method

Each [reviewed scope](../../../audit/finance_originals.json) identifies the original and first editions by digest. Both must yield a unique provision at the exact address and in the same numbered hierarchy. The first edition must display it in all four territories. The 2024 and 2025 editions lack a language field. Each is pinned and checked against the English opening section. Internal links pointing at it are excluded from the set of provision nodes. Spaces introduced at punctuation by editorial markup can differ. Word boundaries, numbers, order, punctuation tokens and labelled descendants must agree.

The reader verifies [Interpretation Act 1978 section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4) on each assent date. Each scope was reviewed for other timing provisions and checked against the complete affected-legislation feed. Tax years, accounting periods and transactions are separate tests. References to the start of other legislation, regulations, entry notices or certificates are recorded in the receipt. The review leaves out mixed and deferred blocks, including the 2017 soft drinks levy Part, the 2019 Part on carbon emissions tax, and the 2025 Schedule 13 provisions including the 2032 repeal. It also excludes Finance Act 2025 Schedule 4 paragraph 51 and its parent Schedule because certain amendments there have an express earlier date.

The review also reserves Finance Act 2019 section 87 and Finance Act 2020 sections 73, 74, 103 and 104 because of provisions deemed always in force. Finance Act 2025 Schedule 9 paragraph 6 and the Schedule as a whole are reserved under section 40(5). Finance Act 2024 Schedule 13 is held for territorial review. The application dates under Finance Act 2020 section 105(5) and Finance Act 2024 section 18(2) are separate from the start of those amending instructions. The historical ledger retains the earlier later-effect flags, including false flags. An empty flag does not exclude unrecorded changes, later expiry or limits on application.

[Sources and decisions](coverage.json) · [Ledger](resolutions.jsonl.gz) · [Proofs](Checked.lean) · [Income tax calculations](../income-tax-rates/REPORT.md)

To repeat the source comparison and Lean checks with the cached inputs, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.finance_originals --expect results/2026-12-11/finance-originals --output .audit-cache/finance-originals-replay
~~~

