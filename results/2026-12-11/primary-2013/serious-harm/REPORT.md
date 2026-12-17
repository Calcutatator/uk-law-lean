# Defamation Act 2013, section 1 and Lachaux

**The Supreme Court upheld the serious-harm finding but rejected the Court of Appeal's reasoning.** Lean checks that distinction against an explicit record of the preliminary issue. The finding depends on the court's assessment of the evidence. Supplying the same four considerations without that finding leaves the model's answer unresolved. See [Lachaux v Independent Print Ltd [2019] UKSC 27, paragraphs 20–26](https://supremecourt.uk/uploads/uksc_2017_0175_judgment_ef9c70c2a0.pdf#page=12).

## What the statute covers

[Section 1 as enacted](https://www.legislation.gov.uk/ukpga/2013/26/section/1/enacted) matches the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2013/26/section/1/2026-12-11) after whitespace normalization. Its extent is England and Wales. The original [section 17](https://www.legislation.gov.uk/ukpga/2013/26/section/17/enacted) listed limited Scottish extensions that excluded section 1. Sections 15, 16(4) and 17 commenced at Royal Assent on 25 April 2013. [S.I. 2013/3027, article 2](https://www.legislation.gov.uk/uksi/2013/3027/made) commenced the remaining provisions within its scope on 1 January 2014.

[Section 16(4)](https://www.legislation.gov.uk/ukpga/2013/26/section/16) preserves causes of action accrued before section 1 commenced. The model accepts an accrual date or bounds supplied by the caller. It withholds a finding if the dates are missing, reversed, straddle commencement or go beyond the edition. For these libel proceedings, paragraphs 2 and 18 support using January–February 2014 as the publication interval for that comparison. Filing and later evidence of seriousness are separate. The model does not resolve limitation, republication, conflicts of laws or forum.

The captured incoming feeds contain 32 changes for the Act and none for the order. The only entry directed to section 1 matches the commencement order by provision, date, extent and annotation ID. Eight Scottish changes have prospective stages in the feed, while the dated text records Scottish effects on 8 August 2022. [The section 17 annotations](https://www.legislation.gov.uk/ukpga/2013/26/section/17) show the difference. Neither source puts section 1 in Scotland. The feed snapshots were captured on 12 December 2026.

## What Lean checks

| Question | Treatment |
| --- | --- |
| Can the gravity of the allegation establish serious harm alone? | No. The claimant must establish actual serious reputational harm or probable future serious harm from the publication. Communication to a third party and an assessment grounded in the facts are required. [Paragraphs 12–14](https://supremecourt.uk/uploads/uksc_2017_0175_judgment_ef9c70c2a0.pdf#page=8) and [18](https://supremecourt.uk/uploads/uksc_2017_0175_judgment_ef9c70c2a0.pdf#page=11) |
| What changes for a body trading for profit? | The measure is serious financial loss caused or likely to be caused through the reputational harm. Each loss must have its own causal link. A serious unrelated loss cannot borrow the link of a different minor loss. This branch models the statutory test explained in [paragraph 15](https://supremecourt.uk/uploads/uksc_2017_0175_judgment_ef9c70c2a0.pdf#page=9). The claimant here was an individual. |
| How did the case satisfy the threshold? | The judge drew an inference from publication scale, attention from an identifiable UK reader who knew the claimant, probable reach to others and gravity. The Supreme Court accepted that reasoning. Direct testimony from readers about the effect on them was unnecessary. The factors carry no automatic weights. [Paragraph 21](https://supremecourt.uk/uploads/uksc_2017_0175_judgment_ef9c70c2a0.pdf#page=12) |
| What about earlier publications? | Harm done by other publishers' earlier statements of the same matter cannot change the assessment here. People who did not yet know the claimant may still matter. The appeals were dismissed on the facts. [Paragraphs 23–26](https://supremecourt.uk/uploads/uksc_2017_0175_judgment_ef9c70c2a0.pdf#page=13) |

The authority check separates the legal principle from the disposition. [Mueen-Uddin [2024] UKSC 21](https://supremecourt.uk/cases/judgments/uksc-2022-0135), paragraphs 78–80 and 95, discusses the impact principle and the Dingle rule in an abuse-of-process case. That check covers selected later treatment. A separate finding on displacement remains necessary before asserting binding effect in a new case.

## Verification boundary

The reader checks the archived dockets, publication hashes, numbered paragraphs and original legislation receipts. It matches both subsections against the judgment's quotation in paragraph 10. The [evidence receipt](sources.json) records PDF and printed page numbers and normalized hashes for 18 reviewed paragraphs. The [Lean replay](Checked.lean) checks the selected facts against the model. Mapping the language to legal propositions, including the classification of the holding, remains a human interpretation. An unresolved finding signals insufficient model inputs. The result concerns one necessary threshold and does not determine truth, any defence, ultimate liability or damages.

With the archived sources in the project cache, run the following from the repository root. The command checks both generated files byte for byte before replacing any outputs.

```sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.serious_harm_2013 \
  --output .audit-cache/serious-harm-2013/replay \
  --expect results/2026-12-11/primary-2013/serious-harm/sources.json
```
