# Criminal Finances Act 2017 commencement

The source review resolves all 25 rows that the 2017 cohort flagged for overlapping appointments. S.I. 2017/991 first commenced the three Schedule 1 paragraphs on 31 October 2017 in the Great Britain territories below. S.I. 2018/78 listed them again for 31 January 2018. The October date remained effective. Both orders excluded the Northern Ireland applications of paragraphs 14 and 24, which S.I. 2021/724 commenced on 28 June 2021. Paragraph 6 extends to England and Wales only. [Statutory extent](https://www.legislation.gov.uk/ukpga/2017/22/section/57/enacted) · [October order, original print](https://www.legislation.gov.uk/uksi/2017/991/pdfs/uksi_20170991_en.pdf) · [January order, original print](https://www.legislation.gov.uk/uksi/2018/78/pdfs/uksi_20180078_en.pdf) · [Northern Ireland order](https://www.legislation.gov.uk/uksi/2021/724/regulation/3/made)

| Schedule 1 paragraph | England and Wales | Scotland | Northern Ireland |
| --- | --- | --- | --- |
| 6 | 31 October 2017 | Outside extent | Outside extent |
| 14 | 31 October 2017 | 31 October 2017 | 28 June 2021 |
| 24 | 31 October 2017 | Outside extent | 28 June 2021 |

Lean checks all twelve paragraph and territory combinations. The receipts compare the Act's extent and commencement clauses in the original and dated editions, verify the three orders' wording and changes feeds, and link each flagged ledger row to its reviewed date. The result uses the whole commencement dates and leaves any earlier use of preparatory powers to its own evidence. [Lean model](../../../../UKLaw/Legislation/CriminalFinancesCommencement.lean) · [Lean cases](CriminalFinancesCases.lean) · [Source and row receipt](sources.json)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.criminal_finances_commencement \
  --expect results/2026-12-11/primary-2017/criminal-finances-commencement/sources.json \
  --output .audit-cache/primary-cohorts/2017/criminal-finances-replay
```
