"""Reconcile the London Olympics traffic and licensing repeal with its express savings."""

import argparse
import subprocess
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_timing_2011 as timing
from . import olympic_trading_2012 as trading
from .bulk import json_file
from .bulk_inputs import digest
from .primary_2024_events import complete_changes
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT, BASE = "ukpga/2011/22", "ukpga/2006/12"
OUTPUT = timing.ROOT / "olympic-amendment"
MODEL = Path("UKLaw/Legislation/OlympicAmendment2011.lean")
CAPTURE = trading.OUTPUT / "capture.json"
TIMING = timing.ROOT / "primary-timing/coverage.json"
FILES = (MODEL, trading.MODEL, CAPTURE, TIMING, Path("audit/olympic_amendment_2011.py"),
         Path("audit/primary_2024_events.py"), Path("audit/olympic_trading_2012.py"),
         Path("UKLaw/Interpretation/Periods.lean"), Path("UKLaw/Core.lean"))


def evidence(sources):
    capture = timing.read(CAPTURE)
    events = capture["manual_ceremony_evidence"]
    final = date.fromisoformat(events["paralympic_closing"]["date"]) + timedelta(days=5)
    period = date.fromisoformat(events["olympic_opening"]["date"]) - timedelta(weeks=4)
    base = sources.document(BASE, "2012-09-09")
    ia = sources.document("ukpga/1978/30", "2012-05-01")
    for doc in (base, ia):
        require(capture["official_source_hashes"][doc.url] == doc.digest, "Prior source changed")
    terms = authority_passages(base, BASE)[0]
    general = authority_passages(ia, "ukpga/1978/30")[0]
    require("four weeks before the day" in terms["section/1/3/c/i"]
            and "ends with the fifth day after" in terms["section/1/3/c/ii"]
            and "unless the contrary intention appears" in general["section/16/1"]
            and "liability acquired, accrued or incurred" in general["section/16/1/c"]
            and "beginning of the day" in general["section/4/b"], "Review period and savings")
    for section, place in (("16A", "road in Greater London"), ("16C", "outside Greater London")):
        path = f"section/{section}"
        require(place in terms[path + "/3"]
                and "Part 6 of the Traffic Management Act 2004" in terms[path + "/4"]
                and "by virtue of section 15 or 16" in terms[path + "/4"]
                and all(term in terms[path + "/3/" + k] for k, term in
                        (("a", "section 14(1) or (4)"), ("b", "section 14(5B)"), ("c", "as applied by section 16"))),
                f"Check traffic routes in {path}")
    require("forms part of a bus lane" in terms["section/16C/3"], "Review bus lane test")
    for p, fragment in {"1": "a traffic commissioner is satisfied", "1/a": "a connection with the London Olympics",
                        "1/b": "sufficient time to dispose", "1/c": "could not have been made",
                        "2": "may direct", "2/b": "proposes to hold an inquiry", "3": "do not apply",
                        "4": "in its application to the inquiry", "6": "only during the London Olympics period",
                        "7": "does not affect the liability", "8": "vary or revoke", "9": "have regard to guidance"}.items():
        require(fragment in terms[f"section/16E/{p}"], f"Check licensing clause {p}")
    original = sources.document(ACT, "enacted")
    review = timing.read(TIMING)["acts"][ACT]
    words = authority_passages(original, ACT)[0]
    start, = review["readings"]
    require(review["original"]["sha256"] == original.digest
            and review["day"] == read_assent(original)["day"] == "2011-12-14"
            and start["clause"] == "section/10/1" and "preceding provisions" in words["section/10/1"]
            and start["outcome"] == ["dated", "commencement", "2012-02-14"]
            and "Sections 4 to 9 are repealed at the end" in words["section/10/2"]
            and "or prevent any liability arising" in words["section/10/3"]
            and "as if sections 4 to 8" in words["section/10/3"]
            and "section 16 of the Interpretation Act 1978" in words["section/10/4"]
            and "England and Wales only" in words["section/10/7"]
            and "places in England" in words["section/10/9/a"]
            and "in or in respect of England" in words["section/10/9/b"], "Review s.10")
    changes = complete_changes(sources, feed_for(sources, ACT))
    change, = [e for e in changes if e["type"] == "repealed"]
    stage, = change["stages"]
    require(change["affecting_path"] == ACT + "/section/10/2" and change["affected_label"] == "s. 4-9"
            and stage["day"] == str(final) and stage["qualification"] == "whole" and stage["additional_scope"]
            and [r["path"] for r in change["savings"]] == [ACT + "/section/10/" + s for s in ("3", "4")],
            "Review repeal and savings annotations")
    roots = [f"{ACT}/section/{n}" for n in range(4, 10)]
    current = publication(sources.document(ACT, str(AS_OF)), ACT, True)
    displayed = {}
    for root in roots:
        view, = current[root]
        require("displayedWording" in view["readings"] and
                view["extent"] == ("england", "wales") + (("scotland",) if root.endswith("/9") else ()),
                "Revisit dated display and extent")
        displayed[root] = view
    return {"as_of": str(AS_OF), "manual_ceremony_evidence": events, "period_start": str(period),
            "last_day": str(final), "first_repealed_day": str(final + timedelta(days=1)),
            "assent": review["day"], "preceding_start": start["outcome"][2], "roots": roots,
            "dated_display": displayed, "change": change, "section_10": {p: w for p, w in words.items()
                                                                      if p.startswith("section/10/")},
            "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(row):
    d = {k: day_term(row[k]) for k in ("assent", "preceding_start", "period_start", "last_day", "first_repealed_day")}
    checks = [f"{name} = {d[key]}" for name, key in (
        ("royalAssent", "assent"), ("precedingStart", "preceding_start"), ("begins london", "period_start"),
        ("finalDay", "last_day"), ("firstRepealedDay", "first_repealed_day"))]
    for n in range(4, 10):
        for day, live in (("(precedingStart.addDays (-1))", "false"), ("precedingStart", "true"),
                          ("finalDay", "true"), ("firstRepealedDay", "false")):
            checks.append(f"ordinaryWindow {n} {day} = some {live}")
    checks.extend([
        "ordinaryWindow 3 firstRepealedDay = none", "ordinaryWindow 10 firstRepealedDay = none",
        "contravention .londonTraffic .greaterLondon .notice14_5B .established .established .ruledOut = .established",
        "contravention .busLane .outsideLondonBusLane .eventOrder16 .established .established .unverified = .unverified",
        "contravention .busLane .outsideLondonOther .order14_4 .established .established .ruledOut = .ruledOut",
        "englishConnection .ruledOut .established = .established",
        "(afterRepeal .established .established .unverified 8).chargeAsIfUnrepealed = .established",
        "(afterRepeal .established .unverified .established 7).liabilityPreserved = .unverified",
        "(afterRepeal .ruledOut .established .unverified 7).liabilityPreserved = .ruledOut",
        "qualifies .established .established .unverified .established = .unverified",
        "qualifies .established .established .established .ruledOut = .ruledOut",
        "(consequences .established .ruledOut .established .established .established).publicationWaived = .ruledOut",
        "(consequences .established .established .ruledOut .established .established).inquiryRuleModified = .ruledOut",
        "variation ((begins london).addDays (-1)) .established = .ruledOut",
        "variation (begins london) .established = .established", "variation finalDay .unverified = .unverified",
        "variation firstRepealedDay .established = .ruledOut"])
    lines = ["import UKLaw.Legislation.OlympicAmendment2011", "open UKLaw.Legislation.OlympicAmendment2011",
             "open UKLaw.Legislation.OlympicTrading2012 (begins london)", "set_option maxHeartbeats 2000000"]
    return "\n".join(lines + [f"example : {t} := by decide +kernel" for t in checks]) + "\n", len(checks)


def run(output=OUTPUT, expected=None):
    data = evidence(OfficialSources(CACHE / "official", offline=True))
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        path = Path(temp) / "Checked.lean"
        code, data["checks"] = proof(data)
        path.write_text(code)
        subprocess.run(["lake", "build", "UKLaw.Legislation.OlympicAmendment2011"], check=True)
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(path.parent / "coverage.json", data)
        if expected:
            require(all(p.read_bytes() == (expected / p.name).read_bytes() for p in path.parent.iterdir()),
                    "Olympic amendment receipt differs")
        for p in path.parent.iterdir():
            p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["checks"], "calendar and rule checks")
