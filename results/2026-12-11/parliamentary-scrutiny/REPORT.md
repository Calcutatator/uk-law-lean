# Parliamentary scrutiny of statutory instruments

The Lean model checks the rules on laying, annulment and the draft negative procedure in sections 4–7 of the Statutory Instruments Act 1946. It includes the Commons-only substitution, the distinction between the two Houses’ laying dates, and the exclusion of qualifying breaks from the 40-day period. A finding that a motion was too late needs a parliamentary calendar covering the interval. [Statutory text](https://www.legislation.gov.uk/ukpga/Geo6/9-10/36/section/5) · [Lean model](../../../UKLaw/Interpretation/ParliamentaryScrutiny.lean) · [Checked cases](ParliamentaryScrutinyCases.lean) · [Source receipt](sources.json)

## Greater London election rules

The original rules were laid before the Lords on **8 February 2000** and state a commencement date of **29 February 2000**. On **22 February** the Lords agreed to the address praying that they be annulled by 206 votes to 143. The power under section 36(7)(b) of the Representation of the People Act 1983 subjected the rules to negative procedure. Lean checks the resolution fell within the 40-day period and that the section 5 bar on further proceedings was already in effect on 29 February. [Original rules](https://www.legislation.gov.uk/uksi/2000/208/made) · [Enabling Act](https://www.legislation.gov.uk/ukpga/1983/2/section/36/2000-02-22) · [Lords division](https://api.parliament.uk/historic-hansard/lords/2000/feb/22/greater-london-authority-elections-rules)

The complete changes feed records the replacement’s revocation of the rules on **15 March 2000**. The proceedings record supplies the earlier statutory bar. The replacement names the original instrument in the singular as **“Election Rules”** in the revocation clause. The original print has that wording and identifies the correct instrument number in its footnote. [Replacement, original print PDF page 2](https://www.legislation.gov.uk/uksi/2000/427/pdfs/uksi_20000427_en.pdf#page=2) · [Changes feed](https://www.legislation.gov.uk/changes/affected/uksi/2000/208/data.feed)

## England’s 2020 restrictions

The first England restrictions were made and took effect at **1 pm on 26 March 2020** and were laid at **2.30 pm**. The explanatory memorandum gives **noon** as the start. The instrument and Court of Appeal judgment both give 1 pm. The proof checks the period between commencement and laying. The delivery times of the notifications required under section 4 remain unverified. [Original instrument](https://www.legislation.gov.uk/uksi/2020/350/made) · [Explanatory memorandum](https://www.legislation.gov.uk/uksi/2020/350/pdfs/uksiem_20200350_en.pdf#page=1) · [Court of Appeal judgment, paragraph 4](https://www.judiciary.uk/wp-content/uploads/2020/12/Dolan-v-SSHSC-judgment-011220-.pdf#page=2)

Section 45R of the Public Health (Control of Disease) Act 1984 gave Parliament 28 qualifying days beginning with making. The Easter adjournment suspended the count. Lean checks the Commons approval on **4 May**, the Lords approval on **14 May** and the **18 May** end of the approval period recorded by Parliament. The proceedings and recess dates were checked directly against the public parliamentary records and retained as reviewed inputs. [Section 45R at the time](https://www.legislation.gov.uk/ukpga/1984/22/section/45R/2020-03-26) · [Parliamentary timeline](https://statutoryinstruments.parliament.uk/instrument/zVxJasSr/timeline/4fGUOAnR/) · [Reviewed proceedings](reviewed-proceedings.json)

The public-health model checks selected statutory power conditions in sections 45C and 45D against the 2020 text and the 11 December 2026 edition. It encodes the difference between an instrument imposing a restriction directly and one enabling a later decision, along with the proportionality and threat conditions. The source review ties the movement restriction in regulation 6 to the Court of Appeal’s construction of the statutory types and the breadth of the general power. [Dolan, paragraphs 59–63](https://www.judiciary.uk/wp-content/uploads/2020/12/Dolan-v-SSHSC-judgment-011220-.pdf#page=14) · [Public-health Lean model](../../../UKLaw/Legislation/HealthProtectionMeasures.lean)

## Replay

The verifier uses the original and revised CLML, the [election changes capture](election-effects.json), the reviewed proceedings and the archived files listed with their hashes in the [source receipt](sources.json).

```bash
lake build
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.parliamentary_scrutiny \
  --expect results/2026-12-11/parliamentary-scrutiny/sources.json \
  --output .audit-cache/parliamentary-scrutiny/replay
```
