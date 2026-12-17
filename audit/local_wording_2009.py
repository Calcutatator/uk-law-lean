"""Cross-check two article errors in 2009 c.20 against print, correction slip, dates and effects."""

import argparse
import gzip
import json
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from . import local_appointments_2009 as appointments
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, read
from .effects_2009 import OUTPUT as EFFECTS
from .local_act_prints import download_pdf
from .originals_2009 import print_page
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources
from .tax_appointments_2009 import node, text

OUTPUT = ROOT / "local-wording"
ACT = appointments.ACT
SI = appointments.O2
LOCALISM = appointments.LOCALISM
DAY = str(AS_OF)
START, END = "2010-04-01", "2011-11-15"
SENTENCE = "A order under subsection (2) is to be made by statutory instrument."
PDF = "6c2357d44bb089709747258081aa67d58c30a67d7ba15685229972177c4bc94b"
SLIP = "710eb0ca81fb700a206543d85869f9e43493e0417ca83c9617d40ce62a37df5d"
CORRECTION = CACHE / "local-wording/ukpgacs_20090020_en.pdf"
OTHER = {
    "ukpga/2014/14": (
        "schedule/4/paragraph/149",
        "0d3e0a636dd21601d6a15ee1b3f34701c64c937a8068cefb794b435d3b2737b6",
    ),
    "uksi/2021/112": (
        "schedule/5/paragraph/16",
        "9011d538d38d3402ff47d3a9c5cbfe2ef5a43693b6a03a59d5a9f25f109e3160",
    ),
    "uksi/2024/414": (
        "schedule/1/paragraph/16",
        "68fca657eefadd6f5def2e4d23a87f6bac9d66834a04a9fb36e058d8729cb3b7",
    ),
}
PRIOR = appointments.OUTPUT / "coverage.json"
TIMING = appointments.OUTPUT / "timing.jsonl.gz"


def print_check(raw, n, page):
    heading = "Consequential and supplementary provision" if n == 67 else "Consequential provision"
    words = " ".join(raw.split())
    require(
        str(page) in words[:80].split()
        and words.count("(4) " + SENTENCE) == 1
        and f"{n} {heading} (1)" in words.split("(4) " + SENTENCE)[0],
        "Recheck PDF page, heading or article",
    )
    return {"printed_page": page, "heading": heading, "text": "(4) " + SENTENCE}


def correction(doc, sources, collect):
    (slip,) = doc.root.iter(META + "CorrectionSlip")
    url = f"{TNA}/{ACT}/pdfs/{CORRECTION.name}"
    require(
        slip.get("URI").replace("http:", "https:", 1) == url and slip.get("Date") == "2010-10-15",
        "Review official correction notices",
    )
    if collect:
        download_pdf(url, CORRECTION, sources)
    require(digest(CORRECTION) == SLIP, "Different correction slip")
    raw = subprocess.check_output(["pdftotext", "-layout", str(CORRECTION), "-"], text=True, timeout=40)
    require(
        "Page 24, section 29(7)" in raw
        and "section 284(4)" in raw
        and "section 248(4)" in raw
        and "July 2010" in raw
        and not re.search(r"\b(67|85)\b", raw),
        "Recheck slip scope",
    )
    text(doc, "section/29/7", "section 248(4)")
    return {
        "url": url,
        "sha256": SLIP,
        "metadata_date": slip.get("Date"),
        "printed": "July 2010",
        "section": "29(7)",
    }


def check_repeal(local):
    require(read_assent(local)["day"] == END, "Review assent")
    text(local, "section/109/1/b", "remaining provisions of Part 5")
    text(local, "section/109/2", "does not apply to", "section 85(1)", "Schedule 5", "Part 4 of Schedule 7")
    text(local, "section/237", "Schedule 25")
    text(local, "schedule/25/part/15", "Section 85(2) to (6)", "section 147(1)(b)")
    text(local, "section/239/5", "same extent as the provision")
    text(local, "section/239/6", "Transport Act 1968", "Local Government, Planning and Land Act 1980")
    text(local, "section/240/5", "on the day on which this Act is passed")
    text(local, "section/240/5/h", "section 109(1)(b) and (2) to (6)")
    text(local, "section/240/5/q", "Part 15 of Schedule 25", "section 237")
    text(local, "section/144", "binds the Crown")


def inherited(doc, path):
    parents = {e: p for p in doc.root.iter() for e in p}
    e = node(doc, path)
    out = []
    while e is not None:
        if e.get("RestrictExtent"):
            out.append({"node": e.tag.removeprefix(LEG), "extent": e.get("RestrictExtent")})
        e = parents.get(e)
    return out


def verify(sources, collect=False):
    a, d = (sources.document(ACT, v) for v in ("enacted", DAY))
    prior = read(PRIOR)
    require(
        a.digest == prior["original"]["sha256"]
        and d.digest == prior["sources"][d.url]
        and prior["outputs"][TIMING.name] == digest(TIMING),
        "Different source or appointment review",
    )
    with gzip.open(TIMING) as stream:
        dates = {r["path"]: r for r in map(json.loads, stream)}
    local = sources.document(LOCALISM, "enacted")
    si = sources.document(SI, "made")
    for item, doc in [(LOCALISM, local), (SI, si)]:
        control = prior["controls"][item]
        hist = feed_for(sources, item)
        require(
            doc.digest == control["sha256"] and hist == control["history"] and hist["complete"],
            "Review appointment and repeal controls",
        )
        for r in changes(sources, hist, item):
            if item == SI:
                require(r["affecting_act"] == SI and r["type"] == "coming into force", "Check later order changes")
            else:
                require(
                    not r["affected_label"].startswith(("s. 109", "s. 239", "s. 240", "Sch. 25 Pt. 15", "s. 144")),
                    "Check repeal changes",
                )
    check_repeal(local)
    for doc in (a, d):
        text(doc, "section/147/1/b", "67(2) to (6)", "extend also to Scotland and Northern Ireland")
    text(a, "section/147/1/b", "85(2) to (6)")
    text(a, "section/148/3/b", "remaining provisions", "Secretary of State")
    text(a, "section/148/5", "Part 5", "Secretary of State")
    text(si, "article/4", "come into force on 1st April 2010")
    require("85(2)" not in text(d, "section/147/1/b"), "Check extent amendment")
    text(d, "section/85/1", "Schedule 5")
    feed = read(EFFECTS / "coverage.json")["feeds"][ACT]
    records = changes(sources, feed, ACT)
    require(feed["complete"] and len(records) == 869, "Review complete changes")
    scope = [
        r
        for r in records
        if re.match(r"^s\. (67|85)\b", r["affected_label"])
        or any(q["path"].startswith((ACT + "/section/67", ACT + "/section/85")) for q in r["affected_refs"])
    ]
    require(
        len(scope) == 4
        and {
            (r["affected_label"], r["affecting_act"], r["affecting_label"], r["type"], t["day"])
            for r in scope
            for t in r["stages"]
        }
        == {
            ("s. 67", SI, "art. 4(n)", "coming into force", START),
            ("s. 85", SI, "art. 4(cc)", "coming into force", START),
            ("s. 85(2)-(6)", LOCALISM, "s. 109(1)(b)", "repealed", END),
            ("s. 85(2)-(6)", LOCALISM, "Sch. 25 Pt. 15", "repealed", END),
        },
        "Review section-specific changes",
    )
    broader = [r for r in records if r["affected_label"] in ("Act", "Pt. 3", "Pt. 5")]
    require(len(broader) == 3 and {r["affecting_act"] for r in broader} == set(OTHER), "Review broader effects")
    for item, (path, pin) in OTHER.items():
        doc = sources.document(item, "enacted" if item.startswith("ukpga") else "made")
        require(doc.digest == pin, "Check broader authority")
        if item.startswith("ukpga"):
            text(doc, path, "an industrial and provident society", "a registered society")
        else:
            text(doc, path, "paragraph 9(1)(a) of Schedule 5B")
    comments = [" ".join("".join(e.itertext()).split()) for e in d.root.iter(LEG + "Commentary")]
    cases = {}
    for n, pdf, page, letter, power in [(67, 59, 51, "n", "3/b"), (85, 68, 60, "cc", "5")]:
        path = f"section/{n}/4"
        raw, printed = print_page(a, ACT, "en", pdf)
        require(printed["sha256"] == PDF and text(a, path) == "4 " + SENTENCE, "Review original")
        printed.update(print_check(raw, n, page))
        origin = dates[ACT + "/" + path]
        text(si, "article/4/" + letter, f"section {n}")
        require(
            origin["kind"] == "exact"
            and origin["day"] == START
            and origin["basis"] == SI + "/article/4/" + letter,
            "Check original appointment",
        )
        require(
            any(f"S. {n} in force at 1.4.2010" in c and "2009/3318" in c for c in comments),
            "Check commencement note",
        )
        revised = text(d, path)
        metadata = inherited(d, path)
        if n == 67:
            require(
                revised == "4 " + SENTENCE and metadata[0] == {"node": "Body", "extent": "E+W"},
                "Check wording or inherited extent",
            )
        else:
            require(
                re.fullmatch(r"4( \.)+", revised)
                and node(d, path).get("RestrictStartDate") == END
                and any("S. 85(2)-(6) repealed (15.11.2011)" in c for c in comments),
                "Check removal",
            )
        cases[str(n)] = {
            "path": ACT + "/" + path,
            "original_text": text(a, path),
            "day_text": revised,
            "print": printed,
            "start": START,
            "basis": origin["basis"],
            "power": ACT + "/section/148/" + power,
            "extent": "E+W+S+N.I.",
            "extent_basis": ACT + "/section/147/1/b",
            "dated_extent_metadata": metadata,
            "status": "retained" if n == 67 else "repealed",
            "repeal": None if n == 67 else END,
            "effect_ids": [r["id"] for r in scope if r["affected_label"].startswith(f"s. {n}")],
        }
    return {
        "as_of": DAY,
        "act": ACT,
        "cases": cases,
        "slip": correction(a, sources, collect),
        "effects": len(records),
        "act_level": [r["id"] for r in broader],
        "sources": dict(sorted(sources.used.items())),
        "inputs": {
            str(p): digest(p)
            for p in (PRIOR, TIMING, EFFECTS / "coverage.json", Path("audit/local_wording_2009.py"))
        },
    }


def report(result):
    print_url = result["cases"]["67"]["print"]["url"]
    return f"""# Local Democracy, Economic Development and Construction Act 2009

Both original subsections read “{SENTENCE}” This is a grammatical error in the original print and enacted XML. Only **section 67(4)** retains it on 11 December 2026. No conclusion about invalidity or the exercise of the power follows.

| Provision | Original print checked visually | Start | Dated text |
| --- | --- | --- | --- |
| [67(4)]({TNA}/{ACT}/section/67/enacted) | [p.51, PDF 59]({print_url}#page=59) | 1 April 2010, art.4(n) | [Wording retained]({TNA}/{ACT}/section/67/{DAY}) |
| [85(4)]({TNA}/{ACT}/section/85/enacted) | [p.60, PDF 68]({print_url}#page=68) | 1 April 2010, art.4(cc) | [Repeal dots]({TNA}/{ACT}/section/85/{DAY}) from 15 November 2011 |

The [correction slip]({result["slip"]["url"]}) dated July 2010 (metadata 15 October) corrects a cross-reference in section 29(7) alone. Neither subsection above is corrected.

[SI 2009/3318 art.4]({TNA}/{SI}/article/4/made) appoints both whole sections under [section 148(3)(b) and (5)]({TNA}/{ACT}/section/148/enacted). The order and [appointment ledger](../local-appointments/REPORT.md) agree. [Section 147(1)(b) as enacted]({TNA}/{ACT}/section/147/enacted) expressly extends both subsections throughout the UK. Its [dated text]({TNA}/{ACT}/section/147/{DAY}) still does so for section 67(2)–(6). The nearest XML extent on section 67(4) is inherited from the body and says England and Wales only. This review follows the express statutory exception. Extent alone does not determine territorial application.

[Localism Act 2011 section 109(1)(b) and (2)]({TNA}/{LOCALISM}/section/109/enacted) removes the remaining Part 5, except section 85(1), Schedule 5 and Part 4 of Schedule 7. [Schedule 25 Part 15]({TNA}/{LOCALISM}/schedule/25/part/15/enacted) lists section 85(2)–(6) and the related extent words. [Section 239(5)–(6)]({TNA}/{LOCALISM}/section/239/enacted) carries the relevant extent and [section 240(5)(h),(q)]({TNA}/{LOCALISM}/section/240/enacted) starts these repeals on Royal Assent. The two repeal entries record one removal. This check leaves the effect on earlier orders and accrued rights open.

The [receipt](sources.json) records the print, slip, dated sources, appointment and change identifiers. Of {result["effects"]} captured changes, four directly concern these sections. Three broader entries concern [a society-name substitution]({TNA}/ukpga/2014/14/schedule/4/paragraph/149/enacted) and Schedule 5B paragraph 9(1)(a) modifications in [2021]({TNA}/uksi/2021/112/schedule/5/paragraph/16/made) and [2024]({TNA}/uksi/2024/414/schedule/1/paragraph/16/made). None changes the sentence.

Replay from the official cache with Poppler installed

    python -m audit.local_wording_2009 --output .audit-cache/local-wording/replay --expect {OUTPUT}
"""


def run(output=OUTPUT, expected=None, collect=False):
    result = verify(OfficialSources(CACHE / "official", offline=not collect), collect)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        note = work / "REPORT.md"
        note.write_text(report(result), encoding="utf-8")
        result["outputs"] = {note.name: digest(note)}
        json_file(work / "sources.json", result)
        if expected:
            if expected.name == "sources.json":
                expected = expected.parent
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), "Different " + p.name)
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--collect", action="store_true")
    args = parser.parse_args()
    print({k: v["status"] for k, v in run(args.output, args.expect, args.collect)["cases"].items()})
