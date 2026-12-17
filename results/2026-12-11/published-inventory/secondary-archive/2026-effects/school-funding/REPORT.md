# Welsh school funding and the 2027 replacement

On the legislation published by **11 December 2026**, one paragraph of the first instrument had started. Its remaining provisions were scheduled for **1 February 2027**. The second instrument is due to revoke the first on **31 January 2027**, subject to its application clause. Lean checks the sequence on those dates and the financial-year conditions separately. Later legislation could change the schedule. [Source receipts](sources.json) · [Lean model](../../../../../../UKLaw/Legislation/WelshSchoolFunding.lean) · [35 checks](Checked.lean)

## Why the first instrument cannot be treated as wholly uncommenced

[W.S.I. 2026/66, regulation 1(2)](https://www.legislation.gov.uk/wsi/2026/66/pdfs/wsi_20260066_mi.pdf#page=63) gives regulation 2(2) an early start on 1 April 2026. A comparison of the [31 March](https://www.legislation.gov.uk/wsi/2010/824/2026-03-31/data.xml) and [1 April](https://www.legislation.gov.uk/wsi/2010/824/2026-04-01/data.xml) editions of the 2010 regulations finds four changed addresses. Regulation 3(1) adds definitions, regulations 13(2)(a) and 19(2)(a) replace the grant reference and Schedule 1 paragraph 20(w) adds the Commission. All four changes remain in the [11 December edition](https://www.legislation.gov.uk/wsi/2010/824/2026-12-11/data.xml).

The [Welsh Government memorandum, paragraph 1.2](https://laiddocuments.senedd.wales/sub-ld17934-em-en.pdf#page=2) describes the early amendments. Regulation 1(3) sets a financial-year threshold of 1 April 2027 without expressly excepting regulation 2(2). The model leaves practical application to 2026–27 open. Its saving for any established earlier operation assumes the ordinary rule in [Legislation (Wales) Act 2019, sections 32 and 34](https://www.legislation.gov.uk/anaw/2019/4/part/2/crossheading/amendment-repeal-and-revocation-of-legislation) applies without displacement.

[W.S.I. 2026/111, regulation 2 and Schedule 1](https://www.legislation.gov.uk/wsi/2026/111/made) list eight revocations. Four cover entire instruments, including the 2010 and first 2026 regulations. Four cover specified provisions only. Both language versions agree on all eight numbers and the division between full and partial revocations. The feed for No. 66 contains 200 ordinary commencement entries, one early entry and one revocation expressly qualified by regulation 1(3). The search for incoming effects on No. 111 returned none. The 200 start entries cannot establish later operation independently of the revocation.

## First funding year under the new text

Regulation 3 and [Education Act 1996, section 579(1)](https://www.legislation.gov.uk/ukpga/1996/56/section/579) give a twelve-month year ending on 31 March. The following examples use the first year beginning 1 April 2027, assuming the published dates hold and the authority falls within scope.

| Provision | Duty and date in the model |
| --- | --- |
| Regulation 5(1) | Determine the schools budget and notify the Welsh Ministers and all relevant governing bodies by **14 February 2027**. |
| Regulation 9 | Determine school shares and notify governing bodies by **31 March 2027**. Include an explanation and non-binding estimates for the next two periods. |
| Regulations 37 and 38 | Email the outturn statement to the Welsh Ministers using notified software and make it freely available on the authority's public website **before 31 July 2028**. Under the literal date test, sending or posting it on 31 July is late. |

The introductory summary of the [Welsh Government guidance](https://www.gov.wales/guidance-local-authorities-school-funding-budget-statements-and-outturn-statements-no-2-wales) uses an inclusive deadline. Its detailed section uses the earlier cutoff, as do the [English print, PDF p. 86](https://www.legislation.gov.uk/wsi/2026/111/pdfs/wsi_20260111_mi.pdf#page=86) and [Welsh print, PDF p. 30](https://www.legislation.gov.uk/wsi/2026/111/pdfs/wsi_20260111_mi.pdf#page=30). These checks concern timing and listed conditions only. They assume the acts concern the relevant period and the stated evidence is accurate.

## Two corrected print passages

The [December correction slip, PDF p. 2](https://www.legislation.gov.uk/wsi/2026/111/pdfs/wsics_20260111_mi_001.pdf#page=2) has a metadata date of 1 December. The slip itself gives only the month.

- In regulation 3(1), the [English print, printed p. 67, PDF p. 69](https://www.legislation.gov.uk/wsi/2026/111/pdfs/wsi_20260111_mi.pdf#page=69) sends both the authority budget and a school's share to section 45A(2). The share belongs under [section 47(1)](https://www.legislation.gov.uk/ukpga/1998/31/section/47). The authority budget stays under [section 45A(2)](https://www.legislation.gov.uk/ukpga/1998/31/section/45A).
- In [Welsh Schedule 4 paragraph 24, printed p. 45, PDF p. 47](https://www.legislation.gov.uk/wsi/2026/111/pdfs/wsi_20260111_mi.pdf#page=47), the second occurrence of the governing body term requires “corff llywodraethu”.

Both corrections appear in the captured [English XML](https://www.legislation.gov.uk/wsi/2026/111/made/data.xml) and [Welsh XML](https://www.legislation.gov.uk/wsi/2026/111/made/welsh/data.xml) at the respective passages. They are outside the register of defects in commenced provisions. The [Senedd discussion, item 5.1](https://record.senedd.wales/Committee/16255) describes further points. This review covers the two corrections identified by the slip.

## Replay

The Python reader checks the official prints, 12 XML sources and the incoming effects ledgers. Lean verifies the selected rules given those readings. Run from the project root with the archived sources.

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_school_funding \
  --expect results/2026-12-11/published-inventory/secondary-archive/2026-effects/school-funding/sources.json \
  --output .audit-cache/secondary-cohort-effects/welsh-school-2026/replay
```
