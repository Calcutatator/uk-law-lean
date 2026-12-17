# Two Welsh Assembly Measure preambles from 2010

**Measure 1 omits the passage year in Welsh.** The Children and Families (Wales) Measure
says “10 Tachwedd” in the [Welsh print](https://www.legislation.gov.uk/mwa/2010/1/pdfs/mwa_20100001_we.pdf#page=6) and on the
[Welsh side of the bilingual print](https://www.legislation.gov.uk/mwa/2010/1/pdfs/mwa_20100001_mi.pdf#page=12).
The [enacted](https://www.legislation.gov.uk/mwa/2010/1/enacted/welsh/data.xml) and [11 December 2026](https://www.legislation.gov.uk/mwa/2010/1/2026-12-11/welsh/data.xml)
Welsh XML agree. The facing [English page](https://www.legislation.gov.uk/mwa/2010/1/pdfs/mwa_20100001_mi.pdf#page=13) gives
10 November 2009. The Welsh passage year stays unknown in the extraction. Both languages
record approval in Council on 10 February 2010.

**Measure 7 contains two distinct wording issues.** The Mental Health (Wales) Measure
has “gymeradwywd” in the [Welsh print](https://www.legislation.gov.uk/mwa/2010/7/pdfs/mwa_20100007_we.pdf#page=5),
[bilingual print](https://www.legislation.gov.uk/mwa/2010/7/pdfs/mwa_20100007_mi.pdf#page=9) and both Welsh XML editions.
The corresponding verb in Measure 1 is “gymeradwywyd”. Both prints of Measure 7 say
“yn Ei Chyngor”. Its [enacted](https://www.legislation.gov.uk/mwa/2010/7/enacted/welsh/data.xml) and
[11 December 2026](https://www.legislation.gov.uk/mwa/2010/7/2026-12-11/welsh/data.xml) Welsh XML say “an Ei Chyngor”.
That last difference is confined to the XML among the copies checked. In both languages
the final dash is also shorter in XML. The [English print](https://www.legislation.gov.uk/mwa/2010/7/pdfs/mwa_20100007_mi.pdf#page=10)
and Welsh text agree on passage on 2 November 2010 and approval on 15 December 2010.

## Scope of the checks

These passages are on printed page 1 in the preliminaries. They yield **zero findings in
the commenced-provision register**. No correction slip was listed in the captured resources
for [Measure 1](https://www.legislation.gov.uk/mwa/2010/1/resources) or [Measure 7](https://www.legislation.gov.uk/mwa/2010/7/resources).
The observations concern the captured publications. They do not determine the legal effect
of a difference between the texts or when a particular provision came into force.

The XML `EnactmentDate` metadata in both original editions and the dated Welsh editions
says 23 February 2010 for Measure 1 and 2 November 2010 for Measure 7. The dated English
editions lack this field. The reader keeps those values separate from the preamble approvals.

The [receipt](sources.json) identifies eight XML documents, two resources pages and four
original PDFs. It records both the advertised and actual PDF sizes, which differ for
three files. The readings were visually checked on all six printed pages. Replay checks
the hashes and extracts each preamble again with Poppler. [Lean](Checked.lean) checks
the extracted dates and words, including the missing year and the isolated change of
preposition. It does not interpret Welsh grammar or verify the extraction software.

Run `python -m audit.welsh_print_2010 --expect` with the captured cache, Poppler and Lean
to verify all three files byte for byte.
