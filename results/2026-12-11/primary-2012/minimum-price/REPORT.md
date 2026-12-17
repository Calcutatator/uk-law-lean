# Minimum alcohol prices in Scotland

For a covered sale on **11 December 2026**, the rate is **65 pence per unit**. For 750 ml at 12.5% ABV the exact minimum is 609.375 pence. At whole-penny prices, £6.09 falls below that amount and £6.10 reaches it. These findings concern the minimum price condition alone.

## When the rule applies

| Date | Effect |
| --- | --- |
| 29 June 2012 | Sections 5 and 6 began on Royal Assent under [the 2012 Act, s.5](https://www.legislation.gov.uk/asp/2012/4/enacted). |
| 6 December 2017 | [SSI 2017/402 art.2](https://www.legislation.gov.uk/ssi/2017/402/made) started s.1 only as needed for ministers to make orders. |
| 1 May 2018 | [SSI 2018/88 art.2](https://www.legislation.gov.uk/ssi/2018/88/made) started the remaining provisions. [SSI 2018/135 arts.1–3](https://www.legislation.gov.uk/ssi/2018/135/made) brought the 50p rate and label provision into operation. |
| 3 April 2020 | [SSI 2020/81](https://www.legislation.gov.uk/ssi/2020/81/made) excluded sales for the purposes of the buyer's trade from the specified rate. |
| 30 April 2023 | Five years from full commencement ended. Section 3 requires a report as soon as practicable afterwards. This review does not determine compliance with the reporting duty. |
| 23 and 30 April 2024 | [SSI 2024/127](https://www.legislation.gov.uk/ssi/2024/127/made) was made on the 23rd and took effect on the 30th. [Section 2](https://www.legislation.gov.uk/asp/2012/4/section/2) required the making of the order after the five-year period and before the six-year period ended. Both pricing paragraphs continued beyond 30 April. The rate remained 50p. |
| 30 September 2024 | [SSI 2024/128](https://www.legislation.gov.uk/ssi/2024/128/made) replaced 50p with 65p. The [amended order](https://www.legislation.gov.uk/ssi/2018/135/2026-12-11) retains the trade exception. |

Dates use [the Scottish interpretation rule, s.3](https://www.legislation.gov.uk/asp/2010/10/section/3). The continuation and rate orders recite parliamentary approval. An independent check of parliamentary proceedings is outside this review. A counterfactual Lean check removes continuation and confirms the pricing paragraphs would have expired after 30 April 2024.

## Calculation and limits

[Licensing (Scotland) Act 2005 s.27 and Schedule 3 para.6A](https://www.legislation.gov.uk/asp/2005/16/schedule/3/2026-12-11) cover premises licences. [Section 60 and Schedule 4 para.5A](https://www.legislation.gov.uk/asp/2005/16/schedule/4/2026-12-11) cover occasional licences. Both paragraphs match the 2012 insertions after removing whitespace across the 2018, 2024 and 2026 editions. The present XML version starts on 30 April 2024. The appointment orders establish the earlier operation.

Lean proves for all whole-penny prices that the comparison with the smallest acceptable whole penny is equivalent to the statutory formula. It uses integer basis points of ABV and millilitres, avoiding intermediate rounding. A second proof shows raising the rate from 50p to 65p cannot lower the result. Two further proofs cover the common calculation for both licences and use of the full single price when one measured alcoholic product comes with other goods or services.

The sale must be within scope. The model accepts evidence of a qualifying mark under the Food Information (Scotland) Regulations 2014, or an independently established strength when the deeming rule does not apply. Unknown status can leave the result unresolved. It checks the separate price-sum requirement for packages under paras.6B and 5B when each alcoholic product is also sold separately. It does not derive licence coverage, label compliance, mixed-strength pack composition or enforcement consequences. Dates beyond the evidence cutoff return an unresolved rate.

## Supreme Court

In [Scotch Whisky Association v Lord Advocate [2017] UKSC 76](https://supremecourt.uk/uploads/uksc_2017_0025_judgment_8044e3f264.pdf#page=34), Lord Mance, with the other six justices agreeing, dismissed the appeal. The courts below could reasonably find the proposal proportionate under EU law. In paragraph 63 the Court considered the narrower targeting of cheap alcohol compared with general taxation and the significance of the review and sunset provisions under uncertainty. Paragraph 1 records the proposed 50p rate. Paragraph 64 records the disposition. The Lean representation limits the holding to that proposal. Neither the 2024 decisions nor an individual sale was adjudicated there. The judicial evaluation is a reviewed reading.

## Replay

[Source pins](capture.json) cover 23 legislation XML or feed captures and the court's docket and judgment. [Receipt](sources.json) records the six orders, incoming changes for the 2012 Act and all six orders, comparisons against the 2005 Act, paragraph hashes and worked examples. [103 generated Lean checks](Checked.lean), four general proofs, eight focused Python tests and Ruff passed. Strict offline replay reproduced both files byte for byte.

```sh
d=results/2026-12-11/primary-2012/minimum-price
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.scottish_minimum_price_2012 --expect "$d/sources.json" --output "$t"
cmp "$d/sources.json" "$t/sources.json"
cmp "$d/Checked.lean" "$t/Checked.lean"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_scottish_minimum_price_2012.py
```

Replay uses the repository's archived Supreme Court docket and PDF, the local legislation cache, Lean and pdftotext. The optional `--download` flag permits missing legislation XML requests. Fresh publisher feeds may carry different timestamps and hashes.
