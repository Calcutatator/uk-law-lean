"""Reconcile the 2010 original primary timing clauses with historical rules and events."""

import argparse
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import ni_budget_2010 as budget
from . import originals_2010 as inventory
from . import remuneration_board_2010 as board
from . import scottish_timing_2010 as scotland
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .originals_2010 import ROOT, read
from .primary_cohort import authority_passages, primary_readings
from .primary_commencement import AS_OF, Rule, expected_day, prove, read_assent
from .primary_lifecycle import legal_defaults
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = ROOT / "primary-timing"
ORIGINALS = inventory.OUTPUT / "coverage.json"
CAPTURE = "a7495cf8a802ffc53c1f047df647f3c9943b7c0626678918b6e2b4cdcd9a17d8"
DEPENDENCIES = set(inventory.DEPENDENCIES) | {board.MODEL} | set(map(Path, (
    "audit/annual_timing_2010.py", "audit/primary_cohort.py", "audit/primary_lifecycle.py",
    "audit/primary_scope.py", "audit/commencement_catalogue.py", "audit/remuneration_board_2010.py",
    "audit/scottish_timing_2010.py", "audit/ni_budget_2010.py", "audit/recovered_appointments.py",
    "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/PrimaryInventory.lean",
    "UKLaw/Interpretation/Scope.lean", "UKLaw/Interpretation/Periods.lean",
    "UKLaw/Interpretation/ScottishTiming2010.lean", "UKLaw/Legislation/NorthernIrelandBudget2010.lean",
    "UKLaw/Legislation/DebtRelief2010.lean",
)))
DAY = Rule("commencement", "daysFromAssent", 0)
NEXT = Rule("commencement", "daysFromAssent", 1)
TWO = Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 2, 0))
ORD = Rule("commencement", "byAppointment")
DEFAULT = Rule("commencement", "statutoryDefault")
MEASURES = {
    1: {"75/1": TWO, "75/2": DAY, "75/3": ORD},
    2: {"18/2": TWO, "18/3": ORD},
    3: {"18/1": TWO, "18/2": ORD},
    4: {"20/2": NEXT},
    5: {"11": ORD}, 6: {"5/2": DAY},
    7: {"55/1": TWO, "55/3": ORD}, 8: {"21/1": ORD, "21/2": TWO},
}
# The Commons Journal explicitly names the General Synod for all three Measures.
# Manual transcription, checked by title against each official XML.
JOURNAL = "https://publications.parliament.uk/pa/cm200910/cmjournal/266/commons_journal_266.pdf#page=104"
SYNOD = {
    1: (207, "Church of England (Miscellaneous Provisions) Measure"),
    2: (208, "Vacancies in Suffragan Sees and Other Ecclesiastical Offices Measure"),
    3: (209, "Crown Benefices (Parish Representatives) Measure"),
}
# The fallback covers only provisions for which no special commencement is made.
DEFAULTS = {
    *(f"ukpga/2010/{n}" for n in (3, 5, 12, 13, 14, 30, 31, 33, 34, 39)),
    *(f"ukla/2010/{n}" for n in range(1, 6)),
    *(f"nia/2010/{n}" for n in (5, 6, 8, 11)),
}
REVIEW = {
    "nia/2010/12": {"section/8/2": NEXT}, "nia/2010/14": {"section/9/1": NEXT},
    "ukpga/2010/2": {"section/3/2": DAY},
    "ukpga/2010/4": {"section/1184/2": DAY}, "ukpga/2010/8": {"section/381/2": DAY},
    "ukpga/2010/24": {"section/47/1": TWO}, "ukpga/2010/25": {"section/52/3": DAY},
    "ukpga/2010/26": {"section/29/4": Rule("commencement", "byAppointment", "Lord Chancellor"),
                      "section/29/5": Rule("commencement", "byAppointment", "Secretary of State")},
    "ukpga/2010/32": {"section/19/2": Rule("commencement", "byAppointment", "Secretary of State")},
    "ukpga/2010/33": {"schedule/8/paragraph/1/8": Rule("commencement", "namedDay", "2011-01-01")},
    "ukpga/2010/37": {"section/4/3": TWO}, "ukpga/2010/38": {"section/55/1": NEXT},
    "ukpga/2010/40": {"section/14/2": Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 1, 0))},
}
# Consultation, joint exercise and alternative powers require the whole phrase.
APPOINTING = {
    ("ukpga/2010/15", "section/216/2"): "Lord Chancellor",
    ("ukpga/2010/15", "section/216/3"): "a Minister of the Crown",
    ("ukpga/2010/17", "section/59/3"): "Scottish Ministers",
    ("ukpga/2010/25", "section/52/2"): "a Minister of the Crown, or two or more Ministers of the Crown acting jointly",
    ("ukpga/2010/28", "section/26/3"): "the Treasury or the Secretary of State",
    ("nia/2010/1", "section/22/1"): "Department of Agriculture and Rural Development",
    ("nia/2010/3", "section/3/2"): "First Minister and deputy First Minister, acting jointly",
    ("nia/2010/12", "section/8/1"): "Department for Employment and Learning",
}
# Relative tests and negative conditions are not dates of commencement.
CONDITIONS = {
    "nia/2010/15": {"section/9/3/a": "before this Act", "section/9/3/b": "acceptance of an offer"},
    "ukpga/2010/4": {"schedule/2/paragraph/58/1": "is not made so as to come into force"},
    "ukpga/2010/13": {"schedule/1/paragraph/30/1": "if an order is made"},
    "ukpga/2010/25": {"section/42/1": "before the end of the period",
                      "schedule/6/paragraph/37/1": "do not apply in relation to a person",
                      "schedule/6/paragraph/49/1": "before it comes into force"},
    "ukpga/2010/27": {"section/24/3": "do not apply in relation"},
    "ukpga/2010/29": {"schedule/5/paragraph/4/9": "whether before or after"},
}


def default_evidence(sources):
    defaults = legal_defaults(sources)
    for maker, owner, path, day, fragment in (
        ("parliamentAct", "ukpga/1978/30", "section/4/b", "2010-01-21", "at the beginning of the day on which"),
        ("northernIrelandAct", "apni/1954/33", "section/14/1", "2010-03-12", "expiration of the day before"),
        (None, "apni/1954/33", "section/13/1", "2010-03-12", "the date on which the Bill for that Act receives"),
        (None, "ukpga/1978/30", "section/23B/5", "2010-02-10", "approved by Her Majesty in Council"),
    ):
        historic = sources.document(owner + "/" + path.rsplit("/", 1)[0], day)
        words = " ".join(source_words(historic, owner)[path])
        require(fragment in words, f"Unverified historical default at {path}")
        if maker:
            current = sources.read(defaults[maker][1])
            require(words == " ".join(source_words(current, owner)[path]), f"Default changed at {path}")
            defaults[maker] = (defaults[maker][0], historic.url)
    return defaults


def measure(sources, owner, original, capture, reviewed, evidence):
    n = int(owner.split("/")[-1])
    _, text, headings = authority_passages(original, owner)
    cy = authority_passages(pinned(sources, capture["original_cy"]), owner)[0]
    row = {"act": owner, "maker": "welshPrimaryUnder1978", "event": "approvalInCouncil", "day": reviewed["day"],
           "headings": headings, "authority_text": text, "welsh_authority_text": {}, "unparsed": []}
    clauses = {"section/" + p: r for p, r in MEASURES[n].items()}
    if n == 4:
        evidence["board"] = board.verify(sources, reviewed, capture)
        clauses["section/20/3"] = Rule("commencement", "statutoryEvent", evidence["board"]["commencement"], board.URL)
    other = {2: {"section/18/4": "different days for different purposes"},
             4: {"section/20/4/c": "by reason of the laying"}}.get(n, {})
    require({k for k, v in text.items() if "into force" in v} == clauses.keys() | other.keys(),
            f"Review all timing clauses at {owner}")
    for path in sorted(clauses.keys() | other.keys()):
        en, cymraeg = text[path], cy[path]
        require("i rym" in cymraeg, f"Missing Welsh text at {owner}/{path}")
        rule = clauses.get(path)
        if path in other:
            matched = other[path] in en
        elif rule == ORD:
            matched = "by order" in en and "orchymyn" in cymraeg
        elif rule == TWO:
            matched = "two months beginning" in en and ("ddau fis" in cymraeg or "ddeufis" in cymraeg)
        elif rule == DAY:
            matched = "on the day on which" in en and "ar y diwrnod" in cymraeg and "cymeradwyir" in cymraeg
        else:
            matched = "day after" in en and "drannoeth" in cymraeg
        require(matched, f"Review both texts at {owner}/{path}")
        row["welsh_authority_text"][path] = cymraeg
    row["qualifications"] = other
    return row, list(clauses.items())


def scottish(owner, original, scot):
    _, text, headings = authority_passages(original, owner)
    row = {"act": owner, "maker": "scottishParliamentAct", "event": "royalAssent", "day": scot["day"],
           "regime": scot["regime"], "headings": headings, "authority_text": text, "unparsed": [],
           "scopes": {p: c["scope"] for p, c in scot["clauses"].items()},
           "limits": scot["limits"], "default_scope": scot["default"]["scope"]}
    rules = []
    for path, c in scot["clauses"].items():
        rule = Rule(c["role"], c["kind"], c["value"])
        require(c["text"] == text[path] and (c["day"] is None or
                expected_day(row["maker"], row["day"], rule)[2] == c["day"]), "Scottish reading changed")
        if "qualification" in c:
            row.setdefault("qualifications", {})[path] = c["qualification"]
        rules.append((path, rule))
    if row["default_scope"]:
        default = scot["default"]
        row["default_source"] = (default["authority"], default["url"])
        rule = DAY if scot["regime"] == "pre2010ScottishAct" else DEFAULT
        require(expected_day(row["maker"], row["day"], rule)[2] == default["day"], "Wrong Scottish default")
        rules.append((None, rule))
    return row, rules


def debt_relief(sources, words, original, assent):
    order = sources.document("uksi/2011/1336", "made")
    articles = source_words(order, "uksi/2011/1336")
    made, = order.root.iter(META + "Made")
    preamble, = order.root.iter(LEG + "SecondaryPreamble")
    recital = " ".join(" ".join(preamble.itertext()).split())
    require("power conferred by section 9(3)" in recital and "approved by resolution of, each House" in recital
            and "on the day after the day on which it is made" in articles["article/1"][0]
            and articles["article/2"] == ("The Debt Relief (Developing Countries) Act 2010 is to have permanent effect.",),
            "Check the permanent effect order")
    for section, fragment in {
        "2/10": "treat the debt as external unless it is proved", "3/1": "the relevant proportion",
        "3/4": "if the agreement had not been made", "3/6": "if the refinancing agreement had not been made",
        "4/2": "completion point", "4/3": "33%", "5/3": "had applied section 3",
        "5/4": "increase the amount", "5/6": "had not been compromised",
        "6/1/b": "before the relevant time", "6/2": "equal to or exceeds", "6/4": "before commencement",
        "7/1": "to be enforced in full", "8": "recover anything paid",
        "9/1": "one year beginning with commencement", "9/3": "permanent effect",
        "9/5": "each House of Parliament", "10/1": "two months beginning with the day on which it is passed",
    }.items():
        require(fragment in words["section/" + section], f"Review Debt Relief Act s{section}")
    frac, = original.root.findall('.//*[@id="section-4-2"]//{*}mfrac')
    require(["".join(x.itertext()).strip() for x in frac] == ["A", "B"], "Review the statutory fraction")
    first = expected_day("parliamentAct", assent, TWO)[2]
    expiry = expected_day("parliamentAct", first,
                          Rule("conditionalExpiry", "monthsAndDaysBeginningFromAssent", (0, 12, 0)))[2]
    effective = (date.fromisoformat(made.get("Date")) + timedelta(days=1)).isoformat()
    require((assent, first, effective, expiry) == ("2010-04-08", "2010-06-08", "2011-05-26", "2011-06-08")
            and first < effective < expiry, "Review sunset and permanent effect")
    return {"order": order.url, "sha256": order.digest, "made": made.get("Date"), "effective": effective,
            "commencement": first, "initial_sunset_displaced": expiry, "approval_evidence": "orderRecital"}


def supply(sources):
    doc = sources.document("ukpga/2009/27", "enacted")
    event = read_assent(doc)
    require(event["day"] == "2009-12-16" and event["printed_dates"] == (event["day"],)
            and doc.root.findtext(".//" + inventory.welsh.DC + "title") == "Consolidated Fund Act 2009",
            "Wrong supply authority")
    return {"url": doc.url, "sha256": doc.digest, "day": event["day"]}


def premium_tax(sources, words, assent):
    """Distinguish when the amending text starts from the premiums it applies to."""
    require(assent == "2010-07-27" and "4 January 2011" in words["section/4/2"]
            and "date of the change is 4 January 2011" in words["section/4/3/b"]
            and "17.5 per cent" in words["section/4/1/a"] and "6 per cent" in words["section/4/1/b"],
            "Review premium tax amendment")
    evidence = {}
    for day in ("2010-07-26", assent, "2011-01-04"):
        rates = sources.document("ukpga/1994/9/section/51", day)
        former = sources.document("ukpga/1999/16/section/125", day)
        rates_text = source_words(rates, "ukpga/1994/9")
        old = source_words(former, "ukpga/1999/16")
        before = day < assent
        high, low = ("17.5", "5") if before else ("20", "6")
        require(f"higher rate is {high} per cent" in rates_text["section/51/2/a"][0] and
                f"standard rate is {low} per cent" in rates_text["section/51/2/b"][0] and
                ("section/125/1" in old) == before, f"Unexpected rate or repeal version on {day}")
        if not before:
            notes = [" ".join(" ".join(e.itertext()).split()) for e in rates.root.iter(LEG + "Commentary")]
            require(all(any(f"s. 51(2)({k}) substituted (27.7.2010" in s and "s. 4(2)" in s and
                            f"s. 4(1)({k})" in s for s in notes) for k in ("a", "b")),
                    "Amendment date not corroborated")
            require(any("S. 125 omitted (with effect in accordance with s. 4(2)" in " ".join(
                    " ".join(e.itertext()).split()) for e in former.root.iter(LEG + "Commentary")),
                    "No cross-reference from s125 to the application clause")
        evidence[day] = {"higher": high, "standard": low, "rate_source": rates.url, "repeal_source": former.url,
                         "section125_omitted": not before}
    return {"versions": evidence, "amendment_start": assent, "premiums_from": "2011-01-04"}


def supplementary(owner, original, row, words, sources, evidence):
    additions = []

    def add(path, rule, *fragments):
        require(all(f in words[path] for f in fragments), f"Review {owner}/{path}")
        row["authority_text"][path] = words[path]
        additions.append((path, rule))

    if owner == budget.SECOND:
        trigger = evidence["devolution"] = budget.devolution(sources)
        add("section/1/2", Rule("temporalApplication", "statutoryEvent", trigger["day"], trigger["clause"]),
            "only on and after the date of devolution")
    if owner in ("ukla/2010/2", "ukla/2010/3"):
        add("section/3", Rule("temporalApplication", "statutoryEvent", "", "live council resolution"),
            "so long as any resolution", "remains in force")
    if owner == "ukpga/2010/2":
        require("immediately it is passed" in words["section/3/2"], "Check exact time of passing")
        row["instant_unverified"] = ["section/3/2"]
    if owner in ("ukpga/2010/5", "ukpga/2010/12"):
        schedule, = original.root.findall('.//*[@id="schedule-1"]')
        require("Under the Consolidated Fund Act 2009" in " ".join(" ".join(schedule.itertext()).split()),
                "Unverified Schedule 1 reference")
        path = "section/4/1" if owner.endswith("/5") else "section/1/1"
        prior = evidence["supply"]
        add(path, Rule("temporalApplication", "statutoryEvent", prior["day"], prior["url"]),
            "deemed to have been appropriated as from the date of the passing")
        if owner.endswith("/5"):
            add(path, Rule("temporalApplication", "daysFromAssent", 0), "this Act and the other Act")
            add("section/4/5", Rule("temporalApplication", "namedDay", "2010-02-25"), "from 25 February 2010")
            add("section/4/6", Rule("temporalApplication", "namedDay", "2009-11-24"), "from 24 November 2009")
    if owner in ("ukpga/2010/4", "ukpga/2010/8"):
        path = "section/1184/1" if owner.endswith("/4") else "section/381/1"
        add(path + "/a", Rule("temporalApplication", "namedDay", "2010-04-01"), "accounting periods ending")
        row["authority_text"][path + "/b"] = words[path + "/b"]
        require("tax year 2010-11" in words[path + "/b"], "Check tax years")
        if owner.endswith("/8"):
            add(path + "/c", Rule("temporalApplication", "namedDay", "2010-07-01"), "beginning on or after 1 July 2010")
    if owner == "ukpga/2010/13":
        require("at 6 pm on 24 March 2010" in words["section/10/2"], "Check exact deemed time")
        row["express_times"] = {"section/10/2": "18:00:00"}
        add("section/35/2", Rule("commencement", "byAppointment", "Treasury"),
            "Schedule 10 comes into force", "Treasury may by order appoint")
        row["authority_text"]["section/39/3"] = words["section/39/3"]
        add("section/39/3/a", Rule("commencement", "namedDay", "2010-09-24"), "come into force on 24 September 2010")
        add("section/39/3/b", Rule("temporalApplication", "namedDay", "2010-09-24"), "options granted on or after")
        row["authority_text"]["schedule/6/paragraph/34/1"] = words["schedule/6/paragraph/34/1"]
        add("schedule/6/paragraph/34/1/a", Rule("temporalApplication", "namedDay", "2010-04-06"),
            "in relation to gifts made on or after 6 April 2010")
        add("schedule/6/paragraph/34/1/b", Rule("temporalApplication", "byAppointment", "Treasury"),
            "for other purposes", "Treasury may make by order")
        add("schedule/6/paragraph/34/2", Rule("commencement", "byAppointment", "Treasury"),
            "other amendments made by Part 2 come into force", "Treasury may make by order")
        add("schedule/12/paragraph/15/4", Rule("deemedCommencement", "namedDay", "2010-04-01"),
            "treated as having come into force on 1 April 2010")
    if owner == "ukpga/2010/22":
        evidence["debt_relief"] = debt_relief(sources, words, original, row["day"])
    if owner == "ukpga/2010/29":
        require(row["unparsed"].count("section/49/3") == 1, "Review Flood Act list")
        row["unparsed"].remove("section/49/3")
        for letter in "abcdefghij":
            maker = "Welsh Ministers" if letter in "cegi" else "Secretary of State"
            add("section/49/3/" + letter, Rule("commencement", "byAppointment", maker), "by order of the " + maker)
        add("section/49/3/k", DAY, "section 48 and this section come into force on Royal Assent")
    if owner == "ukpga/2010/30":
        add("section/3/3", Rule("temporalApplication", "namedDay", "2010-06-21"), "in force from 21 June 2010")
    if owner == "ukpga/2010/31":
        add("section/4/2", Rule("temporalApplication", "namedDay", "2011-01-04"), "on or after 4 January 2011")
        rates = evidence["premium_tax"] = premium_tax(sources, words, row["day"])
        add("section/4/4", Rule("commencement", "statutoryEvent", rates["amendment_start"],
                                "FA 1999 s125 repeal tied to s4(1) amendments"),
            "the repeal of that section comes into force", "amendments made by subsection (1)")
    if owner == "ukpga/2010/33":
        add("schedule/2/paragraph/8/1", Rule("temporalApplication", "byAppointment", "Treasury"),
            "In paragraphs 6 and 7", "Treasury may by order appoint")
        row["authority_text"]["schedule/2/paragraph/8/2"] = words["schedule/2/paragraph/8/2"]
        for n in (25, 26, 27):
            add(f"section/{n}/2", Rule("commencement", "byAppointment", "Treasury"),
                "comes into force on such day as the Treasury may by order appoint")
    if owner == "ukpga/2010/37":
        add("section/4/2", DAY, "Subject to subsection (3)", "on the day it is passed")
        add("section/4/4", Rule("conditionalExpiry", "monthsAndDaysBeginningFromAssent", (0, 12, 0)),
            "section 3 expires", "period of 12 months beginning")
        for p in ("5/a", "5/b/i", "5/b/ii", "5/c", "6", "7"):
            row["authority_text"]["section/4/" + p] = words["section/4/" + p]
    return additions


def ordinary(owner, original, reviewed, sources, defaults, evidence):
    row, _, words, _ = primary_readings(owner, original, None, provisions(original), sources, defaults, [])
    event = row.pop("assent")
    row.update(day=event["day"], event="royalAssent", printed_dates=event["printed_dates"])
    row.pop("current_authority_differences")
    if owner.startswith("ukcm/"):
        paper, name = SYNOD[int(owner.rsplit("/", 1)[1])]
        require(name + " 2010" == reviewed["title"], f"Check maker at {owner}")
        row["general_synod_evidence"] = {"journal": JOURNAL, "paper": paper, "method": "manualTitleMatch"}
    raw = row.pop("readings")
    readings = []
    if owner in DEFAULTS:
        residual = owner in {"ukpga/2010/13", "ukpga/2010/31", "ukpga/2010/33"}
        require(not row["headings"] and (residual or
                (not raw and not any(re.search(r"\bcomes? into (?:force|operation)\b", v, re.IGNORECASE)
                                     for v in words.values()))), f"Check default at {owner}")
        row["default_source"] = defaults[row["maker"]]
        row["default_scope"] = ["residueOnly" if residual else "whole"]
        readings.append((None, DEFAULT))
    edits = dict(REVIEW.get(owner, {}))
    conditions = dict(CONDITIONS.get(owner, {}))
    for rec in raw:
        path = rec["clause"]
        previous = Rule(**rec["rule"])
        if (owner, path) in APPOINTING:
            actor = APPOINTING[owner, path]
            require(previous.timing == "byAppointment" and actor in words[path], f"Check maker at {owner}/{path}")
            previous = Rule("commencement", "byAppointment", actor)
        if previous.timing == "unresolved":
            if path in conditions:
                continue
            require(path in edits, f"Unclassified {owner}/{path}")
            previous = edits.pop(path)
        elif previous.timing == "monthsFromAssent" and "beginning with" in words[path]:
            previous = Rule(previous.role, "monthsAndDaysBeginningFromAssent", (0, previous.value, 0))
        readings.append((path, previous))
    require(not edits, f"Changed timing candidates for {owner}")
    for path, phrase in conditions.items():
        require(phrase in row["authority_text"][path] and (path in row["unparsed"] or any(
            x["clause"] == path and x["rule"]["timing"] == "unresolved" for x in raw)), "Check relative condition")
        if path in row["unparsed"]:
            row["unparsed"].remove(path)
    if conditions:
        row["relative_conditions"] = conditions
    readings.extend(supplementary(owner, original, row, words, sources, evidence))
    require(not row["unparsed"], f"New unclassified timing passage at {owner}")
    return row, readings


def route_proof(acts):
    checks = []
    for owner, row in acts.items():
        church = "generalSynod" if "general_synod_evidence" in row else "unverified"
        route = ".pre2010ScottishAct" if row.get("regime") == "pre2010ScottishAct" else f'(.standard .{row["maker"]})'
        checks.append(f'    registeredRoute "{owner}" true (.day {day_term(row["day"])}) .{church} = .established {route}')
    return """import UKLaw.Interpretation.PrimaryInventory
open UKLaw.Interpretation.PrimaryInventory

set_option maxHeartbeats 0
set_option maxRecDepth 8192

""" + "\n".join(f"theorem routes{i} :\n" + " ∧\n".join(checks[i:i+10]) + " := by\n  decide +kernel\n"
                for i in range(0, len(checks), 10))


def verify(work):
    require(digest(ORIGINALS) == CAPTURE, "Review the original 2010 intake")
    with TemporaryDirectory(dir=work) as temp:
        prior = inventory.run(Path(temp), inventory.OUTPUT)
    sources = OfficialSources(CACHE / "official", offline=True)
    manifest = read(inventory.OUTPUT / "sources.json")
    defaults = default_evidence(sources)
    scots = scotland.verify(sources)["acts"]
    evidence = {"supply": supply(sources)}
    cases, acts = [], {}
    for owner, reviewed in prior["acts"].items():
        original = pinned(sources, reviewed["original"])
        if owner in manifest["measures"]:
            row, readings = measure(sources, owner, original, manifest["measures"][owner], reviewed, evidence)
        elif owner in scots:
            row, readings = scottish(owner, original, scots[owner])
        else:
            row, readings = ordinary(owner, original, reviewed, sources, defaults, evidence)
        require(row["day"] == reviewed["day"] and readings and row["act"] == owner,
                f"Missing or different primary evidence at {owner}")
        row["original"] = reviewed["original"]
        row["readings"] = []
        for path, rule in readings:
            result = expected_day(row["maker"], row["day"], rule)
            require(result[:2] != ("dated", "commencement") or result[2] >= row["day"],
                    f"Pre-enactment date treated as ordinary commencement at {owner}/{path}")
            require(result[0] in {"dated", "delegatedAppointment", "eventUnobserved"},
                    f"Check unresolved clock at {owner}/{path}")
            cases.append((row["maker"], row["day"], rule, result))
            row["readings"].append({"clause": path, "rule": asdict(rule), "outcome": result,
                                    "proof_file": f"Verified{(len(cases)-1)//32:03d}.lean",
                                    "check_number": (len(cases)-1) % 32 + 1})
        acts[owner] = row
    proofs = prove(cases, work)
    for name, body, n in [("Origins", route_proof(acts), len(acts)), ("Board", board.proof(evidence["board"]), 42)]:
        path = work / (name + ".lean")
        path.write_text(body)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        proofs.append({"file": path.name, "sha256": digest(path), "checks": n})
    return {"as_of": str(AS_OF), "year": 2010, "registrations": len(acts), "acts": acts, "series": inventory.COUNTS,
            "events": dict(Counter(r["event"] for r in acts.values())),
            "counts": dict(Counter(":".join(outcome[:2]) for *_, outcome in cases)),
            "default_readings": sum("default_source" in row for row in acts.values()),
            "unparsed_passages": sum(len(a["unparsed"]) for a in acts.values()),
            "relative_conditions": sum(len(a.get("relative_conditions", {})) for a in acts.values()),
            "proofs": proofs, "references": evidence, "sources": {str(ORIGINALS): CAPTURE},
            "source_hashes": dict(sorted(sources.used.items())),
            "model_and_parser_hashes": {str(p): digest(p) for p in sorted(DEPENDENCIES)},
            "in_force_denominator": None}


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = verify(work)
        json_file(work / "coverage.json", result)
        if expected:
            require(expected.name == "coverage.json" and
                    all((expected.parent / f.name).read_bytes() == f.read_bytes() for f in work.iterdir())
                    and {f.name for f in expected.parent.glob("*.lean")} == {f.name for f in work.glob("*.lean")},
                    "Review changes to the 2010 proofs or inputs")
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
    print(result["series"], result["counts"], result["unparsed_passages"])
