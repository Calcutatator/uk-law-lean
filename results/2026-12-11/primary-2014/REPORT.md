# Commencement of 2014 Acts and Measures

The audit matched original official XML for all **72** primary registrations in 2014. The cohort covers UK public general and local Acts, devolved Acts, and Church Measures. Every source is pinned by identity, edition and hash. [Original and catalogue source receipts](primary-sources.json)

Lean checked **203 timing readings** across seven proof files. The readings include 90 dated commencements, 28 deemed commencements and 46 delegated appointments. A further 37 readings require wording review and two depend on events whose dates remain unverified in this run. [Coverage and Lean proofs](primary-timing/coverage.json)

## Provision-level assessment

The expanded snapshot completes the published changes searches for **all 72** registrations and includes **70 dated whole editions**. It also checks the seven original and seven dated Welsh-language editions. The full replay checked **206 Lean files**, **55,663 distinct provision addresses**, **7,393 published commencement stages** and the treatment of 3,497 other recorded effects. Of the published stages, 321 agree with a whole start and 44 agree with a remainder start. A further 6,626 still need review of their authority. [Coverage and proofs](provision-assessment/coverage.json) · [Act and instrument sources](provision-assessment/source-capture.json) · [Welsh editions](provision-assessment/welsh-editions.json)

Each address has a separate row for England, Wales, Scotland and Northern Ireland. The [lifecycle ledger](provision-assessment/lifecycle.jsonl.gz) contains **222,652 rows**.

| Commencement evidence | Provision–territory rows |
| --- | ---: |
| Whole commencement day established | 13,141 |
| Fully started by a known date | 1,646 |
| No authority established for a whole start | 108,551 |
| Territorial extent unresolved | 11,604 |
| Outside published extent | 87,710 |

These are historical commencement classifications. A provision may have started and later been repealed, amended or saved for particular cases. The figures cannot establish how many provisions were in force on 11 December 2026.

All **201 instruments** named in the “coming into force” entries now have original XML and a [complete search for changes](provision-assessment/order-changes.json). Of the 228 returned entries, 160 concern an instrument’s own commencement. The other 68 entries flag 23 instruments for review. The remaining 178 have no later effect recorded.

The [review of seven instruments](reviewed-appointments/REPORT.md) adds **28 appointment readings and two tax application dates** where the general reader produced neither a reading nor a review flag. It also traces an earlier Northern Ireland order indexed under “coming into operation”. The general reader still reports 365 unresolved passages across 163 instruments. The separate reviews below can overlap with the general assessment, so their counts are kept separate.

The [earlier snapshot](initial-provisions/coverage.json) is retained for comparison. It covered 69 complete changes searches, one dated whole edition and 51,457 distinct addresses.

## Selected Acts and operative rules

The [Co-operative and Community Benefit Societies Act review](societies/REPORT.md) checks the sequence of changes on 1 August 2014, including a provision that commenced and was repealed on the same day. It checks 4,946 historical starts separately, together with selected registration, filing and saving provisions.

The two date-specific requests that returned HTTP 404 cover the Hertfordshire and Buckinghamshire filming-on-highways Acts. The original XML and both complete changes searches support the review of their operative wording. Lean checks their commencement, the Buckinghamshire transfer on 1 April 2020, the film order and notice limits, and the equipment permission rules. [Official sources and Lean proofs](filming-on-highways/REPORT.md)

The Care Act review checks the separate regulation-making and ordinary charging dates, the saving for assessments relating to pandemic-era care and the 2026 care-home allowance change. It verifies the prospective status of sections 15 and 16 in the captured editions. [Care Act sources and Lean proofs](care-charging/REPORT.md)

## Remote gambling and continuation licences

The Gambling (Licensing and Advertising) Act has eight commencement and extent groupings across its six sections. Lean checks all four UK territories for each grouping. The first appointment was moved from 1 October to **1 November 2014** by the order made on 29 September. The amended appointment still excludes the specified financial-instrument cases from section 1(1)–(3). The separate order starts the horserace betting levy regulation-making power on **31 January 2017**. The six records from the Act's changes feed and the three appointment orders' feeds support these dates and qualifications. [2014 Act, section 6](https://www.legislation.gov.uk/ukpga/2014/17/section/6/2026-12-11) · [Original appointment](https://www.legislation.gov.uk/uksi/2014/2444/pdfs/uksi_20142444_en.pdf#page=1) · [Amendment](https://www.legislation.gov.uk/uksi/2014/2646/pdfs/uksi_20142646_en.pdf#page=1) · [Lean proof](remote-gambling/Checked.lean) · [Source receipts](remote-gambling/sources.json)

The Northern Ireland advertising offence began on 1 November 2014. The model checks the separate conditions for remote and non-remote advertising, the licence and lottery exceptions, and the limits on summary penalties. The Great Britain model checks the equipment, actual use and knowledge tests for the provision of gambling facilities and the capability-of-use test for remote advertising. [Northern Ireland offence](https://www.legislation.gov.uk/ukpga/2014/17/section/5/2026-12-11) · [Provision of facilities](https://www.legislation.gov.uk/ukpga/2005/19/section/36/2026-12-11) · [Remote advertising](https://www.legislation.gov.uk/ukpga/2005/19/section/333/2026-12-11)

The transitional order began on **16 July 2014**. Later amendments added the Isle of Man to the relevant-state definition, extended the inclusive application deadline to **23 October 2014**, and moved the determination cutoff to 1 November 2014. Lean checks the continuation licence duty, when such a licence ends, and the rules that make recurring annual fees payable before 1 November for qualifying cases. Article 7 instead uses the anniversary of the grant. [Transitional order](https://www.legislation.gov.uk/uksi/2014/1641/2026-12-11) · [Application deadline amendment](https://www.legislation.gov.uk/uksi/2014/2665/article/2/made) · [Proof and source receipts](gambling-continuation-licences/sources.json) · [Lean proof](gambling-continuation-licences/Checked.lean)

Article 2(1)(c) has a stray closing quotation mark after **“advance application”**. It appears in the signed original, the 1 November 2014 text, and the 11 December 2026 text. The 15 effects records cover the seven commencement entries and the changes made by three amending instruments. The definition remains in the dated edition and applies to the distinction between fees for applicants with and without an existing licence. [Signed original, page 1](https://www.legislation.gov.uk/uksi/2014/1641/pdfs/uksi_20141641_en.pdf#page=1) · [Dated definition](https://www.legislation.gov.uk/uksi/2014/1641/article/2/2026-12-11)

## Offline replay with the pinned sources

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_timing_capture \
  --capture results/2026-12-11/primary-2014/primary-sources.json \
  --expect results/2026-12-11/primary-2014/primary-timing/coverage.json \
  --output .audit-cache/primary-cohorts/2014/original-timing-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2014/initial-provisions/source-capture.json \
  --expect results/2026-12-11/primary-2014/initial-provisions/coverage.json \
  --output .audit-cache/primary-cohorts/2014/initial-provision-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_cohort \
  --capture results/2026-12-11/primary-2014/provision-assessment/source-capture.json \
  --order-changes results/2026-12-11/primary-2014/provision-assessment/order-changes.json \
  --welsh-editions results/2026-12-11/primary-2014/provision-assessment/welsh-editions.json \
  --expect results/2026-12-11/primary-2014/provision-assessment/coverage.json \
  --output .audit-cache/primary-cohorts/2014/provision-assessment-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_2014_orders \
  --expect results/2026-12-11/primary-2014/reviewed-appointments/sources.json \
  --output .audit-cache/primary-cohorts/2014/reviewed-appointments-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.societies_2014 \
  --expect results/2026-12-11/primary-2014/societies/sources.json \
  --output .audit-cache/primary-cohorts/2014/societies-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.remote_gambling_2014 \
  --expect results/2026-12-11/primary-2014/remote-gambling/sources.json \
  --output .audit-cache/primary-cohorts/2014/remote-gambling-replay
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.gambling_continuation_licences \
  --expect results/2026-12-11/primary-2014/gambling-continuation-licences/sources.json \
  --output .audit-cache/primary-cohorts/2014/gambling-continuation-replay
```
