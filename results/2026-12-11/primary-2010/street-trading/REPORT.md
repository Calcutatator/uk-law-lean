# Bournemouth and Manchester street trading

**Both section 3 conditions remain open on 11 December 2026.** There is positive evidence of historical adoption by both councils. The material reviewed does not supply the operative resolutions, the specified Schedule 4 dates and a reliable history of continued force. It also supplies no basis to declare either resolution revoked.

## Three different dates

1. The [Bournemouth Borough Council Act](https://www.legislation.gov.uk/ukla/2010/2/enacted) and [Manchester City Council Act](https://www.legislation.gov.uk/ukla/2010/3/enacted) both received Royal Assent on 8 April 2010. The enacted texts contain no express commencement rule. [Interpretation Act 1978 section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2010-04-08) supplies the start of that day. Both preambles refer to existing street trading powers. The captured affected-legislation searches returned zero indexed effects against either local Act. That search cannot detect a council rescinding a resolution.
2. [Section 3 of the 1982 Act](https://www.legislation.gov.uk/ukpga/1982/30/section/3) lets a district council adopt Schedule 4 and specify its start day. The 1982 provision matches in the 2010 and review editions. Each local Act applies while a qualifying council resolution remains in force. A resolution's adoption date alone cannot establish the date specified for Schedule 4.
3. [Schedule 4 paragraph 2](https://www.legislation.gov.uk/ukpga/1982/30/schedule/4/2010-04-08) separately governs designating individual streets. A street designation or an individual consent cannot substitute for the district adoption resolution. The Schedule's editorial notes identify both local Acts from 8 April 2010. Those annotations do not establish later council decisions.

## What public records support

- The Parliament-hosted [Bournemouth Bill memorandum](https://publications.parliament.uk/pa/cm200809/cmprbill/001/09001x--.htm) and [Manchester Bill memorandum](https://publications.parliament.uk/pa/cm200809/cmprbill/002/09002x--.htm) each report that the promoting council had adopted the regime.
- Manchester's [Licensing and Appeals Committee report of 28 November 2011](https://www.manchester.gov.uk/egov_downloads/Full_Street_Trader_report.pdf#page=12), appendix 1 paragraph 2.1, dates its adoption to **28 November 1989**. The report describes a system then being administered. [Later applicant guidance](https://www.manchester.gov.uk/download/downloads/id/29048/street_trading_licences_and_consents_%E2%80%93_guidance_notes_for_applicants.pdf#page=5) also refers to Schedule 4.
- [BCP Council's trading page](https://www.bcpcouncil.gov.uk/business/licences-and-permits/street-trading-permission-licence-and-pedlary) describes consent requirements across Bournemouth, Christchurch and Poole. It does not show that the Bournemouth local Act extended across all three areas.

These additional web observations provide leads and corroboration. The parliamentary and Manchester documents returned HTTP 403 to the local download client. Search excerpts and the browser-readable committee report support the references above. They are outside the hashed legislation replay. The model enters no invented effective day and assumes no complete council register.

## What the merger changes

[SI 2018/648 articles 3 and 4](https://www.legislation.gov.uk/uksi/2018/648/made) established Bournemouth, Christchurch and Poole Council and dissolved Bournemouth Borough Council on **1 April 2019**. The order itself commenced on 26 May 2018. [SI 2008/2867 regulation 3(3)–(6)](https://www.legislation.gov.uk/uksi/2008/2867/regulation/3/2019-04-01) substitutes the successor name and preserves the area of application immediately before reorganisation. Where a provision applied solely by reason of a predecessor resolution, paragraph (5)(a) treats that resolution as passed by the successor for the corresponding area.

For example, given a valid Bournemouth adoption resolution supporting Schedule 4 immediately before reorganisation, the general rule can carry that resolution forward in the former area. It supplies no automatic extension into Christchurch or Poole. The model requires evidence of the pre-merger position, absence of displacement and continued force on the question date. Other routes to adoption and later changes of area need separate evidence.

The reader matches all 13 regulation 3 passages between 1 April 2019 and the review date. The changes search returned 126 effects against the regulations. The [2009 exclusion](https://www.legislation.gov.uk/uksi/2009/486/regulation/3/made) concerns regulation 4 and council categorisation. The [2026 saving](https://www.legislation.gov.uk/uksi/2026/169/regulation/4/made) concerns plan making. Neither supplies a council resolution or a sunset for these local Acts.

## Formal boundary and replay

[The Lean model](../../../../UKLaw/Legislation/StreetTrading2010.lean) checks a qualifying resolution, Schedule 4 timing and the local section 4(2) definition for services supplied or offered in a street for gain or reward, subject to the exclusion test. It does not determine individual licensing, enforcement or other enactments. The positive examples are synthetic. Six general proofs include the fact that an incomplete list cannot establish absence of a qualifying resolution. Both review outcomes remain unverified.

[The reader](../../../../audit/street_trading_2010.py) processes statutory text outside Lean. [capture.json](capture.json) pins 16 official XML and feed inputs. [sources.json](sources.json) records the findings and model hashes. [Checked.lean](Checked.lean) contains 36 kernel checks. With the pinned cache and project toolchain installed, the recorded replay produced identical bytes.

```sh
d=results/2026-12-11/primary-2010/street-trading
t=$(mktemp -d)
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.street_trading_2010 --output "$t" --expect "$d/sources.json"
cmp "$t/sources.json" "$d/sources.json"
cmp "$t/Checked.lean" "$d/Checked.lean"
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m unittest tests.test_street_trading_2010
```
