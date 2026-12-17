# Brexit commencement clauses

The audit took all 502 exit-day and implementation-period matches from the [instrument commencement inventory](../instrument-commencement/REPORT.md). It added four readings from official instruments, giving **506 readings across 505 instruments**. The clauses include whole-instrument starts, starts confined to a specified part or purpose, and original dates later removed by amendment.

| Result | Readings |
| --- | ---: |
| Timing established for the captured clause and its stated scope | 500 |
| Exit day appeared only in the title | 3 |
| Timing needs further interpretation of the original wording | 3 |

Of the 500 timing readings, 485 use **31 December 2020**, including clauses that distinguish 11 pm from immediately before or after it. The ledger records 65 qualifications or defined partial scopes. Original official XML resolved 19 readings that the bulk text had left unresolved or attributed uncertainly. Continuing force and territorial application require their own evidence. [Reading ledger](readings.jsonl.gz) · [Coverage](coverage.json)

## What changed legally

- **The statutory event moved.** Three 2019 instruments amended the definition of exit day. Each took effect immediately after it was made and ahead of the date it replaced. The April amendment took effect before either date in the earlier conditional definition. The final definition placed exit at 11 pm on 31 January 2020. The Withdrawal Agreement Act shifted qualifying subordinate commencement clauses to the corresponding time around 11 pm on 31 December 2020. The proof preserves the different boundary for a clause that names the calendar day before the day containing exit. That reading gives 30 January 2020 for regulation 1 of S.I. 2019/1104. [Definition history](https://www.legislation.gov.uk/uksi/2019/1423/regulation/2/made) · [Deferral](https://www.legislation.gov.uk/ukpga/2020/1/schedule/5/paragraph/1/2026-12-11) · [Implementation period](https://www.legislation.gov.uk/ukpga/2020/1/section/39/2026-12-11) · [Calendar-day clause](https://www.legislation.gov.uk/uksi/2019/1104/regulation/1/made)
- **Eight instruments disapplied the deferral.** We matched their original wording to the statutory annotations and the 207 captured effects on the Withdrawal Agreement Act. Six made the exception for their own provisions. The Welsh elections exception preserved the exit-day start for the 2019 instrument. The VAT order appointed exit day only for regulation 4(1), regulation 4(2), and regulation 2 insofar as it relates to those two paragraphs. [Welsh election exception](https://www.legislation.gov.uk/wsi/2020/93/regulation/2/made) · [VAT appointment](https://www.legislation.gov.uk/uksi/2020/87/regulation/2/made) · [VAT exception](https://www.legislation.gov.uk/uksi/2020/87/regulation/3/made)
- **A later date can control.** The Food and Drink Regulations were laid on 22 December 2020. Their clause uses the later of implementation-period completion and the 21st day after laying. The latter is 12 January 2021. Three 2019 laying-based clauses reach the December 2020 event because their waiting periods had already elapsed. [Food and Drink Regulations, reg. 1](https://www.legislation.gov.uk/uksi/2020/1627/made)
- **One planned stage never began.** The original Welsh Seed Potatoes Regulations would have delayed regulations 3 and 4 until the anniversary of the day containing the relevant event. The model calculates 31 December 2021 from the original clause and the deferral. The 2020 amending instrument omitted the delay and both provisions immediately before the implementation period ended on 31 December 2020. The model checks that ordering and the ledger retains the earlier commencement entries from the captured official feed. [Original clause](https://www.legislation.gov.uk/wsi/2019/738/regulation/1/made) · [Amending instrument](https://www.legislation.gov.uk/wsi/2020/1573/made) · [Dated edition](https://www.legislation.gov.uk/wsi/2019/738/2026-12-11)

## Publication findings

Three numbered provision links in the dated XML annotations to Schedule 5 paragraph 1 point to S.I. 2020/93 regulation 1(2). The notes name S.I. 2020/61, S.I. 2020/90 and S.I. 2020/104 (W. 17), respectively. The original XML establishes regulation 1(2) in each of those three instruments as the provision that disapplies the deferral. The notes' document citations and their provision-link targets are both preserved in the receipts. These are editorial link findings. [Official annotations](https://www.legislation.gov.uk/ukpga/2020/1/schedule/5/paragraph/1/2026-12-11/data.xml) · [Original Immigration Regulations](https://www.legislation.gov.uk/uksi/2020/61/regulation/1/made) · [Original financing regulations](https://www.legislation.gov.uk/uksi/2020/90/regulation/1/made) · [Original Welsh payments regulations](https://www.legislation.gov.uk/wsi/2020/104/regulation/1/made)

Three original commencement clauses still require review. The captured texts contain “exit day 2019”, “made be cited”, and a repeated “come into force”. The audit records the wording and leaves the operative readings open. [Northern Ireland court rules](https://www.legislation.gov.uk/nisr/2019/238/rule/1/made) · [Horizon 2020 regulations](https://www.legislation.gov.uk/uksi/2019/21/pdfs/uksi_20190021_en.pdf#page=1) · [European qualifications regulations](https://www.legislation.gov.uk/uksi/2020/1394/regulation/1/made)

## Evidence and replay

The model uses a making or laying day where the original metadata and printed date agree. For earlier numbered series it can use the end of the registration year as an upper bound on making. The proof treats the source series and the identified statutory scope as inputs. Where a clause has a qualified start, such as a separate registration trigger in a Crown dependency, the audit records the qualification with the main clause. Each timing result concerns the captured wording. A corpus-wide check for later amendments to every individual clause remains open. [UK registration rule](https://www.legislation.gov.uk/uksi/1948/1/regulation/3/2019-12-31) · [Scottish registration rule](https://www.legislation.gov.uk/ssi/2011/195/regulation/3/2019-12-31) · [Northern Ireland registration](https://www.legislation.gov.uk/nisi/1979/1573/2019-12-31)

The replay checks the hashes of the saved ledger and source receipts, rebuilds the distinct Lean inputs, and checks their results and proof hashes. [Lean model](../../../UKLaw/Legislation/ExitDayInstrumentStarts.lean) · [Authority passages](authorities.json) · [Official XML hashes](sources.json)

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.exit_day_audit --replay
```

Official legislation sources are from The National Archives. Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
