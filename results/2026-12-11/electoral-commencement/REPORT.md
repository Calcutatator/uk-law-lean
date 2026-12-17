# Commencement tied to English local elections

Some instrument provisions start on the ordinary day of election of councillors. Many start earlier for proceedings connected to the election. The [Lean model](../../../UKLaw/Interpretation/EventCommencement.lean) checks both purposes, the provisions they cover, and the calendar rule for the election year. It also checks appointments relative to the day an instrument was laid before Parliament, which can differ from the day it was made.

## What the sources support

| Evidence or check | Count |
| --- | ---: |
| Candidate instrument identifiers in the screened bulk text | 672 |
| Bulk records meeting the search conditions | 787 |
| Instrument identifiers with a recognized election-linked start clause in the bulk text | 506 |
| Clause readings in those bulk records | 631 |
| Complete official originals read, including controls and amending orders | 70 |
| Orders with election-linked schedules read from complete official originals | 59 |
| Recognized clauses in the 59 official schedules | 148 |
| Of those, clauses with an election-day start | 91 |
| Articles covered by the official schedule checks | 268 |
| Paragraphs checked separately within a split article | 4 |

Across the 59 event-linked orders, the run evaluated 816 combinations of provision and purpose. It produced 640 day readings, 160 requests for evidence about which purpose applies, 13 requests for a verified election date, and three readings that require checking an article's individual paragraphs. Several outcomes can concern the same provision. In the full run, Lean checked 1,005 distinct combinations from the official captures and 63 distinct normalized timing readings from the bulk text. All four checks against revised Surrey and Uttlesford wording matched the reconstructed year.

The corpus search reads records linked to whole instruments or their first eight numbered provisions. A bulk record can contain multiple provisions or an older edition. Its ledger keeps the source and wording of each candidate. Four records were withheld because their cited instrument title disagreed with the catalogue. The direct original selection extends the prior instrument audit and includes recent electoral orders and reviewed historical controls. The number of orders with starts tied to an election across the entire corpus is unknown.

## What the model can distinguish

- **Which part of an article and which purpose.** Under [Maidstone S.I. 2025/445, article 1](https://www.legislation.gov.uk/uksi/2025/445/article/1/made), article 2(1) and (2) started on 2 April 2025. Paragraphs (3) and (4) started that day for qualifying election proceedings and on 1 May 2025 for other purposes. There is no single start day for article 2 as a whole. [Wiltshire S.I. 2024/457, article 1](https://www.legislation.gov.uk/uksi/2024/457/article/1/made) provides another split. It starts article 4 on 4 April 2024 for qualifying proceedings and on 1 May 2025 for other purposes.
- **The default day and the day chosen by another enactment.** [Representation of the People Act 1983, section 37](https://www.legislation.gov.uk/ukpga/1983/2/section/37) provides for the first Thursday in May and allows a different day to be fixed. In 2004, [S.I. 2004/222, article 2](https://www.legislation.gov.uk/uksi/2004/222/article/2/made) tied the English ordinary day to the [European parliamentary poll on 10 June](https://www.legislation.gov.uk/uksi/2004/217/made). That gives 10 June for the later stage of [Sheffield S.I. 2004/120, article 1(2)](https://www.legislation.gov.uk/uksi/2004/120/article/1/made). The other historical checks use 4 June 2009 and 22 May 2014 for the local-government categories in the relevant [2009 order](https://www.legislation.gov.uk/uksi/2008/2857/article/2/made) and [2014 order](https://www.legislation.gov.uk/uksi/2013/2277/article/2/made). The source receipts give the orders appointing the relevant polls.
- **A year in the original text and a later substitution.** [S.I. 2025/137, article 5](https://www.legislation.gov.uk/uksi/2025/137/article/5/made) changed eight commencement clauses from 2025 to 2026. Lean checks the exact locator and the old year, and preserves each early stage as worded. For [Uttlesford article 2](https://www.legislation.gov.uk/uksi/2024/597/article/2/2026-12-11), the later date became 7 May 2026. [S.I. 2026/264, article 42](https://www.legislation.gov.uk/uksi/2026/264/article/42/made) separately moved the [Surrey article 3](https://www.legislation.gov.uk/uksi/2024/1177/article/1/2026-12-11) date for other purposes from 2026 to 2027. The published timetable puts that day on 6 May 2027. The same structural order provides for [abolition of the former county on 1 April 2027](https://www.legislation.gov.uk/uksi/2026/264/article/3/made). The date check leaves the legal consequences of that abolition and any savings for separate analysis.
- **Published changes and changes that took effect.** [S.I. 2026/96](https://www.legislation.gov.uk/uksi/2026/96/made) was due to start on 27 February 2026. [S.I. 2026/142](https://www.legislation.gov.uk/uksi/2026/142/made) was laid on 17 February and came into force the next day, revoking the earlier order on 18 February. Lean derives the day from the laying date and checks that the revocation precluded the planned start. The [official changes feed](https://www.legislation.gov.uk/changes/affecting/uksi/2026/96) lists 42 effects from the revoked order. None took effect through that order.

## Scope and replay

The model evaluates each normalized clause against the available calendar and making or laying evidence. It leaves unsupported territories, unknown events and unclassified purposes open. The 2027 result is a projection from law and the timetable available on 11 December 2026. The model keeps election scheduling in particular places separate from changes to the ordinary day and does not infer a statute's current force solely from its start. For example, [Coronavirus Act 2020, section 60](https://www.legislation.gov.uk/ukpga/2020/7/section/60/enacted) moved scheduled polls between years. The three changes to the separate Thurrock election scheme in S.I. 2025/137 were recorded outside this commencement model. Continuing effect, personal facts and the source reconstruction of other changes still need review.

[Coverage and proof hashes](coverage.json) · [Bulk candidates](bulk-candidates.jsonl.gz) · [Official readings and amendment ledger](official-readings.json) · [Source receipts](source-receipts.json) · [Worked Lean examples](WorkedExamples.lean)

Replay the 18 generated Lean batches from the saved ledgers. Add `--check-xml` to re-extract the proof inputs from the dated captures and their original official XML. With the staged bulk corpus and the local official captures, omit both flags to regenerate the ledgers.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.electoral_commencement --replay
lake env lean results/2026-12-11/electoral-commencement/WorkedExamples.lean
```

Legislation sources are from The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
