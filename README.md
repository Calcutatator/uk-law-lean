# UK legislation cross-reference audit

This pilot screens UK Public General Acts enacted from 2020 through 2025. It checks literal citation targets against dated legislation.gov.uk XML and uses the government's Lex export to look up targets outside the cohort. The audit date is 6 December 2026, the day of the selected Lex export.

- [Audit report](results/2026-12-06/REPORT.md)
- [Coverage and counts](results/2026-12-06/coverage.json)
- [Candidate references](results/2026-12-06/candidates.csv)
- [Manual sample review](results/2026-12-06/sample-review.csv)
- [Lean certificates](results/2026-12-06/Certificates.lean)
- [Source URLs and SHA-256 hashes](results/2026-12-06/sources.json)
- [Background research and first replay](research/uk-legislation-audit.md)

## Reproduce the audit

Run these commands from the repository root on macOS or Linux with Python 3.12, uv and Elan. The official XML collection uses the service's published crawl delay and reuses cached responses on retry. Older target years are fetched from the bulk export. Raw inputs stay in the local `.audit-cache` directory. Lex keeps its public archive for four weeks, so replaying the data pipeline later requires the saved inputs. The checked Lean file is self-contained.

```bash
python3.12 -m audit.sources lex
python3.12 -m audit.sources cohort
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.certificates \
  > results/2026-12-06/Certificates.lean
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scan --download-targets
python3.12 -m unittest discover -s tests -v
lean +leanprover/lean4:v4.33.1 results/2026-12-06/Certificates.lean
```

The scanner reads explicit citation markup and numbered citations in the operative text. It checks the written endpoints of citation ranges. It resolves section names with the published legislative titles and a subset of defined aliases. The candidate CSV records the citing passage, the target, the extraction method, the source context, and the available evidence. A Lex amendment record by itself supplies a lead because the bulk record omits the date and conditions for applying the effect.

The certificates check selected facts obtained from the published sources. The report records the legal or editorial context used to assess those facts. The source of legislation is The National Archives. Contains public sector information licensed under the Open Government Licence v3.0. [Legislation API](https://legislation.github.io/data-documentation/api/overview.html) · [Lex download archive](https://lex.lab.i.ai.gov.uk/#bulk-downloads) · [Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)
