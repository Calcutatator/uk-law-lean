# UK Supreme Court catalogue verification

The 11 December 2026 capture reconciles **1,620 public case dockets** with the count on the Supreme Court's All Cases page. The publisher marks **1,246** dockets “Judgment given.” The captured catalogue contains **1,031 distinct neutral citations** among its cases. Lean checks the docket identities, the status counts, the distinct citations and the relationship between the sitemap's case and judgment pages. [Official case catalogue](https://supremecourt.uk/cases) · [Court sitemap](https://supremecourt.uk/sitemap.xml) · [Lean certificate](Catalogue.lean)

| Check | Result |
| --- | ---: |
| Case pages matched to their printed docket IDs | 1,620 |
| Dockets labelled “Judgment given” | 1,246 |
| Dockets with another stated status | 373 |
| Dockets with no displayed status label | 1 |
| Distinct neutral citations | 1,031 |
| Neutral citations appearing on more than one docket | 164 |
| Dockets listing more than one neutral citation | 32 |
| Court judgment HTML routes listed in the sitemap | 166 |
| Distinct court-hosted judgment PDF URLs on the docket pages | 1,094 |

Every docket marked “Judgment given” contains a judgment date, a neutral citation and either a court PDF link or a listed judgment HTML page. The inventory preserves the original citation labels, the dates, the separate permission decisions, the link URLs and the byte hash of each docket page. The case page for UKSC/2025/0083 omits the headline status and separately records that permission was refused on 3 July 2025. [Catalogue with source receipts](catalogue.json) · [UKSC/2025/0083](https://supremecourt.uk/cases/uksc-2025-0083)

This census establishes coverage of the publisher's listed dockets at the time of capture. Written judgments, controlling propositions, and historical or lower-court decisions need their own coverage and proof receipts. The court's site supplies the captured metadata. Its terms identify the Open Government Licence for Crown material. [Court terms](https://www.supremecourt.uk/about/terms-and-conditions) · [Sources by jurisdiction](../../../research/semantic-corpus-sources.md)

## Replay

The offline checker uses the captured sitemap, All Cases page and 1,620 HTML docket pages in `.audit-cache/uksc-catalogue`. It verifies the recorded metadata against those bytes and regenerates the same Lean inputs. The certificate uses the recorded docket and citation values. Collection and HTML extraction are checked separately from Lean's catalogue calculations.

```bash
uv run --python 3.12 python -m audit.uksc_catalogue --check
lake build
lake env lean results/2026-12-11/supreme-court-catalogue/Catalogue.lean
```
