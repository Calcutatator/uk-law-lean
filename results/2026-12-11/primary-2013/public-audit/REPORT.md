# A missing word and a preserved rule in the Public Audit (Wales) Act 2013

The English text of Schedule 3 paragraph 13(3) says **“with respect that person and that sum”**. The preposition “to” is missing after “respect”. The omission occurs on printed page 40 in both the [English PDF, page 43](https://www.legislation.gov.uk/anaw/2013/3/pdfs/anaw_20130003_en.pdf#page=43) and the [bilingual PDF, page 88](https://www.legislation.gov.uk/anaw/2013/3/pdfs/anaw_20130003_mi.pdf#page=88). It also appears in the [11 December 2026 text](https://www.legislation.gov.uk/anaw/2013/3/schedule/3/paragraph/13/2026-12-11). The [Welsh counterpart, printed page 40, PDF page 43](https://www.legislation.gov.uk/anaw/2013/3/pdfs/anaw_20130003_we.pdf#page=43) uses “o ran y person hwnnw a’r swm hwnnw”. The register counts one English wording defect.

## Why the old reference remains

The paragraph expressly preserves an earlier rule for particular payments. The two dates follow from [the commencement order](https://www.legislation.gov.uk/wsi/2013/1466/made) and its [Welsh text](https://www.legislation.gov.uk/wsi/2013/1466/made/welsh).

| Date | What changed |
| --- | --- |
| 4 July 2013 | Article 2(w)(ii) brought Schedule 3 paragraph 13 into force. Article 2(x) applied the omission in Schedule 4 paragraph 79(2) solely to paragraph 12 of Schedule 8 to the 2006 Act. |
| 1 April 2014 | Article 3(1) brought the remaining provisions into force, including section 2 and the omission of paragraph 9. Compare [the old text on 31 March](https://www.legislation.gov.uk/ukpga/2006/32/schedule/8/paragraph/9/2014-03-31) and [the omission on 1 April](https://www.legislation.gov.uk/ukpga/2006/32/schedule/8/paragraph/9/2014-04-01). |

After the omission, the saving requires a sum payable by a former Auditor General appointed before section 2 began. That same sum must have qualified for a charge on the Welsh Consolidated Fund under the previous rule. The model accepts those facts as inputs. It leaves the result open where the evidence is insufficient. It makes no finding about an actual payment, alternative routes to indemnity or the legal consequence of the missing word.

[Lean model](../../../../UKLaw/Legislation/WelshPublicAudit2013.lean) · [28 checked examples](Checked.lean) · [Evidence and hashes](sources.json) · [Reader](../../../../audit/welsh_public_audit_2013.py)

The reader checks the addressed XML paragraph in both languages in the enacted, first-day and audit editions, plus the English repeal-day text. It checks all four print appearances, the order in both languages, the complete 404-entry Act changes search, the empty order changes search and the old law before and after the omission. Lean checks the encoded conditions and dates. The diagnosis of a missing English word is an editorial assessment.

## Offline replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_public_audit_2013 \
  --expect results/2026-12-11/primary-2013/public-audit/sources.json \
  --output .audit-cache/replay-public-audit-2013
```
