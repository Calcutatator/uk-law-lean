# Dated provision versions and territorial force

The audit indexed **276,355 provision variants** from **603 dated revised XML captures** covering 403 legislative items. Lean checked each distinct combination of dates, territorial extent, and publisher status represented in the ledger. The model evaluates each variant for England, Wales, Scotland, and Northern Ireland. A provision can appear in more than one capture, version, or language. [Coverage and source hashes](coverage.json) · [Provision ledger](variants.jsonl.gz) · [Lean witnesses](proofs/Versions0000.lean)

| Date selected on legislation.gov.uk | Whole editions | Fragments | Indexed variants |
| --- | ---: | ---: | ---: |
| 6 December 2026 | 234 | 23 | 165,045 |
| 11 December 2026 | 115 | 184 | 92,123 |
| Other dates | 10 | 37 | 19,187 |

## The 2026 primary catalogue

All **71** registered 2026 primary Acts and Measures now have whole official XML in the source cache. The default route supplied 69 dated revised editions and two originals. The audit also captured **11 dated Welsh editions** for the Senedd Acts. The original copies cover the Dilapidation Act (Northern Ireland) 2026 and the Cheltenham Borough Council (Markets) Act 2026. The receipt records the dated requests and the original-edition recoveries. [2026 receipt](primary-2026-sources.json) · [Northern Ireland original](https://www.legislation.gov.uk/nia/2026/11/enacted/data.xml) · [Cheltenham original](https://www.legislation.gov.uk/ukla/2026/1/enacted/data.xml)

## Reading the publisher's versions

The model carries the relevant ancestor dates and extent into each variant. The start of an edition is inclusive, and the next edition's first day ends the earlier edition. A dated response can carry an older child fragment beneath a newer parent. The ledger records 23,320 territorial readings outside the applicable edition dates and 633 readings that require further metadata evidence. [CLML fragment dates and status](https://legislation.github.io/clml-schema/userguide.html#fragment-attributes) · [Official XML guide](https://legislation.github.io/data-documentation/formats/xml.html)

The audit resolved nine references to alternate structural versions in the captures. For example, the Transport Act 1985 section 6 request for England and Scotland on 1 September 2007 carries an England-and-Wales fragment and a separately linked Scottish fragment. The check finds the former for England and the latter for Scotland. Wales and Northern Ireland fall outside that particular request. [Transport Act capture](https://www.legislation.gov.uk/ukpga/1985/67/section/6/england+scotland/2007-09-01/data.xml)

## Legal events checked against the source Acts

**Criminal-libel saving.** Defamation Act 1996 section 20(2) started on Royal Assent on 4 July 1996. The Coroners and Justice Act 2009 brought the England-and-Wales repeal into force on **12 January 2010**. Its repeal schedule excludes Scotland and Northern Ireland for this provision. A separate Scottish Act and commencement order repealed it in Scotland on **28 March 2011**. The latest retained XML marks the Scottish repeal and links to a note that records both events. Lean checks the saving's continuing operation in Northern Ireland and the separate abolition of defamatory libel there under section 73 of the 2009 Act. [Commencement](https://www.legislation.gov.uk/ukpga/1996/31/section/19/enacted/data.xml) · [2009 repeal schedule](https://www.legislation.gov.uk/ukpga/2009/25/schedule/23/part/2/enacted/data.xml) · [Scottish repeal](https://www.legislation.gov.uk/asp/2010/13/schedule/7/paragraph/64/enacted/data.xml) · [Scottish appointment](https://www.legislation.gov.uk/ssi/2011/178/made/data.xml) · [Abolition of offences](https://www.legislation.gov.uk/ukpga/2009/25/section/73) · [Lean model](../../../UKLaw/Legislation/CriminalLibel.lean)

**Dissolution of Parliament.** The model checks the whole-Act repeal of the Fixed-term Parliaments Act 2011 on **24 March 2022**, the restoration of relevant former prerogative powers, the scope of the bar on judicial questions, and protection for amendments and repeals made by the 2011 Act's Schedule. It checks the dates around the omission of paragraphs 27–31 of the 2022 Act's Schedule on **29 August 2023**. The complete captured changes feed lists 41 commencement records and two omission records, including the heading before paragraph 27. The 2024 Parliament first met on 9 July 2024. The fifth-anniversary rule gives the beginning of **9 July 2029** if dissolution has not occurred earlier. [2022 Act](https://www.legislation.gov.uk/ukpga/2022/11/enacted) · [2023 Act](https://www.legislation.gov.uk/ukpga/2023/28/enacted) · [First sitting in Hansard](https://hansard.parliament.uk/Commons/2024-07-09/debates/A2DFC339-91FC-45F9-B71D-D2D4C78DFB7F/HouseOfCommons) · [Lean model](../../../UKLaw/Legislation/Dissolution.lean)

The period model uses the reviewed enactment and commencement dates, repeal authorities, territory, and the date through which sources were checked. Its result concerns general legal operation. The application of a former rule to an earlier matter can depend on a saving. The national inventory of all provisions in force remains open. [Source replay for the worked examples](legal-examples.json) · [Period model](../../../UKLaw/Interpretation/ProvisionForce.lean)

## Replay

Run from the repository root with the archived official XML identified by the receipts.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.provision_force_examples
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.provision_versions \
  --expect results/2026-12-11/provision-versions/coverage.json \
  --output .audit-cache/provision-versions-2026-12-11/replay
```
