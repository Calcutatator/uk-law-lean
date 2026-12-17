# Northern Ireland table subject review

The original instruments confirm four wrong headings. The year and number match in each case. The new Lean check attributes a table annotation only when the heading matches a reviewed reading of the original rule's title. It also checks two mixed entries whose correct titles appear among the notes and three correctly headed examples. [Lean model](../../../../../../UKLaw/Interpretation/HistoricalRuleIdentity.lean) · [Checked cases](Checked.lean) · [Evidence and hashes](sources.json)

| Rule | Chronological table | Original evidence |
| --- | --- | --- |
| S.R. 2000 No. 120 | Arable area payments, with a purported 2005 revocation | The rule concerns hazardous substances and was revoked on **28 February 2003** by S.R. 2003 No. 34, regulation 18(1). Regulation 18(2) preserves the existing duty to retain qualifying records for their original periods. S.R. 2005 No. 92, cited in the table, concerns pension levies. [Original No. 120](https://www.legislation.gov.uk/nisr/2000/120/made) · [Controlling revoker](https://www.legislation.gov.uk/nisr/2003/34/regulation/18/made) · [2000 table](https://www.legislation.gov.uk/changes/chron-tables/ni/78) |
| S.R. 2016 No. 228 | Disability Living Allowance, Attendance Allowance and Carer’s Allowance | The signed rule concerns supplementary provisions and consequential amendments for Personal Independence Payment. The table repeats the subject of No. 229. [Signed No. 228](https://www.legislation.gov.uk/nisr/2016/228/pdfs/nisr_20160228_en.pdf#page=1) · [No. 229](https://www.legislation.gov.uk/nisr/2016/229/made) · [2016 table](https://www.legislation.gov.uk/changes/chron-tables/ni/94) |
| S.R. 2020 No. 24 | Public health notifiable diseases | The signed rule concerns food information and adds an improvement notice procedure for primary ingredient origin disclosures from **1 April 2020**. Its explanatory note also cites Article 25(3) in describing the improvement notice, where the operative schedule specifies Article 26(3). [Signed No. 24](https://www.legislation.gov.uk/nisr/2020/24/pdfs/nisr_20200024_en.pdf#page=2) · [Signed explanatory note](https://www.legislation.gov.uk/nisr/2020/24/pdfs/nisr_20200024_en.pdf#page=3) · [2020 table](https://www.legislation.gov.uk/changes/chron-tables/ni/98) |
| S.R. 2021 No. 227 | Urban clearways | The signed order adds two sections of road to the school waiting restrictions from **31 August 2021**. The table repeats the heading for No. 226, the urban clearways order. [Signed No. 227](https://www.legislation.gov.uk/nisr/2021/227/pdfs/nisr_20210227_en.pdf#page=1) · [Signed No. 226](https://www.legislation.gov.uk/nisr/2021/226/pdfs/nisr_20210226_en.pdf#page=1) · [2021 table](https://www.legislation.gov.uk/changes/chron-tables/ni/99) |

The entries for S.R. 2007 No. 247 and S.R. 2015 No. 129 put an unrelated amendment line ahead of the actual subject title. Those cases leave the annotation’s attribution open pending a reading of the underlying amending or revoking instruments. [2007 table](https://www.legislation.gov.uk/changes/chron-tables/ni/85) · [2015 table](https://www.legislation.gov.uk/changes/chron-tables/ni/93)

The 2020 table marks S.R. 2020 No. 328 as withdrawn. The Assembly Examiner established that No. 328 was the number laid before the Assembly and that the same rule was also registered as No. 329. The follow-up verifies the duplicated effects and checks the operative changes from their original sources. [Horse competition rules and proofs](../horse-competitions/REPORT.md) · [Examiner’s report, printed p. 8](https://www.niassembly.gov.uk/globalassets/documents/legislation/examiner-statutory-rules/2020-2021/twenty-first-report-of-the-examiner-of-statutory-rules-2020---2021.pdf#page=9)

## Replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_table_identity \
  --expect results/2026-12-11/published-inventory/secondary-archive/ni-all-chronological-tables/subject-review/sources.json \
  --output .audit-cache/ni-chronological-tables/subject-review-replay
```
