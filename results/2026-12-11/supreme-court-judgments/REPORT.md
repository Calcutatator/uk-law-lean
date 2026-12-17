# Supreme Court judgment editions and citations

The audit obtained and read all **1,260 court-hosted publications** in the [dated case catalogue](../supreme-court-catalogue/REPORT.md). These comprise 1,094 PDF URLs and 166 HTML URLs. Lean reconciles the headings in these files with **1,030 of the 1,031** neutral citations in the catalogue. Some files contain two judgments with separate cover pages. The replay records the page of each heading and tracks PDF and HTML copies as separate editions. [Lean certificate](Judgments.lean) · [Coverage receipt](coverage.json) · [Source index](publications.jsonl)

The remaining citation is *McGraddie* (Costs), [2015] UKSC 1. Its docket's PDF link serves the main appeal, [2013] UKSC 58. The costs decision and its citation were checked separately against the published costs summary and the archived judgment. The live legacy PDF URL redirects to the case listings. [Docket](https://supremecourt.uk/cases/uksc-2012-0112) · [Linked PDF](https://supremecourt.uk/uploads/uksc_2012_0112_judgment_aaf8e5ed73.pdf) · [Court costs summary](https://supremecourt.uk/uploads/uksc_2012_0112_press_summary_costs_c44bb67f37.pdf#page=3) · [Costs judgment](https://www.bailii.org/uk/cases/UKSC/2015/1.html)

## Confirmed citation errors in judgments

The checker found four distinct printed UKSC citations absent from the dated catalogue. The citing passages and the original decisions confirm each mismatch. The same wording in reissued or linked copies counts once. [Reviewed citation receipts](reviewed-citations.json)

| Citing judgment | Printed citation | Correct citation |
| --- | --- | --- |
| [2011] UKSC 51, para. 169 | [2001] UKSC 39 | [2011] UKSC 39, *Lucasfilm v Ainsworth*. [Citing PDF](https://supremecourt.uk/uploads/uksc_2010_0047_judgment_1b5c97f73a.pdf#page=55) · [Original decision](https://supremecourt.uk/uploads/uksc_2010_0015_judgment_09459d4603.pdf) |
| [2013] UKSC 10, PDF page 14 | [2009] UKSC 36 | [2009] UKHL 36, *Birmingham City Council v Ali* and *Moran v Manchester City Council*. [Citing PDF](https://supremecourt.uk/uploads/uksc_2011_0117_judgment_2a710534a2.pdf#page=14) · [Original decision](https://publications.parliament.uk/pa/ld200809/ldjudgmt/jd090701/bham.pdf) |
| [2013] UKSC 41, para. 121 | [2008] UKSC 50 | [2008] UKHL 50, *Van Colle* and *Smith*. [Citing PDF](https://supremecourt.uk/uploads/uksc_2012_0249_judgment_82a6f8ffb6.pdf#page=45) · [Original decision](https://publications.parliament.uk/pa/ld200708/ldjudgmt/jd080730/vanco.pdf) |
| [2018] UKSC 11, PDF page 53 | [2031] UKSC 63 | [2013] UKSC 63, *Chester*. [Citing PDF](https://supremecourt.uk/uploads/uksc_2015_0166_judgment_91e5024a80.pdf#page=53) · [Original decision](https://supremecourt.uk/uploads/uksc_2012_0151_judgment_ded373f961.pdf) |

## Links into other judgments and legislation

The extracted text contains **14,979 occurrences of the supported neutral citation formats** across the archived editions. Lean checks the catalogue lookups for the UKSC occurrences, of which **4,205** resolve. The index also records **12,532 normalized title matches** to **1,179 legislative registrations** from the project's captured official catalogues. Each link has a physical PDF page or an HTML text-block location. PDF cover pages and repeat editions can contribute further occurrences of the same citation. [Indexed occurrences](publications.jsonl) · [Legislation source inventory](../published-inventory/historical/REPORT.md)

The source locations support review of which proposition a court treated as authoritative and which version of legislation it applied. Those questions require the judgment and statutory context, including whether the text quotes another court or a party. The [statutory construction models](../statutory-construction/REPORT.md) show how reviewed passages can supply facts for Lean.

## Replay

The replay checks the source index and its Lean representation using the files in `.audit-cache/uksc-judgments`. The index stores the hash of each edition and the hash of the docket catalogue. The four reviewed citation errors include links to the original decisions. Replay checks the printed passages and confirms target headings where the target is present in the court corpus. [Supreme Court terms](https://www.supremecourt.uk/about/terms-and-conditions)

```bash
uv run --python 3.12 python -m audit.uksc_judgments --check
lake build
lake env lean results/2026-12-11/supreme-court-judgments/Judgments.lean
```
