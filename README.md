# UK statute book audit

The December 2026 run screens UK Acts and instruments, devolved legislation, historical records and EU-origin material in the available bulk datasets. It checks citation target inventories in Lean and verifies selected drafting and publication defects against official texts.

- [Full audit report](results/2026-12-10/REPORT.md)
- [Coverage and kernel receipts](results/2026-12-10/coverage.json)
- [Reviewed evidence](results/2026-12-10/reviewed-evidence.json) and [Lean witnesses](results/2026-12-10/Reviewed.lean)
- [Reference review queue](results/2026-12-10/reference-review-queue.csv) and [text review queue](results/2026-12-10/text-review-queue.csv)
- [Bulk-access research](research/uk-bulk-access.md)

## Reproduce the bulk audit

Run from the repository root with Python 3.12, uv and Elan. The pinned Lex archive is dated 6 December 2026. Preserve the downloaded inputs to replay this exact run. The public Lex archive retains four weekly snapshots. The gap-recovery command uses the live service, so running it later supplies a newer supplement.

```bash
audit_python() { uv run --python 3.12 --with 'duckdb==1.4.4' python "$@"; }

audit_python -m audit.sources lex --all-years
audit_python -m audit.lex_gaps --output .audit-cache/lex-gap-years-2026-12-10
mkdir -p .audit-cache/legalize-uk .audit-cache/lex-graph
curl -fL 'https://codeload.github.com/legalize-dev/legalize-uk/tar.gz/aaf22ec8518256cffb72bf0116d185746f0f1634' \
  -o .audit-cache/legalize-uk/aaf22ec.tar.gz
curl -fL 'https://huggingface.co/datasets/i-dot-ai/lex-graph/resolve/1b7e68e4837906f4c61844f0fb9983033c1bb400/core.zip' \
  -o .audit-cache/lex-graph/core.zip
audit_python -m audit.bulk stage \
  --live-lex .audit-cache/lex-gap-years-2026-12-10 \
  --mirror .audit-cache/legalize-uk/aaf22ec.tar.gz \
  --graph .audit-cache/lex-graph/core.zip
audit_python -m audit.bulk scan
audit_python -m audit.bulk_proofs
audit_python -m audit.tagged
audit_python -m audit.reviewed
lean +leanprover/lean4:v4.33.1 results/2026-12-10/Reviewed.lean
audit_python -m audit.bulk_results
audit_python -m unittest discover -s tests -v
```

The dated official documents use the published crawl delay on a fresh cache. Large run products stay under `.audit-cache/uk-bulk-2026-12-06/`. That directory contains the full compressed candidate registers, the proof modules, the input ledger mapping proof positions to provision identifiers, and the queryable DuckDB database. The report and its receipts are tracked in `results/2026-12-10/`.

## Inventory the official XML exports

Place the Archives’ ZIP files or unpacked XML and Atom feeds in a dedicated directory. Use the date chosen for the audit. [Bulk-access request](research/national-archives-request.md) · [Package scope and access](research/uk-bulk-access.md)

```bash
audit_python -m audit.clml_bulk .audit-cache/national-archives \
  --as-of 2026-12-10 --output .audit-cache/official-intake-2026-12-10
```

The intake records each file’s SHA-256, edition, language and extent selector. It distinguishes whole-document XML, fragments and records with only PDF links. Its catalogue ledger reports the received Atom entries, and its effects ledger preserves effective dates, qualifications, savings and editorial application evidence. The summary reconciles the supplied catalogue entries to items with whole-document XML. It leaves the in-force denominator unset pending reconciliation of the Archives’ holdings and provision-level evidence.

## Original pilot

The first run screened UK Public General Acts enacted from 2020 through 2025. It checked literal citation targets against dated legislation.gov.uk XML and used the government's Lex export to look up targets outside the cohort. Its audit date was 6 December 2026.

- [Audit report](results/2026-12-06/REPORT.md)
- [Coverage and counts](results/2026-12-06/coverage.json)
- [Candidate references](results/2026-12-06/candidates.csv)
- [Manual sample review](results/2026-12-06/sample-review.csv)
- [Lean certificates](results/2026-12-06/Certificates.lean)
- [Source URLs and SHA-256 hashes](results/2026-12-06/sources.json)
- [Background research and first replay](research/uk-legislation-audit.md)

### Reproduce the pilot

Run these commands from the repository root on macOS or Linux with Python 3.12, uv and Elan. The official XML collection uses the service's published crawl delay and reuses cached responses on retry. Older target years are fetched from the bulk export. Raw inputs stay in the local `.audit-cache` directory. Lex keeps its public archive for four weeks, so replaying the data pipeline later requires the saved inputs. The checked Lean file is self-contained.

```bash
python3.12 -m audit.sources lex
python3.12 -m audit.sources cohort
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.certificates \
  > results/2026-12-06/Certificates.lean
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.scan --download-targets
uv run --python 3.12 --with 'duckdb==1.4.4' python -m unittest discover -s tests -v
lean +leanprover/lean4:v4.33.1 results/2026-12-06/Certificates.lean
```

The scanner reads explicit citation markup and numbered citations in the operative text. It checks the written endpoints of citation ranges. It resolves section names with the published legislative titles and a subset of defined aliases. The candidate CSV records the citing passage, the target, the extraction method, the source context, and the available evidence. A Lex amendment record by itself supplies a lead because the bulk record omits the date and conditions for applying the effect.

The certificates check selected facts obtained from the published sources. The report records the legal or editorial context used to assess those facts. The source of legislation is The National Archives. Contains public sector information licensed under the Open Government Licence v3.0. [Legislation API](https://legislation.github.io/data-documentation/api/overview.html) · [Lex download archive](https://lex.lab.i.ai.gov.uk/#bulk-downloads) · [Licence](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/)
