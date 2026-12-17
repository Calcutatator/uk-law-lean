# Legal rules from two 2026 Acts

The models use the original amendments, the later editions of the receiving provisions and the instruments that govern their operation. The source receipt checks the printed words against 13 official XML captures. Lean checks the consequences of the encoded rules for the facts supplied in each example. [Source receipt](source-receipt.json)

## Unauthorised entry to football matches

The Act extends to England and Wales and came into force on **22 March 2026**. Section 1 inserted section 1A into the Football (Offences) Act 1991. The model checks entry and attempted entry to attend a designated match, the absence of an eligible ticket at the time, the defence of lawful authority or excuse, and the separate defence involving a normal spectator entrance and reasonable belief about the ticket. A match ticket can be physical or electronic. [2026 Act](https://www.legislation.gov.uk/ukpga/2026/1/enacted) · [Commencement order](https://www.legislation.gov.uk/uksi/2026/288/regulation/2/made) · [Section 1A](https://www.legislation.gov.uk/ukpga/1991/19/section/1A/2026-12-11)

The match designation checks both teams against the seven named leagues, including full and associate membership, and considers foreign home grounds and representative teams. The FA Cup route excludes preliminary and qualifying rounds. A match in a qualifying round can still qualify through one of its teams. The banning-order model checks the separate conviction and disposal requirements, as well as the court’s duty to give reasons in open court when it applies the injustice exception. [Designation order](https://www.legislation.gov.uk/uksi/2004/2410/article/3/2026-12-11) · [2025 amendment](https://www.legislation.gov.uk/uksi/2025/876/made) · [Relevant offences](https://www.legislation.gov.uk/ukpga/1989/37/schedule/1/2026-12-11) · [Banning order rule](https://www.legislation.gov.uk/ukpga/1989/37/section/14A/2026-12-11) · [Lean model](../../../UKLaw/Legislation/FootballEntry.lean)

## Medical membership of the Welsh tribunal

From **22 January 2026**, a fully registered person under the Medical Act 1983 meets the medical registration definition for membership of the Mental Health Review Tribunal for Wales regardless of whether they hold a licence to practise. The absence of that licence before commencement leaves the validity of the appointment or membership during the period unaffected on that ground. The model checks the licence rule and the requirement for appointment by the Lord Chancellor. Other facts about an individual appointment require their own evidence. [2026 Act](https://www.legislation.gov.uk/asc/2026/1/enacted) · [Amended membership rule](https://www.legislation.gov.uk/ukpga/1983/20/schedule/2/paragraph/1/2026-12-11)

The Welsh Ministers must review the President of Welsh Tribunals’ training arrangements for medical members without a licence to practise. They must publish their report by **22 January 2027**. The Lean model checks the deadline and distinguishes evidence that a report was published on time, published late or still unpublished after the deadline. The audit has no finding on publication of the report itself. [Review duty](https://www.legislation.gov.uk/asc/2026/1/section/2) · [Training arrangements](https://www.legislation.gov.uk/ukpga/2017/4/section/60/2026-12-11) · [Lean model](../../../UKLaw/Legislation/WelshTribunalMembership.lean)

## Replay

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.entry_and_tribunal \
  --expect results/2026-12-11/primary-substantive/source-receipt.json \
  --output .audit-cache/primary-substantive-replay.json
```
