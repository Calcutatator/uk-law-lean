# Enterprise and Regulatory Reform Act 2013

The [reader](../../../../audit/enterprise_reform_2013.py) resolves **11,661 of 12,152 open address and territory pairs** from the [previous profile](../../territory-extensions/REPORT.md). It records 589 whole starts, 11,058 dates by which a provision had fully started and 14 territorial exclusions. These are historical results. They do not measure current force, decide transitional protection or establish that a power was exercised.

## Appointments and extent

[Section 103](https://www.legislation.gov.uk/ukpga/2013/24/section/103/enacted) allows some instrument-making purposes to start on assent. Earlier operation can coexist with a later date for the remainder. The reader keeps an upper bound where that distinction matters. It checks 912 commencement entries alongside the original Act, made instruments, relevant changes feeds and dated editions.

* [SI 2013/2227 article 2](https://www.legislation.gov.uk/uksi/2013/2227/article/2/made) starts parts of the CMA machinery in October 2013, including limited purposes in Schedule 4 paragraphs 51–53. [SI 2014/416 article 2](https://www.legislation.gov.uk/uksi/2014/416/article/2/made) supplies the remaining competition appointments on 1 April 2014. [Section 102](https://www.legislation.gov.uk/ukpga/2013/24/section/102/enacted) gives distinct territorial lists for Schedules 6, 14 and 15. Schedule 14 paragraphs 20–22 were outside this appointment and confined to England and Wales. The later omission does not fill the gap. It affects both the schedule as a whole and section 51(5) there.
* Article 2(1)(d) expressly covers Schedules 5–13. The changes feed records 530 of their 531 paragraphs. [Schedule 12 paragraph 17](https://www.legislation.gov.uk/ukpga/2013/24/schedule/12/paragraph/17) is missing from those entries. The made order covers it, and the published annotation also gives 1 April 2014.
* [SI 2014/253](https://www.legislation.gov.uk/uksi/2014/253/made) starts two conciliation paragraphs in March and completes the remainder on 6 April. Its claim-specific rules operate separately. [SI 2016/191](https://www.legislation.gov.uk/uksi/2016/191/made) starts section 71. Subsections (2) and (3) bring in Schedules 18 and 19. The latter includes 66 numbered paragraphs and has exceptions to its England and Wales extent.
* Section 72(1)–(3) and Schedule 20 paragraph 1 inherit a broad UK display marker. The reader applies section 102(5)(d) directly and checks the receiving [Rent (Agriculture) Act 1976 sections 28 and 40](https://www.legislation.gov.uk/ukpga/1976/80/2013-10-01) for paragraph 1 under section 102(5)(e). The reference to a dwelling-house in Wales concerns application within that extent. Other agricultural changes still need review.
* [SI 2015/1558](https://www.legislation.gov.uk/uksi/2015/1558/made) revoked the 2020 appointment for section 74 before it took effect. [SI 2016/593 articles 2–3](https://www.legislation.gov.uk/uksi/2016/593/made) give 28 July 2016. The separate savings still matter for individual copies.

The dated text is a cross-check. The reader compares word sequences and identifies nested list numbers, table spacing, banking insertions and the Schedule 14 gap separately. For 36 comparisons where the early edition gives conflicting version dates, the 6 April 2014 text corroborates the address. An XML version start never supplies a commencement date.

For 170 later addresses the reader checks the actual amending block, receiving family and changes entry. In Schedule 4, the printed paragraph 9(2)(c) uses the shorter receiving key 9/c. Schedule 4 paragraph 48(4)(c) has abbreviated references in the feed. Date checks include [IP completion day](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted) at 11 pm on 31 December 2020. The ledger records calendar days only.

## Duties checked in Lean

[Section 19](https://www.legislation.gov.uk/ukpga/2013/24/section/19/enacted) inserted subsections (1A)–(1E) into [Employment Rights Act 1996 section 47B](https://www.legislation.gov.uk/ukpga/1996/18/section/47B). [Section 24(6)](https://www.legislation.gov.uk/ukpga/2013/24/section/24/enacted) and [SI 2013/1455 article 2(a)](https://www.legislation.gov.uk/uksi/2013/1455/article/2/made) make the date of the qualifying disclosure decisive for those routes. A disclosure before 25 June 2013 leaves the pre-existing employer route available. The [Lean model](../../../../UKLaw/Legislation/EnterpriseReform2013.lean) separates attribution, reasonable steps and personal reliance. In [Rice and Treadwell, paragraphs 102–114](https://supremecourt.uk/uploads/uksc_2026_0005_0008_judgment_57cbacc166.pdf#page=33), the employee dismissal exclusion reaches the entire section. A distinct earlier detriment needs a separate assessment. The example facts test the legal exclusion and do not determine disclosure, causation or compensation in either appeal.

[Section 25(5) and Schedule 4A](https://www.legislation.gov.uk/ukpga/2024/13/section/327/enacted) require the CMA to consider the need to act as soon as reasonably practicable for listed functions. Competition and digital functions begin on [1 January 2025](https://www.legislation.gov.uk/uksi/2024/1226/regulation/2/made), consumer functions on [6 April 2025](https://www.legislation.gov.uk/uksi/2025/272/regulation/2/made). The model tests each statutory exclusion. Callers must identify the legal source, action and applicable transitional rules. Elapsed time alone cannot establish failure to have regard.

## Remaining questions

491 pairs remain open. A purpose-specific power, an incomplete agricultural appointment or a later omission cannot supply a whole start. Sections 89–91 include omitted text. The appointment of section 90(7) supports that subsection alone.

| Address family | Open pairs |
| --- | ---: |
| schedule/14 | 8 |
| schedule/20 | 8 |
| section/11 | 9 |
| section/51 | 4 |
| section/72 | 8 |
| section/83 | 64 |
| section/84 | 46 |
| section/85 | 26 |
| section/86 | 18 |
| section/87 | 14 |
| section/88 | 26 |
| section/89 | 144 |
| section/90 | 72 |
| section/91 | 44 |

[Ledger](resolutions.jsonl.gz) · [Coverage and hashes](coverage.json) · [Lean checks](Checked.lean)

Python checks the source joins and open cells. Lean checks the printed territorial exceptions, Schedule 14 gap, Schedule 4A dates, legal examples and grouped arithmetic. To replay offline with the captured sources, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.enterprise_reform_2013 --expect results/2026-12-11/primary-2013/enterprise-reform --output .audit-cache/enterprise-reform-replay
~~~
