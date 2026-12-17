"""Reconcile the flagged 2015 commencement and wording readings with their sources."""

import argparse
import gzip
import json
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .instrument_dates import DAY_PARSE, calendar_day
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import effect_evidence
from .primary_lifecycle import read_assent
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

BASE = Path("results/2026-12-11/primary-2015")
OUTPUT = BASE / "justice-commencement"
JUSTICE = "nia/2015/9"
ORDER = "nisr/2016/387"
AS_OF = "2026-12-11"
MODEL = Path("UKLaw/Legislation/NorthernIrelandJusticeCommencement.lean")


def ledger(name, field, value):
    p = BASE / "provision-assessment"
    proof_receipt = json.loads((p / "coverage.json").read_bytes())
    require(digest(p / name) == proof_receipt["ledger_hashes"][name], f"Different cohort ledger for {name}")
    with gzip.open(p / name, "rt", encoding="utf-8") as file:
        return [r for r in map(json.loads, file) if r.get(field) == value]


def review_justice(sources):
    tests = {
        "section/102/8": ("incidental, supplementary, transitional and saving",),
        "section/106/1": ("day after this Act receives Royal Assent",),
        "section/106/1/d": ("section 104 and Schedule 8;",),
        "section/106/2": ("The other provisions of this Act", "the Department may by order appoint"),
        "schedule/8/paragraph/1": ("Nothing in Part 1 affects",),
        "schedule/8/paragraph/2": ("immediately before section 4 comes into operation",),
        "schedule/8/paragraph/2/a": ("first directions given under section 2",),
        "schedule/8/paragraph/2/b": ("the whole or the largest part",),
        "schedule/8/paragraph/3": ("immediately before section 5 comes into operation",),
    }
    original = sources.document(JUSTICE, "enacted")
    clauses = checked(original, JUSTICE, tests)
    receipts = [reference(original)]
    normalized = {path: comparable_wording((wording,)) for path, wording in clauses.items()}
    for version in ("2016-10-30", AS_OF):
        edition = sources.document(JUSTICE, version)
        wording = checked(edition, JUSTICE, tests)
        require(normalized == {path: comparable_wording((value,)) for path, value in wording.items()},
                f"The reviewed enabling wording changed in {version}")
        receipts.append(reference(edition))
    rules = sources.document(ORDER, "made")
    appointments = checked(rules, ORDER, {
        "article/2": ("day appointed for the coming into operation",),
        "article/2/d": ("section 4 (lay magistrates)",),
        "article/2/e": ("section 5 (justices of the peace)",),
        "article/2/l": ("in Schedule 8",),
        "article/2/l/i": ("paragraph 1",),
        "article/2/l/ii": ("paragraph 2",),
        "article/2/l/iii": ("paragraph 3",),
    })
    order_day, = DAY_PARSE.finditer(appointments["article/2"])
    act_feed = json.loads((BASE / "original-commencement-capture.json").read_bytes())["acts"][JUSTICE]["effects"]
    order_feed = json.loads((BASE / "order-changes.json").read_bytes())["orders"][ORDER]
    require(act_feed["complete"] and order_feed["complete"] and order_feed["unique_entries"] == 0,
            "The reviewed order or Act has unclear later changes")
    effect_evidence(sources, order_feed)
    recorded = {effect["affected_label"] for effect in effect_evidence(sources, act_feed)
                if effect["affecting_act"] == ORDER and effect["affecting_label"] == "art. 2(l)"}
    roots = {f"{JUSTICE}/schedule/8/paragraph/{n}" for n in range(1, 4)}
    require({f"Sch. 8 para. {n}" for n in range(1, 4)} <= recorded,
            "The publication effects no longer report all three appointments")
    clashes = ledger("lifecycle.jsonl.gz", "start", ["conflictingWholeDates"])
    expected = roots | {f"{JUSTICE}/schedule/8/paragraph/2/{label}" for label in ("a", "b")}
    require({row["path"] for row in clashes} == expected
            and all(row["territory"] == "northernIreland" for row in clashes),
            "The source review does not cover every conflicting 2015 commencement row")
    return {"act": receipts, "act_passages": clauses, "order": reference(rules), "order_passages": appointments,
            "order_changes": order_feed, "assent": read_assent(original)["day"], "order_day": calendar_day(order_day[0]),
            "covered_conflict_rows": sorted(expected)}


def review_welsh_wording(sources):
    rows = ledger("provisions.jsonl.gz", "result", "dateAndWordingDiffer")
    by_act = {act: sorted(r["path"] for r in rows if r["act"] == act) for act in {r["act"] for r in rows}}
    local = "anaw/2015/6"
    planning = "anaw/2015/4"
    require(set(by_act) == {local, planning}, "Review other 2015 wording flags")
    local_paths = [(p, int(p.split("/")[4])) for p in by_act[local]]
    local_groups = {
        "asc/2021/1": [p for p, n in local_paths if 2 <= n <= 39],
        "asc/2024/5": [p for p, n in local_paths if n in (40, 41)],
        "asc/2024/4": [p for p, n in local_paths if n == 43],
    }
    require(len(by_act[local]) == 59 and [len(group) for group in local_groups.values()] == [49, 9, 1],
            "The three omissions do not explain all local government flags")
    require(by_act[planning] == [f"{planning}/section/1/6/{label}" for label in ("a", "b")],
            "The planning substitution does not explain all planning flags")
    local_clauses = {
        "asc/2021/1": {
            "section/150/3": ("In the Local Government (Wales) Act 2015", "omit"),
            "section/150/3/b": ("sections 2 to 39",),
            "section/175/1/f": ("Part 7",),
            "section/175/2/j": ("section 150(1)", "(2)(b) and (c)"),
        },
        "asc/2024/5": {"schedule/1/paragraph/14/b": ("omit sections 40", "and 41")},
        "asc/2024/4": {"schedule/1/paragraph/6/3": ("Omit section 43",)},
    }
    local_review = {}
    for act, tests in local_clauses.items():
        amendment = sources.document(act, "enacted")
        local_review[act] = {"flagged_paths": local_groups[act], "amendment": reference(amendment),
                             "authority": checked(amendment, act, tests)}
    planning_amendment = sources.document("asc/2024/3", "enacted")
    planning_current = sources.document(planning, AS_OF)
    return {
        local: local_review,
        planning: {"flagged_paths": by_act[planning], "amendment": reference(planning_amendment),
                   "authority": checked(planning_amendment, "asc/2024/3", {
                       "schedule/3/paragraph/12/2": ("In section 1(6)", "the end substitute",
                                                      "either to the Welsh Ministers or a local planning authority"),
                   }), "edition": reference(planning_current), "edition_text": checked(planning_current, planning, {
                       "section/1/6": ("either to the Welsh Ministers or a local planning authority",),
                   })},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    justice = review_justice(sources)
    welsh = review_welsh_wording(sources)
    args.output.mkdir(parents=True, exist_ok=True)
    anchor = args.output / "SourceDates.lean"
    anchor.write_text("import UKLaw.Legislation.NorthernIrelandJusticeCommencement\n\n"
                      "open UKLaw.Legislation.NorthernIrelandJusticeCommencement Std.Time\n\n"
                      f"example : assentDay = {day_term(justice['assent'])} ∧\n"
                      f"    courtReorganisationDay = {day_term(justice['order_day'])} := by decide +kernel\n",
                      encoding="utf-8")
    cases = OUTPUT / "Cases.lean"
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandJusticeCommencement"], check=True)
    for proof in (anchor, cases):
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": AS_OF, "justice": justice, "welsh_wording": welsh,
               "model_sha256": digest(MODEL), "lean_proofs": {p.name: digest(p) for p in (anchor, cases)}}
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The review differs from the accepted sources")
    manifest_write(args.output / "sources.json", receipt)


if __name__ == "__main__":
    main()
