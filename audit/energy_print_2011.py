"""Reproduce the inconsistent Part reference in the first Energy Act 2011 commencement order."""

import argparse
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .annual_timing_2011 import ROOT
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

ITEM, PARENT = "uksi/2012/873", "ukpga/2011/16"
AS_OF, MADE, APPOINTED = "2026-12-11", "2012-03-20", "2012-03-21"
CLAUSE = "article/2/b/iii"
SUBJECT = "Carbon dioxide pipelines: powers of compulsory acquisition"
OUTPUT = ROOT / "energy-print"
PRINT = CACHE / "primary-cohorts/2011/energy-print/uksi_20120873_en.pdf"
PRINT_URL = f"{TNA}/{ITEM}/pdfs/{PRINT.name}"
PRINT_SHA = "ea94ce1a82d9d9a74808920acc600a228dec1fe8f9a71cafdce6159b6f2f4ef7"
RESOURCES = f"{TNA}/{ITEM}/resources"
LISTING = f"{TNA}/{ITEM}/article/2/made"
PINS = {
    xml_url(ITEM, "made"): "ada944f83409c0db6f2cb2e5d8c058974f68f26c9109de0337cff9651a800761",
    xml_url(PARENT, "enacted"): "f528a8b74d410a0e9f6d024c238eaeaf8b184988933a0064b2490fc272706df5",
    xml_url(PARENT, AS_OF): "d8eae1505cf573fc8f960da3051ba7f48c5b0829d481015f13cb4bb8ad29162b",
    RESOURCES: "162229ccfa6d5dc47e65274807bbe1ebdfb16317a01736692d4356d6bc696c78",
    LISTING: "fccaa38ccc19449a3ec00170fea9d9383b1b20009ec9af79572ec58ea4bb5d43",
}
FEEDS = {
    ITEM: ["f4d24dade9810299b526caadcae1779726771e3f7af3d88c311e0b1da6116a72"],
    PARENT: ["6dfd3295df754fee879c4cc115d784f0676151479f922ea1a26c5ec215812000",
             "fdd96b72ee98c2e8098466b2747b75a698ffb8ac4760f3a9021a215d970913c4"],
}


def placement(doc):
    parts = {}
    for number in (2, 3):
        part, = doc.root.findall(f".//{LEG}Part[@id='part-{number}']")
        parts[number] = [n.get("id").removeprefix("section-") for n in part.iter(LEG + "P1")
                         if n.get("id", "").startswith("section-")]
        expected = "Security of energy supplies" if number == 2 else "Measures for reducing carbon emissions"
        require(text(part.find(LEG + "Title")) == expected, "Review Part headings")
    target, = doc.root.findall(f".//{LEG}P1[@id='section-108']")
    parents = {child: node for node in doc.root.iter() for child in node}
    group = parents[target]
    block = parents[group]
    require(identifier(target.get("IdURI", "")) == PARENT + "/section/108"
            and text(group.find(LEG + "Title")) == SUBJECT
            and block.get("id") == "part-3-crossheading-carbon-dioxide-pipelines"
            and parents[block].get("id") == "part-3" and "108" not in parts[2] and parts[3].count("108") == 1
            and all(str(i) in parts[2] for i in range(82, 93)), "Review section 108's Part")
    if doc.url == xml_url(PARENT, AS_OF):
        require(group.get("RestrictStartDate") == APPOINTED and block.get("RestrictExtent") == "E+W+S"
                and not group.get("RestrictEndDate"), "Recheck the published start and extent")
    else:
        require(parts[2] == [str(i) for i in range(79, 104)] and parts[3] == [str(i) for i in range(104, 115)],
                "Check original section numbers")
    return {"part_2": parts[2], "part_3": parts[3], "heading": SUBJECT, "actual_part": 3}


def appointment(doc, parent):
    preamble, owners = enabling_sources(doc)
    clauses = source_words(parent, PARENT)
    require(owners == [PARENT] and "section 121(1) and (6)" in preamble
            and "Secretary of State" in clauses["section/121/1"][0]
            and "subject to subsections (2) to (5)" in clauses["section/121/1"][0]
            and all("108" not in " ".join(v) for p, v in clauses.items() if p.startswith("section/121/")),
            "Check the appointment power and exceptions")
    require([n.get("Date") for n in doc.root.iter(META + "Made")] == [MADE]
            and all([printed_date(text(n)) for n in doc.root.iter(LEG + tag)] == [(MADE,)]
                    for tag in ("MadeDate", "DateSigned")), "Inconsistent made date")
    words = source_words(doc, ITEM)
    b, = doc.root.findall(f".//{LEG}P3[@id='article-2-b']")
    require([n.get("id") for n in b.iter(LEG + "P4")] ==
            ["article-2-b-i", "article-2-b-ii", "article-2-b-iii"], "Check article 2(b) hierarchy")
    intro, = words["article/2/b"]
    clause, = words[CLAUSE]
    require("day after this Order is made" in words["article/2"][0]
            and intro == "in Part 2 (security of energy supplies) –"
            and words["article/2/b/i"][0].startswith("sections 82 to 91 ")
            and words["article/2/b/ii"][0].startswith("section 92 ")
            and clause == f"section 108 ({SUBJECT.lower()})."
            and "section 108 of the Energy Act 2011 (which relates to carbon dioxide pipelines)"
            in text(next(doc.root.iter(LEG + "ExplanatoryNotes"))), "Review the order and its non-operative note")
    computed = (date.fromisoformat(MADE) + timedelta(days=1)).isoformat()
    require(computed == APPOINTED, "Review the day after making")
    return {"lead": intro, "limb": clause, "stated_part": 2, "section": 108,
            "made": MADE, "computed_day_if_section_identifies_target": computed}


def printed(page, intro, clause):
    line = " ".join(page.split())
    match = re.search(r"\(b\) (.*?) \(i\) sections 82 to 91 .*? \(ii\) section 92 .*? "
                      r"\(iii\) (.*?) \(c\) in Part 5", line)
    require(match and match[1] == intro and match[2] == clause
            and "20th March 2012 Department of Energy and Climate Change" in line and line.endswith("2008 c.32 2"),
            "The original print does not corroborate the Part reference")


def history(sources):
    rows = {}
    for owner, hashes in FEEDS.items():
        feed = feed_for(sources, owner)
        require([p["sha256"] for p in feed["pages"]] == hashes, f"Changed feed at {owner}")
        rows[owner] = changes(sources, feed, owner)
    require(not rows[ITEM], "Review changes affecting the order")
    effect, = [e for e in rows[PARENT] if e["affected_path"] == PARENT + "/section/108"]
    stage, = effect["stages"]
    require(effect["id"] == "key-810ff4da4159c1feb404da9ea3675e5c" and effect["type"] == "coming into force"
            and effect["affecting_path"] == ITEM + "/" + CLAUSE
            and effect["attributes"]["Applied"] == "true" and effect["attributes"]["AffectedExtent"] == "E+W+S"
            and (stage["day"], stage["attributes"]["Qualification"]) == (APPOINTED, "wholly in force"),
            "Check the official attribution of section 108's start")
    return {"changes_to_order": 0, "parent_effect": effect["id"], "editorial_start": stage["day"],
            "editorial_extent": effect["attributes"]["AffectedExtent"],
            "raw_qualification": stage["attributes"]["Qualification"], "reader_status": stage["result"]}


def verify(sources):
    docs = [pinned(sources, {"url": url, "sha256": sha}) for url, sha in PINS.items()]
    order, parent, dated, resources, listing = docs
    details = appointment(order, parent)
    info, = order.root.iter(META + "Alternative")
    links = [n.get("href") for n in resources.root.find('.//*[@id="content"]').iter()
             if n.get("href", "").endswith(".pdf")]
    require(info.get("URI", "").replace("http:", "https:") == PRINT_URL and links == [PRINT_URL.removeprefix(TNA)]
            and "Correction slips if issued will be listed separately" in text(resources.root)
            and "There are no associated documents for this legislation." in text(resources.root)
            and not list(order.root.iter(META + "CorrectionSlip"))
            and "currently only available in its original format" in text(listing.root),
            "Check corrections and publication status")
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Original print differs")
    page = subprocess.check_output(["pdftotext", "-layout", "-f", "2", "-l", "2", str(PRINT), "-"], text=True)
    printed(page, details["lead"], details["limb"])
    return {"clause": ITEM + "/" + CLAUSE, "classification": "partMismatchInOriginalOrder",
            "review_day": AS_OF, "target": PARENT + "/section/108", "enacted_parent": placement(parent),
            "dated_parent": placement(dated), "dated_order": None, "listed_correction_slips": 0,
            "independent_whole_start": None, **details, **history(sources),
            "print": {"url": PRINT_URL, "sha256": PRINT_SHA, "pdf_page": 2, "printed_page": 2,
                      "metadata_bytes": int(info.get("Size")), "downloaded_bytes": PRINT.stat().st_size},
            "source_hashes": dict(sorted(sources.used.items())), "dependencies": {
                str(p): digest(p) for p in (Path("audit/energy_print_2011.py"), Path("audit/remote_gambling_2014.py"),
                                            Path("audit/provision_commencement.py"))}}


def proof(record):
    lines = ["import Std.Time", "open Std.Time", "",
             f'private def made : PlainDate := {day_term(record["made"])}',
             f'private def recorded : PlainDate := {day_term(record["editorial_start"])}',
             "example : made.addDays 1 = recorded := by decide +kernel", "",
             "-- A strict location test for the Part and the section named together.",
             "-- It does not decide the legal effect of an erroneous Part number."]
    for name in ("enacted_parent", "dated_parent"):
        for n in (2, 3):
            values = ", ".join(f'"{p}"' for p in record[name][f"part_{n}"])
            lines.append(f"private def {name}{n} : List String := [{values}]")
        target = f'"{record["section"]}"'
        lines.extend([f'example : {target} ∉ {name}{record["stated_part"]} := by decide +kernel',
                      f'example : {target} ∈ {name}{record[name]["actual_part"]} := by decide +kernel',
                      ('example : ["82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92"].all '
                       f'{name}2.contains = true := by decide +kernel'), ""])
    return "\n".join(lines)


def report(record):
    return f"""# Energy Act 2011 commencement order No. 1, article 2(b)(iii)

The [as-made article]({LISTING}) and [original print, page 2]({PRINT_URL}#page=2) place section 108
under Part 2. That Part of the enacted Act contains sections 79–103. Section 108 belongs to
[Part 3](https://www.legislation.gov.uk/ukpga/2011/16/part/3/enacted) under the crossheading
“Carbon dioxide pipelines”. The section number and description agree with
[section 108](https://www.legislation.gov.uk/ukpga/2011/16/section/108/enacted).
The preceding items in article 2(b) identify sections 82–92, which do belong to Part 2.

This is a confirmed inconsistency in the original order’s wording. The explanatory note identifies
section 108 as an intended subject. The [official resources page]({RESOURCES}) lists no correction slip.
The [changes feed for the order](https://www.legislation.gov.uk/changes/affected/uksi/2012/873)
reported no entries. The publisher describes the order as available only in original format.
This review makes no separate finding that the order’s limb remains in force on 11 December 2026.

## Published commencement and limits

The order was made on 20 March 2012. Its next-day rule gives 21 March 2012 if section 108 is the
intended target. The [Act’s changes feed](https://www.legislation.gov.uk/changes/affected/ukpga/2011/16)
expressly attributes that date to article 2(b)(iii), describes the section as wholly in force and
reports England, Wales and Scotland. The [dated Act](https://www.legislation.gov.uk/ukpga/2011/16/section/108/2026-12-11)
also records that date and still places the section in Part 3. This evidence supports the publisher’s
reading. The strict test requiring both the Part and section to match leaves the appointment qualified.
It makes no finding of legal invalidity.

The [Lean checks](Checked.lean) compare both editions’ Part memberships and the next day after making.
The [receipt](sources.json) records the source hashes, date rule, editorial effect and its raw
qualification. The print link served {record['print']['downloaded_bytes']:,} bytes against
{record['print']['metadata_bytes']:,} in XML metadata. The file hash and operative text were checked
and the rendered page inspected.

Run `python -m audit.energy_print_2011 --expect` with the captured cache and Poppler to recheck the
evidence and the Lean proof and compare all three outputs byte for byte.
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
                require((OUTPUT / name).read_bytes() == raw, f"Energy review changed at {name}")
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
    print(run(args.output, args.expect, args.download)["classification"])
