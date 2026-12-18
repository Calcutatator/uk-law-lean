# Contributing

This project checks UK legislation with the Lean proof checker. Help is welcome, and you do not need to be a lawyer or know Lean for most of it.

## What you can run from a fresh clone

You need [uv](https://docs.astral.sh/uv/) and [Elan](https://github.com/leanprover/elan) (which installs the pinned Lean version).

```bash
lake build
```

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m unittest discover -s tests
```

`lake build` compiles every Lean proof in the repository. The test suite checks the published results against their receipts.

About 35 of the 1,231 tests read a local cache of official XML from legislation.gov.uk (`.audit-cache/`, roughly 14 GB). The cache is not in git, so those tests fail or skip on a fresh clone. That is expected. The [README](README.md#reproduce-the-bulk-audit) lists the commands that rebuild the cache from the public sources. They respect the publisher's crawl delay and take a long time, so only do this if you plan to change a study that reads official text.

## Three ways to help

### 1. Report a mistake in a law

If you spot a wrong date, a repeated word, a reference to something that is not there or a duplicate label, open an issue with:

- a link to the provision on legislation.gov.uk
- the exact words
- why you think it is a mistake

The [wording register](results/2026-12-11/wording-register/REPORT.md) lists the 64 already recorded, and the [search page](results/2026-12-11/wording-editions/index.html) lets you check whether yours is known. Typos that appear only on the website and not in the official print are out of scope.

### 2. Check one of our answers

For each provision of 2010–2025 primary legislation, the project records when it came into force in England, Wales, Scotland and Northern Ireland. Open the [lookup page](results/2026-12-11/territory-orders/index.html), pick any provision, and compare our answer with the commencement information on legislation.gov.uk.

If we are wrong, open an issue with the provision, the territory, our answer and the official source that contradicts it. One confirmed wrong answer is very useful: every error found so far has led to a rule that removed a whole class of them.

### 3. Close open questions

732,532 of 2,748,440 provision-and-territory questions are still open. The [comparison report](results/2026-12-11/territory-orders/REPORT.md) breaks them down, and `unresolved_by_registration` in its [coverage file](results/2026-12-11/territory-orders/coverage.json) shows which Acts have the most. The largest groups are:

- provisions where no instrument or clause was found that starts the whole provision
- amending provisions whose territory follows the Act they amend
- provisions started only for limited purposes

The existing studies under `audit/` are the pattern to follow. [`audit/order_clauses.py`](audit/order_clauses.py), [`audit/unstarted_provisions.py`](audit/unstarted_provisions.py) and [`audit/legislature_extent.py`](audit/legislature_extent.py) are the most recent. Each reads official text, writes a ledger and a Lean proof under `results/`, and has a test under `tests/`.

## The bar for an answer

**A wrong answer is far worse than an open question.** A study may only record a date or an extent where the official text supports it without judgement. Anything ambiguous stays open.

Before a new rule is merged:

1. State the rule in plain words and cite the statutory provision or official text it rests on.
2. Have someone who did not write the rule check a random sample of its answers against legislation.gov.uk. Aim for at least one record from each Act it touches.
3. For every error found, add a rule that excludes that case and say so in the study's report. Do not just delete the record.
4. Record in the report what was sampled and what was found, including the errors.

## Pull requests

- Keep each pull request to one study or one fix.
- Run `lake build` and the test suite, and say in the description which tests you could not run without the cache.
- Do not hand-edit files under `results/`. They are generated, and their hashes are pinned by other studies.
- When fetching from legislation.gov.uk, send an identifiable generic User-Agent and keep to the published crawl delay.

## Licence

Contributions are accepted under the [Apache License 2.0](LICENSE). Legislation text remains Crown copyright under the Open Government Licence v3.0.
