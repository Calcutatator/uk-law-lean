# Northern Ireland workplace records after revocation

**Audit date 11 December 2026.** A qualifying health surveillance record whose last entry was made on 1 June 2000 can still carry a retention duty on the audit date. The ordinary 40-year period runs from the last entry. Revocation on 28 February 2003 did not restart that period. This is a hypothetical case with the underlying duty and ordinary date rules established, no applicable exemption and no later entries. The sources are [S.R. 2000/120 regulation 11(3)](https://www.legislation.gov.uk/nisr/2000/120/regulation/11/2003-02-27) and [S.R. 2003/34 regulation 18](https://www.legislation.gov.uk/nisr/2003/34/regulation/18?timeline=false).

## How the duty changed

| Date | Authority and checked effect |
| --- | --- |
| 11 April 1991 | [S.R. 1990/374, printed pages 1899, 1903–04, PDF pages 2, 6–7](https://www.legislation.gov.uk/nisr/1990/374/pdfs/nisr_19900374_en.pdf#page=6) imposed 30-year minimum periods for identifiable personal monitoring and health surveillance records. The shorter periods were five years. |
| 15 March 1993 | [S.R. 1993/41 regulation 7, printed page 155, PDF page 3](https://www.legislation.gov.uk/nisr/1993/41/pdfs/nisr_19930041_en.pdf#page=3) changed 30 to 40 years in both regulations 10(3)(a) and 11(3). The model leaves earlier duties that cross this amendment unresolved unless its application to them is established. |
| 30 March 1995 | [S.R. 1995/51 regulation 17(3)–(4), printed pages 556–57, PDF pages 12–13](https://www.legislation.gov.uk/nisr/1995/51/pdfs/nisr_19950051_en.pdf#page=13) revoked the 1990 Regulations and their 1992 and 1993 amendments. The saving preserved how and for how long existing records had to be kept. The Department could approve another place or form. |
| 1 April 1999 | [S.R. 1999/150 regulations 2–3 and Schedule](https://www.legislation.gov.uk/nisr/1999/150/made) transferred this approval function to the Health and Safety Executive for Northern Ireland. Approvals under modified provisions still in force immediately before transfer continued. |
| 1 June 2000 | [S.R. 2000/120 regulation 18](https://www.legislation.gov.uk/nisr/2000/120/regulation/18/made) revoked S.R. 1995/51 and S.R. 1999/36, again preserving existing retention terms. |
| 28 February 2003 | [S.R. 2003/34 regulations 1 and 18](https://www.legislation.gov.uk/nisr/2003/34/body/2003-02-28?timeline=false) revoked S.R. 2000/120 with the same form of saving. The retained wording agrees between the original and the dated 2026 edition. The model reads each successive saving as continuing obligations still required at the transition. |

## Which clock applies

The following table concerns duties created by the named edition. The pre-2003 readings use [the 1995 original, PDF pages 8–9 and 29](https://www.legislation.gov.uk/nisr/1995/51/pdfs/nisr_19950051_en.pdf#page=8) and [the final pre-revocation 2000 text](https://www.legislation.gov.uk/nisr/2000/120/2003-02-27). The right column uses [the 2003 Regulations as revised](https://www.legislation.gov.uk/nisr/2003/34/2026-12-11).

| Record | 1995 and 2000 | 2003 |
| --- | --- | --- |
| Examination, test and resulting repair record or suitable summary | At least five years from making | Same |
| Monitoring record or suitable summary | At least 40 years for identifiable personal exposure, otherwise at least five. No express start in regulation 10(3) | Same periods from the last entry under regulation 10(5) |
| Health surveillance record or copy in suitable form | At least 40 years from last entry | Same |
| Employee list | At least 10 years after last known exposure, or 40 years for the cases in paragraph 11(3) | List or copy in suitable form for at least 40 years from last entry |

The earlier monitoring rule does not specify the starting event. The model returns an unresolved date even if a last entry is supplied. Under the 2003 rule the last-entry phrase follows both lettered alternatives in the XML. For a saved employee list, classification as a record or register is an explicit premise.

## What the sources establish

The [1990 changes feed](https://www.legislation.gov.uk/changes/affected/nisr/1990/374/data.feed?results-count=100) returned zero entries despite the 1993 amendment. The [1995 chronological table](https://www.legislation.gov.uk/changes/chron-tables/ni/73) records revocation with savings, while the [1995 changes feed](https://www.legislation.gov.uk/changes/affected/nisr/1995/51/data.feed?results-count=100) lists 19 entries without that whole revocation. Across the five checked historical registrations from 1990, 1992, 1993, 1995 and 1999, the annual tables and the revoking instruments supply whole revocations absent from the returned feeds. These are limits on feed coverage. They add no errors to the count of defective operative wording.

The checker reads every page of eight incoming changes searches, including 53 entries for S.R. 2000/120 and 102 for S.R. 2003/34. The former links the revoking paragraph and saving paragraph separately. The checker compares the operative record clauses in each original against the 27 February 2003 and 11 December 2026 editions respectively. Four earlier prints were checked visually. The 1993 scan reads 10(3)(a) on paper, while the text layer substitutes a capital O in 10. The receipt pins the print and exact pages.

## Limits of the proof

The model starts with evidence that the specified employer originally owed the duty for this record. Territorial scope, factual exposure, exemptions and any later displacement remain inputs. It does not decide the legality of destroying records, the validity of an approval after a further revocation, every obligation before April 1991 or every parallel source of duties.

The ordinary calculation assumes the application of [section 39 of the Interpretation Act (Northern Ireland) 1954](https://www.legislation.gov.uk/apni/1954/33/section/39), with a calendar year measured from an excluded reference day. The relevant enabling provisions include [article 2 of the 1978 Order](https://www.legislation.gov.uk/nisi/1978/1039/article/2) and [Schedule 3 paragraph 15](https://www.legislation.gov.uk/nisi/1978/1039/schedule/3/paragraph/15). The dated texts for those two statutes establish the 2026 wording. Historical applicability is a premise. The calculation does not resolve any Sunday or public holiday extension, a missing anniversary, or entries spanning different editions. A projected ordinary anniversary is arithmetic under these assumptions. Queries beyond the audit day require fresh evidence.

## Replay

[Captured sources](capture.json) include the official URLs and hashes. [Evidence](sources.json) records the source passages, changes checks and proof hashes. [Checked.lean](Checked.lean) contains 32 kernel-checked examples, including 21 checks of duration, event and manner. The [Lean model](../../../../../../UKLaw/Legislation/NorthernIrelandRecordkeeping.lean) proves that a qualifying record from the 2000 regime keeps those terms after the 2003 revocation. [The Python checker](../../../../../../audit/ni_recordkeeping.py) binds the readings to publication evidence. Interpretation of the source wording and extraction of the data remain outside the Lean kernel.

From the repository root, run the following command. The first run with an empty source cache can use `--download` to retrieve missing official files. A changed official response fails the pinned comparison.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_recordkeeping \
  --expect results/2026-12-11/published-inventory/secondary-archive/ni-all-chronological-tables/recordkeeping/sources.json \
  --output .audit-cache/ni-chronological-tables/recordkeeping-review/replay
```
