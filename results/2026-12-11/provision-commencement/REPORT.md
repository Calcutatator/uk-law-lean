# Provision commencement evidence

This pass checked **2,137 commencement stages from eight official changes feeds** in Lean as of 11 December 2026. **975 stage dates** also matched a date in the cited Act or order. The results preserve the publisher’s qualifications, including starts limited to a power or territory, later dates for the remainder, and records with no date yet.

## Coverage

| Evidence | Count |
| --- | ---: |
| Government Lex `coming into force` rows profiled | 825,248 |
| Government Lex `Commencement Order` rows profiled | 19,994 |
| Complete official changes feeds in this sample | 8 |
| Official feed pages | 43 |
| Raw official effects in those pages | 3,893 |
| Commencement and commencement-order occurrences in those pages | 3,158 |
| Distinct official commencement and commencement-order records | 2,148 |
| Records with a single affected provision whose label matches its structured identifier | 1,084 |
| Records with a single cited authority provision whose label matches its structured identifier | 1,947 |
| Records with a matching Lex entry | 2,139 |
| Records without a structured commencement stage | 11 |
| Structured stages checked in 17 Lean proof batches | 2,137 |
| Stage dates matched in the operative wording of a cited authority | 975 |

The eight feeds were selected to illustrate several existing legal models and a Northern Ireland audit finding. The eight were captured to the end of their reported pagination. The counts measure publisher records, which can overlap across feeds, Acts, provision ranges and successive stages. A match with Lex means that the two legislation identifiers, the two provision labels and the effect type agree after normalization. The dataset profile also records when a URL points to a parent of the provision named in its label. In particular, 352,617 of the Lex `coming into force` rows had an affected URL that pointed to a parent of the provision named by a recognized label. Ranges, additions and qualifications remain in the evidence where a single exact provision cannot be identified.

## What Lean checked

| Publisher’s stage as recorded by 11 December 2026 | Stages |
| --- | ---: |
| Undated and marked prospective | 942 |
| Dated by the audit day and recorded as wholly in force for the unit described | 577 |
| Dated by the audit day with additional qualifications | 528 |
| Dated after the audit day | 77 |
| Dated by the audit day for the remainder insofar as it was still uncommenced | 13 |

The [Lean model](../../../UKLaw/Interpretation/ProvisionCommencement.lean) checks each classification from the recorded day, prospective flag, scope and qualification. It also proves that an undated stage cannot be classified as wholly commenced. The audit keeps the publisher’s editorial `Applied` flag separate. A record can be `Applied` and prospective at the same time. The [National Archives changes API documentation](https://legislation.github.io/data-documentation/api/search.html#changes-to-legislation) describes effects as publication metadata. In a revised text edition, an XML [fragment date](https://legislation.github.io/clml-schema/userguide.html#fragment-dates) can instead date the version of the wording created by an amendment.

For the date matches, the audit locates a commencement passage in the cited provision or its enclosing numbered clause and finds the stated day in that passage. Where the clause refers to the day of passing, it checks that the printed preliminaries and the source’s enactment date agree. Twenty cached official document captures were examined, and seven supplied a date match. This check covers the date wording and records the source used. Establishing whether the official record lists every applicable condition, saving or territory requires a separate legal model and evidence. These records also do not establish which provisions remain in force across the UK.

## Examples from the official instruments

- **English leaseholds.** [S.I. 2026/1128 reg. 2(a)](https://www.legislation.gov.uk/uksi/2026/1128/regulation/2/made) appoints 6 November 2026 for the part of section 54 that gives the specified regulation-making power. [Regulation 3(b)](https://www.legislation.gov.uk/uksi/2026/1128/regulation/3/made) appoints 1 April 2027 for section 54 insofar as it has yet to come into force. Both appointments are in relation to England.
- **Welsh listed buildings.** The Historic Environment (Wales) Act 2023 has an undated enabling entry for section 79. [W.S.I. 2024/860 art. 3(b)](https://www.legislation.gov.uk/wsi/2024/860/article/3/made) lists section 79 under its 4 November 2024 commencement. Both records are preserved.
- **Scottish hospital appeals.** [S.S.I. 2005/161 art. 4 and Sch. 2](https://www.legislation.gov.uk/ssi/2005/161/made) commenced section 268 of the 2003 Act for making regulations on 6 January 2006. [Section 333(2)](https://www.legislation.gov.uk/asp/2003/13/section/333/enacted) set 1 May 2006 for the remainder. The [Scottish hospital appeals model](../../../UKLaw/Legislation/ScottishHospitalAppeals.lean) treats the ability to make an appeal as a separate question.

The [leasehold order model](../leasehold-order/REPORT.md) covers the four England-only appointments and the proceedings saving in the operative text of S.I. 2026/1128.

## Evidence and replay

[Coverage and proof hashes](coverage.json) · [Official page receipts](effects-sources.json) · [Stage ledger](stages.jsonl.gz) · [Lex authority counts](lex-authorities.csv.gz)

Replay the Lean proofs from the ledger with the pinned toolchain. This path does not require the bulk archives. It checks hashes for the ledger, Lean model and regenerated proof files.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.provision_commencement --replay
```

Rebuild the ledger from the captured official feeds, authority XML and staged Lex database with `--replay` omitted. The source receipts pin the earlier captures. A later capture may differ as new effects are added or corrected. The [main audit instructions](../../../README.md#replay-the-11-december-verification) describe how the bulk database was staged. The following command records the eight feeds from the original cached pages.

```bash
uv run --python 3.12 python -m audit.collect_effects --offline \
  --affected ukpga/2025/10 --affected nisi/2003/431 --affected ukpga/2024/22 \
  --affected asc/2023/3 --affected asp/2003/13 --affecting ssi/2005/161 \
  --affecting uksi/2026/1128 --affecting wsi/2024/860 \
  --output results/2026-12-11/provision-commencement/effects-sources.json
```

Legislation and effects data are from The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
