# Later effects on 2024–2025 secondary instruments

The official changes searches are complete for all **3,928** secondary registrations in the two annual cohorts. The 55 pinned pages contain **27,017** occurrences of **24,682** distinct effects. The UK statutory instrument search repeats **2,335** identical Welsh records also returned by the Welsh search. The ledger counts each once and keeps both source locations. The effect records name 796 of the registrations. The completed searches returned no incoming effects for the other 3,132. [Official API documentation](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation) · [Capture](incoming.json) · [Coverage and Lean proofs](coverage.json)

Lean checks the per-instrument counts and classifies the removal records by scope and date. The results include **71 records of whole removal by 11 December 2026** across **69** distinct instruments. The proofs also check 136 date inputs for 144 clause readings from 362 whole original XML documents, including the two Welsh pilot cessation dates. The ledger marks commencement dates inferred from bulk text as candidates. [Incoming effects ledger](incoming-effects.jsonl.gz) · [Instrument ledger](instruments.jsonl.gz) · [Original date readings](original-date-readings.jsonl.gz)

The search identifies recorded changes. Continuing force requires the original timing and expiry rules, the later authorities, the territorial and purpose conditions, and any savings. Worked cases check the sources behind the Welsh pilot cutoffs, the Biggar replacement and the Northern Ireland rural ATM exemption extensions. [Welsh source review](../../../children-missing-education/REPORT.md) · [Biggar source review](biggar-road-orders/REPORT.md) · [Northern Ireland source review](../../../ni-rural-atm/REPORT.md)

The [original-authority review](removal-authorities/REPORT.md) locates all 211 cited authorities. Lean compares 231 source-based dates across 234 candidate records. The other three use a conditional assumption about making. The [Assembly review](../../../ni-rhi-closure/REPORT.md) resolves the renewable heat approval date and savings. The [waiting restrictions review](ni-waiting/REPORT.md) checks Belfast’s misnumbered references and the [qualifications review](qualification-charges/REPORT.md) checks complementary territorial revocations and fee rules.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.secondary_effects \
  --expect results/2026-12-11/published-inventory/secondary-archive/2024-2025-effects/coverage.json \
  --output .audit-cache/secondary-cohort-effects/2024-2025/replay
```
