# Post-Brexit revocation schedule

We compared all **587 rows** in [Schedule 1 to the Retained EU Law (Revocation and Reform) Act 2023](https://www.legislation.gov.uk/ukpga/2023/28/schedule/1/2026-12-11) across the original, 1 January 2024 and 11 December 2026 XML editions. The printed titles and extent of revocation were the same in all three. Section 1 revokes the listed legislation to the stated extent at the end of 2023. [S.I. 2023/1363 regulation 2](https://www.legislation.gov.uk/uksi/2023/1363/regulation/2/made) brought the Schedule into force immediately before that boundary.

Lean checked each row's outcome under [section 1](https://www.legislation.gov.uk/ukpga/2023/28/section/1) and the [regulation 4 exceptions](https://www.legislation.gov.uk/uksi/2023/1143/regulation/4/made) in Great Britain and Northern Ireland. The checks are conditional on the instrument originally extending to the territory queried. The outcome concerns the 2023 sunset. Later changes and other grounds for continued application need separate evidence.

| Outcome under section 1 and S.I. 2023/1143 | Great Britain | Northern Ireland |
| --- | ---: | ---: |
| Whole instrument revoked | 548 | 545 |
| Specified provisions revoked | 16 | 16 |
| Section 1 revocation disapplied | 4 | 7 |
| Instrument identifier unresolved | 19 | 19 |

[Regulations 2–4 and Schedule 1 of S.I. 2023/1143](https://www.legislation.gov.uk/uksi/2023/1143/pdfs/uksi_20231143_en.pdf#page=1) account for the difference between territories. Four instruments were excepted to the same extent as the original instrument. The other three exceptions extend only to Northern Ireland. For 19 Decisions the ledger retains the printed entry and any links to related instruments. It leaves the canonical identifier unresolved. The model also distinguishes revoking a provision from undoing a valid amendment that provision made elsewhere, as required by section 1(3).

The audit separately records **93** rows in the instrument's [regulation 5 revocation schedule](https://www.legislation.gov.uk/uksi/2023/1143/schedule/2/made). The text specifies a whole instrument for 81 rows and a narrower change for 12. Ten of the narrower changes need a more detailed reading of the printed scope. The ledger records their text without asserting a provision-level outcome. [Regulation 6](https://www.legislation.gov.uk/uksi/2023/1143/regulation/6/made) also saves specific applications of the revoked legal aid provisions. Those savings remain separate from this ledger.

## Other transition rules in Lean

The model separates repeal of the former section 4 route from case-specific savings, including [S.I. 2023/1395 regulation 3](https://www.legislation.gov.uk/uksi/2023/1395/regulation/3/made) for the Lugano Convention. It also distinguishes the earlier events protected by [section 22(5)](https://www.legislation.gov.uk/ukpga/2023/28/section/22) from the naming change under section 22(6).

[S.I. 2024/714 regulation 2](https://www.legislation.gov.uk/uksi/2024/714/regulation/2/made) appointed 1 October 2024 for changes to the role of the courts. [S.I. 2024/976](https://www.legislation.gov.uk/uksi/2024/976/made) revoked that instrument on 18 September 2024, the day after it was made. Lean verifies that the revocation preceded the appointment. The model uses the reviewed [European Union (Withdrawal) Act 2018 section 6](https://www.legislation.gov.uk/ukpga/2018/16/section/6/2026-12-11) and [S.I. 2020/1525](https://www.legislation.gov.uk/uksi/2020/1525/made) for specified courts and relevant EU precedents. Separate rules under the Withdrawal Agreement and the effect of later modifications require their own inputs.

This work leaves the count of confirmed defects in current statutory wording unchanged.

The [dashboard follow-up](dashboard/REPORT.md) checks the labels in all 6,921 records in the final June 2026 government release. It compares titles with this schedule and checks the scope of the January 2027 revocation of Part 5 of S.I. 2019/335.

## Evidence and replay

[Schedule ledger](schedule-ledger.jsonl.gz) · [Regulation 5 ledger](regulation-5-ledger.jsonl.gz) · [Coverage and proof receipts](coverage.json) · [Pinned XML](source-receipts.json) · [Changes feeds](effects-sources.json)

The replay checks the hashes of the captured official editions and the completeness of the captured changes feeds. Lean checks the supplied provision scopes and looks up the exceptions by instrument identifier in ten generated proof modules. Extraction from CLML and the interpretation of the provisions used to write the rules are separate parts of the work. The bounded check leaves later legal effect and the wider body of assimilated law open.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.reul_audit
```

Add `--download` to retrieve missing captures from the public endpoints. A change to a pinned XML edition or Atom feed is reported as a hash difference. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
