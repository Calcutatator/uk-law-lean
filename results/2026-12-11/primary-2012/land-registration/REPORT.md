# Land Registration etc. (Scotland) Act 2012

**The designated day was 8 December 2014.** Scottish Ministers made [SSI 2014/127](https://www.legislation.gov.uk/ssi/2014/127/pdfs/ssi_20140127_en.pdf#page=1) on 14 May 2014. Article 1 brought the order into force on 28 May and article 2 designated 8 December. That falls beyond 14 November, six calendar months after making. The Act's [sections 122 and 123, printed page 62](https://www.legislation.gov.uk/asp/2012/5/pdfs/asp_20120005_en.pdf#page=68) set the conditions and identify which provisions use this day. The publisher separately records 28 May against the designation power in s.122.

## Original Scottish provisions

| Day | Commencement under the reviewed texts |
| --- | --- |
| 11 July 2012 | The day after Royal Assent for ss.113, 114(1), 116, 117, 122, 123 and 124 under s.123(1). |
| 1 November 2012 | [SSI 2012/265 art.2](https://www.legislation.gov.uk/ssi/2012/265/made) started ss.53(4), 64 and 107–110. |
| 22 March 2014 | [SSI 2014/41, art.2 and Schedule Part 1](https://www.legislation.gov.uk/ssi/2014/41/pdfs/ssi_20140041_en.pdf#page=3) started ss.99 and 100 and s.97 for making regulations. |
| 11 May 2014 | The same order, Schedule Part 2, started specified provisions of ss.96–98 and Schedule 3 for limited purposes. The transitional period in arts.3–4 lasted through 7 December. |
| 8 December 2014 | Section 123(2) covered Parts 1–9 except ss.53(4) and 64, ss.101–106, 111–112, 114(2), 115 and 118–121, and Schedules 1, 2, 4 and 5 subject to the removals below. SSI 2014/41 Schedule Part 3 separately used the designated day for further limited purposes. |
| 1 April 2022 | [SSI 2021/472 art.2](https://www.legislation.gov.uk/ssi/2021/472/made) started s.97 for inserting s.9G(6) into the Requirements of Writing (Scotland) Act 1995. |

The purpose limits include exceptions for wills, testamentary trust dispositions and settlements, and codicils. The model preserves those limits and checks the temporary exclusion for specified changes affecting electronic communications within the Automated Registration of Title to Land system. It also checks the s.120(1) saving for continuous periods already expired before 8 December. It does not decide the validity of any document.

## Three removals and a cross-reference requiring interpretation

* [SI 2013/1575, Schedule para.16](https://www.legislation.gov.uk/uksi/2013/1575/made) omitted Schedule 5 para.32 on 1 October 2013.
* [The Co-operative and Community Benefit Societies Act 2014, s.151(4) and Schedule 7](https://www.legislation.gov.uk/ukpga/2014/14/pdfs/ukpga_20140014_en.pdf#page=132) repealed Schedule 5 para.15 on 1 August 2014. The [original Scottish paragraph, printed page 80](https://www.legislation.gov.uk/asp/2012/5/pdfs/asp_20120005_en.pdf#page=86) would have amended the Industrial and Provident Societies Act 1965. The publisher still gives it a general 8 December commencement entry. The [dated text on 7 December](https://www.legislation.gov.uk/asp/2012/5/2014-12-07) already shows omission marks.
* [SSI 2014/190 art.2(2)(b)](https://www.legislation.gov.uk/ssi/2014/190/made) repealed Schedule 5 para.18(7)(a) on 8 December itself. The model withholds the original limb from an unconditional start.

The 2014 Societies Act also makes temporary modifications until the Scottish para.15 comes into force. This trigger appears in [Schedule 6 para.3, printed page 120](https://www.legislation.gov.uk/ukpga/2014/14/pdfs/ukpga_20140014_en.pdf#page=130) and the [dated version](https://www.legislation.gov.uk/ukpga/2014/14/schedule/6/2026-12-11). Its own repeal table appears on printed page 122. The timing conflict warrants review. [Schedule 5 para.3](https://www.legislation.gov.uk/ukpga/2014/14/schedule/5/2026-12-11) provides a context-dependent rule for references to repealed provisions. The model leaves any corresponding provision, saving and ultimate legal effect open.

## A publisher indexing gap

[SSI 2014/41 Schedule Part 3, printed page 4](https://www.legislation.gov.uk/ssi/2014/41/pdfs/ssi_20140041_en.pdf#page=4) and its made XML both include Schedule 3 para.19(a)(viii). The publisher's composite label for this group omits (viii) and nests sibling identifiers such as (iii) below (i). The [receipt](sources.json) records the affected paths and effect identifier under `publisher.index_gap`. The appointment retains its purpose limits. This is a discrepancy in the publisher's index.

## Reproduction

The receipt covers 20 XML or feed captures and four original prints. All four orders have complete later-change searches with zero records. The ordinary reader already identified the first order. Six supplemental readings supply two whole scopes and four limited scopes. The annual reader requires the original instrument, correct parent, verified making day, Scottish scope and a complete control. Part 3 of the second order additionally requires a verified designated day.

[161 Lean checks](Checked.lean) include a classification of every original section, with two split and three purpose-limited sections. Two general theorems check the end of the transition and prior removal. Seven focused Python tests and Ruff passed. Strict offline replay reproduced the generated source and receipt byte for byte. It uses the official XML and print caches with pdftotext and Lean.

```sh
d=results/2026-12-11/primary-2012/land-registration
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.land_registration_2012 --expect "$d/sources.json" --output "$t"
cmp "$d/sources.json" "$t/sources.json"
cmp "$d/Checked.lean" "$t/Checked.lean"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_land_registration_2012.py
```
