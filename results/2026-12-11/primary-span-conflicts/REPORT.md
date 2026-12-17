# Conflicting commencement dates in primary legislation, 2013–2025

The [original assessment](../primary-span/REPORT.md) flagged **34** provision and territory pairs at 2026-12-11. Source review supplies a whole commencement date for **30** pairs. The four remaining pairs concern one paragraph.

| Act and provisions | Rows | Reviewed whole commencement |
| --- | ---: | --- |
| Crime and Courts Act 2013, Schedule 8 paragraph 13 | 4 | Unresolved in all four territories |
| Justice Act (Northern Ireland) 2015, Schedule 8 paragraphs 1–3 and children | 5 | 25 July 2015 in Northern Ireland |
| Criminal Finances Act 2017, Schedule 1 paragraphs 6, 14 and 24 and children | 19 | 31 October 2017 where applicable in Great Britain |
| Criminal Finances Act 2017, Schedule 1 paragraphs 14 and 24 and children | 6 | 28 June 2021 in Northern Ireland |

[Article 2(n) of S.I. 2013/1042](https://www.legislation.gov.uk/uksi/2013/1042/article/2/made) names paragraph 13 for 8 May 2013. [Article 3(v) of S.I. 2013/1682](https://www.legislation.gov.uk/uksi/2013/1682/article/3/made) includes it within a range for 7 October 2013. The [2013 review](../primary-2013/provision-assessment/coverage.json) verifies that the publisher attributes paragraph 13 to May and lists the other 180 of 181 paragraphs for October. The effect of the second appointment remains open in this model.

The [Justice Act review](../primary-2015/justice-commencement/REPORT.md) applies section 106(1)(d) directly. The appointment power covers other provisions. The [Criminal Finances review](../primary-2017/criminal-finances-commencement/REPORT.md) checks territorial qualifications. Neither the October 2017 nor the January 2018 order covers the six Northern Ireland rows. The [2021 order](https://www.legislation.gov.uk/uksi/2021/724/regulation/3/made) does.

## Effect on the assessment

Applying only these decisions moves the whole commencement count from 300,766 to **300,796** and the unresolved count from 1,037,399 to **1,037,369**. All 2,080,232 rows remain accounted for. The original annual files are unchanged. A commencement date alone cannot establish continuing force, legal effect in a particular case or a drafting error.

The [reader](../../../audit/primary_span_conflicts.py) checks annual ledger hashes and matches every conflicting address, territory and date pair once. It reruns the three source reviews from the offline cache. The [receipt](coverage.json) lists each original row and decision. The [Lean proof](Checked.lean) checks the source models for 2015 and 2017, the generic conflicting date rule for 2013 and the resulting partition. Row matching and text extraction remain Python checks.

Replay from the repository root with the official source cache.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_span_conflicts --expect results/2026-12-11/primary-span-conflicts/coverage.json --output .audit-cache/primary-span-conflicts-replay
```
