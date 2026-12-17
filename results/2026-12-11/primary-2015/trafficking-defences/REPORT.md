# Trafficking defences and prosecution rules

The Lean model checks the rules for defendants who were victims of slavery or trafficking in England and Wales and Northern Ireland, and the Scottish Lord Advocate’s prosecution instructions. The sources include the three Acts of 2015, their commencement provisions, the Northern Ireland amendment, and three Court of Appeal judgments. [Source receipt](sources.json) · [Lean model](../../../../UKLaw/Legislation/TraffickingDefences.lean) · [Worked proofs](Cases.lean)

## England and Wales

Section 45 and Schedule 4 took effect on **31 July 2015**. The adult route requires compulsion attributable to slavery or relevant exploitation and an objective finding of no realistic alternative. The child route requires a direct causal link to victimisation and an objective finding that the reasonable comparator would have acted as the child did. The model imports 132 principal-offence entries from the Schedule as enacted and 179 from the 11 December 2026 edition. It checks the ancillary-offence rule and the specific qualifications for the statutory entries on criminal damage, customs offences, and aggravated offences. Intermediate editions still need their own amendment histories. [Section 45](https://www.legislation.gov.uk/ukpga/2015/30/section/45/2026-12-11) · [Schedule 4](https://www.legislation.gov.uk/ukpga/2015/30/schedule/4/2026-12-11) · [Commencement order](https://www.legislation.gov.uk/uksi/2015/1476/regulation/2/made) · [Generated source table](../../../../UKLaw/Legislation/TraffickingOffenceSchedule.lean)

*MK* puts the evidential burden on the defendant and the burden of disproving the defence to the criminal standard on the prosecution. It also gives the defendant the benefit of a reasonable doubt about adult age once age is in issue. *Brecani* excludes the administrative conclusive-grounds decision tendered as proof of victim status at trial. *AAD* allows the appellate court to consider receiving it under section 23 of the Criminal Appeal Act 1968. The approved *AAD* judgment prints **3 February 2022**. The Find Case Law XML metadata records **2 March 2022**. Both readings are pinned in the receipt. [*MK*, paragraphs 44–45](https://caselaw.nationalarchives.gov.uk/ewca/crim/2018/667) · [*Brecani*, paragraphs 59–61](https://caselaw.nationalarchives.gov.uk/ewca/crim/2021/731) · [*AAD*, paragraphs 79–82](https://caselaw.nationalarchives.gov.uk/ewca/crim/2022/106) · [Approved *AAD* judgment](https://www.judiciary.uk/wp-content/uploads/2022/07/R-v-AAD-and-Ors-2022-EWCA-Crim-106.pdf)

## Northern Ireland

Section 22 took effect on **14 January 2015**, the day after Royal Assent under section 28(2). For a child, section 22(6) requires the direct causal link to victimisation. For an adult, section 22(1) also requires compulsion and the finding about realistic alternatives. Section 22(9) sets a threshold of life imprisonment or at least five years on indictment for a person over 21. The model checks the five-year boundary and the prescribed exceptions, including the Class A additions that began on 28 April 2022. [Original Act and assent date](https://www.legislation.gov.uk/nia/2015/2/enacted) · [Current section 22](https://www.legislation.gov.uk/nia/2015/2/section/22/2026-12-11) · [2022 amendment and commencement](https://www.legislation.gov.uk/nia/2022/19/enacted)

The Public Prosecution Service’s published policy gives **13 January 2015** in paragraph 4.2.1 and **27 April 2022** in both footnotes on the Class A additions. Each is the date of assent, a day before the statutory start. Paragraph 4.2.2 points to **section 22(3)** for the relevant characteristics. The definition is in **section 22(2)**. The policy describes the adult threshold as 18 and over, while the Act uses “over the age of 18.” The model leaves classification at the exact attainment instant open when the legal reading is unresolved. [PPS policy, printed pages 36–37](https://www.ppsni.gov.uk/files/ppsni/publications/PPS%20Policy%20for%20Prosecuting%20Cases%20of%20Modern%20Slavery%20and%20Human%20Trafficking%20%28Updated%20May%202022%29.pdf#page=40) · [Age of Majority Act (Northern Ireland) 1969, section 5](https://www.legislation.gov.uk/apni/1969/28/section/5)

## Scotland

Section 8 commenced on **31 May 2016** and requires published prosecution instructions. The instructions reviewed here were updated on 15 January 2024. The model checks when their strong presumption against prosecution applies. Victim status is assessed on the balance of probabilities. The adult route requires compulsion directly attributable to trafficking or exploitation. The child route covers offending in the course of or as a consequence of victimisation. Case-specific decisions about prosecution remain inputs to the wider legal process. [Section 8](https://www.legislation.gov.uk/asp/2015/12/section/8/2026-12-11) · [Commencement schedule](https://www.legislation.gov.uk/ssi/2016/128/schedule/made) · [Lord Advocate’s instructions, paragraphs 17–19](https://www.copfs.gov.uk/publications/lord-advocate-s-instructions-non-prosecution-of-victims-of-human-trafficking/html/)

## Replay

```bash
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.trafficking_defences \
  --expect results/2026-12-11/primary-2015/trafficking-defences/sources.json \
  --output .audit-cache/trafficking-defences/replay
```
