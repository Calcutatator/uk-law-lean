# Removals, substitutions and continuing application

The audit distinguishes a change recorded by the publisher, the wording visible in an edition, and the wording that governs a particular accounting period. It reconciles the public bulk data with captured National Archives changes feeds and uses the Finance Act 2025 to test the difference on three surviving statutory references.

## What Lean checked

| Check | Count |
| --- | ---: |
| Official changes feeds requested, with 25 reaching their reported totals | 26 |
| Captured Atom pages | 99 |
| Effect occurrences across these pages before deduplication and selection | 6,774 |
| Distinct selected official effects classified in Lean | 1,700 |
| Of those, removal records | 367 |
| Of those, substitution records | 181 |
| Of those, edits to words | 1,152 |
| Exact whole-target changes with an unqualified whole date in the captured record | 57 |
| Exact changes with a date and a qualification, partial stage or unspecified scope | 343 |
| Comparisons of the same address across dated editions | 48 |
| Finance Act Schedule 4 Part 3 timing entries checked against the official XML | 94 |

The [verification receipt](verification.json) gives the feed totals and proof batch hashes. The [official effects ledger](official-changes.jsonl.gz) retains the original labels, links, date stages, scope qualifiers, savings references, and the page hash for each effect. Its remaining structural outcomes include 121 unresolved target addresses, nine records with conflicting date evidence, 16 undated prospective changes and two future changes. Each proof concerns the record's stated scope. For instance, a record can say that the whole change is in force for a specified territory while leaving other territories outside the recorded scope.

References to a division and a specific provision within it can identify a single target when both links agree with the printed label. An explicit whole-instrument label with a matching owner identifier can establish the recorded target even where there is no separate provision link. [S.I. 2026/142 article 2](https://www.legislation.gov.uk/uksi/2026/142/article/2/made) is an example of a revocation with that shape. The feed dates it to 27 February 2026 and records its application in England. The [electoral commencement model](../electoral-commencement/REPORT.md) separately checks whether the revoked order ever started.

The [edition comparisons](edition-comparisons.jsonl.gz) link 24 target addresses from the 2025 Act's changes to the captured Part 3 of the 2023 Act. For each of 20 March 2025 and 11 December 2026 compared with 19 March 2025, nine targets show an omission, three show changed text at the same address, and twelve lie outside the captured text or cannot be compared. A change at the same address can leave links resolving normally. The comparison uses the words and recorded extent of the captured editions. The scope of these fragments cannot establish an absence elsewhere in the Act.

## The three tax references

The regime in [Finance (No. 2) Act 2023 section 264](https://www.legislation.gov.uk/ukpga/2023/30/section/264) applies to accounting periods starting on or after 31 December 2023. The captured editions show that sections 201(4) and 220(2) are present on 19 March 2025, omitted on 20 March 2025, and still omitted on 11 December 2026. All three internal links remain in the December 2026 edition. [Edition receipts](edition-sources.json) · [Finance timing and omission receipts](finance-timing.json)

| Citing provision | Target and controlling change | What the rule establishes |
| --- | --- | --- |
| [Section 214(4)(b)](https://www.legislation.gov.uk/ukpga/2023/30/section/214/2026-12-11) and [section 220(1)](https://www.legislation.gov.uk/ukpga/2023/30/section/220/2026-12-11) | Section 220(2), omitted by [Finance Act 2025 Schedule 4 paragraph 66(b)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/66/enacted) | [Paragraph 72(1)(f)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/72/enacted) gives the omission the same first accounting-period start as the underlying regime. Lean proves that, once the omission is enacted, every accounting period within that regime meets the period test for the omission. |
| [Section 225(3)(b)](https://www.legislation.gov.uk/ukpga/2023/30/section/225/2026-12-11) | Section 201(4), omitted by [Finance Act 2025 Schedule 4 paragraph 49(3)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/49/enacted) | [Paragraph 72(4)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/72/enacted) ordinarily applies the omission to periods starting on or after 31 December 2024. An effective retrospection election brings earlier qualifying periods into scope, starting on 31 December 2023. The earlier wording remains relevant to periods before the later cut-off without an effective election. |

The [Lean model](../../../UKLaw/Legislation/Finance2025PillarTwo.lean) encodes the period thresholds, the roles that can make an election, the inclusive filing day and the conditions for treating late written consent as timely. Its tests cover the first, sixtieth and sixty-first days of the consent window. The sets of people whose consent is required and findings about their circumstances enter as reviewed evidence. The model also distinguishes the accrual condition in [paragraph 47(2)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/47) and the separate deemed commencement in [paragraph 51(4)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/51).

[FinanceTiming.lean](FinanceTiming.lean) checks the timing categories, dates, consent window and omission clauses against the sources. [Paragraph 39](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/39) has three timing rules. Subparagraphs (a) to (c) use the ordinary threshold, subparagraph (d) uses the first period, and subparagraph (e) follows the election-dependent default. The source receipts and examples preserve which calendar day answers which legal question.

The analysis keeps the overall count at **15 confirmed defects in commenced statutory wording or references**. It clarifies when the three tax references point to wording affected by the omissions. The proper construction of the surviving references and their consequences for any tax calculation remain separate questions.

## Bulk leads and coverage limits

The bulk export contains 293,999 raw amendment rows labelled omitted, repealed, revoked or substituted. Of those, 155,835 have an exact label and linked address, corresponding to 104,408 distinct addresses. The citation inventory contains 79,625 reference rows naming 18,403 of these addresses. One address can appear in more than one text edition. The run matched 538 distinct bulk edges to the captured official records by document identifiers, printed labels and change type. The bulk descriptions supply leads and cannot alone establish when an effect took place, whether it reached a particular provision, or what earlier law continues to apply.

The complete feeds concern the selected Acts and orders. A pre-existing section-specific request for the Representation of the People Act 1983 returned no captured pages. The [National Archives changes API](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation) describes how to retrieve the published effects. This run establishes neither the legal effect of every captured change nor the number of in-force provisions in the UK.

## Replay

Use the pinned bulk database for the [11 December verification](../REPORT.md) and the local official XML and Atom captures named in the [edition receipts](edition-sources.json) and [feed receipts](effects-sources.json). The run rechecks the SHA-256 hashes, feed pagination and official document selectors before evaluating the evidence. All 19 generated batches and the Finance timing module are checked in Lean.

```bash
run_audit_python() { uv run --python 3.12 --with 'duckdb==1.4.4' python "$@"; }
replay=.audit-cache/provision-changes-2026-12-11/replay
result=results/2026-12-11/provision-changes

lake build
run_audit_python -m audit.provision_changes --output "$replay" --work "$replay/batches"
run_audit_python -m audit.finance_pillar_two --output "$replay"
for filename in verification.json edition-comparisons.jsonl.gz official-changes.jsonl.gz finance-timing.json FinanceTiming.lean; do
  cmp "$result/$filename" "$replay/$filename" || exit 1
done
run_audit_python -m unittest discover -s tests -q
```

Legislation source is The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
