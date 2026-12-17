# Prevention of Social Housing Fraud Act 2013

This check uses the [Act as enacted](https://www.legislation.gov.uk/ukpga/2013/3/enacted) and both orders as made. It answers when the original provisions commenced and models the special prosecution rules in section 3. It does not establish current law or determine any person's case.

## Original commencement

| Provisions | In relation to England | In relation to Wales |
| --- | --- | --- |
| Section 12 | 31 January 2013 | 31 January 2013 |
| Sections 1–11 and Schedule paragraphs 1–31 | 15 October 2013 | 5 November 2013 |

[Section 12(3)](https://www.legislation.gov.uk/ukpga/2013/3/section/12/enacted) excepts section 12 itself. Its start follows the Royal Assent default in [Interpretation Act 1978 section 4](https://www.legislation.gov.uk/ukpga/1978/30/section/4/enacted). For the rest, the [English order](https://www.legislation.gov.uk/uksi/2013/2622/made) was made on 14 October and the [Welsh order](https://www.legislation.gov.uk/wsi/2013/2861/made) on 4 November. Article 2 of each appoints the following day. The reader checks the named maker, enabling Act and power, full operative sentence, printed date, metadata and signature date. It counts only the Act's own provisions and excludes the text inserted into other Acts.

Section 12(2) makes the extent of an amendment depend on the target provision. The model accepts that extent as a separate finding. The two appointments alone cannot establish the geographic extent of every amended provision.

## Section 3

[Section 3(1)–(4)](https://www.legislation.gov.uk/ukpga/2013/3/section/3/enacted) covers sections 1(1) and 2(1) and associated summary offences. The model takes the charge, any association under section 11(10), summary classification, conduct history and date proceedings were brought as facts. It checks both limits.

* Six calendar months begin with the date sufficient evidence came to the prosecutor's knowledge, with sufficiency judged in the prosecutor's opinion. A qualifying signed certificate determines the date. A purported signature receives the same treatment unless disproved. The model then falls back on any independently established date.
* The three-year limit runs from commission or the last day of a continuous contravention. The day-level reading includes the ordinary third anniversary, consistent with [Explanatory Notes paragraph 13](https://www.legislation.gov.uk/ukpga/2013/3/pdfs/ukpgaen_20130003_en.pdf#page=5). The model reserves the clipped anniversary of a leap-day offence for review. It also flags continuous conduct spanning commencement.

The six-month calculation uses the repository's calendar-period convention. Where the final month lacks the corresponding day, it includes that month's last day. Lean proves that a successful period check requires a knowledge date and satisfaction of both bounds. Tests cover each ordinary boundary, a short month, conflicting evidence, continuous conduct and the territorial gap.

Sections 3(5)–(6) confer wider local authority prosecution powers. The model assumes a finding on section 11(8) status and checks independence from landlord status and local boundaries. Liability, evidence sufficiency, other procedural rules, later amendments and current applicability remain outside this check.

## Replay

The four official XML receipts, operative text and proof hashes are in [sources.json](sources.json). Python checks the sources and supplies the dates, subjects and limits to [Checked.lean](Checked.lean). The statutory interpretation and mapping into Lean remain reviewable human choices.

From the repository root, use the audit Python environment. The default is offline. With an empty official XML cache, adding `--collect` allows the shared rate-limited collector to retrieve missing documents.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.social_housing_2013 \
  --output .audit-cache/social-housing-2013/replay \
  --expect results/2026-12-11/primary-2013/social-housing/sources.json
```
