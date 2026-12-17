"""Inventory 2010 original primary XML with independent bilingual date inputs for Welsh Measures."""

import argparse
import json
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from . import welsh_measures as welsh
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import CATALOGUE, WORK, catalogue
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import pinned, publication
from .provision_commencement import day_term
from .published_inventory import catalogue_entries, read_pages
from .recovered_appointments import require
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

ROOT = Path(f"results/{AS_OF}/primary-2010")
OUTPUT = ROOT / "originals"
TYPES = {"ukpga": "UnitedKingdomPublicGeneralAct", "ukla": "UnitedKingdomLocalAct",
         "asp": "ScottishAct", "nia": "NorthernIrelandAct", "ukcm": "UnitedKingdomChurchMeasure",
         "mwa": "WelshAssemblyMeasure"}
COUNTS = {"ukpga": 41, "ukla": 5, "asp": 18, "nia": 16, "ukcm": 3, "mwa": 8}
DEPENDENCIES = (*welsh.DEPENDENCIES, Path("audit/originals_2010.py"), Path("audit/provision_assessment.py"),
                Path("audit/provision_versions.py"), Path("audit/clml.py"))


def read(path):
    return json.loads(path.read_bytes())


def identity(doc, item, version, title):
    series, year, n = item.split("/")
    language = "cy" if version.endswith("welsh") else "en"
    url = xml_url(item, version)
    root = doc.root
    primary, = root.findall(META + "Metadata/" + META + "PrimaryMetadata")
    classification, = primary.findall(META + "DocumentClassification")
    require(year == "2010" and doc.url == url and root.tag == LEG + "Legislation"
            and identifier(root.get("IdURI", "")) == item and identifier(root.get("DocumentURI", "")) == item + "/" + version
            and root.get(welsh.LANG, "en") == language and root.findtext(".//" + welsh.DC + "language", language) == language,
            f"Different item, language or selector at {url}")
    for node, tag, value in ((classification, "DocumentCategory", "primary"),
                             (classification, "DocumentMainType", TYPES[series]),
                             (classification, "DocumentStatus", "final" if version.startswith("enacted") else "revised"),
                             (primary, "Year", year), (primary, "Number", n)):
        entry, = node.findall(META + tag)
        require(entry.get("Value") == value, f"Different {tag} at {url}")
    label = root.findtext(".//" + welsh.DC + "title", "")
    require(welsh.normal(label) == welsh.normal(title), f"Review title at {url}: {label} vs {title}")
    return label


def exceptional_dates(item, raw):
    """Preserve the two observed preamble forms and never assign a missing passage year."""
    text = welsh.normal(raw).rstrip(" :—–-")
    pattern = welsh.PREAMBLES["cy"]
    if item == "mwa/2010/7":
        pattern = pattern.replace("gymeradwywyd", "gymeradwywd").replace("Mawrhydi yn", "Mawrhydi an")
    match = re.fullmatch(pattern, text)
    require(match is not None, f"Review Welsh preamble at {item}")
    passed, approved = match.groups()
    day = welsh.parse_day(approved, "cy")
    if item == "mwa/2010/1":
        require(passed == "10 Tachwedd" and day == "2010-02-10", "Check partial passage date")
        return {"passed": None, "passage_fragment": passed, "approved_in_council": day}
    require(item == "mwa/2010/7" and (passed, approved) == ("2 Tachwedd 2010", "15 Rhagfyr 2010"),
            "Review Measure 7 dates")
    return {"passed": welsh.parse_day(passed, "cy"), "approved_in_council": day}


def measure(sources, reg, captured):
    item = reg["act"]
    require(captured.keys() == welsh.VERSIONS.keys() | {"effects"}, "Incomplete Welsh source set")
    editions = {}
    for key, version in welsh.VERSIONS.items():
        ref = captured[key]
        if key.endswith("_cy") and item in {"mwa/2010/1", "mwa/2010/7"}:
            doc = pinned(sources, ref)
            identity(doc, item, version, reg["title"].split(" / ")[1])
            preamble, = doc.root.findall(f"{LEG}Primary/{LEG}PrimaryPrelims/{LEG}PrimaryPreamble")
            raw = " ".join("".join(preamble.itertext()).split())
            stamp, = doc.root.iter(META + "EnactmentDate")
            editions[key] = {"preamble": raw, "preamble_dates": exceptional_dates(item, raw),
                             "metadata_enactment_date": date.fromisoformat(stamp.get("Date")).isoformat()}
        else:
            result = welsh.edition(sources, reg, key, ref)
            require(result is not None, f"Welsh edition not captured at {item}")
            editions[key] = {k: result[k] for k in ("preamble", "preamble_dates", "metadata_enactment_date")}
    en, cy = (editions[k]["preamble_dates"] for k in ("original", "original_cy"))
    require(en["approved_in_council"] == cy["approved_in_council"] and
            (en["passed"] == cy["passed"] or (item == "mwa/2010/1" and cy["passed"] is None
                                             and en["passed"] == "2009-11-10")), "Conflicting preamble dates")
    return {"editions": editions, "effects": welsh.effects(sources, item, captured["effects"]),
            "day": en["approved_in_council"], "both_passage_dates": cy["passed"] is not None}


def originals(sources, ordinary, measures):
    roster = catalogue_entries(read_pages(sources, f"{TNA}/primary/2010/data.feed?results-count=200"),
                               "primary", 2010, AS_OF)
    records = {row["act"]: row for row in catalogue(2010)}
    extra = welsh.registrations(sources, 2010)
    require(records.keys() == ordinary.keys() and measures.keys() == extra.keys()
            and roster.keys() == records.keys() | extra.keys() and len(roster) == 91
            and Counter(x.split("/")[0] for x in roster) == COUNTS, "Review the complete 2010 roster")
    results = {}
    for item in sorted(roster):
        reg = (extra if item in extra else records)[item]
        entry = asdict(roster[item])
        require(all(entry[k] == reg[k] for k in ("act", "title", "series", "date", "source_url", "source_sha256")),
                f"Different 2010 registration for {item}")
        capture = (measures if item in extra else ordinary)[item]
        source = capture["original"]
        doc = pinned(sources, source)
        if item in extra:
            extra_info = measure(sources, reg, capture)
            day = extra_info["day"]
            title = reg["title"].split(" / ")[0].removesuffix(" (repealed)")
            evidence = {"welsh": extra_info}
        else:
            require((capture["title"], capture["source"], capture["catalogue_page_sha256"]) ==
                    (reg["title"], reg["source_url"], reg["source_sha256"]), "Capture and registration disagree")
            title = reg["title"].removesuffix(" (repealed)")
            evidence = read_assent(doc)
            day = evidence["day"]
            require(day == reg["date"] and evidence["printed_dates"] == (day,), f"Recheck printed date at {item}")
        original_title = identity(doc, item, "enacted", title)
        paths = publication(doc, item, False)
        require(paths and all(p.startswith(item + "/") for p in paths), "Malformed English provision identifiers")
        results[item] = {**evidence, "day": day, "catalogue_date": reg["date"], "title": original_title,
                         "address_count": len(paths), "original": source}
    return results


def proof(rows):
    lines = ["import Std", "open Std.Time", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             "private def corroborated (english : PlainDate) (welsh : Option PlainDate) : Bool :=",
             "  welsh == some english",
             "theorem missingYear (day : PlainDate) : corroborated day none = false := by rfl",
             "private def records : List (String × String × Nat) := ["]
    lines.append(",\n".join(f'  ("{item}", "{item.split("/")[0]}", {row["address_count"]})' for item, row in rows.items()))
    lines += ["]", "example : (records.map (·.1)).Nodup := by decide +kernel",
              "example : records.length = 91 := by decide +kernel",
              "example : records.all (fun r => r.2.2 > 0) = true := by decide +kernel",
              f'example : (records.map (·.2.2)).sum = {sum(r["address_count"] for r in rows.values())} := by decide +kernel']
    for series, n in COUNTS.items():
        lines.append(f'example : (records.filter (·.2.1 == "{series}")).length = {n} := by decide +kernel')
    for item, row in rows.items():
        lines.append("-- " + item)
        value = row["day"]
        labels = [row["catalogue_date"]]
        if "welsh" in row:
            editions = row["welsh"]["editions"]
            en, cy = (editions[k]["preamble_dates"] for k in ("original", "original_cy"))
            day = cy["passed"]
            expected = str(row["welsh"]["both_passage_dates"]).lower()
            observed = "none" if not day else f"(some {day_term(day)})"
            lines += [f"example : corroborated {day_term(en['passed'])} {observed} = {expected} := by decide +kernel",
                      f"example : compare ({day_term(en['passed'])} : PlainDate) {day_term(cy['approved_in_council'])} ≠ .gt := by decide +kernel"]
            labels += [cy["approved_in_council"], *[v["metadata_enactment_date"] for v in editions.values()]]
        else:
            labels += list(row["printed_dates"])
        checks = [f"((({day_term(d)} : PlainDate) == {day_term(value)}) == {str(d == value).lower()})" for d in labels if d]
        lines.append("example : [" + ", ".join(checks) + "].all id = true := by decide +kernel")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    if expected:
        captures = read(expected / "sources.json")
    else:
        ordinary, measures = read(WORK / "2010/sources.json"), read(welsh.WORK / "2010/sources.json")
        require(ordinary["year"] == measures["year"] == 2010 and ordinary["audit_date"] == measures["as_of"] == str(AS_OF)
                and ordinary["catalogue_sha256"] == measures["catalogue_sha256"] == digest(CATALOGUE), "Wrong intake")
        captures = {"acts": {k: {name: v[name] for name in ("title", "source", "catalogue_page_sha256", "original")}
                             for k, v in ordinary["acts"].items()}, "measures": measures["measures"]}
    sources = OfficialSources(CACHE / "official", offline=True)
    rows = originals(sources, captures["acts"], captures["measures"])
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        json_file(work / "sources.json", captures)
        path = work / "Checked.lean"
        path.write_text(proof(rows))
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        result = {"year": 2010, "as_of": str(AS_OF), "series": COUNTS, "registrations": len(rows),
                  "original_english_addresses": sum(v["address_count"] for v in rows.values()), "acts": rows,
                  "in_force_denominator": None, "catalogue_sha256": digest(CATALOGUE), "proof_sha256": digest(path),
                  "source_sha256": digest(work / "sources.json"), "official_source_hashes": dict(sorted(sources.used.items())),
                  "dependencies": {str(p): digest(p) for p in DEPENDENCIES}}
        json_file(work / "coverage.json", result)
        if expected:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different 2010 {file.name}")
        output.mkdir(exist_ok=True)
        for file in work.iterdir():
            file.replace(output / file.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.output, args.expect)
    print(result["registrations"], result["original_english_addresses"])
