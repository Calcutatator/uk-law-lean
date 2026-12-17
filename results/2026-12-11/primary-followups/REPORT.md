# Commencement of primary legislation, 2010–2025

The [initial series](../primary-series-2010/REPORT.md) and three source reviews cover
**1,097 registrations and 687,110 distinct provision addresses**.
Each address is checked for England, Wales, Scotland and Northern Ireland separately. The snapshot is 11 December 2026.

**45,310 previously open pairs now have an answer**. The reviews identify 37,715 whole start dates,
2,926 dates by which a provision had fully started, and 4,669 exclusions from territorial extent.
All 40,641 new positive readings retain the flag for later changes. A provision that commenced
can since have expired, been repealed or changed, or remain applicable only under a saving.

| Review | Originally open | Exact date | Started by | Outside extent | Still open |
| --- | ---: | ---: | ---: | ---: | ---: |
| [Corporation Tax Act 2010](../primary-2017/tax-insertions/REPORT.md) | 34,224 | 4,292 | 0 | 0 | 29,932 |
| [Taxation (International and Other Provisions) Act 2010](../primary-2017/tax-insertions/REPORT.md) | 26,720 | 8,028 | 0 | 0 | 18,692 |
| [Consumer Rights Act 2015](../primary-2015/consumer-followup/REPORT.md) | 9,766 | 4,519 | 2,926 | 161 | 2,160 |
| [Finance (No. 2) Act 2017](../primary-2017/tax-insertions/REPORT.md) | 20,580 | 9,332 | 0 | 0 | 11,248 |
| [Coronavirus Act 2020](../primary-2020/coronavirus-followup/REPORT.md) | 17,749 | 11,544 | 0 | 4,508 | 1,697 |

## Combined position

| Historical reading | Before follow-ups | After follow-ups |
| --- | ---: | ---: |
| Whole start | 549,307 | 587,022 |
| Started by | 131,900 | 134,826 |
| Scheduled after snapshot | 5,388 | 5,388 |
| Outside extent | 901,141 | 905,810 |
| Unresolved | 1,160,704 | **1,115,394** |
| Total | 2,748,440 | 2,748,440 |

The [receipt](coverage.json) gives annual and per-Act counts. 1,031,231 pairs still lack
sufficient authority for a whole date or bound and 84,163 lack a settled extent.
The figures describe historical starts at indexed addresses. A reused address can refer to a different
provision today. See [the two section 372s](../primary-2017/tax-insertions/REPORT.md).

## Checks

The [combined changes](resolutions.jsonl.gz) retain the original reading, revised reading, explicit basis and
later-effect status. The key is the full normalized address and territory. The [reader](../../../audit/commencement_followups.py)
rejects duplicate keys, unmatched changes and attempts to replace earlier positive or conflict decisions.
It checks each claim against the original annual file, including its hash, extent and outstanding dates.
The annual files stay unchanged. The [Lean proof](Checked.lean) checks every distinct combination of Act, prior
reading, new reading and date under the lifecycle rules and reconciles their multiplicities with the annual totals.

A strict replay first regenerates the source reviews and the earlier series, then compares this report,
ledger, receipt and proof. This does not recompile the thousands of individual annual evidence files.
Use the annual commands for those proofs. With the compiled library and official source cache, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.commencement_followups --expect results/2026-12-11/primary-followups --output .audit-cache/commencement-review-replay
~~~
