# Appropriation Act 2011, section 5(5)(b)

**The enacted XML drops the last digit of the printed year.** The [original print, page 2](https://www.legislation.gov.uk/ukpga/2011/2/pdfs/ukpga_20110002_en.pdf#page=2) reads “14 February 2011,”. The [enacted XML](https://www.legislation.gov.uk/ukpga/2011/2/enacted/data.xml) reads “14 February 201 ,”. A single XML text node contains the entire limb. The annual reader preserves it exactly. After line wrapping is removed, only the space in place of the last digit differs.

The date marks the end of a hypothetical increase in an appropriations-in-aid limit. Under [section 5(3)–(5)](https://www.legislation.gov.uk/ukpga/2011/2/section/5/enacted), certain reductions deemed effective from 23 November 2010 leave the validity of qualifying acts unaffected. Paragraph (5)(b) gives one way a direction can meet that safeguard. The February date supplies no general commencement day. This comparison decides no individual case and establishes no drafting error in the original print.

The [resources page](https://www.legislation.gov.uk/ukpga/2011/2/resources) lists the original print and no associated documents. The enacted metadata lists no correction slip. Both point to the same PDF. The metadata reports 234,346 bytes while the downloaded file has 234,089. The [receipt](sources.json) records both sizes and hashes the actual file. Visual inspection of PDF page 2 confirmed the extracted year.

## Replay

The [reader](../../../../audit/appropriation_date_2011.py) uses cached official sources and Poppler's `pdftotext`. Add `--download` for missing captures.

```bash
d=results/2026-12-11/primary-2011/appropriation-date
t=$(mktemp -d)
uv run --python 3.12 --with duckdb==1.4.4 python -m audit.appropriation_date_2011 --expect "$d/sources.json" --output "$t"
cmp "$d/sources.json" "$t/sources.json"
uv run --python 3.12 --with duckdb==1.4.4 python -m unittest discover -s tests -p test_appropriation_date_2011.py
```
