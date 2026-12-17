# A filing deadline and a published corporation tax formula

## One wording occurrence

[Finance Act 2025, Schedule 4 paragraph 52(3)](https://www.legislation.gov.uk/ukpga/2025/8/schedule/4/paragraph/52/3/2026-12-11) repeats “instead”
on either side of 30 June 2026. See [printed page 168, PDF page 176](https://www.legislation.gov.uk/ukpga/2025/8/pdfs/ukpga_20250008_en.pdf#page=176).
The insertion in [the 2023 Act](https://www.legislation.gov.uk/ukpga/2023/30/schedule/14/paragraph/13/11/2026-12-11) reproduces it. Both neighbouring
amendments use the word once. Count the originating instruction once. The date had already
passed by the review. The [first](https://www.legislation.gov.uk/ukpga/2025/8/pdfs/ukpgacs_20250008_en_001.pdf) and [second](https://www.legislation.gov.uk/ukpga/2025/8/pdfs/ukpgacs_20250008_en_002.pdf)
correction slips address other provisions. This wording alone does not establish an incorrect deadline.

## A separate publication discrepancy

The [revised section 357A(3)](https://www.legislation.gov.uk/ukpga/2010/4/section/357A/2026-12-11) defines AR. Both the
[formula image](https://www.legislation.gov.uk/ukpga/2010/4/images/ukpga_20100004_en_epp_092) and the [MathML](https://www.legislation.gov.uk/ukpga/2010/4/2026-12-11/data.xml)
retain MR twice. The annotation says both replacements were applied.
[Finance (No. 2) Act 2023, section 11](https://www.legislation.gov.uk/ukpga/2023/30/pdfs/ukpga_20230030_en.pdf#page=26) replaces both
occurrences and the definition for accounting periods beginning on or after 1 April 2023.
The enacted instruction is clear. The image and XML issue is kept outside the wording count.

[HMRC's worked example](https://www.gov.uk/hmrc-internal-manuals/corporate-intangibles-research-and-development-manual/cird277000) uses £55,220 of IP profits.
At 25%, Lean checks the £33,132 deduction, £8,217 tax and £8,283 saving from that step.
This assumes the published rounded input. [The rate guidance](https://www.gov.uk/hmrc-internal-manuals/corporate-intangibles-research-and-development-manual/cird201020)
also describes the small-profits case. On an illustrative £19,000 of eligible IP profit,
19% gives a £9,000 deduction and 25% gives £11,400. These are conditional calculations.

[Evidence and digests](coverage.json) · [Lean checks](Checked.lean) · [Model](../../../UKLaw/Legislation/PatentBox.lean)

Python reads the two MathML positions and the definition. The separate image reading was
checked visually and pinned by digest. Lean checks the resulting symbols against the two
versions and computes the deduction. It does not interpret images or choose the legal inputs.
