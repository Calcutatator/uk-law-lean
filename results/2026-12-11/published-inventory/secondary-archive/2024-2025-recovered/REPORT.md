# Original text recovered for 2024–2025 instruments

The follow-up obtained original text directly from legislation.gov.uk for all **142** registrations that lacked captured text in the initial reconciliation. There are **63** whole original XML documents and **79** instruments verified through their original prints. The evidence includes 86 PDFs, counting seven additional Welsh editions. The full cohort of **3,928 official registrations** now has some captured text for each registration. Some entries in the initial cohort have only screened item text or provision rows. [Initial coverage](../2024-2025/coverage.json) · [Recovered sources and hashes](texts.json) · [Lean coverage receipt](coverage.json)

The replay checks identities in the XML and titles and numbering in the prints. Lean verifies the classification of all 142 registrations. On the 63 original XML documents, Lean checked 52 distinct inputs for 55 commencement clause readings. Forty-nine instruments identify a single calendar day, eight have no supported self-start clause in this extraction and six require wording review. Establishing continuing force requires later effects, commencement and territorial evidence. [Classification proof](RecoveredOriginals.lean) · [Commencement readings](commencement-readings.json)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.recent_secondary_recovery \
  --expect results/2026-12-11/published-inventory/secondary-archive/2024-2025-recovered/coverage.json \
  --output .audit-cache/secondary-catalogue/recovery/2024-2025/replay
```
