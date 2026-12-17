# Replay of the latest Lean evidence

This check recompiles **200 Lean sources** against the [checked project library](../library-axioms/REPORT.md)
and reconciles the figures below against the saved receipts. It can run without requesting the legislation
again. The [file list](coverage.json) gives the SHA-256 digest of every checked proof source.

| Check | Files | Scope |
| --- | ---: | --- |
| [2009 review](../primary-2009/REPORT.md) | 154 | Original and dated editions, appointment evidence, timing, territory and selected substantive rules |
| [Three follow-ups and their combined results](../primary-followups/REPORT.md) | 4 | Consumer rights, corporate tax, coronavirus legislation and the changes to the earlier totals |
| [Eight further studies and their combined results](../primary-followups-2/REPORT.md) | 9 | Finance Acts, two 2010 tax Acts and the Data Protection Act 2018 |
| [Income tax](../income-tax-rates/REPORT.md), [publication checks](../tax-publications/REPORT.md) and [marketing wording](../primary-2017/marketing-wording/REPORT.md) | 3 | Annual declarations, calculation examples, a formula and wording |
| [Territorial comparison](../territory-profiles/REPORT.md) and four source reviews | 5 | Localism Act commencement and Environment Act amendments relating to carrier bags, waste, air and water |
| [Further territorial comparison](../territory-extensions/REPORT.md) and four source reviews | 5 | The two High Speed Rail Acts, cross-border trade, energy and digital markets |
| [Third territorial comparison](../territory-decisions/REPORT.md) and three source reviews | 4 | Enterprise reform, the Finance (No. 2) Act 2017 and financial services and markets |
| [Latest territorial comparison](../territory-reviews/REPORT.md) and three source reviews | 4 | Investigatory powers, national security and online safety |
| [Reopened amending provisions](../territory-reopenings/REPORT.md) | 1 | Dates withdrawn where extent follows the enactment amended |
| [Commencement instrument clauses](../order-clauses/REPORT.md) and their [reconciliation](../territory-orders/REPORT.md) | 2 | Counts of starts read from instrument clauses and the totals after them |
| [Worker protection](../worker-protection/REPORT.md) | 1 | Worker status, protected disclosures and dismissal |
| [Wording register](../wording-register/REPORT.md) and [edition evidence](../wording-editions/REPORT.md) | 2 | Distinct occurrences, source categories and selected date and label checks |
| Additional examples and rules under audit | 6 | Construction payments, corporate interest, perpetuities, company taxation, worker cases and the separate territorial checks |

The [reader](../../../audit/replay_followups.py) checks that the saved library module names and file
digests still match the project. It checks the inputs and outputs used for the combined figures and
recompiles these proof sources with warnings treated as errors. It then checks for changes during
the run. Individual source reviews include their own commands to reread the cached official material.

## Results the figures support

- The [2009 timing ledger](../primary-2009/original-timing/REPORT.md) counts 52,076 original addresses.
  The [territorial comparison](../primary-2009/territory-review/REPORT.md) includes addresses found
  only in a later edition and tests 265,180 pairs. It leaves 80,347 unresolved.
- The [2010–2025 review](../territory-orders/REPORT.md) resolved 515,124 questions about historical
  commencement or territorial extent. Of 2,748,440 pairs, 732,532 remain unresolved after 86,952 earlier dates were withdrawn.
- The [searchable register](../wording-editions/index.html) contains 64 occurrences in 48 Acts
  and instruments. The dated XML contains 54 of them. Three use original XML and seven use print.

No result here establishes how many provisions have legal effect today. The snapshot is 11 December 2026.
The two territorial reviews differ in their handling of uncertain identities and later changes.
The compiler cannot verify the legal interpretations, the publisher's XML, the completeness of a source
search or the correspondence of extracted data to the real world.

## Reproduction

Run at the repository root with the pinned Lean toolchain and Python 3.12.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.replay_followups \
  --expect results/2026-12-11/followup-replay
~~~

This command covers the listed follow-up evidence. The earlier series has its [own replay](../primary-series-2010/REPORT.md).
To repeat the broader [axiom inspection](../library-axioms/REPORT.md) and replay the main library in a
fresh environment, run the following command separately.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.library_axioms \
  --kernel --expect results/2026-12-11/library-axioms
~~~
