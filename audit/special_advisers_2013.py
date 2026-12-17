"""Replay the two Northern Ireland commencement readings and selected adviser rules."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources

ROOT = Path("results/2026-12-11/primary-2013")
OUTPUT = ROOT / "special-advisers"
TIMING = ROOT / "primary-timing/coverage.json"
ACT, LATER, INTERPRETATION = "nia/2013/8", "nia/2021/3", "apni/1954/33"
MODEL = Path("UKLaw/Legislation/SpecialAdvisers2013.lean")
PERIODS = Path("UKLaw/Interpretation/NorthernIrelandPeriods.lean")

TIME = {
    "section/1/a": ("an Act of the Assembly",),
    "section/1/b": ("any provision of an Act",),
    "section/2/1": ("every enactment", "unless a contrary intention appears"),
    "section/3": ("a rule of construction", "not inconsistent with this Act"),
    "section/14/2": ("ascertained in any other manner", "immediately on the expiration of the day before"),
    "section/28/2": ("repeals or revokes", "save as in this section otherwise provided"),
    "section/28/2/b": ("previous operation",),
    "section/28/2/c": ("acquired, accrued or incurred",),
    "section/28/3": ("Nothing", "authorise the continuance in force"),
    "section/39/1": ("Greenwich mean time", "differ from Greenwich mean time"),
    "section/39/2": ("begin on, or to be reckoned from", "that day shall not be included"),
    "section/39/3": ("end on, or to be reckoned to", "that day shall be included"),
    "section/39/4": ("for the doing of anything", "first following day that is not a Sunday or a public holiday"),
    "section/39/5": ("whether or not", "clear days"),
    "section/39/6/a": ("midnight", "the point of time at which that day ends"),
    "section/39/6/c": ("a reference to a calendar month",),
    "section/39/8": ("Christmas Day, Good Friday", "bank holiday", "public thanksgiving or mourning"),
}

ORIGINAL = {
    "section/1/1": ("subsections (2) to (4)",),
    "section/1/2": ("Northern Ireland Civil Service by a Minister",),
    "section/1/3": ("only in order to advise",),
    "section/1/4": ("on or before the date the Minister ceases",),
    "section/2/1": ("Subject to subsection (2) and section 3",),
    "section/2/2": ("may refer the proposed appointment",),
    "section/2/3": ("incurs a serious criminal conviction", "terminates immediately"),
    "section/2/4": ("on the date of coming into operation", "terminates immediately"),
    "section/2/4/a": ("holds an appointment",),
    "section/2/4/b": ("before that date incurred a serious criminal conviction",),
    "section/2/5": ("to whom subsection (4) will apply", "within 21 days of this subsection"),
    "section/2/6": ("must inform the Department in writing whether",),
    "section/3/2": ("within 14 days of the referral",),
    "section/3/4": ("only eligible", "exceptional circumstances"),
    "section/3/4/a": ("having regard to the matters",),
    "section/3/4/b": ("proposed appointment", "outcome of the vetting procedures"),
    "section/3/5/a": ("contrition",), "section/3/5/b": ("all reasonable steps",), "section/3/5/c": ("victim",),
    "section/4/2": ("not reasonable",), "section/4/3": ("within 21 days from the day",),
    "section/4/4": ("High Court may make such order",),
    "section/5/1/a": ("immediate imprisonment of 5 years or more",),
    "section/5/1/b": ("imprisonment for life",),
    "section/5/1/c": ("indeterminate custodial sentence under Article 13",),
    "section/5/1/d": ("during the pleasure", "for life, or for 5 years or more", "Article 45"),
    "section/5/1/e": ("during the pleasure", "for life, or for 5 years or more", "section 73"),
    "section/5/2/a": ("Northern Ireland or elsewhere",),
    "section/5/2/b": ("before or after the coming into operation",),
    "section/5/3": ("(c), (d) and (e)", "equivalent sentences"),
    "section/6/1": ("after the end of each financial year",),
    "section/7/3": ("may permit", "in relation to another special adviser"),
    "section/11": ("transitional provisions",),
    "section/12/1": ("Sections 1, 2(5), 3, 4, 5, 7, 8, 9, 10, 12 and 13", "receives Royal Assent"),
    "section/12/2": ("Section 2(6)", "at the end of the period of 1 month after the day"),
    "section/12/3": ("The other provisions", "at the end of the period of 2 months after the day"),
    "schedule/paragraph/1": ("terminated by virtue of section 2(4)",),
    "schedule/paragraph/2": ("greater of",),
    "schedule/paragraph/2/a": ("3 months",),
    "schedule/paragraph/2/b": ("contractual severance payment",),
    "schedule/paragraph/3": ("Minister who appointed",),
    "schedule/paragraph/4": ("paragraph 2(b)", "6 months"),
}

LATER_RULES = {
    "section/1/1": ("Civil Service (Special Advisers) Act (Northern Ireland) 2013",),
    "section/1/2": ("section 7", "subsection (3) substitute"),
    "section/1/3": ("section 7", "after subsection (3) insert"),
    "section/1/4": ("section 8(3)",), "section/1/5": ("section 8, after subsection (5) insert",),
    "section/1/6": ("After section 8, insert",),
    "section/2/2": ("Order in Council 2007 is repealed",),
    "section/3/2": ("Order (Northern Ireland) 2016 is repealed",),
    "section/4/1": ("in post in the Executive Office", "2007", "three months, beginning with the day"),
    "section/4/2": ("in post", "2016", "three months, beginning with the day"),
    "section/4/3": ("not reappointed as a special adviser", "no other recompense is payable"),
    "section/4/4": ("Transitional provisions",),
    "section/14/1": ("Section 1(3)", "6 months beginning with the end of the day"),
    "section/14/2": ("other provisions", "on the day on which the Act receives Royal Assent"),
    "schedule/paragraph/1": ("in consequence of section 4(1) or 4(2)",),
    **{k: v for k, v in ORIGINAL.items() if k.startswith(("schedule/paragraph/2", "schedule/paragraph/3"))},
}

AMENDED = {
    "section/7/3": ("Within the Executive Office", "in that office"),
    "section/7/3A": ("disciplinary code",),
    "section/8/3/c": ("highest level",),
    "section/8/6": ("senior officer", "did not have regard to the code", "with effect from the giving"),
    "section/8/6/a": ("terminates before the notice",),
    "section/8/6/b": ("without prejudice", "payment in lieu of notice"),
    "section/8A/1": ("only a person duly appointed",),
}


def groups(doc, wording):
    body = doc.root.find(f".//{LEG}Body")
    ids = [node.get("id") for node in body.iter(LEG + "P1")]
    require(ids == [f"section-{n}" for n in range(1, 14)], "Review the enacted section list")
    second = body.find(".//*[@id='section-2']")
    require([n.get("id") for n in second.iter(LEG + "P2")] == [f"section-2-{n}" for n in range(1, 7)],
            "Review section 2")
    names = [str(n) for n in range(1, 14) if n != 2] + [f"2({n})" for n in range(1, 7)]
    immediate = re.findall(r"\d+(?:\(\d+\))?", wording["section/12/1"].split(" come into operation")[0])
    disclosure, = re.findall(r"Section (\d+\(\d+\)) comes", wording["section/12/2"])
    require(len(set(immediate)) == len(immediate) and set(immediate) < set(names)
            and disclosure not in immediate and disclosure in names, "Overlapping or unknown commencement targets")
    return {n: ("immediate" if n in immediate else "ministerialDisclosure" if n == disclosure else "remainder")
            for n in names}


def difference(original, current):
    def normalise(doc):
        return {k: plain(" ".join(v)).replace("’", "'") for k, v in doc.items()}
    old, new = normalise(original), normalise(current)
    require(old.keys() <= new.keys(), "Missing original provision")
    return {"changed": sorted(k for k in old if new[k] != old[k]), "added": sorted(new.keys() - old.keys())}


def verify_changes(sources, item):
    feed = feed_for(sources, item)
    rows = changes(sources, feed, item)
    expected = {("s. 7(3)", "substituted", "s. 1(2)"), ("s. 7(3A)-(3C)", "inserted", "s. 1(3)"),
                ("s. 8(3)(c)", "inserted", "s. 1(4)"), ("s. 8(6)(7)", "inserted", "s. 1(5)"),
                ("s. 8A", "inserted", "s. 1(6)")} if item == ACT else {("s. 11", "restricted", "reg. 7(3)")}
    authority = LATER if item == ACT else "uksi/2024/404"
    require(all(x["affecting_act"] == authority for x in rows) and len(rows) == len(expected) and
            {(x["affected_label"], x["type"], x["affecting_label"]) for x in rows} == expected,
            "Review the scope of later amendments")
    for row in rows:
        stage, = row["stages"]
        day = "2024-04-12" if item == LATER else ("2021-09-22" if row["affecting_label"] == "s. 1(3)" else "2021-03-22")
        require(stage["day"] == day and not stage["commencing_savings"]
                and stage["attributes"]["Applied"] == "true", "Review the change date or an express saving")
    return {"feed": feed, "effects": [{"affected": x["affected_label"], "type": x["type"],
             "authority": authority, "clause": x["affecting_label"], "stages": x["stages"]} for x in rows]}


def review_dates(words, dated, annual):
    boundary = annual["boundary_review"]
    note, = (plain("".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary")
             if "s. 2(6) in operation" in "".join(n.itertext()))
    require(boundary["act"] == ACT and not boundary["resolved"] and boundary["annotation"] == note,
            "The annual calendar review or section 2 annotation changed")
    dates = []
    for row in boundary["dates"]:
        months, = re.findall(r"period of (\d+) months? after the day on which the Act receives Royal Assent",
                             words[row["clause"]])
        (d, m, y), = re.findall(r" at (\d+)\.(\d+)\.(\d+) see s\. 12\(" + str(int(months)+1) + r"\)", note)
        require(row["publisher"] == f"{y}-{int(m):02d}-{int(d):02d}", "Annotation date differs")
        dates.append({**row, "months": int(months)})
    require([x["months"] for x in dates] == [1, 2], "Missing commencement period")
    return dates, note


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    annual = json.loads(TIMING.read_bytes())
    original = json.loads((ROOT / "primary-sources.json").read_bytes())["acts"][ACT]["original"]
    latest = json.loads((ROOT / "dated-sources.json").read_bytes())["by_act"][ACT]
    acts = {}
    documents = {}
    for item, tests in ((ACT, ORIGINAL), (LATER, LATER_RULES)):
        doc = sources.document(item, "enacted")
        current = sources.document(item, str(AS_OF))
        documents[item] = (doc, current)
        assent = doc.root.find(f".//{META}EnactmentDate").get("Date")
        interpretation = sources.document(INTERPRETATION, assent)
        before, after = source_words(doc, item), source_words(current, item)
        diff = difference(before, after)
        if item == ACT:
            require(original == reference(doc) and all(latest[k] == v for k, v in reference(current).items())
                    and assent == annual["acts"][ACT]["assent"]["day"], "Annual manifest mismatch")
            require(diff["changed"] == ["section/7/3"] and len(diff["added"]) == 19 and
                    all(k.startswith(("section/7/3", "section/8/", "section/8A/")) for k in diff["added"]),
                    "Recheck the 2013 wording against amendments")
        else:
            require(not any(diff.values()) and "schedule/paragraph/4" not in before,
                    "Check the later payment rule and amendments")
        acts[item] = {"original": reference(doc), "dated": reference(current), "assent": assent,
                      "interpretation": {**reference(interpretation), "words": checked(interpretation, INTERPRETATION, TIME)},
                      "words": checked(doc, item, tests), "comparison": diff, "changes": verify_changes(sources, item)}
    doc, dated = documents[ACT]
    words = acts[ACT]["words"]
    require(annual["boundary_review"]["interpretation"] == acts[ACT]["interpretation"]["words"]["section/39/2"],
            "The 1954 Act differs from the annual timing receipt")
    dates, annotation = review_dates(words, dated, annual)
    snapshots = {}
    for row in dates:
        for key in ("publisher", "exclusion_reading"):
            day = row[key]
            snapshot = sources.document(ACT, day)
            schedule = snapshot.root.find(f".//{LEG}Schedule")
            start = schedule.get("RestrictStartDate")
            require(start == dates[1]["publisher"] and schedule.get("Match") == ("false" if day < start else None),
                    "Schedule start metadata differs")
            snapshots[day] = {**reference(snapshot), "schedule_start": start, "match": schedule.get("Match")}
    return {"as_of": str(AS_OF), "acts": acts, "amended_words": checked(dated, ACT, AMENDED),
            "dates": dates, "annotation": annotation, "snapshots": snapshots, "groups": groups(doc, words),
            "legal_date_selected": False, "model_sha256": digest(MODEL), "periods_sha256": digest(PERIODS),
            "calendar_rule_sha256": digest(Path("UKLaw/Interpretation/Periods.lean")),
            "reader_sha256": digest(Path(__file__))}


def proof(result):
    tests = ["""import UKLaw.Legislation.SpecialAdvisers2013

open Std.Time UKLaw UKLaw.Legislation.SpecialAdvisers2013 UKLaw.Interpretation.NorthernIrelandPeriods
"""]
    for act, name in ((ACT, "assent"), (LATER, "laterAssent")):
        tests.append(f"example : {name} = {day_term(result['acts'][act]['assent'])} := by decide +kernel")
    for section, group in result["groups"].items():
        n, _, sub = section.partition("(")
        selection = f" (some {sub[:-1]})" if sub else ""
        tests.append(f"example : group {n}{selection} = some .{group} := by decide +kernel")
    for row in result["dates"]:
        m = row["months"]
        group = "ministerialDisclosure" if m == 1 else "remainder"
        last, following = day_term(row["publisher"]), day_term(row["exclusion_reading"])
        tests.append(f"""
-- {row['clause']}, alternatives preserved in the 2013 timing receipt.
example : calendarMonths assent {m} .ruledOut = some ⟨assent.addDays 1, {last}⟩ ∧
    starts .publisher .{group} = some {last} ∧
    starts .followingDay .{group} = some {following} ∧
    commonFinding (fun r => operative r .{group} {last}) = .unverified ∧
    commonFinding (fun r => operative r .{group} {following}) = .established ∧
    commonFinding (fun r => operative r .{group} (({last} : PlainDate).addDays (-1))) =
      .ruledOut := by decide +kernel""")
    tests.append("""
private def sunday : PlainDate := ⟨2013, 9, 8, by decide +kernel⟩
private def monday : PlainDate := ⟨2013, 9, 9, by decide +kernel⟩
private def noHoliday : PlainDate → Finding := fun _ => .ruledOut
private def undecided : PlainDate → Finding := fun _ => .unverified

example : defaultsApply .established .ruledOut = .established ∧
    defaultsApply .established .unverified = .unverified ∧
    included .beginsOn .established false = .ruledOut ∧
    included .reckonedFrom .established true = .ruledOut ∧
    included .endsOn .established false = .established ∧
    included .reckonedTo .established true = .established ∧
    included .reckonedFrom .ruledOut false = .unverified ∧
    (onParticularDay monday).secondOfDay.val = 0 := by decide +kernel

example : sunday.weekday.toOrdinal.val = 7 ∧
    applyExtension .automatic .established sunday noHoliday 5 = some sunday ∧
    applyExtension .deadlineForAct .established sunday noHoliday 5 = some monday ∧
    firstPermitted undecided sunday 5 = none ∧ firstPermitted noHoliday sunday 1 = none ∧
    firstPermitted noHoliday (sunday.addDays (-1)) 3 = some (sunday.addDays (-1)) ∧
    firstPermitted (fun d => if d == monday then .established else .ruledOut) sunday 5 =
      some (monday.addDays 1) := by decide +kernel

-- O'Donnell [2008] NICA 9 [6] treats 7 May as a public holiday.
example : firstPermitted (fun d => if d == ⟨2007, 5, 7, by decide⟩ then .established else .ruledOut)
    ⟨2007, 5, 7, by decide⟩ 2 = some ⟨2007, 5, 8, by decide⟩ := by decide +kernel

-- An excluded trigger at month end cannot always be shifted first and then counted.
example : calendarMonths ⟨2024, 4, 30, by decide⟩ 1 .ruledOut =
      some ⟨⟨2024, 5, 1, by decide⟩, ⟨2024, 5, 30, by decide⟩⟩ ∧
    calendarMonths ⟨2024, 5, 1, by decide⟩ 1 .established =
      some ⟨⟨2024, 5, 1, by decide⟩, ⟨2024, 5, 31, by decide⟩⟩ ∧
    calendarMonths ⟨2024, 1, 31, by decide⟩ 1 .ruledOut =
      some ⟨⟨2024, 2, 1, by decide⟩, ⟨2024, 2, 29, by decide⟩⟩ ∧
    calendarMonths ⟨2024, 1, 31, by decide⟩ 1 .established =
      some ⟨⟨2024, 1, 31, by decide⟩, ⟨2024, 2, 29, by decide⟩⟩ ∧
    calendarMonths assent 1 .unverified = none ∧
    calendarMonths assent 0 .ruledOut = none := by decide +kernel

example : disclosureDuty ⟨2013, 8, 8, by decide⟩ .established = .unverified ∧
    disclosureDuty ⟨2013, 8, 9, by decide⟩ .established = .established ∧
    serious (.immediateImprisonment 4) = .ruledOut ∧ serious (.immediateImprisonment 5) = .established ∧
    serious (.indeterminate .unverified) = .unverified ∧
    serious (.detention .established .established) = .established ∧
    specialAdviser .established .ruledOut .established = .ruledOut := by decide +kernel

-- Same conviction and continuous service, different statutory routes on 8 September.
example : preExisting .publisher sunday .lifeImprisonment .established = .ruledOut ∧
    incurredInOffice .publisher sunday .lifeImprisonment .established = .established ∧
    preExisting .followingDay sunday .lifeImprisonment .established = .established ∧
    incurredInOffice .followingDay sunday .lifeImprisonment .established = .ruledOut ∧
    terminationAmount .unverified 300 600 (some 900) = none ∧
    terminationAmount .established 300 600 (some 900) = some 600 ∧
    terminationAmount .established 300 600 none = some 300 := by decide +kernel

example : referralWindow .unverified = none ∧
    referralWindow .ruledOut = some ⟨assent.addDays 1, ⟨2013, 7, 29, by decide⟩⟩ ∧
    panelWindow assent .ruledOut = some ⟨assent.addDays 1, ⟨2013, 7, 22, by decide⟩⟩ ∧
    panelConditions .established .established true .ruledOut = .ruledOut ∧
    panelConditions .established .established false .ruledOut = .established ∧
    appealLastDay ⟨2013, 8, 18, by decide⟩ .established noHoliday 3 = some monday := by decide +kernel

example : managementException (laterAssent.addDays (-1)) .ruledOut .established = .established ∧
    managementException laterAssent .ruledOut .established = .ruledOut ∧
    terminatedByNotice laterAssent .established .established .established .ruledOut = .ruledOut ∧
    terminatedByNotice laterAssent .established .established .established .established = .established ∧
    preservedByRepealDefault .established .established .unverified = .unverified := by decide +kernel

example : transitionalPost .order2007 .established .ruledOut .established = .ruledOut ∧
    transitionalPost .order2016 .established .ruledOut .established = .established ∧
    transitionFollowing .established = some ⟨2021, 6, 22, by decide⟩ ∧
    transitionFollowing .ruledOut = some ⟨2021, 6, 23, by decide⟩ ∧
    laterEntitlement .established .established .ruledOut = .ruledOut ∧
    laterAmount .established 300 (some 900) = some 900 := by decide +kernel
""")
    return "\n".join(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    result = evidence()
    path = args.output / "Checked.lean"
    path.write_text(proof(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.SpecialAdvisers2013"], check=True)
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    result["proof_sha256"] = digest(path)
    if args.expect:
        require(json.loads(args.expect.read_bytes()) == result, "The special advisers evidence changed")
    manifest_write(args.output / "sources.json", result)
    print("Verified both conditional date pairs, all 18 original section groups and selected 2013 and 2021 rules.")


if __name__ == "__main__":
    main()
