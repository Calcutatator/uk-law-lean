# Welsh emissions targets and carbon budgets in Lean

The audit checks Part 2 of the Environment (Wales) Act 2016, 12 Welsh statutory instruments and their recorded effects, and the first statutory emissions statement. Part 2 took effect on **21 May 2016**. The Lean model covers how to calculate and assess the emissions account, set and transfer budgets, apply credit limits and determine reporting deadlines. The source receipt also records three wording findings. [Act and commencement](https://www.legislation.gov.uk/anaw/2016/3/section/88/enacted) · [Lean model](../../../../UKLaw/Legislation/WelshClimateBudgets.lean) · [Verified cases](WelshClimateCases.lean) · [Sources](sources.json)

## Targets, accounting and deadlines

The 2050 obligation changed from an 80% reduction to a 100% reduction on **19 March 2021**. On the same day the 2030 target changed from 45% to 63% and the 2040 target from 67% to 89%. The 2020 target remained 27%. [Original interim targets](https://www.legislation.gov.uk/wsi/2018/1304/made) · [Amended interim targets](https://www.legislation.gov.uk/wsi/2021/338/made) · [2050 amendment](https://www.legislation.gov.uk/wsi/2021/333/made)

| Five-year period | Average reduction from baseline | Carbon units credit limit |
| --- | ---: | ---: |
| 2016–2020 | 23% | 10% of budget |
| 2021–2025 | 37% | 0% of budget |
| 2026–2030 | 58% | 0% of budget |
| 2031–2035 | 73% | Further instrument evidence needed |

Lean checks the original 33% budget for 2021–2025 and its increase to 37%, and the change from Kyoto certified reductions to Paris Agreement Article 6.4 credits on **5 December 2025**. The statutory account subtracts credited units and adds debited units. The underlying emissions calculation uses each gas’s own baseline year, and the transport regulations allocate a share of UK aviation emissions using fuel consumption and shipping emissions using port traffic. The model takes measured greenhouse gases, traffic and fuel data as inputs. [Original budgets](https://www.legislation.gov.uk/wsi/2018/1303/made) · [2021 amendment and third budget](https://www.legislation.gov.uk/wsi/2021/332/made) · [Fourth budget](https://www.legislation.gov.uk/wsi/2025/1268/made) · [Carbon-unit amendment](https://www.legislation.gov.uk/wsi/2025/1270/made) · [Transport apportionment](https://www.legislation.gov.uk/wsi/2018/1302/made)

The third budget had to be set at least five years before the period beginning on **1 January 2026**. The Welsh Government’s memorandum confirms it was due in 2020 and explains the decision to wait for the advisory body’s December 2020 advice. The instrument was made on **17 March 2021** and commenced on **19 March 2021**. Lean verifies that both dates miss the statutory timetable. It also checks that the fourth budget was made and in force before its corresponding five-year deadline. [Setting duty](https://www.legislation.gov.uk/anaw/2016/3/section/31/2026-12-11) · [Explanatory memorandum, pages 3–4](https://senedd.wales/media/fpvlq1yq/sub-ld14108-em-e.pdf#page=3) · [Third budget instrument](https://www.legislation.gov.uk/wsi/2021/332/made) · [Fourth budget instrument](https://www.legislation.gov.uk/wsi/2025/1268/made)

## First statutory statement

Lean checks both results against the figures on pages 84–85 of the final statement. The account for 2016–2020 was **199,717.70 ktCO₂e** against a final budget of **212,933.25 ktCO₂e**. The 2020 account was **33,612.34 ktCO₂e** against a limit of **40,374.36 ktCO₂e**. Lean checks the first budget’s **13,215.55 ktCO₂e** unused amount. The statement records that Welsh Ministers chose to carry no amount back or forward. The computed percentage limits agree within the precision of the printed baseline. [Statement, pages 84–85](https://senedd.wales/media/vvylmtlu/gen-ld15549-e.pdf#page=84) · [Ministerial statement](https://record.senedd.wales/Plenary/13072?lang=en-GB)

## Confirmed wording and publication findings

- The English heading of Schedule 2 to S.I. 2018/1302 says **“GREENHOSE GAS”**. The same spelling appears in the original print and the operative online text. The order took effect on 6 December 2018 and its complete changes feed records no later effect. [Original print, page 5](https://www.legislation.gov.uk/wsi/2018/1302/pdfs/wsi_20181302_mi.pdf#page=5) · [Schedule 2](https://www.legislation.gov.uk/wsi/2018/1302/schedule/2/made)
- Regulation 5(3)(b) of S.I. 2018/1301 says **“the Welsh Ministers considers appropriate”** in the original print and the dated XML. Regulation 5 took effect on 6 December 2018. The 2025 amendments affect regulations 2 and 3. [Original print, page 5](https://www.legislation.gov.uk/wsi/2018/1301/pdfs/wsi_20181301_mi.pdf#page=5) · [Dated regulation](https://www.legislation.gov.uk/wsi/2018/1301/regulation/5/2026-12-11)
- Both English XML editions of section 43(7) include an extra **“A”** after “statement”. The King’s Printer print gives **“A statement under this section”** and the Welsh edition has the corresponding wording. This is a publication discrepancy. [Original print, PDF page 61](https://www.legislation.gov.uk/anaw/2016/3/pdfs/anaw_20160003_mi.pdf#page=61) · [Dated section](https://www.legislation.gov.uk/anaw/2016/3/section/43/2026-12-11) · [Dated Welsh section](https://www.legislation.gov.uk/anaw/2016/3/section/43/2026-12-11/welsh/data.xml)

## Replay

The verifier uses the captured official XML, the changes-feed [receipt](order-effects.json), and the PDFs listed with their hashes in the [source receipt](sources.json).

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.welsh_climate_budgets \
  --expect results/2026-12-11/primary-2016/climate-budgets/sources.json \
  --output .audit-cache/primary-cohorts/2016/climate/replay
```
