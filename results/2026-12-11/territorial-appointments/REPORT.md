# Territorial limits on commencement orders

The audit reread **884 distinct original instruments** from the 2017–2025 primary legislation assessments. Some instruments appeared in more than one Act assessment, for a total of **891 instrument–Act pairs**. The revised parser changed the recorded readings for 40 pairs. It recovered one or more readings for 18 pairs with none before and withdrew all earlier readings for two pairs. Three orders still need review of their extent clauses. The receipt records the original XML, the changes and the unresolved clauses. [Coverage and proof receipts](coverage.json)

A commencement order can limit where the whole instrument applies or set a different limit for individual regulations or paragraphs. The replay keeps those limits attached to the affected appointments. Lean checked **1,305 scope and timing assertions** over the revised readings in 11 generated files. The receipts preserve the wording behind those readings for source review. The underlying annual assessments retain their earlier readings so the changes can be reproduced. [Lean witnesses](Verified001.lean) · [2017 source review](../primary-2017/criminal-finances-commencement/REPORT.md)

For the Criminal Finances Act 2017, the October 2017 order excludes Northern Ireland for the appointment naming Schedule 1 paragraphs 14 and 24. The January 2018 order also excludes Northern Ireland for the part of its appointment covering paragraphs 11 to 26. The separate Northern Ireland order appoints 28 June 2021. Combining the orders with the Act’s own extent gives the effective dates in the worked review. [October order](https://www.legislation.gov.uk/uksi/2017/991/regulation/1/made) · [January order](https://www.legislation.gov.uk/uksi/2018/78/regulation/1/made) · [Northern Ireland order](https://www.legislation.gov.uk/uksi/2021/724/regulation/3/made) · [Act’s extent](https://www.legislation.gov.uk/ukpga/2017/22/section/57/enacted)

## Replay

The offline run uses the captured official XML and the annual coverage receipts listed in `coverage.json`.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.appointment_territory_audit \
  --expect results/2026-12-11/territorial-appointments/coverage.json \
  --output .audit-cache/territorial-appointments/replay
```
