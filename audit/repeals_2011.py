"""Reconcile three whole-enactment repeals with the operative text and staged appointments."""

import argparse
import json
import subprocess
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .ni_budget_2012 import table
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2011/repeals")
FIXED, EU, FIRE = "ukpga/2011/14", "ukpga/2011/12", "mwa/2011/3"
DISSOLUTION, WITHDRAWAL, REPEALS = "ukpga/2022/11", "ukpga/2018/16", "asc/2025/3"
IA, WALES, AGREEMENT = "ukpga/1978/30", "anaw/2019/4", "ukpga/2020/1"
ORDER, AMENDMENT, LATER = "uksi/2018/808", "uksi/2020/74", "uksi/2020/1622"
FIRST, COMPLETION = "2018-07-04", "2020-12-31"
SAME = "S+A+M+E+A+S+A+F+F+E+C+T+E+D"
CASES = {
    FIXED: (DISSOLUTION, "section/1", "section/6/3", "2022-03-24", "key-ab266656e8b1ca483941ab9724ffca11"),
    EU: (WITHDRAWAL, "schedule/9", "section/25/4", COMPLETION, "key-0d32e4d0e611b8d27854ccc5b3a37573"),
    FIRE: (REPEALS, "schedule/1/paragraph/26", "section/9/2/d", "2025-09-10", "key-95def752413f5740527143e22535a0d0"),
}
ORIGINALS = {
    DISSOLUTION: ("2022-03-24", "e1b731d87a6f66d0cea5fb769f4b5a02c3d56ef3377980b6b0ad6f1961630f1c"),
    WITHDRAWAL: ("2018-06-26", "3c6f32d69c691209163855a54444d1655e1c3e80cde0e165672994b3c302163c"),
    REPEALS: ("2025-07-10", "5fccb39fa7abb0762c6c98716069dc226990ee9b9353ece91b11a85dd5b63f20"),
    AGREEMENT: ("2020-01-23", "936b29cfdbc1761029f32545d0894ace21658687514f5201f0a79e6f1e9911c0"),
    ORDER: ("2018-07-03", "f1d9a922e4ac06e006e773b087df0c1b889d74d2377149ee729c15161277479e"),
    AMENDMENT: ("2020-01-29", "c0086e0ecb16754639afe61b34512e4dcecb6d80a86413151fdae5b3b1030004"),
    LATER: ("2020-12-21", "f9114e66a7de46c732702f95caaae92e8b72254bd8dc7f663bbb375212a12d5f"),
}
EARLY = [f"section/{n}" for n in range(1, 14)] + ["section/14/1", "section/15/1", "schedule/1"]
# The two indents in s. 14(1) are encoded in the enacted XML as siblings of (1).
INDENTS = ["section/14/a", "section/14/b"]


def original(sources, item, terms):
    day, sha = ORIGINALS[item]
    order = item.startswith("uksi/")
    doc = sources.document(item, "made" if order else "enacted")
    made = doc.root.find(".//" + META + "Made") if order else None
    actual = made.get("Date") if order and made is not None else read_assent(doc)["day"]
    require(doc.digest == sha and actual == day, f"Review text or date for {item}")
    if order:
        require("25(4) of" in text(doc.root.find(".//" + LEG + "SecondaryPrelims")),
                f"Check the preamble of {item}")
    return doc, {**reference(doc), "made" if order else "assent": day, "terms": checked(doc, item, terms)}


def annotation(sources, owner, effect_id, event_day, welsh=False):
    doc = sources.document(owner, str(AS_OF) + ("/welsh" if welsh else ""))
    body = doc.root.find(".//" + LEG + "Body")
    note, = doc.root.iter(LEG + "Commentary")
    require(body is not None and body.get("Status") == "Repealed"
            and body.get("RestrictStartDate") == event_day and note.get("id") == effect_id
            and ("wedi ei diddymu" if welsh else "repealed") in text(note)
            and all(not w.strip(". ") for v in source_words(doc, owner).values() for w in v),
            f"Review consolidation of {owner}")
    return {**reference(doc), "annotation": text(note)}


def paths(refs):
    return [r["path"] for r in refs]


def review_stages(owner, row):
    authority, path, commencement, day, effect_id = CASES[owner]
    attr = row["attributes"]
    identifier = "ukpga-2022-11-j397c3q4-5" if owner == FIXED else effect_id
    require(attr["URI"] == f"http://www.legislation.gov.uk/id/effect/{identifier}", "Review the effect URI")
    expected = [f"{authority}/schedule/1"] if owner == FIRE else []
    expected.append(f"{authority}/{path}")
    require(row["type"] == "repealed" and row["affected_act"] == owner and row["affected_label"] == ("Measure" if owner == FIRE else "Act")
            and row["id"] == attr["EffectId"] == effect_id and attr["Applied"] == "true"
            and row["affecting_act"] == authority and paths(row["affecting_refs"]) == expected
            and paths(row["commencement_authority_refs"]) == [f"{authority}/{commencement}"]
            and attr["AffectingEffectsExtent"] == ("E+W" if owner == FIRE else SAME)
            and attr.get("AffectingTerritorialApplication") == ("W" if owner == FIRE else None)
            and (owner != FIRE or attr.get("WelshApplied") == "true"), f"Unexpected effect for {owner}")
    expected_savings = ([f"{authority}/{p}" for p in ("section/19", "schedule/8", "schedule/8/paragraph/37")]
                        if owner == EU else [])
    stages = [(s["day"], s["qualification"], s["prospective"], paths(s["commencing_refs"]),
               paths(s["commencing_savings"])) for s in row["stages"]]
    require(paths(row["savings"]) == expected_savings and all(s["additional_scope"] and not s["invalid_date"]
            for s in row["stages"]) and stages == ([
                ("", "unspecified", True, [], []),
                (FIRST, "qualified", False, [f"{ORDER}/regulation/3/i"], [f"{ORDER}/regulation/8"]),
                (day, "remainder", False, [f"{ORDER}/regulation/4"], []),
            ] if owner == EU else [(day, "whole", False, [], [])]), f"Check repeal stages for {owner}")
    return [list(s) for s in stages]


def primary_starts(sources, authority, expected):
    feed = feed_for(sources, authority)
    starts = complete_changes(sources, feed)
    matches = [r for r in starts if r["affected_label"] in expected]
    require(all(r["type"] == "coming into force" and len(r["stages"]) == 1 for r in matches),
            "Review intervening changes to the repeal")
    for label, appointments in expected.items():
        actual = [(r["affecting_path"], r["stages"][0]["day"], r["stages"][0]["qualification"])
                  for r in matches if r["affected_label"] == label]
        require(sorted(actual) == sorted(appointments), f"Review commencement of {authority} {label}")
    return {"feed": feed, "effects": [r["id"] for r in matches]}


def uk_interpretation(sources):
    doc = sources.document(IA, str(AS_OF))
    terms = checked(doc, IA, {
        "section/4/a": ("beginning of that day",), "section/5": ("unless the contrary intention appears",),
        "section/9": ("Greenwich mean time",), "section/15": ("does not revive",),
        "section/16/1": ("unless the contrary intention appears", "instituted, continued or enforced"),
        "section/16/1/b": ("previous operation",), "section/16/1/c": ("acquired, accrued or incurred",),
        "section/16/1/d": ("penalty",), "section/16/1/e": ("investigation, legal proceeding or remedy",),
        "section/23/1": ("except sections 1 to 3 and 4(b)", "subordinate legislation"),
    })
    return {**reference(doc), "terms": terms}


def fixed(sources):
    _, act = original(sources, DISSOLUTION, {
        "section/1": ("The Fixed-term Parliaments Act 2011 is repealed.",),
        "section/2/1": ("prerogative", "are exercisable again",),
        "section/5/2": ("does not affect the amendments and repeals made by the Schedule to that Act",),
        "section/6/2": ("same extent as the provision",),
        "section/6/3": ("comes into force on the day on which it is passed",),
    })
    appoint = [(f"{DISSOLUTION}/section/6/3", act["assent"], "whole")]
    starts = primary_starts(sources, DISSOLUTION, {f"s. {n}": appoint for n in (1, 2, 5, 6)})
    prior = sources.document(FIXED, "2022-03-23")
    require("section/1/1" in source_words(prior, FIXED), "Check the last pre-repeal edition")
    return {"authority": act, "starts": starts, "interpretation": uk_interpretation(sources),
            "prior": reference(prior), "savings": [f"{DISSOLUTION}/section/5/2", f"{IA}/section/15", f"{IA}/section/16"]}


def fire(sources):
    _, act = original(sources, REPEALS, {
        "section/4/a": ("repeals of certain enactments",),
        "section/9/2": ("end of the period of two months beginning with the day", "receives Royal Assent"),
        "section/9/2/b": ("section 4",), "section/9/2/d": ("Schedule 1",),
        "section/9/3": ("paragraph 22(2)(a)(i) of Schedule 1 comes into force when",),
        "section/9/4": ("other provisions",), "section/9/5": ("under subsection (4)",),
        "schedule/1/paragraph/26": ("The Domestic Fire Safety (Wales) Measure 2011 is repealed.",),
    })
    cy = sources.document(REPEALS, "enacted/welsh")
    require(cy.digest == "44d0a5e284bdcbf4eb52e33c651e7aa97c192b6e91686e9f7fcde71c3c7bb227"
            and read_assent(cy)["day"] == act["assent"], "Check Welsh text and assent")
    counterpart = checked(cy, REPEALS, {
        "section/9/2": ("ddau fis", "Cydsyniad Brenhinol"),
        "section/9/2/b": ("adran 4",), "section/9/2/d": ("Atodlen 1",),
        "section/9/3": ("paragraff 22(2)(a)(i) o Atodlen 1",),
        "schedule/1/paragraph/26": ("Mae Mesur Diogelwch Tân Domestig (Cymru) 2011 wedi ei ddiddymu.",),
    })
    law = sources.document(WALES, CASES[FIRE][3])
    terms = checked(law, WALES, {
        "section/3/1/b": ("on or after 1 January 2020",), "section/4/1/b": ("context requires otherwise",),
        "section/5/2": ("equal status",), "section/6/1": ("Table in Schedule 1",),
        "section/29": ("beginning of that day",), "section/33": ("does not revive",),
        "section/34/2/b": ("previous operation",), "section/34/3/a": ("acquired, accrued or incurred",),
        "section/34/3/b": ("penalty",), "section/34/3/c": ("investigation, legal proceeding or remedy",),
    })
    require("“month” means a calendar month" in " ".join(source_words(law, WALES)["schedule/1"]),
            "Check Welsh calendar months")
    day, effect_id = CASES[FIRE][3:]
    starts = primary_starts(sources, REPEALS, {
        "s. 4": [(f"{REPEALS}/section/9/2/b", day, "whole")],
        "Sch. 1 para. 26": [(f"{REPEALS}/section/9/2/d", day, "whole")],
    })
    return {"authority": act, "starts": starts, "welsh": {**reference(cy), "terms": counterpart},
            "welsh_edition": annotation(sources, FIRE, effect_id, day, welsh=True),
            "interpretation": {**reference(law), "terms": terms},
            "savings": [f"{WALES}/section/33", f"{WALES}/section/34"]}


def appointments(sources):
    terms = {
        "regulation/2": ("“the 2011 Act” means the European Union Act 2011", "“the First Appointed Day” means 4 July 2018"),
        "regulation/3": ("is the First Appointed Day",),
        "regulation/3/i": ("section 23(8)", "accordingly Schedule 9"),
        "regulation/3/i/iii": ("sections 1 to 13, 14(1) and 15(1) of, and Schedule 1 to, the European Union Act 2011",),
        "regulation/4/a": ("section 23(8)", "European Union Act 2011 (to the extent not already commenced)"),
        "regulation/4/b": ("accordingly Schedule 9", "to the extent not already commenced"),
        "regulation/8": ("no effect on the validity", "approved by Parliament", "subject to an exemption"),
    }
    _, order = original(sources, ORDER, {**terms, "regulation/4": ("is exit day",)})
    amendment, changes = original(sources, AMENDMENT, {
        "regulation/3/1": ("(Commencement and Transitional Provisions) Regulations 2018 are amended",),
    })
    substitution = text(amendment.root.find('.//*[@id="regulation-3-3"]'))
    require(substitution == "3 In regulation 4, for “exit day” substitute “IP completion day”.",
            "Review the operative substitution independently of the heading")
    revised = sources.document(ORDER, COMPLETION)
    actual = checked(revised, ORDER, {**terms, "regulation/4": ("is IP completion day",)})
    feed = feed_for(sources, ORDER)
    effects = complete_changes(sources, feed)
    notes = {n.get("id"): text(n) for n in revised.root.iter(LEG + "Commentary")}
    require(len(effects) == 3, "Review changes to the first appointment")
    for n, label in enumerate(("reg. 4 heading", "reg. 4", "reg. 5"), 2):
        effect, = [r for r in effects if r["affected_label"] == label]
        stage, = effect["stages"]
        require(effect["type"] == "words substituted" and effect["attributes"]["Applied"] == "true"
                and effect["affecting_path"] == f"{AMENDMENT}/regulation/3/{n}"
                and not effect["savings"] and not stage["commencing_savings"] and not stage["additional_scope"]
                and stage["qualification"] == "whole" and stage["day"] == changes["made"]
                and f"reg. 3({n})" in notes[effect["id"]], "Review the change to the appointment")
    controls = {k: feed_for(sources, k) for k in (AMENDMENT, LATER)}
    require(all(not complete_changes(sources, f) for f in controls.values()), "Review amendments of the later orders")
    _, later = original(sources, LATER, {
        "regulation/2": ("31st December 2020",),
        "regulation/2/a/i": ("European Parliamentary Elections Act 2002",),
        "regulation/2/a/ii": ("European Parliament (Representation) Act 2003",),
        "regulation/2/b": ("Schedule 9", "those Acts"),
        "regulation/3": ("on IP completion day",), "regulation/3/n": ("Schedule 8",),
        **{f"regulation/3/{p}/i": ("EU(A)A 2008",) for p in ("j", "o")},
        **{f"regulation/3/{p}/ii": ("European Union (Finance) Act 2015",) for p in ("j", "o")},
    })
    return {"order": order, "amendment": {**changes, "substitution": substitution}, "later": later,
            "revised": {**reference(revised), "terms": actual}, "controls": {ORDER: feed, **controls}}


def completion(sources):
    wording = {"section/39/1": ("“IP completion day” means 31 December 2020 at 11.00 p.m",),
               "section/39/2": ("at 11.00 p.m. on 31 December 2020",)}
    _, act = original(sources, AGREEMENT, {
        **wording, "section/39/3": ("change to EU summer-time arrangements",),
        "section/39/4/a": ("amend the definition",),
        "section/42/6": ("come into force on the day on which this Act is passed",),
        "section/42/6/c": ("31 to 40",), "section/42/6/e/v": ("8 and 12(a) and (b)",),
    })
    current = sources.document(AGREEMENT, str(AS_OF))
    checked(current, AGREEMENT, wording)
    law = sources.document(IA, COMPLETION)
    definitions = "schedule/1/crossheading/definitions-relating-to-the-eu-and-the-united-kingdoms-withdrawal"
    checked(law, IA, {definitions: ("“IP completion day” (and related expressions) have the same meaning",
                                   "section 39(1) to (5)"),
                      "section/5": ("unless the contrary intention appears",),
                      "section/9": ("Greenwich mean time",), "section/23/1": ("subordinate legislation",)})
    return {"act": act, "as_of": reference(current), "definition_on_day": reference(law)}


def early_scope(sources):
    enacted = sources.document(EU, "enacted")
    revised = sources.document(EU, FIRST)
    original_ids = [r.get("id") for r in enacted.root.iter() if r.get("id", "").startswith("section-14-")]
    require(original_ids[:4] == ["section-14-1", "section-14-a", "section-14-b", "section-14-2"],
            "Review the two sibling indents in the original")
    prior = sources.document(EU, "2018-07-03")

    def addressed(doc):
        return {p for p, v in source_words(doc, EU).items() if any(w.strip(". ") for w in v)}

    before, after = addressed(prior), addressed(revised)
    require(before == addressed(enacted) and after < before, "Review the EU Act text before and after the first stage")
    groups = {}
    for p in sorted(before):
        parts = p.split("/")
        key = "/".join(parts[:3 if parts[1] in ("14", "15") else 2])
        counts = groups.setdefault(key, [0, 0])
        counts[0] += 1
        counts[1] += int(p in after)
    require(set(EARLY + INDENTS) == {k for k, (_, n) in groups.items() if not n}
            and all(n == 0 or n == total for total, n in groups.values()), "First stage addresses do not reconcile")
    return {"enacted": reference(enacted), "prior": reference(prior), "first_stage": reference(revised),
            "passages_before_and_after": groups, "before": len(before), "after": len(after)}


def european(sources):
    doc, act = original(sources, WITHDRAWAL, {
        "section/19": ("Nothing in this Act shall prevent",),
        "section/23/6": ("transitional, transitory or saving provision",),
        "section/23/8": ("Schedule 9", "are repealed to the extent specified"),
        "section/24/2": ("same extent as the enactment",),
        "section/25/1": ("on the day on which this Act is passed",),
        "section/25/1/f": ("section 23(1) to (4) and (6)",), "section/25/1/i": ("this section",),
        "section/25/4": ("Minister of the Crown may by regulations appoint", "different purposes"),
    })
    entry, = [row for row in table(doc, 9) if row[0] == "European Union Act 2011"]
    require(entry == ["European Union Act 2011", "The whole Act."], "Check both cells in Schedule 9")
    current = sources.document(WITHDRAWAL, str(AS_OF))
    checked(current, WITHDRAWAL, {"schedule/8/paragraph/37/3": ("are subject to",),
                                  "schedule/8/paragraph/37/4": ("omitted to be done",)})
    starts = primary_starts(sources, WITHDRAWAL, {
        name: [(f"{ORDER}/regulation/3/i", FIRST, "qualified"),
               (f"{ORDER}/regulation/4/{letter}", COMPLETION, "qualified"),
               (f"{LATER}/regulation/2/{letter}", COMPLETION, "qualified"),
               (f"{LATER}/regulation/3/{other}", COMPLETION, "remainder")]
        for name, letter, other in (("s. 23(8)", "a", "j"), ("Sch. 9", "b", "o"))
    })
    return {"authority": act, "repeal_row": entry, "starts": starts, "interpretation": uk_interpretation(sources),
            "appointments": appointments(sources), "completion": completion(sources), "scope": early_scope(sources),
            "later_savings": reference(current), "savings": [f"{ORDER}/regulation/8",
            f"{WITHDRAWAL}/section/19", f"{WITHDRAWAL}/schedule/8/paragraph/37",
            f"{IA}/section/15", f"{IA}/section/16"]}


def verify(sources, owner):
    authority, path, commencement, event, effect_id = CASES[owner]
    feed = feed_for(sources, owner)
    effects = complete_changes(sources, feed)
    row, = [r for r in effects if r["type"] == "repealed"]
    stages = review_stages(owner, row)
    intervening = [{"id": r["id"], "target": r["affected_label"], "type": r["type"], "clause": r["affecting_path"],
                    "stages": [[s["day"], s["qualification"]] for s in r["stages"]]}
                   for r in effects if r["type"] not in ("coming into force", "repealed")]
    require(len(intervening) == {FIXED: 5, EU: 0, FIRE: 8}[owner], "Review intervening changes")
    if owner == FIXED:
        require({(r["target"], r["type"]) for r in intervening} ==
                {("s. 2", "applied"), ("s. 5", "omitted"), ("s. 1(5)", "excluded"),
                 ("s. 2(7)", "excluded"), ("s. 3(1)", "words substituted")}
                and any(r["target"] == "s. 5" and r["stages"] == [["2015-02-17", "whole"]]
                        for r in intervening), "Review previous changes to the Fixed-term Parliaments Act")
    if owner == FIRE:
        require(all(r["target"] in ("s. 6(1)", "s. 6(1A)") for r in intervening),
                "Review previous changes to the Measure")
    evidence = {FIXED: fixed, EU: european, FIRE: fire}[owner](sources)
    seconds = 23 * 3600 if owner == EU else 0
    day = date.fromisoformat(event) + timedelta(days=int(seconds != 0))
    return {"day": day.isoformat(), "event_day": event, "second_of_day": seconds,
            "earlier_day": FIRST if owner == EU else None, "earlier_paths": EARLY + INDENTS if owner == EU else [],
            "clause": f"{authority}/{path}", "commencement": f"{authority}/{commencement}",
            "effect_id": effect_id, "uri": row["attributes"]["URI"], "stages": stages, "feed": feed,
            "intervening": intervening, "edition": annotation(sources, owner, effect_id, event), **evidence}


def verified_repeal(sources, owner):
    """First complete civil day after repeal, inclusive of midnight events. Withhold on missing controls."""
    if owner not in CASES:
        return None
    try:
        return verify(sources, owner)
    except (ValueError, KeyError, FileNotFoundError):
        return None


def scope_term(path, counts):
    head, number, *tail = path.split("/")
    if head == "schedule":
        term = f".schedule {int(number)}"
    elif tail in (["a"], ["b"]):
        require(number == "14", "Review the s. 14 indent")
        term = ".indent14 " + ("false" if tail == ["a"] else "true")
    else:
        term = f".section {int(number)} {int(tail[0]) if tail else 0}"
    return f"  ⟨{term}, {counts[0]}, {counts[1]}⟩"


def proof(data):
    f, e, w = (data["repeals"][k] for k in (FIXED, EU, FIRE))
    scope = e["scope"]
    rows = ",\n".join(scope_term(p, v) for p, v in scope["passages_before_and_after"].items())
    return f"""import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.CommencementClock
import UKLaw.Interpretation.Wales
import UKLaw.Legislation.ExitDayCommencement

namespace UKLaw.Repeals2011

open Std.Time Interpretation Interpretation.PrimaryCommencement AssimilatedLaw ExitDayCommencement

def fullDay (event : CivilInstant) : PlainDate :=
  if event.secondOfDay == 0 then event.day else event.day.addDays 1

def fixedRepeal : CivilInstant := .beginningOfDay {day_term(f['event_day'])}
def welsh : CivilInstant := .beginningOfDay {day_term(w['event_day'])}
def early : CivilInstant := .beginningOfDay {day_term(e['earlier_day'])}

-- 2022 c. 11 ss. 1 and 6(3). A specific date engages s. 4(a).
example : commencement1978 .parliamentAct (some {day_term(f['authority']['assent'])})
    (.specifiedDay {day_term(f['authority']['assent'])}) = .established fixedRepeal ∧
    fullDay fixedRepeal = {day_term(f['day'])} := by decide +kernel

-- 2025 asc 3 s. 9(2)(d). The conditional exception concerns para. 22, not para. 26.
example : readTiming .welshAct {day_term(w['authority']['assent'])} .commencement
    (.monthsFromAssent 2) = .dated .commencement welsh.day ∧
    fullDay welsh = {day_term(w['day'])} := by decide +kernel

-- The substitution in SI 2020/74 reg. 3(3) supplies the express IP completion reference.
example : madeBeforeExit {day_term(e['appointments']['amendment']['made'])} = .established ∧
    ExitReference.boundary ⟨.ipCompletionDay, .on⟩ = .at ipCompletion ∧
    CommencementClock.secondsAfterStartOfDay .pm 11 0 = some {e['second_of_day']} ∧
    ipCompletion = ⟨{day_term(e['event_day'])}, {e['second_of_day']}⟩ ∧
    fullDay ipCompletion = {day_term(e['day'])} := by decide +kernel

inductive Group where
  | section (number sub : Nat)
  | indent14 (second : Bool)
  | schedule (number : Nat)

-- SI 2018/808 reg. 3(i)(iii). The two original XML indents belong to s. 14(1).
def inFirstStage : Group → Bool
  | .section n sub => (1 ≤ n && n ≤ 13) || ((n == 14 || n == 15) && sub == 1)
  | .indent14 _ => true
  | .schedule n => n == 1

def removal (g : Group) : CivilInstant := if inFirstStage g then early else ipCompletion

structure Count where
  group : Group
  before : Nat
  after : Nat

def groups : List Count := [
{rows}]

-- Each group's observed count after 4 July agrees with its assigned stage.
example : groups.all (fun r => r.after == if inFirstStage r.group then 0 else r.before) = true ∧
    (groups.map Count.before).sum = {scope['before']} ∧
    (groups.map Count.after).sum = {scope['after']} ∧
    ((groups.filter (fun r => inFirstStage r.group)).map Count.before).sum =
      {scope['before'] - scope['after']} := by decide +kernel

example : removal (.section 14 1) = early ∧ removal (.section 14 2) = ipCompletion ∧
    removal (.section 15 1) = early ∧ removal (.section 15 2) = ipCompletion ∧
    removal (.schedule 1) = early ∧ removal (.schedule 2) = ipCompletion := by decide +kernel

-- Hypothetical accrued rights only, conditional on applicability and no contrary provision.
def beforeEleven : CivilInstant := ⟨ipCompletion.day, 82799⟩

example : savings1978 .established .ruledOut .repeal (removal (.schedule 2)) ipCompletion
    (.accruedMatter (.accrued .right (some beforeEleven))) = .established .accruedMatterUnaffected ∧
    savings1978 .established .ruledOut .repeal (removal (.schedule 1)) ipCompletion
    (.accruedMatter (.accrued .right (some beforeEleven))) = .outsideRule ∧
    savings1978 .established .ruledOut .repeal (removal (.schedule 2)) ipCompletion
    (.accruedMatter (.accrued .right (some ipCompletion))) = .outsideRule := by decide +kernel

example : Wales.savings .established .ruledOut .ruledOut .repealOrRevocation welsh welsh
    (.previousOperation (some ⟨welsh.day.addDays (-1), 86399⟩)) = .established .previousEffectUnaffected ∧
    Wales.savings .established .ruledOut .ruledOut .repealOrRevocation welsh welsh
    (.previousOperation (some welsh)) = .outsideRule := by decide +kernel

end UKLaw.Repeals2011
"""


def report(data):
    scope = data["repeals"][EU]["scope"]
    return f"""# Three whole-enactment repeals from 2011

The dates below concern the end of each enactment as a whole. A provision may already have ceased to operate. Savings can preserve earlier effects.

| Enactment | Repeal took full effect | First complete civil day after repeal |
| --- | --- | --- |
| [European Union Act](https://www.legislation.gov.uk/ukpga/2011/12) | 31 December 2020 at 23:00 GMT | 1 January 2021 |
| [Fixed-term Parliaments Act](https://www.legislation.gov.uk/ukpga/2011/14) | Beginning of 24 March 2022 | 24 March 2022 |
| [Domestic Fire Safety (Wales) Measure](https://www.legislation.gov.uk/mwa/2011/3) | Beginning of 10 September 2025 | 10 September 2025 |

## European Union Act

[Section 23(8)](https://www.legislation.gov.uk/ukpga/2018/16/section/23/enacted) gives effect to the whole-Act entry in [Schedule 9](https://www.legislation.gov.uk/ukpga/2018/16/schedule/9/enacted). Section 24(2) follows the extent of the repealed legislation. Section 25(4) permits appointments in stages.

* On **4 July 2018**, [SI 2018/808 regulations 2 and 3(i)(iii)](https://www.legislation.gov.uk/uksi/2018/808/made) brought the repeal into force for sections 1–13, 14(1), 15(1) and Schedule 1. Comparing [3 July](https://www.legislation.gov.uk/ukpga/2011/12/2018-07-03) with [4 July](https://www.legislation.gov.uk/ukpga/2011/12/2018-07-04) verifies the loss of {scope['before']-scope['after']} of {scope['before']} addresses bearing text. Both indents at XML addresses section/14/a and section/14/b belong with subsection (1). Sections 14(2), 14(3), 15(2), 16–22 and Schedule 2 account for all {scope['after']} remaining addresses. These counts measure text passages, without implying that each was in operation.
* [Regulation 4](https://www.legislation.gov.uk/uksi/2018/808/regulation/4/2020-12-31) covers the balance. [SI 2020/74 regulation 3(3)](https://www.legislation.gov.uk/uksi/2020/74/made) changed its operative reference from exit day to IP completion day. The later [SI 2020/1622 regulations 2 and 3](https://www.legislation.gov.uk/uksi/2020/1622/made) name other Acts in their repeal lists.
* [Section 39(1)–(2) of the 2020 Act](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted) fixes the instant. [The Interpretation Act 1978](https://www.legislation.gov.uk/ukpga/1978/30/2020-12-31) supplies the Schedule 1 definition through sections 5 and 23(1). The publisher's final change carries a calendar date. Treating the entire date as repealed would remove an extra 23 hours.

[Regulation 8](https://www.legislation.gov.uk/uksi/2018/808/regulation/8/made) protects the validity of acts or omissions relating to parliamentary approvals or exemptions within its scope. The repeal record also refers to section 19 and [Schedule 8 paragraph 37](https://www.legislation.gov.uk/ukpga/2018/16/schedule/8/paragraph/37). The latter is subject to other provisions. This audit leaves individual continuity questions open.

## Fixed-term Parliaments Act

[The 2022 Act](https://www.legislation.gov.uk/ukpga/2022/11/enacted) repeals the Act in section 1 and takes effect on Royal Assent under section 6(3). Section 6(2) follows the prior extent. Section 5(2) explicitly preserves the amendments and repeals made by the 2011 Schedule, even though the changes feed has an empty savings list. Section 2 separately revives specified prerogative powers. Both UK cases retain the general qualifications of [Interpretation Act sections 15 and 16](https://www.legislation.gov.uk/ukpga/1978/30/section/16).

Five other recorded effects remain separate. The feed records section 5 omitted on 17 February 2015, a substitution in section 3(1), an application of section 2 and exclusions concerning sections 1(5) and 2(7). The whole-Act check does not resolve those provisions' earlier histories.

## Domestic Fire Safety (Wales) Measure

[Schedule 1 paragraph 26](https://www.legislation.gov.uk/asc/2025/3/schedule/1/paragraph/26/enacted) repeals the Measure. The [Welsh text](https://www.legislation.gov.uk/asc/2025/3/enacted/welsh) agrees. Both versions give Royal Assent as 10 July 2025. [Section 9(2)(b) and (d)](https://www.legislation.gov.uk/asc/2025/3/section/9/enacted) give section 4 and Schedule 1 a two-calendar-month period beginning with that day. Section 9(3) singles out paragraph 22(2)(a)(i). The order power in subsections (4) and (5) covers other provisions.

The recorded extent is England and Wales and territorial application is Wales. The [Legislation (Wales) Act 2019](https://www.legislation.gov.uk/anaw/2019/4/2025-09-10) supplies the interpretation and savings rules in sections 3–6, 29 and 33–34. Earlier changes to section 6 under SI 2013/2723 and SI 2018/195 and qualified commencements remain separate. Repealing this Measure alone says nothing conclusive about present building requirements.

## Verification boundary

The [reader](../../../../audit/repeals_2011.py) checks texts, amendments, complete affected-legislation feeds, operative references and dated annotations. The [receipt](sources.json) records official URLs and hashes. [Lean](Checked.lean) checks the encoded periods, instants, partition and examples of general savings conditional on the stated facts. The mapping from source text to legal categories remains a reviewed input. The checks do not establish all prior starts, all consequential amendments or the outcome of any individual claim.

Offline replay uses the cached official XML and feeds.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.repeals_2011 --expect {OUTPUT}/sources.json
~~~
"""


def run(output, expect=None):
    sources = OfficialSources(CACHE / "official", offline=True)
    data = {"as_of": str(AS_OF), "repeals": {item: verify(sources, item) for item in CASES}}
    subprocess.run(["lake", "build", "UKLaw.Interpretation.PrimaryCommencement",
                    "UKLaw.Interpretation.CommencementClock", "UKLaw.Interpretation.Wales",
                    "UKLaw.Legislation.ExitDayCommencement"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="repeals-", dir=output) as temp:
        path = Path(temp)
        lean = path / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        summary = path / "REPORT.md"
        summary.write_text(report(data), encoding="utf-8")
        data["proof_sha256"], data["report_sha256"] = digest(lean), digest(summary)
        receipt = path / "sources.json"
        receipt.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        if expect is not None:
            require(receipt.read_bytes() == expect.read_bytes(), "Evidence changed")
            for file in (lean, summary):
                require(file.read_bytes() == (expect.parent / file.name).read_bytes(), f"Review {file.name}")
            if output.resolve() == expect.parent.resolve():
                return
        for file in (receipt, lean, summary):
            file.replace(output / file.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    run(args.output, args.expect)
    print("Verified the two 2011 UK Act repeals and the Welsh Measure repeal.")


if __name__ == "__main__":
    main()
