"""Reconcile London local appointments without treating Gazette evidence as full proof."""

import argparse
import json
import subprocess
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import Request, urlopen
from xml.etree import ElementTree as ET

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK, manifest_write
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, META, TNA, OfficialSources

ACT = "ukla/2013/5"
OUTPUT = Path("results/2026-12-11/primary-2013/london")
MODEL = Path("UKLaw/Legislation/LondonAppointments2013.lean")
STORE = WORK / "2013" / "london"
PRINT = STORE / "ukla_20130005_en.pdf"
GAZETTE = "https://www.thegazette.co.uk"
NOTICES = {
    "tfl": ("2469308", "tflHighways", ["attachment"], "1st April 2016", [
        "Transport for London (TfL) has decided to exercise the powers",
        "TfL has fixed an appointed day to commence the application of these powers with effect from 1st April 2016",
        "on roads for which it is the highway authority", "published by London Councils"]),
    "hackney": ("2662990", "hackney", ["attachment", "sectionFive"], "16th January 2017", [
        "On November 30th 2016, the London Borough of Hackney by resolution of Full Council",
        "set the appointed day of 16th January 2017 to adopt sections 4 (except subsection (13)) and 5",
        "come into effect on the appointed day, 16th January 2017"]),
    "barnet": ("4457179", "barnet", ["skips"], "6th November 2023", [
        "on 11th July 2023 the Council of the London Borough of Barnet",
        "passed a resolution to adopt part 3 of the 2013 Act in respect of the whole of the Borough",
        "Part 3 of the 2013 Act will come into operation on 6th November 2023"]),
}


def check_join(original, first, second):
    require("without the written consent of thestatutory undertaker in question." in original,
            "The original XML no longer has the joined word")
    require(first.endswith("without the written consent of the")
            and "Part 2—Highways: miscellaneous 5 statutory undertaker in question. (10)" in second,
            "Recheck the original print at the page break")
    return {"clause": "section/4/9", "kind": "xmlPageJoin", "printed_pages": [4, 5], "pdf_pages": [7, 8]}


def verify_print(sources, doc, pin, original):
    url = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
    require(pin["url"] == url and any(n.get("URI", "").replace("http:", "https:") == url
                                     for n in doc.root.iter(META + "Alternative")), "Wrong print identity")
    if not sources.offline:
        download_pdf(url, PRINT, sources)
    require(digest(PRINT) == pin["sha256"], "Original print differs")
    text = subprocess.check_output(["pdftotext", "-layout", "-f", "4", "-l", "8", str(PRINT), "-"], text=True)
    front, first, second, third, fourth = [plain(p) for p in text.split("\f") if p.strip()]
    require("[18th December 2013]" in front
            and "period of two months beginning with the date on which it is passed" in first
            and "sections 4 (except subsection (13)) and 5" in first and "(b) Part 3." in first
            and "in a local newspaper circulating in their area and in the London Gazette" in second
            and "expiration of one month from the publication of the notice in the London Gazette" in second
            and "has been published by a joint committee" in fourth, "Printed commencement text changed")
    return check_join(original, third, fourth)


def gazette_bytes(key, pin, download=False):
    path = STORE / f"{key}.html"
    url = GAZETTE + "/notice/" + NOTICES[key][0]
    require(pin["url"] == url, "Wrong Gazette URL")
    if download and not path.is_file():
        with urlopen(Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"}), timeout=40) as response:
            data = response.read()
        require(sha256(data).hexdigest() == pin["sha256"], f"Published notice changed at {url}")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
    data = path.read_bytes()
    require(sha256(data).hexdigest() == pin["sha256"], f"Stored notice changed at {url}")
    return data


def gazette_notice(key, data):
    number, area, routes, named, phrases = NOTICES[key]
    root = ET.fromstring(data)
    identity = GAZETTE + "/id/notice/" + number
    require(root.get("IdURI") == identity, "Wrong Gazette identity")
    stamp, = [e for e in root.iter() if e.get("property") == "gaz:hasPublicationDate"]
    published = date.fromisoformat(stamp.get("content").split("T")[0])
    words = plain(" ".join(root.itertext()))
    require(stamp.get("about") == identity and "Edition: The London Gazette Notice ID: " + number in words
            and f"Publication date: {published.day} {published:%B %Y}" in words,
            "Published date or edition disagrees")
    require("London Local Authorities and Transport for London Act 2013" in words
            and all(fragment in words for fragment in phrases), "Notice date or scope changed")
    day, = printed_date(named)
    return {"notice": number, "area": area, "routes": routes, "gazetted": str(published), "announced": day,
            "local_newspaper_verified": False, "prior_code_verified": False, "independent_day": None}


def council_review(review, row):
    meeting, url = {
        "2662990": ("2016-11-30", "https://hackney.moderngov.co.uk/ieListDocuments.aspx?CId=112&MId=3801"),
        "4457179": ("2023-07-11", "https://barnet.moderngov.co.uk/ieListDocuments.aspx?CId=162&MId=11444"),
    }[row["notice"]]
    require(review["status"] == "manualTranscriptionOnly" and review["meeting"] == meeting
            and review["url"] == url, "Recheck the decision source")
    day, = printed_date(review["extract"])
    require(day == review["fixed_day"] and (day != row["announced"]) == (row["notice"] == "2662990"),
            "Recheck the conflicting Hackney dates or the matching Barnet dates")
    return {**row, "independent_day": day, "independent_day_source": review}


def evidence(sources, capture):
    doc = sources.document(ACT, "enacted")
    parent = json.loads((OUTPUT.parent / "primary-sources.json").read_bytes())["acts"][ACT]
    require(reference(doc) == capture["original"] == parent["original"], "Wrong original edition")
    assent, = [e.attrib["Date"] for e in doc.root.iter(META + "EnactmentDate")]
    require(assent == "2013-12-18", "Assent date changed")
    words = source_words(doc, ACT)
    clauses = {k: " ".join(v) for k, v in words.items() if k.startswith(("section/1/", "section/3/"))
               or k in ("section/4/9", "section/4/13", "section/4/14", "section/4/15", "section/5/1")}
    require(clauses == capture["clauses"], "Check the original commencement clauses")
    require([n.get("id") for n in doc.root.iter(LEG + "P1") if n.get("id")]
            == [f"section-{n}" for n in range(1, 21)], "Original section inventory changed")
    four = doc.root.find(".//*[@id='section-4']")
    require([n.get("id") for n in four.iter(LEG + "P2") if n.get("id")]
            == [f"section-4-{n}" for n in range(1, 16)], "Section 4 inventory changed")
    part = doc.root.find(".//*[@id='part-3']")
    require([e.get("id") for e in part.iter(LEG + "P1")] == [f"section-{n}" for n in range(7, 15)],
            "Part 3 inventory changed")
    join = verify_print(sources, doc, capture["original_print"], clauses["section/4/9"])
    notices = {key: gazette_notice(key, gazette_bytes(key, capture["gazette"][key], not sources.offline))
               for key in NOTICES}
    for key in ("hackney", "barnet"):
        notices[key] = council_review(capture["reviewed_decisions"][key], notices[key])
    for key, finding in {"tfl": "missingDecision", "hackney": "conflictingDays",
                         "barnet": "missingLocalNotice"}.items():
        notices[key]["finding"] = finding
    return {"assent": assent, "ordinary_day": "2014-02-18", "wording": join, "notices": notices,
            "established_local_starts": [], "scope": "original sections and three named Gazette notices"}


def proof_source(result):
    tests = [f"ordinaryDay {day_term(result['assent'])} = {day_term(result['ordinary_day'])}"]
    for number in range(1, 21):
        expected = {4: "splitSection", 5: "sectionFive"}.get(number, "skips" if 7 <= number <= 14 else "general")
        tests.append(f"route {number} none = .{expected}")
    for number in range(1, 16):
        tests.append(f"route 4 (some {number}) = .{'general' if number == 13 else 'attachment'}")
    for row in result["notices"].values():
        area = row["area"]
        published, day = day_term(row["gazetted"]), day_term(row["announced"])
        chosen = f"some {day_term(row['independent_day'])}" if row["independent_day"] else "none"
        outcome = row["finding"]
        tests.append(f"clearNoticeInterval {published} {day} = true")
        for route in row["routes"]:
            local = str(row["local_newspaper_verified"]).lower()
            code = str(row["prior_code_verified"]).lower()
            notice = f"⟨.{area}, .{route}, {published}, {day}, {chosen}, {local}, {code}⟩"
            tests.append(f"assess .{area} .{route} {notice} = .{outcome}")
            other = "barnet" if area != "barnet" else "hackney"
            tests.append(f"assess .{other} .{route} {notice} = .noMatchingNotice")
    # Counterfactual evidence tests. These are never returned as actual findings.
    gazetted, day = day_term("2016-12-12"), day_term("2017-01-16")
    tests.append(f"clearNoticeInterval {gazetted} {day_term('2017-01-12')} = false")
    tests.append(f"clearNoticeInterval {gazetted} {day_term('2017-01-13')} = true")
    for route, local, code, result_term in [
        ("attachment", "false", "true", ".missingLocalNotice"),
        ("attachment", "true", "false", ".missingCode"),
        ("attachment", "true", "true", f".supported {day}"),
        ("sectionFive", "true", "false", f".supported {day}"),
    ]:
        n = f"⟨.hackney, .{route}, {gazetted}, {day}, some {day}, {local}, {code}⟩"
        tests.append(f"assess .hackney .{route} {n} = {result_term}")
    source = """import UKLaw.Legislation.LondonAppointments2013

open Std.Time UKLaw.Legislation.LondonAppointments2013

namespace UKLaw.CheckedLondonAppointments2013

"""
    for i, test in enumerate(tests, 1):
        if i == len(tests) - 5:
            source += "\n-- Hypothetical boundary and evidence tests only. No local commencement is inferred.\n"
        source += f"theorem check{i:02} : {test} := by decide +kernel\n"
    return source + "\nend UKLaw.CheckedLondonAppointments2013\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download, timeout=40)
    capture = json.loads(args.capture.read_bytes())
    result = evidence(sources, capture)
    result["capture_sha256"] = digest(args.capture)
    result["official_source_hashes"] = {pin["url"]: pin["sha256"] for pin in [
        capture["original"], capture["original_print"], *capture["gazette"].values()]}
    paths = [MODEL, Path("UKLaw/Interpretation/Periods.lean"), Path("audit/london_appointments_2013.py"),
             Path("audit/commencement_catalogue.py"), Path("audit/primary_scope.py"), Path("audit/clml.py")]
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.LondonAppointments2013"], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "London appointment replay differs")
        manifest_write(draft / "sources.json", result)
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, three Gazette notices, no unconditional local starts.")


if __name__ == "__main__":
    main()
