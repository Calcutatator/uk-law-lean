"""Reproduce the 2012 original-text timing review, keeping application limits explicit."""

import argparse
import json
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import timing_references_2012 as refs
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import primary_readings
from .primary_cohort_sources import CATALOGUE, catalogue
from .primary_commencement import AS_OF, Rule, expected_day, prove
from .primary_lifecycle import legal_defaults
from .provision_assessment import pinned
from .recovered_appointments import provisions, require
from .reviewed_timing_2013 import effect_inventory
from .sources import CACHE, OfficialSources

ROOT = Path("results/2026-12-11/primary-2012")
ORIGINALS = ROOT / "primary-sources.json"
CAPTURE = "0f351e2aaa953acb5dd5a40608e4c596a821865f9f5742958a8403d813dd8608"
DEFAULTS = {"nia/2012/2", "nia/2012/4", "ukpga/2012/1", "ukpga/2012/12", "ukpga/2012/13"}
DEPENDENCIES = tuple(map(Path, (
    "audit/annual_timing_2012.py", "audit/timing_references_2012.py", "UKLaw/Legislation/TimingReferences2012.lean",
    "audit/reviewed_timing_2013.py", "audit/remote_gambling_2014.py", "audit/collect_effects.py", "audit/commencement_catalogue.py", "audit/primary_cohort.py", "audit/primary_commencement.py",
    "audit/primary_lifecycle.py", "audit/primary_cohort_sources.py", "audit/primary_scope.py",
    "audit/recovered_appointments.py", "audit/provision_assessment.py", "audit/sources.py",
    "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/Periods.lean",
    "UKLaw/Interpretation/Commencement.lean", "UKLaw/Interpretation/ProvisionAssessment.lean",
    "UKLaw/Interpretation/AppointedCommencement.lean",
)))


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def refine(row, words, index, defaults, initial, days):
    act = row["act"]
    maker, assent = row["maker"], row["assent"]["day"]
    cases, readings, prior = [], [], []
    require(len(initial) == len(row["readings"]), "Mismatched first-pass readings")
    start = Rule("commencement", "daysFromAssent", 0)
    tomorrow = Rule("commencement", "daysFromAssent", 1)
    months = Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 2, 0))

    def add(rule, included=(), excluded=(), **evidence):
        require(all(not p or p in index.paths for p in (*included, *excluded)), f"Invalid target at {act}/{clause}")
        outcome = expected_day(maker, assent, rule)
        cases.append((maker, assent, rule, outcome))
        readings.append({"clause": clause, "rule": asdict(rule), "outcome": outcome,
                         "included": included, "excluded": excluded, **evidence})

    if act in DEFAULTS:
        clause = None
        require(not initial and not row["headings"] and not row["unparsed"] and
                all(not any(w in text.lower() for w in ("come into force", "comes into force",
                    "into operation", "commencement", "shall commence")) for k, text in words.items()
                    if k.startswith("section/")), f"Reconsider express commencement at {act}")
        add(Rule("commencement", "statutoryDefault"), ("",), authority=defaults[maker])

    for reading, original in zip(row["readings"], initial, strict=True):
        clause = reading["clause"]
        key = act, clause
        if key == ("nia/2012/1", "section/7/1"):
            add(tomorrow, sections(1, 2, 6, 7, 8))
        elif key == ("nia/2012/1", "section/7/2"):
            add(Rule("commencement", "namedDay", "2012-04-01"), sections(3, 4, 5))
        elif key == ("nia/2012/3", "section/27/5"):
            add(Rule("deemedCommencement", "namedDay", "1997-01-01"), subject="amendments made by (1) and (2)")
        elif key == ("nia/2012/3", "section/27/6"):
            add(Rule("deemedCommencement", "statutoryEvent"), subject="amendments made by (3) and (4)",
                depends_on="section 78 of the Pensions (No. 2) Act (Northern Ireland) 2008",
                candidate_days=[days["pensions_assent"], days["pensions_remainder"]])
        elif key == ("nia/2012/3", "section/34/1"):
            add(tomorrow, subject="specified Part 2 amendments only for the exercise of the power")
        elif key == ("nia/2012/3", "section/34/2"):
            add(tomorrow, sections(1, 23, 25, 26, 28, 29, 30, 31, 34, 35) + ("schedule/1",))
        elif key == ("ukcm/2012/1", "section/3/2"):
            add(start, sections(2, 3))
            add(Rule("commencement", "byAppointment", "Archbishops of Canterbury and York jointly"),
                sections(1), limit="different days possible for different provisions or purposes")
        elif key == ("ukla/2012/1", "section/1"):
            add(start, subject="operation subject to section 3", appointed_day=words["section/3/1"])
            add(Rule("commencement", "byAppointment", "Board of BOI(UK)"), subject="appointed day for Act purposes",
                requirements=[words[p] for p in sections("3/2", "3/3")])
        elif key == ("ukla/2012/2", "section/1/3"):
            later = sections(11, 12) + ("schedule/1", "schedule/2")
            add(months, ("",), later)
            add(Rule("deemedCommencement", months.timing, months.value), later,
                sequence="immediately after the other provisions, same calendar day")
        elif key == ("asp/2012/5", "section/123/2"):
            add(Rule("commencement", "byAppointment", "Scottish Ministers"),
                subject="designated day subjects in section 123(2)(a) to (j)", constraint=words["section/122"])
        elif key == ("ukpga/2012/5", "section/108/4"):
            add(Rule("deemedCommencement", "statutoryEvent", days["limitation"]),
                depends_on="Limitation Act 1980 section 38",
                subject="amendments except for earlier proceedings")
        elif key == ("ukpga/2012/6", "section/12/2"):
            add(start, sections(1, 12))
            add(Rule("commencement", "byAppointment", "Treasury"), ("",), sections(1, 12))
        elif key == ("ukpga/2012/8", "section/3/2"):
            add(months, sections(1, 2))
        elif key == ("ukpga/2012/9", "section/25/9"):
            add(Rule("temporalApplication", "statutoryEvent", days["commencement_day"]),
                subject="defined day for section 25, not its own start", saving="SI 2013/1813 and subsequent changes reserved")
        elif key == ("ukpga/2012/14", "schedule/24/paragraph/28/1"):
            add(Rule("temporalApplication", "statutoryEvent"), subject="conditional enforcement rule",
                issue="whether separate appointments meet the statutory trigger")
        elif key == ("ukpga/2012/14", "schedule/20/paragraph/55/1"):
            add(Rule("commencement", "namedDay", "2013-01-01"),
                subject="amendments by paragraphs 3, 5 and 9, subject to the election saving")
        elif key == ("ukpga/2012/14", "schedule/24/paragraph/66/2"):
            add(Rule("temporalApplication", "namedDay", "2013-02-01"), subject="playing of machine games")
            add(Rule("deemedCommencement", "namedDay", "2013-02-01"),
                subject="Finance Act 2009 Schedules 55 and 56 for machine games duty")
        elif key == ("ukpga/2012/14", "schedule/26/paragraph/7/3"):
            add(Rule("commencement", "namedDay", "2015-10-01"), subject="paragraph 3(2) to (6), relevant supplies only")
        elif key == ("ukpga/2012/21", "section/122/1"):
            add(start, sections(109, 115, 116, 117, 118, "119/3", "119/4", "119/5", "119/6", 120, 121, 122, 123))
        elif key == ("ukpga/2012/21", "section/122/2"):
            add(months, sections(108, 113))
        elif key == ("ukpga/2012/23", "section/21/2"):
            add(start, subject="use of regulation or order powers only")
        elif key == ("ukpga/2012/23", "section/21/3"):
            add(start, sections(*range(16, 23)))
        else:
            readings.append(reading)
            cases.append(original)
            continue
        prior.append(reading)
    require(cases, f"No timing case at {act}")
    row.update(readings=readings, replaced=prior)
    return cases


def verify(work):
    require(digest(ORIGINALS) == CAPTURE, "Review the 2012 text choices again")
    manifest = json.loads(ORIGINALS.read_bytes())
    owners = catalogue(2012)
    require(manifest["year"] == 2012 and manifest["audit_date"] == str(AS_OF)
            and manifest["catalogue_sha256"] == digest(CATALOGUE)
            and manifest["acts"].keys() == {r["act"] for r in owners}, "Different catalogue")
    sources = OfficialSources(CACHE / "official", offline=True)
    defaults = legal_defaults(sources)
    evidence = refs.external(sources)
    cases, rows = [], {}
    for entry in owners:
        act = entry["act"]
        entry_source = manifest["acts"][act]
        pinned(sources, {"url": entry["source_url"], "sha256": entry["source_sha256"]})
        original = pinned(sources, entry_source["original"])
        require(original.url.endswith(f"/{act}/enacted/data.xml"), f"Check edition at {act}")
        index, initial = provisions(original), []
        timing, _, words, _ = primary_readings(act, original, None, index, sources, defaults, initial)
        require(timing["assent"]["printed_dates"] == (timing["assent"]["day"],), f"Check assent at {act}")
        cases.extend(refine(timing, words, index, defaults, initial, evidence["days"]))
        rows[act] = timing
    inventory = effect_inventory(sources, rows)
    require(inventory["other_cited_authorities"] == {"ukci/2013/1": 1}, "Review other cited appointments")
    evidence["church"] = refs.church(sources)
    return {"as_of": str(AS_OF), "effect_inventory": inventory, "year": 2012, "registrations": len(rows), "source_capture_sha256": CAPTURE,
            "acts": rows, "counts": dict(Counter(":".join(outcome[:2]) for *_, outcome in cases)),
            "default_readings": len(DEFAULTS), "unparsed_passages": sum(len(a["unparsed"]) for a in rows.values()),
            "proofs": prove(cases, work) + [refs.check(evidence, work)], "source_hashes": sources.used,
            "references": evidence,
            "model_and_parser_hashes": {str(p): digest(p) for p in DEPENDENCIES}, "in_force_denominator": None}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "primary-timing")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    args.output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=args.output.parent) as temp:
        work = Path(temp)
        result = verify(work)
        json_file(work / "coverage.json", result)
        require(not args.expect or args.expect.read_bytes() == (work / "coverage.json").read_bytes(),
                "The timing review changed")
        args.output.mkdir(exist_ok=True)
        for file in work.iterdir():
            file.replace(args.output / file.name)
        print(result["counts"], result["unparsed_passages"])


if __name__ == "__main__":
    main()
