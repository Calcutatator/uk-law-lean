# Third-party contract rights in England, Wales and Northern Ireland

The audit compares the original and 11 December 2026 editions of the Contracts (Rights of Third Parties) Act 1999, checks all seven entries in the Act's changes feed and presents nine groups of Lean proofs. The Act commenced on 11 November 1999. It applies to contracts made from 11 May 2000 and to earlier contracts made on or after assent that expressly provide for the Act to apply. The model takes the governing law as an input. [Original Act](https://www.legislation.gov.uk/ukpga/1999/31/enacted) · [Dated Act](https://www.legislation.gov.uk/ukpga/1999/31/2026-12-11) · [Source receipt](sources.json) · [Lean cases](ThirdPartyRightsCases.lean)

The worked cases cover express and presumed rights to enforce, exclusions, variation by consent or reliance, court dispensation, remedies, defences, limitation and arbitration. The partnership exclusion came into force on 6 April 2001 in England and Wales and 13 September 2004 in Northern Ireland. The two versions of subsection 6(2A) reflect those territorial insertions. The audit verifies the Northern Ireland limitation provisions and the change to a single county court in England and Wales from 22 April 2014. [England and Wales partnership regulations](https://www.legislation.gov.uk/uksi/2001/1090/made) · [Northern Ireland partnership regulations](https://www.legislation.gov.uk/nisr/2004/307/made) · [Courts commencement order](https://www.legislation.gov.uk/uksi/2014/954/article/2/made) · [Model](../../../UKLaw/Legislation/ThirdPartyRights1999.lean)

The *PCS* example uses the Supreme Court's treatment of a union seeking to enforce an employment term against the employer. It checks the presumption in favour of an identified beneficiary and the role of a positive common intention to exclude enforcement. *Kingdom of Spain* supplies a separate example of a claimant accepting the arbitration condition attached to the contractual right it asserts. The Court drew an analogy to section 8(1). The source receipt pins the passages for both readings. [*PCS*, paragraphs 98, 112 and 119](https://www.supremecourt.uk/cases/judgments/uksc-2023-0076) · [*Kingdom of Spain*, paragraphs 64–65](https://www.supremecourt.uk/cases/judgments/uksc-2025-0034)

## Confirmed reference defect

Section 9(1) still refers to Northern Ireland modifications in subsections **(2) and (3)**. Schedule 1 paragraph 179(3) of S.I. 2009/1941 omitted subsection (2) from **1 October 2009**, when the same instrument amended section 6(2) to refer to section 33 of the Companies Act 2006. Section 9(3) continues to substitute the Northern Ireland limitation rule. Lean checks the missing target against the subsection list from the dated text. [Dated section 9](https://www.legislation.gov.uk/ukpga/1999/31/section/9/2026-12-11) · [Amending instrument, PDF page 69](https://www.legislation.gov.uk/uksi/2009/1941/pdfs/uksi_20091941_en.pdf#page=69)

The dated XML also joins **“exercisable”** and **“in”** in section 2(7). The amending Act inserts a new phrase after “exercisable”. The official edition's lost space is a publication discrepancy. [Dated section 2 XML](https://www.legislation.gov.uk/ukpga/1999/31/section/2/2026-12-11/data.xml) · [Amending paragraph](https://www.legislation.gov.uk/ukpga/2013/22/schedule/9/paragraph/71/enacted)

The rail amendment's changes entry gives 26 July 2005 subject to regulation 1. The regulation requires a date specified in the London, Edinburgh and Belfast Gazettes. The receipt leaves that date open. [Rail regulations](https://www.legislation.gov.uk/uksi/2005/2092/regulation/1/made)

## Replay

Run from the repository root with the archived XML and the two judgment PDFs present in the audit cache.

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.third_party_rights_1999 \
  --expect results/2026-12-11/contract-third-party-rights/sources.json \
  --output .audit-cache/primary-cohorts/contracts-third-parties/replay
```
