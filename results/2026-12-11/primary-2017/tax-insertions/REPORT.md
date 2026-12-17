# Corporate interest, loss relief and the Finance (No. 2) Act 2017

This review supplies a historical whole start for **21,652 previously unresolved provision and territory pairs**.
The [ledger](resolutions.jsonl.gz) records the affected address, territory, former reading, start and authority.
Later effects and savings remain open. The date describes the original provision at that address or the specified insertion.

| Source of the address | Pairs assigned 16 November 2017 |
| --- | ---: |
| Selected original provisions of the Finance (No. 2) Act 2017 | 9,332 |
| Insertions into the Corporation Tax Act 2010 | 4,292 |
| Insertions into the Taxation (International and Other Provisions) Act 2010 | 8,028 |

## Two clocks and one reused number

[The 2017 Act](https://www.legislation.gov.uk/ukpga/2017/32/enacted) received Royal Assent on 16 November.
The selected provisions have the default start under [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2017-11-16).
[Schedule 4 paragraph 190](https://www.legislation.gov.uk/ukpga/2017/32/schedule/4/paragraph/190/enacted)
uses 1 April 2017 for specified accounting periods. [Schedule 5 paragraph 25](https://www.legislation.gov.uk/ukpga/2017/32/schedule/5/paragraph/25/enacted)
uses that date for worldwide group periods, with a special rule for qualifying straddling statements.
Paragraph 26 deals separately with the paragraph 11 repeals. A period starting in April can therefore
be within the rules enacted that November. Establishing commencement leaves application to a transaction open.

The official [15 November section 372](https://www.legislation.gov.uk/ukpga/2010/8/section/372/2017-11-15)
concerned regulation-making powers. The [16 November section 372](https://www.legislation.gov.uk/ukpga/2010/8/section/372/2017-11-16)
introduces the corporate interest restriction. [Schedule 5 paragraph 10](https://www.legislation.gov.uk/ukpga/2017/32/schedule/5/paragraph/10/enacted)
moved the former section to 499, renumbered eight others and repealed sections 375 and 376 with a saving for earlier orders.
It also repealed two limbs in former section 381. The [receipt](coverage.json) identifies 43 pre-existing addresses
within the new Part. We kept them out of the additions. The original ledger continues to describe the old
referents there. Its dates cannot be transferred to the replacement wording.

## What was checked

The [reader](../../../../audit/tax_insertions_2017.py) checks the original and assent-day Act, the cited tax Acts
on both sides of the insertion date and on 11 December 2026, the historical default rule and 3,392 published
change entries. It reserves delegated or mixed scopes, including the Northern Ireland commencement interactions.
The affirmative list excludes the provisions named by all 65 commencement records on the 2017 Act.
The five timing references retained in the reviewed scopes concern earlier periods, connected transactions,
restructurings or consequential regulations. The receipt gives their text.

For a new tax address we require a specific insertion authority, a matching numbered section or paragraph
in the amendment and first edition, absence from both earlier indexes, unique full identifiers, an ordinary
UK-wide reading on both review dates and matching text of the individual provision. We compare words,
punctuation, numbered structure and mathematical expressions, normalizing layout and quotation marks.
Retrospective changes can appear even in the first dated XML. For example, the reader excludes the changed
section 378 and later-added section 454A. The original 2017 provisions use their own original and assent-day texts.

## Checking the calculation against HMRC

The [Lean model](../../../../UKLaw/Legislation/CorporateInterest2017.lean) covers the original group-level
calculation under sections 373, 390, 392, 394(2), 396–400, 405, 414 and 443. Inputs include already adjusted
figures, eligibility, the year fraction, prior available allowance and, where needed, two alternative
infrastructure calculations. It uses exact rational pounds. It does not derive company-level allocations,
all elections, previous allowance expiry, later statutory changes or tax due.

The [worked proofs](../../../../audit/CorporateInterestCases.lean) reproduce the common first year and three
second-year scenarios in [HMRC manual CFM98250](https://www.gov.uk/hmrc-internal-manuals/corporate-finance-manual/cfm98250#examples). Amounts below are £ millions.

| Scenario | Interest capacity | Disallowed | Excess debt cap carried forward |
| --- | ---: | ---: | ---: |
| First year | 300 | 10 | 10 |
| Example 1 | 270 | 3 | 5 |
| Example 2 | 270 | 0 | 5 |
| Example 3 | 280 | 20 | 14 |

**Guidance discrepancy.** [Example 3](https://www.gov.uk/hmrc-internal-manuals/corporate-finance-manual/cfm98250#example-3) labels the £280 million calculation as 40% of
aggregate net tax-interest expense. That base is £300 million and gives £120 million.
[Section 398(1)(a) as inserted](https://www.legislation.gov.uk/ukpga/2017/32/schedule/5/paragraph/1/enacted)
uses aggregate tax-EBITDA of £700 million here. Its result agrees with the table's £280 million.
The group EBITDA input of £710 million is inferred from £284 million and the supplied 40% ratio.
This is a label discrepancy in guidance. It adds nothing to the legislative wording register.

## Replay

The manual reader pins the examples fragment so page furniture can change independently.
With the compiled library and cached sources, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.tax_insertions_2017 --expect results/2026-12-11/primary-2017/tax-insertions --output .audit-cache/tax-insertions-replay
~~~

Use the optional --collect-guide flag on an initial run to obtain the HMRC page.
The [generated checks](Checked.lean) verify the default date, moves and counts. Python checks the XML
and matches it to the ledger. The interpretation of the text remains a reviewed input.
