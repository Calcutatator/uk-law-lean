"""Bind the 2010 Welsh Measures' original clocks to complete bilingual commencement scopes."""

import argparse
import json
import re
import subprocess
from copy import deepcopy
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010
from . import remuneration_board_2010 as board
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF, Rule, expected_day
from .provision_assessment import pinned, publication, within
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources, identifier

OUTPUT = originals_2010.ROOT / "welsh-timing"
ORIGINALS = originals_2010.OUTPUT
TIMING = originals_2010.ROOT / "primary-timing/coverage.json"
SUBSET = "641e139d545befd7a3f3cc98075ceeb96b0f1667838073bf00bfd2c425368b66"
PINS = {
    ORIGINALS / "sources.json": "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2",
    ORIGINALS / "coverage.json": "a7495cf8a802ffc53c1f047df647f3c9943b7c0626678918b6e2b4cdcd9a17d8",
}
DEPENDENCIES = set(originals_2010.DEPENDENCIES) | set(PINS) | {board.MODEL} | set(map(Path, (
    "audit/welsh_timing_2010.py", "audit/remuneration_board_2010.py", "audit/primary_cohort.py",
    "audit/remote_gambling_2014.py", "audit/clml_bulk.py", "audit/commencement_catalogue.py",
    "UKLaw/Legislation/WelshTiming2010.lean", "UKLaw/Interpretation/Periods.lean",
)))
MEASURES = ("children", "socialCare", "redMeat", "remuneration", "carers", "playingFields", "mentalHealth", "waste")
SECTION_END = (76, 19, 19, 20, 12, 5, 56, 22)
SCHEDULE_COUNT = (2, 0, 2, 3, 0, 0, 2, 1)
CHILDREN, MENTAL, WASTE = "mwa/2010/1", "mwa/2010/7", "mwa/2010/8"
POWERS = (7, 15, 16, 18, 23, 26, 29, 45, 46, 47)
CLOCKS = {
    "approval": Rule("commencement", "daysFromAssent", 0),
    "followingApproval": Rule("commencement", "daysFromAssent", 1),
    "afterTwoMonths": Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 2, 0)),
    "order": Rule("commencement", "byAppointment"),
}


# The annual timing receipt may change elsewhere. The pin covers the Welsh
# rows and notice only, independent of the order of its proof batches.
def subset(annual):
    require(annual["year"] == 2010 and annual["as_of"] == str(AS_OF), "Wrong timing edition")
    rows = {k: deepcopy(v) for k, v in annual["acts"].items() if k.startswith("mwa/")}
    for row in rows.values():
        for reading in row["readings"]:
            reading.pop("proof_file", None)
            reading.pop("check_number", None)
    data = {"acts": rows, "board": annual["references"]["board"]}
    stamp = sha256(json.dumps(data, sort_keys=True, separators=(",", ":"), ensure_ascii=False).encode()).hexdigest()
    require(stamp == SUBSET, "Welsh timing evidence changed")
    return data


def sections(*numbers):
    return [f"section/{n}" for n in numbers]


def reviewed_scopes(n, notice):
    # The lists are relative to the Measure, never the number of the authority.
    return {
        1: {"75/1": ("afterTwoMonths", sections(1, 3, 74, 75, 76)),
            "75/2": ("approval", ["schedule/1/paragraph/19", "schedule/1/paragraph/20"]),
            "75/3": ("order", [])},
        2: {"18/2": ("afterTwoMonths", sections(17, 18, 19)), "18/3": ("order", [])},
        3: {"18/1": ("afterTwoMonths", sections(17, 18, 19)), "18/2": ("order", [])},
        4: {"20/2": ("followingApproval", [*sections(*notice["initial_sections"]), "schedule/1", "schedule/2"]),
            "20/3": ("followingNotice", [*sections(*notice["remaining_sections"]), "schedule/3"])},
        5: {"11": ("order", [])},
        6: {"5/2": ("approval", sections(*range(1, 6)))},
        7: {"55/1": ("afterTwoMonths", sections(49, 50, 51, 52, "53/2", "53/3", "53/4", 55, 56)),
            "55/3": ("order", [])},
        8: {"21/1": ("order", []), "21/2": ("afterTwoMonths", [*sections(1, 2, *range(4, 23)), "schedule"])},
    }[n]


def checked_scope(n, docs, words):
    def both(path, english, cymraeg):
        require(english in words[0][path] and cymraeg in words[1][path], f"Check bilingual scope {n}/{path}")

    if n == 1:
        both("section/75/1", "section 2 (in so far as it applies the Welsh Ministers)",
             "adran 2 (i'r graddau y mae'n gymwys i Weinidogion Cymru)")
        both("section/75/1", "section 3; section 74; this section; section 76",
             "adran 3; adran 74; yr adran hon; adran 76")
        both("section/75/2", "Paragraphs 19 to 20 of Schedule 1", "paragraffau 19 i 20 o Atodlen 1")
        both("section/72", "Schedule 1 contains", "Mae Atodlen 1 yn cynnwys")
        require(all(re.findall(r"\d+", w["section/75/1"]) == ["1", "2", "3", "74", "76"] for w in words),
                "Check the early subjects")
    elif n == 2:
        both("section/18/2", "this section and sections 17 and 19", "adran hon ac adrannau 17 a 19")
        both("section/18/4", "different days for different purposes", "ddiwrnodau gwahanol at ddibenion gwahanol")
    elif n == 3:
        both("section/18/1", "section 17, this section, section 19", "adran 17, yr adran hon, adran 19")
    elif n == 4:
        both("section/20/3", "remaining provisions", "gweddill darpariaethau")
        both("section/20/4/c", "other than those already in force", "heblaw'r rhai sydd eisoes mewn grym")
        for i, intro in enumerate(("4", "6(3)", "16"), 1):
            both("section/" + intro.replace("(", "/").replace(")", ""), f"Schedule {i}", f"Atodlen {i}")
            for doc, lead in zip(docs, ("introduced by section", "a gyflwynir gan adran"), strict=True):
                ref, = doc.root.findall(f".//*[@id='schedule-{i}']/{LEG}Reference")
                require(text(ref) == f"({lead} {intro})", "Check schedule introduction")
    elif n == 5:
        both("section/11", "This Measure comes into force", "Daw'r Mesur hwn i rym")
    elif n == 6:
        both("section/5/2", "This Measure comes into force", "Daw'r Mesur hwn i rym")
    elif n == 7:
        both("section/55/1", "provisions in subsection (2)", "darpariaethau yn is-adran (2)")
        both("section/55/2/a", "this Part (other than in sections 53(1) and 54)",
             "y Rhan hon (ac eithrio yn adrannau 53(1) a 54)")
        both("section/55/2/b", "to the extent that the provision confers such power",
             "i'r graddau y mae'r ddarpariaeth yn rhoi'r cyfryw bŵer")
        both("section/55/2/b", "power to make regulations or an order", "pŵer i wneud rheoliadau neu orchymyn")
        for doc in docs:
            part, = doc.root.findall(".//*[@id='part-6']")
            sec, = part.findall(".//*[@id='section-53']")
            require([p.get("id") for p in part.iter(LEG + "P1")] == [f"section-{i}" for i in range(49, 57)]
                    and [p.get("id") for p in sec.iter(LEG + "P2")] == [f"section-53-{i}" for i in range(1, 5)],
                    "Check Part 6 and section 53")
    elif n == 8:
        both("section/21/1", "Section 3 comes into force", "adran 3 yn dod i rym")
        both("section/21/2", "remaining provisions", "gweddill y darpariaethau")
    if n in (1, 2, 3, 7):
        path = {1: "75/3", 2: "18/3", 3: "18/2", 7: "55/3"}[n]
        both("section/" + path, "remaining provisions", "gweddill darpariaethau")


def check_readings(n, row, en, cy, notice):
    owner = row["act"]
    scopes = reviewed_scopes(n, notice)
    readings = {r["clause"]: r for r in row["readings"]}
    require(len(readings) == len(row["readings"]) and set(readings) == set(sections(*scopes))
            and row["event"] == "approvalInCouncil" and row["maker"] == "welshPrimaryUnder1978"
            and not row["unparsed"], f"Check the Welsh readings {owner}")
    result, clocks = [], {}
    for location, (clock, direct) in scopes.items():
        path = "section/" + location
        item = readings[path]
        require(en[path] == row["authority_text"][path] and cy[path] == row["welsh_authority_text"][path]
                and "into force" in en[path] and "i rym" in cy[path], f"Check the two clocks at {owner}/{path}")
        rule = (Rule("commencement", "statutoryEvent", notice["commencement"], board.URL)
                if clock == "followingNotice" else CLOCKS[clock])
        outcome = expected_day("welshPrimaryUnder1978", row["day"], rule)
        require(item["outcome"] == list(outcome) and json.loads(json.dumps(vars(rule))) == item["rule"],
                f"Clock disagreement {owner}/{path}")
        if clock == "order":
            require(not direct and outcome == ("delegatedAppointment",)
                    and "by order" in en[path] and "orchymyn" in cy[path], "An order is required")
        else:
            require(direct and outcome[:2] == ("dated", "commencement"), "A complete binding needs a day")
            result.append({"clause": owner + "/" + path, "day": outcome[2], "roots": direct, "basis": "enactedClause"})
            for root in direct:
                require(root not in clocks, "Duplicate scope")
                clocks[root] = clock
    return result, clocks


def domain(n, paths):
    roots = sections(*range(1, SECTION_END[n-1] + 1))
    schedules = ["schedule"] if n == 8 else [f"schedule/{i}" for i in range(1, SCHEDULE_COUNT[n-1] + 1)]
    roots += schedules
    require(all(p in paths for p in roots) and all(any(within(r, p) for r in roots) for p in paths),
            "Check original section and schedule boundaries")
    if n == 1:
        roots += ["schedule/1/paragraph/19", "schedule/1/paragraph/20"]
    elif n == 7:
        roots += sections("53/1", "53/2", "53/3", "53/4")
    require(all(r in paths for r in roots), "Missing stated paragraph or subsection")
    return roots


def check_bindings(paths, roots, entries):
    covered = set()
    for entry in entries:
        for root in entry["roots"]:
            targets = {p for p in paths if within(root, p)}
            require(root in roots and root in targets and not covered.intersection(targets),
                    f"Missing or overlapping scope at {root}")
            covered.update(targets)
    return len(covered)


def feed_check(sources, owner, capture, paths, direct):
    rows = changes(sources, capture["effects"], owner)
    published = {}
    for entry in rows:
        meta = entry["attributes"]
        if (entry["type"] != "coming into force" or identifier(meta.get("AffectingURI", "")) != owner
                or not any(s["day"] for s in entry["stages"])):
            continue
        stage, = entry["stages"]
        name = meta["AffectedProvisions"]
        attrs = stage["attributes"]
        require(name not in published and attrs["Applied"] == attrs["WelshApplied"] == "true",
                "Changed or duplicate editorial entry")
        published[name] = {"id": entry["id"], "day": stage["day"], "qualification": attrs["Qualification"],
                           "other": attrs.get("OtherQualification"), "authority": meta.get("AffectingProvisions")}

    expected = {}
    for entry in direct:
        for path in entry["roots"]:
            if path.startswith("section/53/"):
                names = ["s. 53(2)-(4)"]
            elif path.startswith("section/"):
                names = ["s. " + path.split("/")[1]]
            elif "/paragraph/" in path:
                names = ["Sch. 1 para. " + path.split("/")[-1]]
            else:
                number = "" if path == "schedule" else " " + path.split("/")[1]
                prefix = path + "/paragraph/"
                paragraphs = [p[len(prefix):] for p in paths if p.startswith(prefix) and "/" not in p[len(prefix):]]
                require(paragraphs, f"Check numbered paragraphs for {path}")
                names = [f"Sch.{number} para. {p}" for p in paragraphs]
            for name in names:
                expected[name] = entry["day"]
    other = {}
    if owner == CHILDREN:
        other = {"s. 2": ("2010-04-10", "for specified purposes"), "s. 72": ("2010-02-10", "other")}
        require(published["s. 72"]["other"] == "by virtue of s. 75(2)", "Check introducing provision")
    if owner == MENTAL:
        other = {f"s. {n}": ("2011-02-15", "for specified purposes") for n in POWERS}
    require(expected.keys().isdisjoint(other) and expected.keys() | other.keys() == published.keys(),
            f"Review the original Measure's dated effect labels at {owner}")
    for key, day in expected.items():
        entry = published[key]
        require(entry["day"] == day and (entry["qualification"] == "wholly in force"
                or owner == board.ACT and entry["qualification"] == "coming into force in accordance with"),
                f"Check publication for {owner} {key}")
    require(all((published[k]["day"], published[k]["qualification"]) == v for k, v in other.items()),
            f"Qualification lost at {owner}")
    return {"dated_entries": published, "compared": len(expected), "withheld": sorted(other)}


def verify(sources):
    require(all(digest(p) == sha for p, sha in PINS.items()), "Review the original 2010 intake")
    captures = originals_2010.read(ORIGINALS / "sources.json")["measures"]
    coverage = originals_2010.read(ORIGINALS / "coverage.json")
    timing = subset(originals_2010.read(TIMING))
    require(captures.keys() == timing["acts"].keys() == {f"mwa/2010/{i}" for i in range(1, 9)},
            "Unexpected Measure roster")
    notice = board.verify(sources, coverage["acts"][board.ACT], captures[board.ACT])
    require(notice == timing["board"] and date.fromisoformat(notice["laid"]) + timedelta(days=1) ==
            date.fromisoformat(notice["commencement"]), "Check the laying evidence")
    urls, result = set(), {}
    for owner in sorted(captures):
        n = int(owner.split("/")[-1])
        row, capture, original = timing["acts"][owner], captures[owner], coverage["acts"][owner]
        require(row["act"] == owner and row["original"] == original["original"] == capture["original"]
                and row["day"] == original["day"], "Review approval in Council")
        docs, indexes, words = [], [], []
        for lang, key in (("en", "original"), ("cy", "original_cy")):
            doc = pinned(sources, capture[key])
            urls.add(doc.url)
            require(identifier(doc.root.get("DocumentURI", "")) == owner + "/enacted" + ("/welsh" if lang == "cy" else "")
                    and doc.root.get("{http://www.w3.org/XML/1998/namespace}lang", "en") == lang,
                    f"Wrong language or edition at {doc.url}")
            preamble, = doc.root.iter(LEG + "PrimaryPreamble")
            recorded = original["welsh"]["editions"][key]
            require(" ".join("".join(preamble.itertext()).split()) == recorded["preamble"]
                    and recorded["preamble_dates"]["approved_in_council"] == row["day"],
                    f"Check preamble dates at {doc.url}")
            docs.append(doc)
            words.append(authority_passages(doc, owner)[0])
            locations = publication(doc, owner, False)
            require(all(p.startswith(owner + "/") and len(v) == 1 and identifier(v[0]["uri"]) == p
                        for p, v in locations.items()), "Ambiguous Measure address")
            indexes.append({p.removeprefix(owner + "/") for p in locations})
        paths = indexes[0]
        require(paths == indexes[1] and len(paths) == original["address_count"], f"Different bilingual paths at {owner}")
        roots = domain(n, paths)
        checked_scope(n, docs, words)
        direct, clocks = check_readings(n, row, *words, notice)
        count = check_bindings(paths, roots, direct)
        urls.update(page["url"] for page in capture["effects"]["pages"])
        control = feed_check(sources, owner, capture, paths, direct)
        result[owner] = {"title": original["title"], "approval": row["day"], "bindings": direct, "clocks": clocks,
                         "domain": roots, "original_addresses": len(paths), "addresses_bound": count,
                         "addresses_withheld": len(paths) - count, "effect_check": control,
                         "orders_required": [owner + "/" + r["clause"] for r in row["readings"]
                                             if r["outcome"] == ["delegatedAppointment"]]}
    totals = {k: sum(r[k] for r in result.values())
              for k in ("original_addresses", "addresses_bound", "addresses_withheld")}
    totals.update(bindings=sum(len(r["bindings"]) for r in result.values()),
                  roots=sum(len(r["clocks"]) for r in result.values()),
                  order_clauses=sum(len(r["orders_required"]) for r in result.values()),
                  compared_effects=sum(r["effect_check"]["compared"] for r in result.values()),
                  qualified_effects=sum(len(r["effect_check"]["withheld"]) for r in result.values()))
    return {"year": 2010, "as_of": str(AS_OF), "welsh_timing_sha256": SUBSET, "acts": result,
            "notice": {k: notice[k] for k in ("url", "sha256", "laid", "commencement", "page")},
            "totals": totals, "sources": {url: sources.used[url] for url in sorted(urls)},
            "dependencies": {str(p): digest(p) for p in sorted(DEPENDENCIES)}, "in_force_denominator": None}


def bindings(owner, evidence=None):
    if evidence is None:
        evidence = verify(OfficialSources(CACHE / "official", offline=True))
    return deepcopy(evidence["acts"][owner]["bindings"])


def lean_root(path):
    match path.split("/"):
        case ["section", n]:
            return f".sec {int(n)}"
        case ["section", n, sub]:
            return f".sub {int(n)} {int(sub)}"
        case ["schedule"]:
            return ".schedule 0"
        case ["schedule", n]:
            return f".schedule {int(n)}"
        case ["schedule", n, "paragraph", p]:
            return f".para {int(n)} {int(p)}"
        case _:
            raise ValueError(f"Unknown scope at {path}")


def proof(data):
    lines = ["import UKLaw.Legislation.WelshTiming2010", "", "open UKLaw UKLaw.Legislation",
             "open UKLaw.Legislation.WelshTiming2010", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             "private def evidence : RemunerationBoard2010.Notice :=",
             f'  ⟨{day_term(data["notice"]["laid"])}, .established, .established, .established, .established⟩', ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    for number, name in enumerate(MEASURES, 1):
        owner = f"mwa/2010/{number}"
        row = data["acts"][owner]
        notice = "(some evidence)" if owner == board.ACT else "none"
        approval = "approved" + str(number)
        lines.extend(["", "-- " + owner,
                      f'private def {approval} : Std.Time.PlainDate := {day_term(row["approval"])}'])
        check(f"roots .{name} = [" + ", ".join(lean_root(p) for p in row["domain"]) + "]")
        # Every root in the verified domain must have exactly the exported
        # whole start or no whole start. A partial parent is retained as none.
        bound = {p: b["day"] for b in row["bindings"] for p in b["roots"]}
        for index in range(0, len(row["domain"]), 12):
            tests = []
            for root in row["domain"][index:index+12]:
                suffix = lean_root(root)
                result = "some " + day_term(bound[root]) if root in bound else "none"
                tests.append(f"wholeStart .{name} ({suffix}) {approval} {notice} .established = {result}")
                if root in bound:
                    tests.append(f'clock .{name} ({suffix}) .established = .{row["clocks"][root]}')
                if owner == board.ACT and root.startswith("section/"):
                    tests.append(f"RemunerationBoard2010.start {approval} {notice} {root.split('/')[1]} = {result}")
            check("\n  " + " ∧\n  ".join(tests))
    child = data["acts"][CHILDREN]["bindings"][0]["day"]
    mental = data["acts"][MENTAL]["bindings"][0]["day"]
    check(f"childrenSectionTwo approved1 .established = some {day_term(child)}")
    check(f"mentalHealthPower approved7 .established = some {day_term(mental)}")
    for negative in ("unverified", "ruledOut"):
        check(f"childrenSectionTwo approved1 .{negative} = none")
        check(f"mentalHealthPower approved7 .{negative} = none")
    check("wholeStart .children (.sec 72) approved1 none .established = none")
    check("wholeStart .remuneration (.schedule 3) approved4 none .established = none")
    check("wholeStart .remuneration (.schedule 3) approved4 "
          "(some {evidence with chairAndFourOthersNamed := .unverified}) .established = none")
    check("wholeStart .carers (.sec 11) approved5 none .established = none")
    check("wholeStart .waste (.sec 3) approved8 none .established = none")
    check("wholeStart .waste (.sec 9) approved8 none .established = some " + day_term("2011-02-15"))
    totals = data["totals"]
    for field in ("addresses_bound", "addresses_withheld", "original_addresses"):
        check(" + ".join(str(r[field]) for r in data["acts"].values()) + " = " + str(totals[field]))
    check(f'{totals["addresses_bound"]} + {totals["addresses_withheld"]} = {totals["original_addresses"]}')
    return "\n".join(lines) + "\n"


def report(data):
    table = []
    for owner, row in data["acts"].items():
        days = [f"[{b['day']}](https://www.legislation.gov.uk/{b['clause']}/enacted)" for b in row["bindings"]]
        table.append(f"| {owner[-1]} | {row['approval']} | {' and '.join(days) or 'By order'} "
                     f"| {len(row['clocks'])} | {row['addresses_bound']} | {row['addresses_withheld']} |")
    table = "\n".join(table)
    return f"""# Commencement of the eight 2010 Welsh Measures as approved

Nine clauses give complete dates for 72 section, subsection, schedule or paragraph roots.
Those roots cover **495 of 2,070 original addresses** in both languages. The remaining
1,575 addresses have no whole start assigned here. Six clauses require provision by order.
This review makes no finding of continuing force on 11 December 2026.

| Measure | Approval in Council | Complete starts | Roots | Addresses bound | Withheld |
|---|---|---|---:|---:|---:|
{table}

## How the exceptions affect the dates

1. **Children and Families.** [Section 75](https://www.legislation.gov.uk/mwa/2010/1/section/75/enacted)
   names schedule 1 paragraphs 19–20 for approval day. Sections 1, 3 and 74–76 start after
   two months. The early application of section 2 is limited to the Welsh Ministers.
   Section 72 introduces the schedule. The published entry for 72 says “by virtue of
   s. 75(2)”. That limb names only paragraphs 19–20. Neither section 2 nor section 72
   receives a whole-section start here.
2. **Social Care Charges.** Sections 17–19 start after two months. The order power for
   the remainder permits different days for different purposes.
3. **Red Meat Industry.** Sections 17–19 start after two months. The remaining sections
   and both schedules await order evidence in this analysis.
4. **Remuneration.** [Section 20(2)](https://www.legislation.gov.uk/mwa/2010/4/section/20/enacted)
   starts the eleven named sections on 22 July. Sections 4 and 6(3) introduce schedules
   1 and 2, governing disqualification and appointments. This review treats those
   schedules as following their introducing sections. Both languages confirm the links
   and the [official changes feed](https://www.legislation.gov.uk/changes/affected/mwa/2010/4)
   attributes all nine schedule paragraphs to section 20(2). The Measure lists the sections
   expressly. The schedule interpretation is a separate premise in Lean. Withholding
   that premise leaves both schedules unresolved. The remaining nine sections and
   schedule 3, introduced by section 16, start the day after the
   [Clerk’s notice]({data['notice']['url']}#page=1) laid on 23 September.
5. **Carers Strategies.** Section 11 leaves the Measure to orders. No default is assumed,
   even for the commencement section.
6. **Playing Fields.** Section 5(2) starts all five sections on approval.
7. **Mental Health.** [Section 55(1)–(2)](https://www.legislation.gov.uk/mwa/2010/7/section/55/enacted)
   starts Part 6 after two months except for sections 53(1) and 54. This supports
   sections 49–52, 53(2)–(4) and 55–56. Elsewhere only the conferral of powers to make
   regulations or orders qualifies for early commencement. Ten published section entries
   are purpose-limited. The model tests that rule for a specific purpose. It never uses
   those entries alone to assign a whole-section date.
8. **Waste.** [Section 21](https://www.legislation.gov.uk/mwa/2010/8/section/21/enacted)
   reserves section 3 to an order. The other 21 sections and the unnumbered schedule
   start on 15 February 2011. This covers the original section 9. Subsequent insertions
   require separate authority, including the [bilingual publication discrepancy](../welsh-addresses/README.md).

## Evidence and limits

Both original CLML editions and the [original approval evidence](../originals/coverage.json)
are pinned. The timing input is the Welsh subset of [primary timing](../primary-timing/coverage.json),
including the Board evidence and excluding proof file coordinates. Approval is taken from
the preambles. Dates are computed without using the XML enactment metadata as a substitute.
The original wording and dated rules are checked against 95 direct entries in the eight
changes feeds. Twelve additional entries are retained separately with their qualifications.
The feeds corroborate the readings. They do not supply a missing appointment.

The [receipt](coverage.json) gives the binding roots and source hashes. A binding includes
only original descendants with the specified path prefix. The [Lean checks](Checked.lean)
test the complete section and schedule domains, explicit paragraph and subsection exceptions,
approval arithmetic, notice conditions and every exported day. The reader supplies the mapping
of the English and Welsh text to those rules. Reproduce the three outputs byte for byte with
`python -m audit.welsh_timing_2010 --expect` using the captured cache, Poppler and Lean.
"""


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.WelshTiming2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        data["proof_sha256"] = digest(lean)
        json_file(work / "coverage.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        if expected:
            for path in work.iterdir():
                require((expected / path.name).read_bytes() == path.read_bytes(), f"Changed evidence at {path.name}")
        if expected != output:
            output.mkdir(exist_ok=True, parents=True)
            for path in work.iterdir():
                (output / path.name).write_bytes(path.read_bytes())
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
