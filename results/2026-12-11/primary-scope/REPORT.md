# Commencement rules for the acquired primary legislation inventory

Lean checked rule selection for **20,632 candidate primary legislation identifiers** as of 11 December 2026. **9,590** had enough evidence under the rules modeled here to select the applicable interpretation statute or order. The other **11,042** need more evidence or a rule the model does not yet cover. These are counts of candidate identifiers in the acquired data. They do not measure primary legislation in force.

| Outcome | Candidate identifiers |
| --- | ---: |
| Interpretation Act 1978 s. 4, including older Acts within Sch. 2 | 8,517 |
| Interpretation Act 1978 s. 23B for earlier Welsh primary legislation | 62 |
| Scottish interpretation order of 1999 | 156 |
| Scottish interpretation Act of 2010 | 246 |
| Legislation (Wales) Act 2019 | 38 |
| Interpretation Act (Northern Ireland) 1954 | 571 |
| Identity unresolved | 5,725 |
| Assent date required | 1,638 |
| Maker of a Church Measure required | 191 |
| Outside the commencement rules modeled here | 3,488 |

[Coverage and proof receipts](coverage.json) · [Decision ledger](decisions.jsonl.gz) · [Date discrepancies](date-issues.csv) · [Unlinked records](unlinked-lex.jsonl.gz)

## Evidence and limits

The audit combines the acquired citation inventory and catalogue with matching original rows from the government Lex export and direct captures from legislation.gov.uk. The official subset includes 327 XML captures covering 256 identifiers. Of the classified identifiers, 254 have a direct official date. Most classifications depend on catalogue evidence. The decision ledger separates the source of each date, the time evidence Lean used to choose the rule, and the rule it returned. A year is used only when it suffices to select the applicable rule. It cannot supply an exact day of assent.

Pre-1963 Westminster calendar-year references can map to multiple Acts. For example, [The National Archives documents two different Act identities for `ukpga/1955/19`](https://legislation.github.io/data-documentation/model/uris.html#legislation-years). The audit keeps unverified older calendar-year references and contradictory identities unresolved. A further 13,510 raw Lex rows could not be linked safely, including 10,053 with unexpected identifier formats and 3,457 with inconsistent type and identifier series. They are preserved separately and may overlap the identities in the main ledger.

The audit catches differences among the catalogue date, the published metadata and the printed preliminaries. Two illustrative publication problems follow.

- The [Tattooing of Minors Act 1969 XML](https://www.legislation.gov.uk/ukpga/1969/24/2026-12-11/data.xml) gives `0196-05-16` in its `EnactmentDate` field while its preliminaries and the [original print](https://www.legislation.gov.uk/ukpga/1969/24/pdfs/ukpga_19690024_en.pdf#page=1) give 16 May 1969. The original print used for the check has SHA-256 `0f700026951cfc9d25cf3b2f5906f2dcb1a7a0cae780593450a55ba6584c6583`.
- The [High Court of Justiciary (Scotland) Act 1892 XML](https://www.legislation.gov.uk/ukpga/Vict/55-56/21/enacted/data.xml) gives `1692-06-20`. The Act's year is 1892. The audit leaves the exact assent date unresolved.

These are publication metadata problems. They do not add to the count of verified defects in statutory wording. As a control, the [Coronavirus (Scotland) (No. 2) Act 2020 preliminaries](https://www.legislation.gov.uk/asp/2020/10/enacted) give both the Scottish Parliament's vote on 20 May and Royal Assent on 26 May. The latter agrees with the date in metadata.

The proof batches establish agreement between Lean's rule and the recorded outcomes for all ledger rows, using the checked-in rule definitions. They do not prove that the bulk metadata identify every Act correctly. Selecting a commencement rule for an Act does not establish when any particular provision started. Orders, exceptions, different purposes, territorial application, repeal and savings need their own evidence. The [Scottish hospital appeal model](../../../UKLaw/Legislation/ScottishHospitalAppeals.lean) gives an example where a provision became law before it could operate in practice.

## Replay

The input is the read-only corpus database from the main [11 December audit](../REPORT.md). The receipt records the input database, XML manifests, exact Lean toolchain and rule sources. The replay generates and checks 108 Lean proof modules and writes the outcome ledger and hashes.

```bash
lake build scopeAudit
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_scope
```
