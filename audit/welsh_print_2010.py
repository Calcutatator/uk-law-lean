"""Recheck the bilingual preambles to Welsh Measures 1 and 7 of 2010 against print."""

import argparse
import json
import re
import subprocess
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .local_act_prints import download_pdf
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

AS_OF = "2026-12-11"
OUTPUT = Path(f"results/{AS_OF}/primary-2010/welsh-print")
PRINT = CACHE / "welsh-measures/2010/print"
FIRST, SEVENTH = "mwa/2010/1", "mwa/2010/7"
PINS = {
    FIRST: {
        "enacted": "ee247765477772ae5b32cc965f810f0217be82157058e190f111766b6ccdb4c4",
        "enacted/welsh": "4e2f1457c4848019edd9db7c3fbd0a40698684eeab722e5d372e00868eb85cfd",
        AS_OF: "7a9460306052b33cbf2b62cc1fb134dad40f0793644e88e068503dcb3e692270",
        AS_OF + "/welsh": "74008c43b1e02ab6c2a99df8de33d66bad4762afe8bee04a37ecc84f8c706e43",
        "resources": "4b0b9bd40b4f836eb8f0b54d496590efeffaded209729f1aeeea163b3c8c6e90",
        "mi": "6db278bc6c78e1c4bb2fcebaee1eab2676d84b15ff8818d5acb92f901ae291ee",
        "we": "4390fd8bcce3bda0ded34c78674d5549e816224903e2aa034c4c1d7117de4d7f",
    },
    SEVENTH: {
        "enacted": "e5c06b5e4f23593afef88b979327672ce1f561c0746af3d029622b96b11e79e2",
        "enacted/welsh": "1940d01a317256e2beb7a8c3e3a529fbad10f5d1e5d436de6065bedea44c298e",
        AS_OF: "874736f4e2009ae22b1bab25199da9a91c183c0b776fe1bbe7e97237ce74a9c1",
        AS_OF + "/welsh": "030e8ba21e2bd24520d4c83179dd179292538b9d37f97e0d578b6059862ceee2",
        "resources": "31d4f47135b583f6ffcb4b189d3013a87c39be68f0758c1767d43863f099c2cc",
        "mi": "f6bbe5a44ed3d9b76e284724e16c116d1121720ed1f24e4ef3b23fe8246e1aea",
        "we": "222b89c47744275834d9517f5b92a033776b972a0f471ee46ae34c2ffc71ee84",
    },
}
PAGES = {FIRST: {"mi": {"cy": 12, "en": 13}, "we": {"cy": 6}},
         SEVENTH: {"mi": {"cy": 9, "en": 10}, "we": {"cy": 5}}}
PATTERN = {
    "cy": r"Mae'r Mesur hwn, a basiwyd gan Gynulliad Cenedlaethol Cymru ar (\d+) Tachwedd(?: (\d{4}))? "
          r"ac a (gymeradwywyd|gymeradwywd) gan Ei Mawrhydi (yn|an) Ei Chyngor ar "
          r"(\d+) (Chwefror|Rhagfyr) (\d{4}), yn deddfu'r darpariaethau a ganlyn:[–—]",
    "en": r"This Measure, passed by the National Assembly for Wales on (\d+) November (\d{4}) and "
          r"(approved) by Her Majesty (in) Council on (\d+) (February|December) (\d{4}), "
          r"enacts the following provisions:[–—]",
}
MONTHS = {"Chwefror": 2, "February": 2, "Rhagfyr": 12, "December": 12}


def preamble(words, language, page=False):
    words = " ".join(words.split())
    matches = list(re.finditer(PATTERN[language], words))
    require(len(matches) == 1 and (page or words == matches[0][0]), "Review preamble wording")
    day, year, verb, preposition, approval_day, month, approval_year = matches[0].groups()
    return {"text": matches[0][0], "passage_day": int(day), "passage_month": 11,
            "passage_year": int(year) if year else None, "verb": verb, "preposition": preposition,
            "approval": date(int(approval_year), MONTHS[month], int(approval_day)).isoformat()}


def printed(sources, item, original, resources):
    content = resources.root.find('.//*[@id="content"]')
    links = [n.get("href") for n in content.iter() if n.get("href", "").endswith(".pdf")]
    prefix = f"/{item}/pdfs/"
    number = "2010" + item[-1].zfill(4)
    require("Correction slips if issued will be listed separately" in text(content)
            and "correction slip" not in text(content).split("Associated Documents")[-1].lower()
            and set(links) == {f"{prefix}{stem}_{number}_{lang}.pdf" for stem in ("mwa", "mwaen")
                               for lang in ("en", "we", "mi")} | {f"{prefix}mwaoic_{number}_en.pdf"},
            "Recheck associated documents and corrections")
    result = {}
    for kind, pages in PAGES[item].items():
        filename = f"mwa_{number}_{kind}.pdf"
        path = PRINT / filename
        url = TNA + prefix + filename
        info, = [n for n in original.root.iter(META + "Alternative")
                 if n.get("URI", "").replace("http:", "https:") == url]
        require(info.get("Language") == {"mi": "Mixed", "we": "Welsh"}[kind], "Check print language")
        if not sources.offline:
            download_pdf(url, path, sources)
        require(digest(path) == PINS[item][kind], "Original PDF changed")
        readings = {}
        for lang, number_page in pages.items():
            n = str(number_page)
            page = subprocess.check_output(
                ["pdftotext", "-layout", "-f", n, "-l", n, str(path), "-"], text=True)
            require(("mccc " if lang == "cy" else "nawm ") + item[-1] + ")" in page, "Review page header")
            readings[lang] = preamble(page, lang, page=True)
        result[kind] = {"url": url, "sha256": digest(path), "metadata_bytes": int(info.get("Size")),
                        "downloaded_bytes": path.stat().st_size, "pdf_pages": pages, "printed_page": 1,
                        "readings": readings}
    return result


def compare(item, editions, prints):
    en, cy = editions["enacted"], editions["enacted/welsh"]
    bilingual = prints["mi"]["readings"]
    require(editions[AS_OF] == en and editions[AS_OF + "/welsh"] == cy
            and bilingual["cy"] == prints["we"]["readings"]["cy"], "Check differences across editions")
    first = item == FIRST
    for language, reading in (("en", en), ("cy", cy)):
        expected = reading["text"]
        if not first:
            expected = expected.replace("an Ei Chyngor", "yn Ei Chyngor").replace("–", "—")
        require(bilingual[language]["text"] == expected, "Review XML against print")
    require((cy["passage_day"], cy["passage_year"], cy["verb"], cy["preposition"]) ==
            ((10, None, "gymeradwywyd", "yn") if first else (2, 2010, "gymeradwywd", "an"))
            and (en["passage_day"], en["passage_year"]) == (cy["passage_day"], 2009 if first else 2010)
            and cy["approval"] == en["approval"] == ("2010-02-10" if first else "2010-12-15"),
            "Review dates and wording")
    return {"printed_and_xml": "passageYearAbsentInWelsh" if first else "gymeradwywdInWelsh",
            "xml_only": [] if first else ["anInsteadOfYnInWelsh", "enDashInBothLanguages"]}


def verify(sources):
    rows = {}
    for item, pins in PINS.items():
        urls = {key: f"{TNA}/{item}/resources" if key == "resources" else xml_url(item, key)
                for key in pins if key not in PAGES[item]}
        docs = {key: pinned(sources, {"url": url, "sha256": pins[key]}) for key, url in urls.items()}
        resources = docs.pop("resources")
        editions, metadata = {}, {}
        for key, doc in docs.items():
            lang = "cy" if key.endswith("/welsh") else "en"
            root = doc.root
            require(identifier(root.get("IdURI", "")) == item
                    and identifier(root.get("DocumentURI", "")) == f"{item}/{key}"
                    and root.get("{http://www.w3.org/XML/1998/namespace}lang", "en") == lang
                    and not list(root.iter(META + "CorrectionSlip")), "Review identity or correction slip")
            node, = root.findall(f"./{LEG}Primary/{LEG}PrimaryPrelims/{LEG}PrimaryPreamble")
            editions[key] = preamble(text(node), lang)
            dates = [n.get("Date") for n in root.iter(META + "EnactmentDate")]
            expected = "2010-02-23" if item == FIRST else "2010-11-02"
            require(dates == ([] if key == AS_OF else [expected]), "Recheck EnactmentDate metadata")
            metadata[key] = dates[0] if dates else None
        prints = printed(sources, item, docs["enacted/welsh"], resources)
        rows[item] = {"urls": urls, "xml": editions, "print": prints, "enactment_date_metadata": metadata,
                      "listed_correction_slips": 0, "comparison": compare(item, editions, prints)}
    return {"review_day": AS_OF, "location": "PrimaryPrelims/PrimaryPreamble",
            "commenced_provision_findings": 0, "measures": rows, "source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(path): digest(path) for path in map(Path, (
                "audit/welsh_print_2010.py", "audit/provision_assessment.py", "audit/local_act_prints.py",
                "audit/provision_commencement.py", "audit/recovered_appointments.py", "audit/sources.py",
                "audit/bulk_inputs.py", "audit/bulk.py"))}}


def proof(data):
    lines = ["import Std.Time", "open Std.Time", "",
             "-- These are comparisons of extracted preamble fields, with the passage year optional.",
             "private structure Reading where", "  passed : Nat × Nat × Option Nat", "  approval : PlainDate",
             "  verb : String", "  preposition : String", "  deriving DecidableEq", ""]
    for item, row in data["measures"].items():
        index = item[-1]
        readings = dict(zip(("english", "welsh", "datedEn", "datedCy"),
                            [row["xml"][k] for k in ("enacted", "enacted/welsh", AS_OF, AS_OF + "/welsh")],
                            strict=True))
        readings.update(printCy=row["print"]["mi"]["readings"]["cy"],
                        printEn=row["print"]["mi"]["readings"]["en"],
                        welshOnly=row["print"]["we"]["readings"]["cy"])
        for name, r in readings.items():
            year = "none" if r["passage_year"] is None else f'some {r["passage_year"]}'
            lines.append(f'private def {name}{index} : Reading := '
                         f'⟨({r["passage_day"]}, {r["passage_month"]}, {year}), {day_term(r["approval"])}, '
                         f'{json.dumps(r["verb"])}, {json.dumps(r["preposition"])}⟩')
        lines.append(f'private def metadata{index} : PlainDate := '
                     f'{day_term(row["enactment_date_metadata"]["enacted"])}')
        for claim in ("english@ = datedEn@", "welsh@ = datedCy@", "english@ = printEn@",
                      "printCy@ = welshOnly@", "english@.approval = welsh@.approval",
                      "metadata@ ≠ welsh@.approval"):
            lines.append("example : " + claim.replace("@", index) + " := by decide +kernel")
        lines.append("")
    lines.extend(["example : printCy1 = welsh1 := by decide +kernel",
                  "example : welsh1.passed = (10, 11, none) ∧ english1.passed = (10, 11, some 2009) := by decide +kernel",
                  "example : welsh7.passed = english7.passed := by decide +kernel",
                  "example : printCy7.verb ≠ printCy1.verb := by decide +kernel",
                  "example : printCy7.preposition ≠ welsh7.preposition := by decide +kernel",
                  "example : { printCy7 with preposition := welsh7.preposition } = welsh7 := by decide +kernel", ""])
    return "\n".join(lines)


def report(data):
    a, b = data["measures"][FIRST], data["measures"][SEVENTH]
    return f"""# Two Welsh Assembly Measure preambles from 2010

**Measure 1 omits the passage year in Welsh.** The Children and Families (Wales) Measure
says “10 Tachwedd” in the [Welsh print]({a['print']['we']['url']}#page=6) and on the
[Welsh side of the bilingual print]({a['print']['mi']['url']}#page=12).
The [enacted]({a['urls']['enacted/welsh']}) and [11 December 2026]({a['urls'][AS_OF + '/welsh']})
Welsh XML agree. The facing [English page]({a['print']['mi']['url']}#page=13) gives
10 November 2009. The Welsh passage year stays unknown in the extraction. Both languages
record approval in Council on 10 February 2010.

**Measure 7 contains two distinct wording issues.** The Mental Health (Wales) Measure
has “gymeradwywd” in the [Welsh print]({b['print']['we']['url']}#page=5),
[bilingual print]({b['print']['mi']['url']}#page=9) and both Welsh XML editions.
The corresponding verb in Measure 1 is “gymeradwywyd”. Both prints of Measure 7 say
“yn Ei Chyngor”. Its [enacted]({b['urls']['enacted/welsh']}) and
[11 December 2026]({b['urls'][AS_OF + '/welsh']}) Welsh XML say “an Ei Chyngor”.
That last difference is confined to the XML among the copies checked. In both languages
the final dash is also shorter in XML. The [English print]({b['print']['mi']['url']}#page=10)
and Welsh text agree on passage on 2 November 2010 and approval on 15 December 2010.

## Scope of the checks

These passages are on printed page 1 in the preliminaries. They yield **zero findings in
the commenced-provision register**. No correction slip was listed in the captured resources
for [Measure 1]({a['urls']['resources']}) or [Measure 7]({b['urls']['resources']}).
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
"""


def run(output=OUTPUT, expect=False, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        for name in ("sources.json", "README.md", "Checked.lean"):
            raw = (work / name).read_bytes()
            if expect:
                require((OUTPUT / name).read_bytes() == raw, f"Welsh preamble evidence changed at {name}")
            if not expect or output != OUTPUT:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(raw)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print({k: row["comparison"] for k, row in run(args.output, args.expect, args.download)["measures"].items()})
