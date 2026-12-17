# Changes affecting the 2009 primary registrations

The [reader](../../../../audit/effects_2009.py) checked 95 official feed pages for the same
56 registrations as the [edition comparison](../editions/dated-sources.json). It recovered
**13,115 distinct effects**, including **4,892 commencement records**.
The [ledger](changes.jsonl.gz) retains every target, source, qualification, saving and stage as reported.
The date used to classify stages is 11 December 2026. A later feed capture can include future dates.

| Reported stage | Commencement records only | All effects |
| --- | ---: | ---: |
| datedQualifiedStage | 3,473 | 9,581 |
| futureDatedStage | 4 | 13 |
| recordedRemainderByDay | 208 | 287 |
| recordedWholeByDay | 1,138 | 3,342 |
| undatedProspective | 211 | 2,264 |

The source can supply multiple stages per effect. Three records have no stage. The
[receipt](coverage.json) lists these, future stages and twelve changes to earlier commencement instruments.
The latter have separate effect types and are excluded from the commencement count.

* 4,348 commencement records cite 181 secondary instruments in the supported series.
* 387 refer back to the same Act or Measure.
* 122 cite other Acts and 35 cite Church instruments. These require separate readings.

The reader checks the roster, pagination, publisher totals, Act identity and two independent
identifiers for each effect. [Lean](proofs/Stages0000.lean) checks all 15,487
normalized stage observations in 121 batches using the
[recorded-stage rules](../../../../UKLaw/Interpretation/ProvisionCommencement.lean).
[Totals](Checked.lean) reconcile the per-Act and authority counts. These are checks on published data.
A commencement entry alone cannot establish territorial application, the effect of savings, or present force.
This inventory adds no rows to the 2010–2025 commencement series.

With the cached pages and compiled library, replay all batches and compare all files using

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.effects_2009 --expect results/2026-12-11/primary-2009/effects --output .audit-cache/effects-2009-replay
~~~
