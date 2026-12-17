"""Check the Olympic Sunday trading suspension, repeal and conditional notice rules."""

import argparse
import json
import subprocess
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort_events import reference
from .primary_cohort_sources import manifest_write
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources

ACT = "ukpga/2012/12"
OUTPUT = Path("results/2026-12-11/primary-2012/olympic-trading")
MODEL = Path("UKLaw/Legislation/OlympicTrading2012.lean")
ONE = timedelta(days=1)


def calendar(events, first, last):
    opening = date.fromisoformat(events["olympic_opening"]["date"])
    closing = date.fromisoformat(events["paralympic_closing"]["date"])
    start, end = opening - timedelta(weeks=4), closing + timedelta(days=5)
    require(start <= first <= last <= end, "Suspension outside the Olympic period")
    require(first.weekday() == last.weekday() == 6, "Expected Sunday boundaries")
    count = (last - first).days + 1
    sundays = [str(d) for n in range(count) if (d := first + n * ONE).weekday() == 6]
    return {"opening": str(opening), "closing": str(closing), "period_start": str(start), "period_end": str(end),
            "first": str(first), "last": str(last), "days": count, "sundays": sundays, "repeal": str(last + ONE)}


def authority(sources, item, version, readings):
    words = source_words(sources.document(item, version), item)
    for key, fragment in readings.items():
        require(fragment in " ".join(words[key]), f"Review {item} {key}")


def evidence(sources, capture):
    doc = sources.document(ACT, "enacted")
    require(reference(doc) == capture["original"], "Original Act changed")
    assent, = [e.get("Date") for e in doc.root.iter(META + "EnactmentDate")]
    require([e.get("id") for e in doc.root.iter(LEG + "P1")] == [f"section-{n}" for n in (1, 2, 3)],
            "Changed section inventory")
    words = {k: " ".join(v) for k, v in source_words(doc, ACT).items()}
    require(len(words) == 23 and "Schedule 3" in words["section/1/2"]
            and "two months after" in words["section/2/1/b"] and "express statement" in words["section/2/3"]
            and "repealed immediately after" in words["section/3/1"]
            and "England and Wales only" in words["section/3/4"], "Review the Act")
    authority(sources, "ukpga/2006/12", "2012-09-09", {
        "section/1/3/c/i": "four weeks before the day of the opening ceremony",
        "section/1/3/c/ii": "fifth day after the day of the closing ceremony of the Paralympic Games"})
    authority(sources, "ukpga/1978/30", "2012-05-01", {
        "section/4/b": "beginning of the day on which the Act receives the Royal Assent",
        "schedule/1/crossheading/definitions": "“Month” means calendar month."})
    authority(sources, "ukpga/1994/20", "2012-07-22", {
        "schedule/1/paragraph/2/1": "a large shop shall not be open on Sunday",
        "schedule/3/paragraph/1/a": "permitted to be open on a Sunday by virtue of paragraph 2(3)",
        "schedule/3/paragraph/1/b": "loading control area",
        "schedule/3/paragraph/2": "before 9 a.m. on Sunday",
        "schedule/3/paragraph/2/a": "consent of the local authority",
        "schedule/3/paragraph/2/b": "in accordance with any conditions"})
    authority(sources, "ukpga/1996/18", "2012-05-01", {
        "section/41/3": "subject to section 42(2)", "section/42/2": "for “three months” of “one month”"})

    def day(key):
        value, = printed_date(words["section/" + key])
        return date.fromisoformat(value)

    result = calendar(capture["manual_ceremony_evidence"], day("1/3/a"), day("1/3/b"))
    require(day("2/1/b") + ONE == day("1/3/a"), "Wrong notice floor")
    notes = ["".join(n.itertext()) for n in sources.document(ACT, result["repeal"]).root.iter(LEG + "Commentary")]
    for n in (1, 2):
        require(any(note.startswith(f"S. {n} repealed (10.9.2012)") and "3(1)" in note for note in notes),
                "Missing repeal corroboration")
    require(sources.used == capture["official_source_hashes"], "Source identity or digest changed")
    return {**result, "assent": assent, "last_notice": str(day("2/4/b")), "notice_floor": str(day("2/1/b")),
            "repealed_sections": [1, 2], "repeal_notes": notes, "original_clauses": words,
            "official_source_hashes": sources.used, "manual_ceremony_evidence": capture["manual_ceremony_evidence"]}


def proof_source(result):
    tests = [f"{term} = {day_term(result[key])}" for term, key in [
        ("london.olympicOpening", "opening"), ("london.paralympicClosing", "closing"),
        ("begins london", "period_start"), ("ends london", "period_end"), ("assent", "assent"),
        ("first", "first"), ("last", "last"), ("repeal", "repeal"), ("lastNotice", "last_notice"),
        ("first.addDays (-1)", "notice_floor")]]
    listed = ", ".join(map(day_term, result["sundays"]))
    tests.extend([f"days = {result['days']}", f"sundays = [{listed}]", "sundays.length = 8",
                  "live assent = true", "suspended assent = false", "live last = true", "live repeal = false",
                  "suspended (first.addDays (-1)) = false", "suspended repeal = false",
                  "live (assent.addDays (-1)) = false", "live ⟨2026, 12, 11, by decide⟩ = false",
                  "openingRelief first .established = .established", "openingRelief last .unverified = .unverified",
                  "openingRelief first .ruledOut = .ruledOut", "openingRelief (first.addDays 1) .established = .ruledOut",
                  "openingRelief (first.addDays (-7)) .established = .ruledOut",
                  "openingRelief (last.addDays 7) .established = .ruledOut"])
    for sec, area, permit, expected in [(32399, "established", "ruledOut", "established"),
                                        (32400, "established", "ruledOut", "ruledOut"),
                                        (0, "established", "established", "ruledOut"),
                                        (0, "established", "unverified", "unverified"),
                                        (0, "ruledOut", "ruledOut", "ruledOut")]:
        tests.append(f"loadingBar ⟨first, {sec}⟩ (loadingSchedule .established .{area}) .established"
                     f" .{permit} = .{expected}")
    for given, one_month, expected in [
            ("2012-04-30", "ruledOut", None), ("2012-05-01", "ruledOut", "2012-07-21"),
            ("2012-05-21", "ruledOut", "2012-07-21"), ("2012-05-22", "ruledOut", "2012-07-22"),
            ("2012-07-09", "ruledOut", "2012-09-09"), ("2012-07-09", "established", "2012-08-08"),
            ("2012-07-09", "unverified", None), ("2012-07-10", "ruledOut", None)]:
        day = day_term(given)
        answer = f"some {day_term(expected)}" if expected else "none"
        tests.append(f"noticeEnd {day} (qualifies {day} .established .established) .{one_month} = {answer}")
    tests.extend(["qualifies lastNotice .established .unverified = .unverified",
                  "qualifies lastNotice .established .ruledOut = .ruledOut",
                  "deemedNoticeAtEnd lastNotice .established .established .established = some last",
                  "deemedNoticeAtEnd lastNotice .established .established .ruledOut = none",
                  "transitionalEnd .established .established .ruledOut = .established",
                  "transitionalEnd .established .unverified .ruledOut = .unverified",
                  "transitionalEnd .established .established .established = .ruledOut"])
    source = """import UKLaw.Legislation.OlympicTrading2012

open UKLaw.Legislation.OlympicTrading2012

namespace UKLaw.CheckedOlympicTrading2012

set_option maxHeartbeats 4000000
"""
    for i, test in enumerate(tests, 1):
        source += f"theorem check{i:02} : {test} := by decide +kernel\n"
    return source + "\nend UKLaw.CheckedOlympicTrading2012\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    result = evidence(OfficialSources(CACHE / "official", offline=not args.download), json.loads(args.capture.read_bytes()))
    result["capture_sha256"] = digest(args.capture)
    paths = [MODEL, Path("UKLaw/Interpretation/Periods.lean"), Path("UKLaw/Core.lean"), Path("audit/olympic_trading_2012.py"),
             Path("audit/commencement_catalogue.py"), Path("audit/primary_scope.py"), Path("audit/provision_commencement.py")]
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.OlympicTrading2012"], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Olympic trading replay differs")
        manifest_write(draft / "sources.json", result)
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, {len(result['sundays'])} Sundays.")


if __name__ == "__main__":
    main()
