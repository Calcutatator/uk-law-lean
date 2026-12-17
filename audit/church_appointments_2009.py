"""Compare four Archbishops' instruments with the 2009 Measure and its date records."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, identifier

ROOT = Path("results/2026-12-11/primary-2009")
OUTPUT = ROOT / "church-appointments"
ORIGINALS = ROOT / "originals/sources.json"
EDITIONS = ROOT / "editions/dated-sources.json"
EFFECTS = ROOT / "effects/coverage.json"
CONTROLS = OUTPUT / "controls.json"
REPEAL_CONTROL = ROOT.parent / "primary-2011/church-appointments/sources.json"
MODULE = "UKLaw.Legislation.ChurchAppointments2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT = "ukcm/2009/1"
TITLE = "Ecclesiastical Offices (Terms of Service) Measure 2009"
FIRST, SECOND, THIRD, LAST = ORDERS = ("ukci/2009/1", "ukci/2009/2", "ukci/2010/5", "ukci/2010/8")
REPEAL, MISSION, RETRO = "ukcm/2011/3", "ukci/2012/1", "ukcm/2018/7"
EXCEPTIONS = (6, 10, 12, 13)
SEARCH_ERROR = "HTTPError: HTTP Error 404: Not Found"
POWERS = "the Archbishops of Canterbury and York may jointly appoint"
EARLY_TABLE = [
    ["Provision", "Date of Commencement", "Church Instrument No."],
    ["Sections 2, 10 and 13", "11th June 2009", "2009/1"],
    ["Section 8", "24th November 2009", "2009/2"],
    ["Section 11, subsections (1), (2) and (3)", "27th September 2010", "2010/5"],
]


def load(path):
    return json.loads(path.read_bytes())


def norm(node):
    return " ".join(" ".join(node.itertext()).split())


def tables(node):
    return [[norm(cell) for cell in row] for row in node.iter() if row.tag.endswith("}tr")]


def verify_search(search, item):
    require(
        search["path"] == f"/changes/affected/{item}/data.feed"
        and search["complete"] is False
        and search["total_reported"] is None
        and not search["pages"]
        and search["error"] == SEARCH_ERROR,
        "Review changed availability for " + item,
    )


def measure(original):
    words = authority_passages(original, ACT)[0]
    require(
        read_assent(original) == {"day": "2009-04-02", "printed_dates": ("2009-04-02",)}
        and text(next(original.root.iter(LEG + "Title"))) == TITLE,
        "Different Measure",
    )
    ids = [e.get("id") for e in original.root.iter(LEG + "P1") if e.get("id")]
    require(
        ids
        == [f"section-{n}" for n in range(1, 14)]
        + [f"schedule-{s}-paragraph-{n}" for s, limit in ((1, 2), (2, 22)) for n in range(1, limit + 1)]
        and [e.get("id") for e in original.root.iter(LEG + "Schedule")] == [f"schedule-{n}" for n in (1, 2, 3)]
        and {k for k in words if re.fullmatch("section/11/[0-9]+", k)} == {f"section/11/{n}" for n in range(1, 9)},
        "Original subject inventory changed",
    )
    phrases = {
        "section/13/2": (POWERS, "different days may be appointed for different provisions"),
        "section/13/3": (
            "whole of the provinces of Canterbury and York except the Channel Islands and the Isle of Man",
            "may be extended to the Channel Islands",
            "if an Act of Tynwald",
        ),
        "section/1/1/i": (
            "paragraphs (a), (g) and (h)",
            "holds office on or is appointed to his or her office after",
        ),
        "section/1/1/ii": (
            "residentiary canon appointed for a term of years",
            "holds office on the coming into force",
        ),
        "section/1/1/iii": ("any other person", "has agreed", "or is appointed to his or her office after"),
        "section/1/3": ("Common Tenure",),
        "section/1/4": ("declaration in writing",),
        "section/1/4/a": ("each archbishop", "every diocesan bishop"),
        "section/1/4/b": ("each diocesan bishop", "each suffragan bishop", "subsection (1)(d) to (f)"),
        "section/1/5": ("received a declaration", "with immediate effect"),
        "section/9/2": ("freehold office and vacant", "on the date of the application of this Measure"),
        "section/9/4": (
            "Royal Peculiar",
            "dean and residentiary canons of the Cathedral Church of Christ in Oxford",
        ),
        "section/9/6": ("Nothing in this Measure", "relationship of employer and employee"),
        "section/11/3": ("period of five years beginning with the day on which this section comes into force",),
        "section/11/6": (
            "section 1(5) above shall not have effect",
            "all such proceedings have been concluded",
            "if the incumbent remains in office",
            "notified the incumbent in writing",
            "date specified",
        ),
        "section/11/6/a": ("declaration under section 1(4)",),
        "section/11/6/b": (
            "at the time when the declaration is received",
            "proceedings under the Measure",
            "have not been concluded",
        ),
        "section/11/7": (
            "on the coming into force of section 1",
            "a vicar in a team ministry",
            "all such proceedings have been concluded",
            "in writing",
            "date specified",
        ),
    }
    for k, fragments in phrases.items():
        require(all(fragment in words[k] for fragment in fragments), "Different original clause " + k)
    return {k: words[k] for k in [*(f"section/1/1/{x}" for x in "abcdefgh"), *phrases]}


def early(doc, item):
    """The two 2009 bodies use P and ListItem, without numbered sections or Made metadata."""
    (body,) = doc.root.iter(LEG + "Body")
    (preamble,) = doc.root.iter(LEG + "SecondaryPrelims")
    preamble = norm(preamble)
    require(
        f"Whereas the {TITLE} received the Royal Assent on the second day of April 2009" in preamble
        and "by section 13(2) of the said Measure" in preamble
        and "the Archbishops of Canterbury and York shall jointly appoint" in preamble,
        "Different 2009 power",
    )
    joint = (
        "Now therefore WE ROWAN DOUGLAS by Divine Providence Archbishop of Canterbury and "
        "JOHN TUCKER MUGABI SENTAMU by Divine Providence Archbishop of York do hereby jointly appoint that "
    )
    if item == FIRST:
        made, day = "2009-06-11", "2009-07-01"
        require(
            "no provisions of the said Measure have yet been brought into force" in preamble
            and len(body) == 3
            and norm(body[0])
            == joint
            + "the following provisions of the said Measure shall come into force on the first day of July 2009:"
            and [norm(n) for n in body[1].iter(LEG + "ListItem")] == ["Section 2", "Section 10", "Section 13"],
            "Check first appointment date, makers and list",
        )
        ordinal = "eleventh day of June"
    else:
        made = day = "2009-11-24"
        require(
            "an Instrument dated the eleventh day of June 2009 appointed that certain provisions of the said Measure should come into force on the first day of July 2009"
            in preamble
            and "the remaining provisions of the said Measure have not hitherto been brought into force"
            in preamble
            and len(body) == 2
            and norm(body[0])
            == joint
            + "section 8 of the said Measure shall come into force on the twenty-fourth day of November 2009",
            "Check second appointment or its independent recital of the first date",
        )
        ordinal = "twenty-fourth day of November"
    require(
        norm(body[-1]) == f"Dated this {ordinal} in the Year of Our Lord two thousand and nine"
        and body.get("RestrictStartDate") == made
        and not list(doc.root.iter(META + "Made")),
        "Check the instrument date against its own body",
    )
    return {"dated": made, "appointed": day, "preliminaries": preamble, "body": norm(body)}


def later(doc, item):
    preamble, _ = enabling_sources(doc)
    (signed,) = [norm(n) for n in doc.root.iter(LEG + "SignedSection")]
    (made,) = [n.get("Date") for n in doc.root.iter(META + "Made")]
    require(
        preamble.replace(" )", ")").startswith(
            "The Archbishops of Canterbury and York, in exercise of the powers conferred by section 13(2) of the "
            + TITLE
        )
        and "Archbishop of Canterbury" in signed
        and "Archbishop of York" in signed
        and printed_date(signed.split("Archbishop of York")[1]) == (made,),
        "Check joint appointment power or date",
    )
    words = source_words(doc, item)
    (line,) = words["section/2"]
    (day,) = printed_date(line)
    (notes,) = doc.root.iter(LEG + "ExplanatoryNotes")
    earlier = tables(notes)
    require(
        "This note is not part of the Instrument" in norm(notes)
        and earlier == EARLY_TABLE[: 3 if item == THIRD else 4],
        "Check earlier appointments table",
    )
    if item == THIRD:
        require(
            TITLE in words["section/1/2"][0]
            and "the Dioceses, Pastoral and Mission Measure 2007" in norm(notes)
            and line
            == "The day appointed for the coming into force of subsections (1) (2) and (3) of section 11 of the Measure is 27th September 2010.",
            "Check third appointment or the inconsistent note",
        )
    else:
        require(
            TITLE in words["section/1"][1].replace(" )", ")")
            and "Ecclesisatical Offices" in words["section/1"][0]
            and line
            == "The day appointed for the coming into force of those provisions of the Measure which have not previously been brought into force (except paragraphs 6, 10, 12 and 13 of Schedule 2 ) is 31st January 2011.",
            "Check remaining provisions or exclusions",
        )
    return {
        "dated": made,
        "appointed": day,
        "preamble": preamble,
        "signed": signed,
        "body": words,
        "explanatory_notes": norm(notes),
        "earlier_appointments_table": earlier,
    }


def instruments(sources, controls):
    require(set(controls) == set(ORDERS), "Different instrument inventory")
    records = {}
    previous = "2009-04-02"
    for item in ORDERS:
        verify_search(controls[item], item)
        doc = sources.document(item, "made")
        require(
            doc.root.get("DocumentURI") == f"http://www.legislation.gov.uk/{item}/sld/made"
            and not list(doc.root.iter(META + "Alternative")),
            "Review publication or additional print evidence",
        )
        record = early(doc, item) if item in (FIRST, SECOND) else later(doc, item)
        require(previous < record["dated"] <= record["appointed"] <= str(AS_OF), "Chronology changed")
        previous = record["appointed"]
        records[item] = {"source": reference(doc), "later_changes_verified": False, **record}
    return records


def roster():
    """Feed labels, original addresses, instrument and Lean target."""
    rows = {}
    for n in range(1, 14):
        if n == 11:
            continue
        item = FIRST if n in (2, 10, 13) else SECOND if n == 8 else LAST
        rows[f"s. {n}"] = (item, [(f"section/{n}", f".sectionNo {n}")])
    for lo, hi, item in ((1, 3, THIRD), (4, 8, LAST)):
        rows[f"s. 11({lo})-({hi})"] = (
            item,
            [(f"section/11/{n}", f".subsection11 {n}") for n in range(lo, hi + 1)],
        )
    for schedule, name, limit in ((1, "firstSchedule", 2), (2, "secondSchedule", 22)):
        for n in range(1, limit + 1):
            if schedule == 2 and n in EXCEPTIONS:
                continue
            rows[f"Sch. {schedule} para. {n}"] = (LAST, [(f"schedule/{schedule}/paragraph/{n}", f".{name} {n}")])
    rows["Sch. 3"] = (LAST, [("schedule/3", ".thirdSchedule")])
    return rows


def reconcile(effects, orders, dated):
    targets = roster()
    starts = [r for r in effects if r["type"] == "coming into force"]
    require(
        len(starts) == len({r["id"] for r in starts}) == 35
        and {r["affected_label"] for r in starts} == targets.keys(),
        "Changed set of 35 recorded appointments",
    )
    annotations = {n.get("id"): n for n in dated.root.iter(LEG + "Commentary") if n.get("Type") == "I"}
    earlier = {
        group.find(LEG + "P1").get("id"): [n.get("Ref") for n in group.iter(LEG + "CommentaryRef")]
        for group in dated.root.iter(LEG + "P1group")
        if group.get("RestrictStartDate") == orders[FIRST]["dated"]
    }
    require(earlier.keys() == {"section-2", "section-10", "section-13"}, "Review start metadata")
    results = []
    for row in starts:
        label = row["affected_label"]
        item, children = targets[label]
        appointed = orders[item]["appointed"]
        paths = [ACT + "/" + path for path, _ in children]
        refs = row["affected_refs"]
        if len(children) == 1:
            require(refs[-1]["path"] == paths[0] and not refs[-1]["up_to"], "Check individual address")
        else:
            require(
                [(r["path"], r["up_to"]) for r in refs if r["tag"] == "SectionRange"] == [(paths[0], paths[-1])],
                "Check s.11 range endpoints",
            )
        (stage,) = row["stages"]
        expected_label = "Instrument made by Archbishops" if item in (FIRST, SECOND) else "art. 2"
        require(
            row["affecting_act"] == item
            and row["affecting_label"] == expected_label
            and row["attributes"]["AffectedExtent"] == "E"
            and stage["qualification"] == "whole"
            and stage["additional_scope"] == (item == LAST)
            and not stage["prospective"]
            and not stage["invalid_date"],
            "Check territorial or purpose restrictions",
        )
        if item == LAST:
            require(
                row["attributes"]["Comments"] == orders[LAST]["body"]["section/2"][0].removesuffix("."),
                "Different remainder comment",
            )
        result = {
            "id": row["id"],
            "target": label,
            "addresses": paths,
            "instrument": item,
            "date_in_feed": stage["day"],
            "operative_day": appointed,
            "scope": "remainderOnly" if item == LAST else "named",
            "dates_agree": stage["day"] == appointed,
        }
        if item == FIRST:
            annotation = annotations[row["id"]]
            require(
                not result["dates_agree"]
                and orders[FIRST]["dated"] == stage["day"]
                and row["id"] in earlier[children[0][0].replace("/", "-")]
                and "in force at 11.6.2009" in text(annotation)
                and [identifier(n.get("URI")) for n in annotation.iter(LEG + "Citation")] == [FIRST],
                "Check date discrepancy against the revised Measure",
            )
            result["dated_annotation"] = text(annotation)
        else:
            require(result["dates_agree"], f"Unexpected start discrepancy at {label}")
        results.append(result)
    return results


def repeal_evidence(sources, effects, dated):
    original = sources.document(REPEAL, "enacted")
    words = authority_passages(original, REPEAL)[0]
    (schedule,) = [n for n in original.root.iter(LEG + "Schedule") if n.get("id") == "schedule-9"]
    (target,) = [row for row in tables(schedule) if TITLE in row[0]]
    require(
        target == ["2009 No. 1 , The " + TITLE, "In Schedule 2, paragraphs 2 to 18."]
        and "Subject to the provisions of Schedule 8" in words["section/111"]
        and "specified in Schedule 9 are hereby repealed" in words["section/111"]
        and POWERS in words["section/112/3"],
        "Review Schedule 2 repeal",
    )
    doc = sources.document(MISSION, "made")
    control = load(REPEAL_CONTROL)[MISSION]
    verify_search(control["changes"], MISSION)
    require(control["original"] == reference(doc), "Different 2012 instrument")
    preamble, _ = enabling_sources(doc)
    instrument = source_words(doc, MISSION)
    (made,) = [n.get("Date") for n in doc.root.iter(META + "Made")]
    (day,) = printed_date(instrument["section/2"][0])
    require(
        read_assent(original)["day"] < made < day == "2012-07-01"
        and "section 112(3) of the Mission and Pastoral Measure 2011" in preamble
        and "means the Mission and Pastoral Measure 2011" in instrument["section/1/2"][0]
        and "Ecclesiastical Fees (Amendment) Measure 2011" in instrument["section/1"][0]
        and instrument["section/2"]
        == ("The day appointed for the coming into force of the Measure is 1st July 2012.",),
        "Check 2012 appointment or the separate citation anomaly",
    )
    starts = changes(sources, feed_for(sources, REPEAL), REPEAL)
    controls = [r for r in starts if r["affected_label"] in ("s. 111", "Sch. 9")]
    require(
        sorted(r["affected_label"] for r in controls) == ["Sch. 9", "s. 111"]
        and all(
            r["type"] == "coming into force"
            and r["affecting_act"] == MISSION
            and [(s["day"], s["qualification"]) for s in r["stages"]] == [(day, "whole")]
            for r in controls
        ),
        "Check 2011 Measure controls",
    )
    (repeal,) = [r for r in effects if r["affected_label"] == "Sch. 2 para. 2-18"]
    (applied,) = [stage for stage in repeal["stages"] if stage["day"]]
    require(
        repeal["type"] == "repealed"
        and repeal["affecting_act"] == REPEAL
        and repeal["affecting_label"] == "Sch. 9"
        and applied["qualification"] == "whole"
        and applied["day"] == day
        and [r["path"] for r in applied["commencing_refs"]] == [MISSION + "/article/2"],
        "Check recorded repeal or its commencement",
    )
    for n in EXCEPTIONS:
        (node,) = [p for p in dated.root.iter(LEG + "P1") if p.get("id") == f"schedule-2-paragraph-{n}"]
        require(
            node.get("RestrictStartDate") == day
            and [z.get("Ref") for z in node.iter(LEG + "CommentaryRef")] == [repeal["id"]]
            and re.fullmatch(str(n) + r"[.\s]+", text(node)) is not None,
            "Check retained repeal marker",
        )
    return {
        "target": target,
        "effect_id": repeal["id"],
        "day": day,
        "repeal": words["section/111"],
        "power": words["section/112/3"],
        "appointment": instrument,
        "later_changes_verified": False,
        "savings_resolved": False,
        "excepted_paragraphs": EXCEPTIONS,
        "control_ids": [r["id"] for r in controls],
    }


def retrospective_evidence(sources, effects, dated):
    """The fourth June entry is an expressly retrospective amendment, not an appointment."""
    (row,) = [r for r in effects if r["affected_label"] == "s. 2(2A)"]
    (stage,) = row["stages"]
    require(
        row["type"] == "inserted"
        and row["affecting_act"] == RETRO
        and row["affecting_label"] == "s. 6(7)"
        and stage["day"] == "2009-06-11"
        and stage["attributes"]["Qualification"] == "retrospective",
        "Review the separate retrospective insertion",
    )
    original = sources.document(RETRO, "enacted")
    words = authority_passages(original, RETRO)[0]
    (insertion,) = [p for p in original.root.iter(LEG + "P2") if p.get("id") == "section-6-7"]
    (revised,) = [p for p in dated.root.iter(LEG + "P2") if p.get("id") == "section-2-2A"]
    (comment,) = {z.get("CommentaryRef") for z in revised.iter(LEG + "Addition")}
    (note,) = [n for n in dated.root.iter(LEG + "Commentary") if n.get("id") == comment]
    require(
        read_assent(original)["day"] == "2018-12-20"
        and TITLE in words["section/6/6"]
        and "In section 2 of that Measure" in words["section/6/7"]
        and text(revised) == "2A Regulations may provide for the exercise of a discretion."
        and text(revised) in text(insertion)
        and "retrospectively" in text(note)
        and [identifier(n.get("URI")) for n in note.iter(LEG + "Citation")] == [RETRO]
        and "(7) and (8) are to be treated as having always had effect" in words["section/6/12"]
        and "day on which this Measure is passed" in words["section/17/2"]
        and "sections 6(2), (3), (7), (8) and (12)" in words["section/17/2/b"],
        "Different retrospective provision",
    )
    return {
        "effect_id": row["id"],
        "index_day": stage["day"],
        "qualification": "retrospective",
        "later_amending_measure_passed": read_assent(original)["day"],
        "insertion": text(insertion),
        "retrospective_formula": words["section/6/12"],
        "commencement": [words["section/17/2"], words["section/17/2/b"]],
        "annotation": text(note),
        "classified_as_appointment": False,
    }


def verify(sources):
    original = sources.document(ACT, "enacted")
    dated = sources.document(ACT, str(AS_OF))
    require(
        str(AS_OF) == "2026-12-11"
        and reference(original) == load(ORIGINALS)["originals"][ACT]["original"]
        and reference(dated) == load(EDITIONS)["editions"][ACT]["dated"],
        "Different 2009 source editions",
    )
    clauses = measure(original)
    orders = instruments(sources, load(CONTROLS))
    feed = load(EFFECTS)["feeds"][ACT]
    effects = changes(sources, feed, ACT)
    require(
        len(effects) == 57 and len({r["id"] for r in effects}) == 57, "Different 2009 Measure incoming effects"
    )
    starts = reconcile(effects, orders, dated)
    repeal = repeal_evidence(sources, effects, dated)
    retro = retrospective_evidence(sources, effects, dated)
    return {
        "act": ACT,
        "review_day": str(AS_OF),
        "assent": read_assent(original)["day"],
        "original": reference(original),
        "dated": reference(dated),
        "clauses": clauses,
        "instruments": orders,
        "feed": feed,
        "effects_count": len(effects),
        "starts": starts,
        "repeal": repeal,
        "later_insertion": retro,
        "source_hashes": dict(sorted(sources.used.items())),
    }


def proof_source(result):
    tests = []
    targets = roster()
    for row in result["starts"]:
        item, children = targets[row["target"]]
        require(
            item == row["instrument"] and [ACT + "/" + child for child, _ in children] == row["addresses"],
            "Proof targets differ from the checked feed",
        )
        for _, subject in children:
            a = f"appointment ({subject})"
            day = day_term(row["operative_day"])
            feed_day = day_term(row["date_in_feed"])
            agree = str(row["dates_agree"]).lower()
            tests.append(
                (
                    row["id"],
                    (
                        f"{a} = .{row['scope']} {day} ∧\n    "
                        f"newDay ({a}) .ruledOut = some {day} ∧\n    "
                        f"agreesWithRecord ({a}) {feed_day} = {agree}"
                    ),
                )
            )
    for paragraph in result["repeal"]["excepted_paragraphs"]:
        tests.append(
            (
                "Exception under 2010/8, later repeal is separate",
                (
                    f"appointment (.secondSchedule {paragraph}) = .excepted ∧\n    "
                    f"repealRecorded {paragraph} (repealDay.addDays (-1)) = false ∧\n    "
                    f"repealRecorded {paragraph} repealDay = true"
                ),
            )
        )
    tests.extend(
        [
            (
                "Instrument dated before the appointed day",
                (
                    f"firstDated = {day_term(result['instruments'][FIRST]['dated'])} ∧\n    "
                    "firstDated.addDays 20 = firstDay"
                ),
            ),
            ("Recorded repeal date", f"repealDay = {day_term(result['repeal']['day'])}"),
            (
                "S.11(3) two hypothetical five-year calculations",
                (
                    "lastLayingDay .powerAndLimit = ⟨2015, 9, 26, by decide +kernel⟩ ∧\n    "
                    "lastLayingDay .remainingSubsections = ⟨2016, 1, 30, by decide +kernel⟩"
                ),
            ),
            (
                "S.11(3) witness of sensitivity to the start assumption",
                (
                    "outsideLayingPeriod ⟨2015, 10, 1, by decide +kernel⟩ .powerAndLimit = true ∧\n    "
                    "outsideLayingPeriod ⟨2015, 10, 1, by decide +kernel⟩ .remainingSubsections = false"
                ),
            ),
            (
                "Remainder caution",
                (
                    "newDay (appointment (.sectionNo 1)) .unverified = none ∧\n    "
                    "newDay (appointment (.sectionNo 1)) .established = none ∧\n    "
                    "byDay (appointment (.sectionNo 1)) = some remaining"
                ),
            ),
            (
                "Schedule limits",
                (
                    "repealRecorded 1 repealDay = false ∧ repealRecorded 19 repealDay = false ∧\n    "
                    "appointment (.secondSchedule 23) = .invalid ∧ appointment (.sectionNo 14) = .invalid"
                ),
            ),
            (
                "Opening and written declaration",
                (
                    "tenureGate (remaining.addDays (-1)) incumbent = .ruledOut ∧\n    "
                    "tenureGate remaining incumbent = .established ∧\n    "
                    "tenureGate remaining { incumbent with received := .ruledOut } = .ruledOut ∧\n    "
                    "tenureGate remaining { incumbent with received := .unverified } = .unverified"
                ),
            ),
            (
                "Existing specified holder",
                "tenureGate remaining { incumbent with role := .specified, received := .ruledOut } = .established",
            ),
            (
                "Excluded office",
                "tenureGate remaining { incumbent with clearOfSection9Exclusions := .ruledOut } = .ruledOut",
            ),
            (
                "Local controls",
                (
                    "tenureGate remaining { incumbent with place := .isleOfMan } = .unverified ∧\n    "
                    "tenureGate remaining { incumbent with place := .channelIslands } = .unverified ∧\n    "
                    "tenureGate remaining { incumbent with place := .outside } = .ruledOut"
                ),
            ),
            (
                "Pending proceedings",
                (
                    "tenureGate remaining { incumbent with enquiry := .incumbentAtReceipt } = .ruledOut ∧\n    "
                    "tenureGate remaining { incumbent with enquiry := .incumbentAtReceipt, concluded := .established } = .ruledOut ∧\n    "
                    "tenureGate (remaining.addDays 10) { incumbent with enquiry := .incumbentAtReceipt, concluded := .established, notice := .established } = .established"
                ),
            ),
            (
                "Team ministry",
                "tenureGate remaining { incumbent with role := .specified, enquiry := .teamVicarAtOpening, concluded := .established, notice := .unverified } = .unverified",
            ),
            (
                "Freehold timing",
                (
                    "lossOfFreehold .established none = some remaining ∧\n    "
                    "lossOfFreehold .ruledOut (some (remaining.addDays 1)) = some (remaining.addDays 1) ∧\n    "
                    "lossOfFreehold .unverified none = none"
                ),
            ),
        ]
    )
    code = f"""import {MODULE}

namespace UKLaw.CheckedChurchAppointments2009
open {MODULE}

private def incumbent : Circumstances :=
  ⟨.provincesExceptIslands, .established, .other, .established, .ruledOut,
   .established, .neither, .ruledOut, .ruledOut⟩

"""
    for i, (basis, statement) in enumerate(tests, 1):
        code += f"-- {basis}\ntheorem check{i:03} : {statement} := by decide +kernel\n\n"
    return code + "end UKLaw.CheckedChurchAppointments2009\n", len(tests)


def build(output, sources, expected=None):
    evidence = verify(sources)
    code, count = proof_source(evidence)
    dates = evidence["starts"]
    summary = {
        "act": ACT,
        "review_day": str(AS_OF),
        "as_made_only": True,
        "incoming_effects": evidence["effects_count"],
        "records": len(dates),
        "dates_match": sum(row["dates_agree"] for row in dates),
        "different_dates": [row["id"] for row in dates if not row["dates_agree"]],
        "records_by_instrument": dict(sorted(Counter(row["instrument"] for row in dates).items())),
        "original_targets_by_scope": {
            scope: sum(len(row["addresses"]) for row in dates if row["scope"] == scope)
            for scope in ("named", "remainderOnly")
        },
        "excluded_original_paragraphs": len(EXCEPTIONS),
        "verified_incoming_instrument_searches": 0,
        "checks": count,
        "dependencies": {
            str(p): digest(p)
            for p in (
                MODEL,
                Path("UKLaw/Core.lean"),
                Path("UKLaw/Interpretation/Periods.lean"),
                Path(__file__).relative_to(Path.cwd()),
                ORIGINALS,
                EDITIONS,
                EFFECTS,
                REPEAL_CONTROL,
            )
        },
    }
    with TemporaryDirectory() as work:
        directory = Path(work)
        proof = directory / "Checked.lean"
        proof.write_text(code)
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
        json_file(directory / "sources.json", evidence)
        (directory / "controls.json").write_bytes(CONTROLS.read_bytes())
        summary["sha256"] = {p.name: digest(p) for p in sorted(directory.iterdir())}
        json_file(directory / "coverage.json", summary)
        if expected is not None:
            folder = expected if expected.is_dir() else expected.parent
            require(
                expected.is_dir() or expected.name in ("coverage.json", "sources.json"), "Invalid expected receipt"
            )
            for p in directory.iterdir():
                require(
                    p.read_bytes() == (folder / p.name).read_bytes(), f"Different church receipt or proof {p.name}"
                )
        output.mkdir(exist_ok=True, parents=True)
        for p in directory.iterdir():
            if (output / p.name).resolve() != CONTROLS.resolve():
                (output / p.name).write_bytes(p.read_bytes())
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    parser.add_argument("--download", action="store_true")
    parser.add_argument(
        "--recheck-instrument-searches",
        action="store_true",
        help="Separately repeat recorded unsuccessful instrument searches online",
    )
    args = parser.parse_args()
    if args.recheck_instrument_searches:
        online = OfficialSources(CACHE / "official")
        for item in ORDERS:
            verify_search(feed_for(online, item), item)
    print(
        json.dumps(
            build(args.output, OfficialSources(CACHE / "official", offline=not args.download), args.expect),
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
