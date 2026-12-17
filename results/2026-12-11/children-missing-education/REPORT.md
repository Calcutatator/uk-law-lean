# Children missing education and school attendance orders

## Welsh education pilots

Both pilots began on **8 April 2025** and covered seven Welsh local authority areas. The independent-school disclosure pilot specified **20 May 2025** both as the disclosure deadline and as its cessation day. The database pilot specified **8 April 2026** as its cessation day. The original XML, the publisher's dated text and the complete effects feeds agree on those dates. The Lean model leaves the precise time on the cessation day open. It preserves the effect of qualifying earlier operations under the Welsh savings rules. [Database pilot](https://www.legislation.gov.uk/wsi/2025/440/regulation/1/made) · [School disclosure pilot](https://www.legislation.gov.uk/wsi/2025/308/regulation/1/made) · [Welsh savings](https://www.legislation.gov.uk/anaw/2019/4/section/34)

The model checks when the authority had to enter, correct, disclose to another authority or remove a record. It checks which fields the pilot required from schools and health providers. The provisions use ordinary residence for the school disclosure and database inclusion, and usual residence for the health disclosure. The underlying Education Act duty to make arrangements to identify children missing education remains in the dated Act. [Evidence and Lean proof hashes](sources.json) · [Education Act 1996, section 436A](https://www.legislation.gov.uk/ukpga/1996/56/section/436A/2026-12-11)

## Attendance order form

The 1995 form continued under the saving for subordinate legislation in the Education Act 1996. As of **11 December 2026**, section 437 still provides for a written notice with a minimum 15-day period and, once the specified conditions are met, a school attendance order. The 2026 Act's replacement provisions have specified regulation-making commencement or are prospective in the effects searched. The **14 December 2026** change prescribes a Welsh form under the existing section 437(3) and limits the 1995 regulations to England. [1996 saving](https://www.legislation.gov.uk/ukpga/1996/56/schedule/39/paragraph/1) · [Section 437](https://www.legislation.gov.uk/ukpga/1996/56/section/437/2026-12-11) · [2026 Act commencement](https://www.legislation.gov.uk/ukpga/2026/21/section/78/2026-12-11) · [Welsh change](https://www.legislation.gov.uk/wsi/2026/136/made/data.html)

## Confirmed reference and numbering defects

- **S.I. 2010/1172, Schedule 2 paragraph 2(2)** names regulation **3** of S.I. 1995/2090. The whole original instrument contains the published numbers **1, 1, 2**. The third regulation bears the number **2** and contains the words the 2010 Order identifies for replacement. The 2010 original print, dated XML and effects feed all give regulation 3. The effects feed marks that target as missing. The equivalent Welsh amendment identifies regulation 2. [2010 original print, page 2](https://www.legislation.gov.uk/uksi/2010/1172/pdfs/uksi_20101172_en.pdf#page=2) · [2010 dated amendment](https://www.legislation.gov.uk/uksi/2010/1172/schedule/2/paragraph/2/2026-12-11) · [Welsh counterpart](https://www.legislation.gov.uk/wsi/2010/1142/schedule/1/crossheading/education-school-attendance-order-regulations-1995)
- **S.I. 1995/2090** numbers its citation and commencement provision and its revocation of the previous form as regulation **1**. The 2026 amendment identifies the first regulation bearing that number and separately identifies the third regulation by its printed number **2**. The source verifier checks the labels in the original XML body, including both occurrences of regulation 1. [Original 1995 XML](https://www.legislation.gov.uk/uksi/1995/2090/made/data.xml) · [2026 amendment and footnotes](https://www.legislation.gov.uk/wsi/2026/136/regulation/3/made/data.xht?view=snippet&wrap=true) · [Lean numbering proof](Sources.lean)

The later effects establish the dates and specified changes. The 2010 reference concerns an amending instruction with a missing target. The analysis leaves its construction and the precise English receiving wording open. The publisher did not return a whole dated consolidation of the 1995 regulations for the two dates checked. [Source receipts](sources.json)

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.children_missing_education \
  --expect results/2026-12-11/children-missing-education/sources.json \
  --output .audit-cache/children-education-pilots/replay
```
