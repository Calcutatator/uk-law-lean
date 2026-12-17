"""Replay the original 2014 local Acts and the law that gives them effect."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources

HERTFORDSHIRE = "ukla/2014/1"
BUCKINGHAMSHIRE = "ukla/2014/2"
TRAFFIC = "ukpga/1984/27"
INTERPRETATION = "ukpga/1978/30"
CONTINUITY = "uksi/2008/2867"
STRUCTURAL = "uksi/2019/957"
ELECTION = "uksi/2020/426"
MILTON_KEYNES = "uksi/1995/1769"
BOUNDARY_MAPS = "uksi/1996/446"
PLANNING_SAVING = "uksi/2026/169"
SPEED_EXEMPTIONS = "uksi/2011/935"
OUTPUT = Path("results/2026-12-11/primary-2014/filming-on-highways")
MODEL = Path("UKLaw/Legislation/FilmingOnHighways2014.lean")
SUCCESSION = Path("UKLaw/Interpretation/CouncilSuccession.lean")

LOCAL_CLAUSES = {
    "section/2": ("means the Road Traffic Regulation Act 1984", "the Council"),
    "section/3/1": ("Section 16A of the 1984 Act", "its capacity as a traffic authority"),
    "section/3/2": ("include the making of a film",),
    "section/3/3": ("After subsection (2)",),
    "section/3/4": ("in subsections (3), (5) and (7) to (10)", "include references to a notice under subsection (2A)"),
    "section/4/1": ("Section 16B of the 1984 Act", "shall apply in the county of"),
    "section/4/2": ("three days", "or seven days, in the case of a film order"),
    "section/4/3": ("Subject to subsection (6A)",),
    "section/4/4": ("After subsection (6)",),
    "section/4/5": ("subsections (6) and (6A)",),
    "section/5/1": ("Section 16C of the 1984 Act", "shall apply in the county of"),
    "section/5/2": ("or by a film notice",),
    "section/5/3": ("After subsection (3)",),
    "section/6/1": ("as highway authority, may grant permission", "to place temporarily on the highway", "to use an object"),
    "section/6/2": ("including conditions requiring the payment", "reasonable expenses in granting the permission"),
    "section/6/3": ("except with the consent of the railway undertakers concerned",),
    "section/6/3/a": ("on a bridge over a railway", "under a bridge carrying a railway over a highway", "within four metres of the abutments"),
    "section/6/3/b": ("use any object or thing so placed",),
    "section/6/4/a": ("so far as reasonably practicable, interference with vehicular and pedestrian traffic",),
    "section/6/4/b": ("shall not grant any permission", "obstructing or rendering less convenient"),
    "section/6/4/b/i": ("access to or exit from premises", "other public undertaking"),
    "section/6/4/b/ii": ("use by those undertakers or persons of such premises",),
    "section/6/5/a": ("licence holder within the meaning of Part 1 of the Electricity Act 1989",),
    "section/6/5/b": ("gas transporter or a gas supplier", "Gas Act 1986"),
    "section/6/5/c": ("water undertaker or a sewerage undertaker", "Water Industry Act 1991"),
    "section/6/5/d": ("local authority which is a relevant authority for the purposes of section 97",),
}
INSERTIONS = {
    "2A": ("by notice restrict or prohibit temporarily", "expedient for the making of a film", "come into force without delay"),
    "6A": ("No more than six film orders", "in any calendar year so as to affect any length of road"),
    "6B": ("more than 24 hours from the time at which it comes into effect",),
    "6C": ("As soon as reasonably practicable", "not less than 24 hours before", "posted at each end of the road"),
    "6D": ("orders and notices under section 16A", "in relation to the making of a film"),
    "3A": ("a “film notice” is a notice under section 16A", "in relation to the making of a film"),
}
ROAD_CLAUSES = {
    "16A": {
        "2": ("the authority may by order restrict or prohibit temporarily",),
        "2/a": ("facilitating the holding of a relevant event",),
        "2/b": ("enabling members of the public to watch a relevant event",),
        "2/c": ("reducing the disruption to traffic likely to be caused",),
        "3": ("not reasonably practicable for the event to be held otherwise than on a road",),
        "4/a": ("section 12 of the Road Traffic Act 1988", "order under section 12D", "regulations under section 12G"),
        "4/b": ("section 13 of that Act", "authorised by or under regulations"),
        "4/c": ("section 31 of that Act", "authorised by or under regulations"),
        "5": ("the road on which the relevant event is to be held or to any other road",),
        "6": ("Secretary of State or a strategic highways company", "with his or its consent", "by the local traffic authority or by any local traffic authority"),
        "7": ("with the consent of that local traffic authority", "traffic authority for any other road to which the order relates"),
        "8": ("have regard to the safety and convenience of alternative routes",),
        "9": ("preventing at any time access for pedestrians", "adjacent to the road", "from, and only from, the road"),
        "9/b": ("any provision restricting the speed of vehicles",),
        "10/a": ("suspend any statutory provision to which this subsection applies",),
        "10/b": ("without imposing any such restriction or prohibition",),
        "11/a": ("could have been contained in an order under this section",),
    },
    "16B": {
        "1": ("three days beginning with the day on which it comes into force",),
        "1/a": ("the Secretary of State or a strategic highways company as the traffic authority",),
        "1/b": ("before the order is made", "agreed that it should continue in force for a longer period"),
        "2": ("has not ceased to be in force", "has not ended", "a further period not exceeding three days"),
        "4": ("relates only to roads", "at the request of the traffic authority for any road"),
        "5": ("relates to any road", "except with the consent of the traffic authority for that road"),
        "6": ("no further order may be made under that section in that year",),
        "7/a": ("prohibiting or restricting traffic on that length of road",),
        "7/b": ("suspending any statutory provision applying to traffic on that length of road",),
    },
    "16C": {
        "1": ("contravenes, or who uses or permits the use of a vehicle in contravention of", "shall be guilty of an offence"),
        "2": ("procedure to be followed in connection with the making of orders under section 16A",),
    },
    "121A": {
        "1/a": ("every highway in England and Wales for which he is the highway authority",),
        "1AB": ("A strategic highways company is the traffic authority",),
        "3": ("the council of the county or metropolitan district are the traffic authority", "for which the Secretary of State or a strategic highways company is not the traffic authority"),
        "5/a": ("in relation to England and Wales, the Secretary of State or a strategic highways company",),
    },
    "122": {
        "1": ("so far as practicable having regard to the matters specified in subsection (2)", "secure the expeditious, convenient and safe movement", "suitable and adequate parking facilities"),
    },
}


def pinned(sources, text, item, version):
    capture = sources.document(item, version)
    require(reference(capture) == text[item], f"The source identity or hash changed at {item}")
    return capture


def affects_numbered_clause(label, kind, numbers):
    match = re.match(rf"^{kind}s?\.\s*(\d+)[A-Z]*(?:\s*[-–]\s*(\d+)[A-Z]*)?\b", label)
    if match:
        first, last = int(match[1]), int(match[2] or match[1])
        return any(first <= number <= last for number in numbers)
    return not label.startswith("Sch. ")


def local_act(sources, capture, item):
    doc = pinned(sources, capture["text"], item, "enacted")
    locality = "Hertfordshire" if item == HERTFORDSHIRE else "Buckinghamshire"
    all_words = source_words(doc, item)
    fragments = {**LOCAL_CLAUSES, "section/2": (f"means {locality} County Council", *LOCAL_CLAUSES["section/2"])}
    words = checked(doc, item, {p: fragments.get(p, ()) for p in all_words})
    require(fragments.keys() <= words.keys(), f"A provision is unavailable in {item}")
    require(doc.root.get("NumberOfProvisions") == "6"
            and {tuple(p.split("/")[:2]) for p in words} == {("section", str(n)) for n in range(1, 7)}
            and not any(doc.root.iter(LEG + "Schedule")), f"Unexpected enactment structure at {item}")
    require(not any(re.search(r"\bthis (?:Act|section) (?:shall )?comes? into (?:force|operation)\b", line, re.I)
                    for line in words.values()), f"An express commencement clause appears at {item}")
    groups = []
    insertions = {}
    for block in doc.root.iter(LEG + "BlockAmendment"):
        numbers = []
        for paragraph in block.findall(LEG + "P2"):
            number = paragraph.findtext(LEG + "Pnumber")
            require(number not in insertions, f"Duplicate insertion {number} at {item}")
            insertions[number] = plain(" ".join(paragraph.itertext()))
            numbers.append(number)
        groups.append(numbers)
    require(groups == [["2A"], ["6A", "6B", "6C", "6D"], ["3A"]]
            and all(part in insertions[n] for n, parts in INSERTIONS.items() for part in parts),
            f"The inserted subsections changed at {item}")
    require(not changes(sources, capture["changes"][item], item), f"The original wording needs a later-effect review at {item}")
    return {"act": item, "locality": locality, "assent": read_assent(doc)["day"],
            "sections": 6, "wording": words, "insertions": insertions, "incoming_effects": 0}


def continuity(sources, text, effects):
    regulations = pinned(sources, text, CONTINUITY, str(AS_OF))
    order = pinned(sources, text, STRUCTURAL, str(AS_OF))
    election = pinned(sources, text, ELECTION, "made")
    planning = pinned(sources, text, PLANNING_SAVING, "made")
    milton = pinned(sources, text, MILTON_KEYNES, "made")
    maps = pinned(sources, text, BOUNDARY_MAPS, "made")
    require("sections 7, 11, 12 and 13 of the Local Government and Public Involvement in Health Act 2007"
            in enabling_sources(order)[0], "Expected a section 7 structural changes order")
    regulations_words = checked(regulations, CONTINUITY, {
        "regulation/1/1": ("shall come into force",),
        "regulation/1/2": ("are of general application, do not affect",),
        "regulation/1/2/b": ("an agreement under section 16",),
        "regulation/2/2/a": ("area of the single tier council includes that of the predecessor council",),
        "regulation/3/1": ("a district council but no county council", "as including a reference to a district council"),
        "regulation/3/3": ("mentioned by name", "on and after the reorganisation date", "its related single tier council"),
        "regulation/3/4": ("continue to apply to, but only to, the area to which it applied immediately before that date",),
        "regulation/3/6": ("includes a local and personal Act, a private Act",),
    })
    order_words = checked(order, STRUCTURAL, {
        "article/2": ("council of the county of Buckinghamshire", "Aylesbury Vale, Chiltern, South Bucks and Wycombe"),
        "article/3/1": ("being coterminous with Buckinghamshire", "comprising the areas of the district councils"),
        "article/3/2": ("every county shall have a council", "does not apply"),
        "article/3/3": ("to be known as Buckinghamshire Council", "the sole principal authority"),
        "article/3/4": ("Except for the purposes of Part 4 of this Order (electoral matters), until",),
        "article/3/4/a": ("Buckinghamshire Council is not a local authority",),
        "article/4/1": ("On 1st April 2020",),
        "article/4/1/b": ("county council and the district councils are wound up and dissolved",),
    })
    election_words = checked(election, ELECTION, {
        "regulation/1/2": ("come into force on",),
        "regulation/3/a": ("for the definition of “the 2020 election” substitute",),
        "regulation/3/b": ("for the definition of “the 2020 election day” substitute",),
        "regulation/3/c": ("in the definition of “the shadow period”",),
        "regulation/4": ("after paragraph (4) insert",),
    })
    planning_words = checked(planning, PLANNING_SAVING, {
        "regulation/1/3": ("Schedules 1 and 2 come into force",),
        "schedule/1/paragraph/2/1": ("saved old local planning provisions", "purposes referred to in paragraphs 4, 5 and 6"),
        "schedule/1/paragraph/2/2/f": ("Local Government (Structural Changes) (Transitional Arrangements) (No.2) Regulations 2008",),
    })
    milton_words = checked(milton, MILTON_KEYNES, {
        "article/1": ("for all other purposes on 1st April 1997",),
        "article/2/1": ("means the non-metropolitan county of Buckinghamshire",),
        "article/8/1": ("Milton Keynes shall cease to form part of Buckinghamshire",),
        "article/8/2": ("shall be named the county of Milton Keynes",),
    })
    maps_words = checked(maps, BOUNDARY_MAPS, {
        "article/1": ("for all other purposes on 1st April 1996",),
        "article/8": ("The Buckinghamshire (Borough of Milton Keynes) (Structural Change) Order 1995 shall be amended",),
        "article/8/a": ("In article 2 (interpretation) after the definition of “Buckinghamshire” insert",),
        "article/8/b": ("In schedule 1 (wards of Milton Keynes)",),
    })
    boundary_insertion, = (value for node in maps.root.iter(LEG + "BlockAmendment")
                           if (value := plain(" ".join(node.itertext()))).startswith("“map 2” and “map 3”"))
    require("the second and third respectively of the three maps" in boundary_insertion
            and "Local Government Changes for England Regulations 1994" in boundary_insertion,
            "The 1996 alteration inserts a different definition")
    successor_day, = printed_date(order_words["article/4/1"])
    election_day, = printed_date(election_words["regulation/1/2"])
    savings_day, = printed_date(planning_words["regulation/1/3"])
    milton_day, = printed_date(milton_words["article/1"])
    maps_day, = printed_date(maps_words["article/1"])
    require(printed_date(order_words["article/3/4"]) == (successor_day,)
            and maps_day < milton_day < successor_day < election_day < savings_day <= str(AS_OF),
            "The succession, territorial or saving dates changed")

    regulations_effects = changes(sources, effects[CONTINUITY], CONTINUITY)
    relevant = [row for row in regulations_effects if affects_numbered_clause(row["affected_label"], "reg", (1, 2, 3))]
    effective_day, = printed_date(regulations_words["regulation/1/1"])
    controlling = {(r["affected_label"], r["type"], r["affecting_act"], tuple(s["day"] for s in r["stages"])) for r in relevant}
    require(controlling == {(f"reg. {n}", "coming into force", CONTINUITY, (effective_day,)) for n in (1, 2, 3)}
            | {("Regulations", "continued (temp.)", PLANNING_SAVING, (savings_day,))},
            "Unreviewed effect on the controlling continuity regulations")
    structural_effects = changes(sources, effects[STRUCTURAL], STRUCTURAL)
    require(len(structural_effects) == 11 and all(row["affecting_act"] == ELECTION for row in structural_effects),
            "Unreviewed amendment to the structural changes order")
    affected = {(r["affected_label"], r["affecting_label"], tuple(s["day"] for s in r["stages"]))
                for r in structural_effects if affects_numbered_clause(r["affected_label"], "art", (2, 3, 4))}
    require(affected == {("art. 2", f"reg. 3({p})", (election_day,)) for p in "abc"}
            | {("art. 3(5)-(7)", "reg. 4", (election_day,))}, "The electoral edits affect different provisions")
    milton_effects = changes(sources, effects[MILTON_KEYNES], MILTON_KEYNES)
    formation_edits = {(r["affected_label"], r["type"], r["affecting_act"], r["affecting_label"], tuple(s["day"] for s in r["stages"]))
                       for r in milton_effects if r["type"] != "coming into force"
                       and affects_numbered_clause(r["affected_label"], "art", (1, 2, 8))}
    require(formation_edits == {("art. 2", "words inserted", BOUNDARY_MAPS, "art. 8(a)", (maps_day,))},
            "The Milton Keynes formation provisions require a later-effect review")
    return {"successor_day": successor_day, "period_before_successor": str(date.fromisoformat(successor_day) - timedelta(days=1)),
            "original_council": "Buckinghamshire County Council", "successor": "Buckinghamshire Council",
            "milton_keynes_separation_day": milton_day, "reviewed_text": {
                CONTINUITY: regulations_words, STRUCTURAL: order_words, ELECTION: election_words,
                PLANNING_SAVING: planning_words, MILTON_KEYNES: milton_words, BOUNDARY_MAPS: maps_words},
            "milton_keynes_inserted_map_definition": boundary_insertion,
            "incoming_effects": {CONTINUITY: len(regulations_effects), STRUCTURAL: len(structural_effects),
                                 MILTON_KEYNES: len(milton_effects)},
            "relevant_regulations_effects": relevant, "structural_order_effects": structural_effects,
            "milton_keynes_effects": milton_effects}


def special_forces_rules(sources, capture):
    doc = pinned(sources, capture["text"], SPEED_EXEMPTIONS, "made")
    require("16C(2) and (3)" in enabling_sources(doc)[0], "Expected an instrument made partly under s. 16C")
    rules = checked(doc, SPEED_EXEMPTIONS, {
        "regulation/1/1": ("come into force on",),
        "regulation/1/2": ("means those units of the armed forces of the Crown", "Director of Special Forces"),
        "regulation/2/2/a": ("16A (prohibition or restriction on roads in connection with certain events)",),
        "regulation/2/3": ("as if no speed limit were imposed",),
        "regulation/3/1": ("An order made, or notice issued, under section 14",),
        "regulation/3/2": ("An order made under section 16A", "a road in England or Scotland",
                           "imposes a speed limit on vehicles must provide for an exemption"),
        "regulation/3/4": ("used for naval, military or air force purposes",),
        "regulation/3/5": ("subject to the orders of a member of the armed forces of the Crown",),
        "regulation/3/5/a": ("the person driving the vehicle is a member of the special forces",),
        "regulation/3/5/b/i": ("a national security emergency", "trained in driving vehicles at high speeds"),
        "regulation/3/5/b/ii": ("training a person in driving vehicles at high speeds",),
    })
    require(not changes(sources, capture["changes"][SPEED_EXEMPTIONS], SPEED_EXEMPTIONS),
            "The speed exemption instrument requires a later-effect review")
    commencement, = printed_date(rules["regulation/1/1"])
    return {"start": commencement, "wording": rules, "incoming_effects": 0}


def evidence(capture):
    require(capture["audit_day"] == str(AS_OF), "The filming audit has a different cutoff")
    sources = OfficialSources(CACHE / "official", offline=True)
    herts, bucks = (local_act(sources, capture, item) for item in (HERTFORDSHIRE, BUCKINGHAMSHIRE))
    require(herts["insertions"] == bucks["insertions"], "The local Acts insert different rules")
    require({p: text.replace(herts["locality"], bucks["locality"]) for p, text in herts["wording"].items()}
            == bucks["wording"], "The two Acts differ beyond the named council and county")
    text = capture["text"]
    rules = {section: checked(pinned(sources, text, f"{TRAFFIC}/section/{section}", str(AS_OF)), TRAFFIC,
                              {f"section/{section}/{part}": phrases for part, phrases in references.items()})
             for section, references in ROAD_CLAUSES.items()}
    commencement = checked(pinned(sources, text, f"{INTERPRETATION}/section/4", str(AS_OF)), INTERPRETATION, {
        "section/4/b": ("where no provision is made for its coming into force",
                        "at the beginning of the day on which the Act receives the Royal Assent"),
    })
    commencement.update(checked(pinned(sources, text, f"{INTERPRETATION}/section/22", str(AS_OF)), INTERPRETATION, {
        "section/22/1": ("any Act passed after the commencement of this Act",),
    }))
    succession = continuity(sources, text, capture["changes"])
    speed = special_forces_rules(sources, capture)
    require(succession["milton_keynes_separation_day"] < bucks["assent"] < succession["successor_day"],
            "The Act and the two reorganisations have an unexpected order")
    require(speed["start"] < min(herts["assent"], bucks["assent"]), "The film powers require a speed exemption transition")
    return {"audit_day": str(AS_OF), "local_acts": [herts, bucks], "commencement": commencement,
            "general_road_rules": rules, "succession": succession, "speed_limit_exemption": speed,
            "official_hashes": sources.used, "model_sha256": digest(MODEL), "succession_model_sha256": digest(SUCCESSION)}


def proof_source(result):
    herts, bucks = result["local_acts"]
    succession = result["succession"]
    before_assent = str(date.fromisoformat(bucks["assent"]) - timedelta(days=1))
    predecessor, successor = (json.dumps(succession[k]) for k in ("original_council", "successor"))
    past_orders = ",\n  ".join(f"⟨{day_term(f'2026-10-{day:02d}')}, .ruledOut, .established⟩" for day in range(1, 6))
    return f"""import UKLaw.Legislation.FilmingOnHighways2014

open UKLaw Std.Time UKLaw.Legislation.FilmingOnHighways2014

example : LocalAct.hertfordshire.startInstant = .established (.beginningOfDay {day_term(herts['assent'])}) ∧
    LocalAct.buckinghamshire.startInstant = .established (.beginningOfDay {day_term(bucks['assent'])}) ∧
    namedCouncil .buckinghamshire {day_term(before_assent)} = .outsideRule := by decide +kernel

private def before : PlainDate := {day_term(succession['period_before_successor'])}
private def change : PlainDate := {day_term(succession['successor_day'])}
private def cutoff : PlainDate := {day_term(result['audit_day'])}

example : namedCouncil .buckinghamshire before = .established [.council {predecessor}] ∧
    namedCouncil .buckinghamshire change = .established [.council {successor}] ∧
    namedCouncil .buckinghamshire cutoff = .established [.council {successor}] ∧
    namedCouncil .hertfordshire cutoff = .established [.council "Hertfordshire County Council"] := by decide +kernel

example : buckinghamshireContinuedArea change .established = .established true ∧
    buckinghamshireContinuedArea change .ruledOut = .established false ∧
    buckinghamshireContinuedArea change .unverified = .needsEvidence .territorialApplication ∧
    localFilmScope .buckinghamshire cutoff {predecessor} .established = .ruledOut ∧
    localFilmScope .buckinghamshire cutoff {successor} .ruledOut = .ruledOut := by decide +kernel

example : councilRoadPower .order (.nationalAuthorityRoad .established .established) = .established ∧
    councilRoadPower .notice (.nationalAuthorityRoad .established .established) = .ruledOut ∧
    councilRoadPower .notice (.anotherLocalAuthorityRoad .established .established) = .established ∧
    councilRoadPower .notice (.anotherLocalAuthorityRoad .ruledOut .established) = .ruledOut ∧
    councilRoadPower .order (.anotherLocalAuthorityRoad .established .unverified) = .unverified := by decide +kernel

private def ownRoad : RoadRestrictionEvidence :=
  ⟨.established, .councilRoad, .established, .established, .established, .established, .established⟩

private def facilitates : FilmOrderPurpose := ⟨.established, .ruledOut, .ruledOut⟩

private def ordinaryFilm : RaceAndTrialEvidence :=
  ⟨.ruledOut, .unverified, .unverified, .ruledOut, .unverified, .ruledOut, .unverified⟩

example : checkedFilmOrderConditions ownRoad facilitates ordinaryFilm 7 .ruledOut .established = .established ∧
    checkedFilmOrderConditions ownRoad facilitates ordinaryFilm 8 .ruledOut .established = .ruledOut ∧
    checkedFilmOrderConditions ownRoad facilitates ordinaryFilm 8 .established .established = .established ∧
    ({{ ordinaryFilm with motorRaceOrTrialUnderSection12 := .established }} : RaceAndTrialEvidence).permitsOrder = .unverified ∧
    ({{ ordinaryFilm with cycleRaceOrTrialUnderSection31 := .established,
                          authorisedUnderSection31 := .ruledOut }} : RaceAndTrialEvidence).permitsOrder = .ruledOut := by decide +kernel

private def pastFilmOrders : List EarlierFilmOrder :=
  [{past_orders}]

private def pastYearOrder : EarlierFilmOrder := ⟨{day_term('2025-12-31')}, .established, .ruledOut⟩
private def futureOrder : EarlierFilmOrder := ⟨{day_term('2026-12-20')}, .established, .ruledOut⟩
private def uncertainOrder : EarlierFilmOrder := ⟨{day_term('2026-11-30')}, .ruledOut, .unverified⟩
private def confirmedOrder : EarlierFilmOrder := ⟨{day_term('2026-11-30')}, .established, .unverified⟩

example : checkWrittenFilmOrderCap cutoff (pastYearOrder :: futureOrder :: pastFilmOrders) .established = .established ∧
    checkWrittenFilmOrderCap cutoff (confirmedOrder :: pastFilmOrders) .unverified = .ruledOut ∧
    checkWrittenFilmOrderCap cutoff (uncertainOrder :: pastFilmOrders) .established = .unverified ∧
    checkWrittenFilmOrderCap cutoff pastFilmOrders .unverified = .unverified := by decide +kernel

private def requestAndConsent : FilmOrderExtensionEvidence :=
  ⟨.established, .established, .established, .established, .established, .established, .established⟩

example : checkedFilmOrderExtension requestAndConsent 3 = .established ∧
    checkedFilmOrderExtension requestAndConsent 4 = .ruledOut ∧
    checkedFilmOrderExtension {{ requestAndConsent with requestedByRelevantTrafficAuthority := .ruledOut }} 3 = .ruledOut ∧
    checkedFilmOrderExtension {{ requestAndConsent with affectedTrafficAuthorityConsents := .unverified }} 3 = .unverified := by decide +kernel

private def posted : FilmNoticeEvidence := ⟨.established, .established, some 86400, some 86400, 86400⟩

example : checkedFilmNoticeConditions ownRoad posted = .established ∧
    checkedFilmNoticeConditions ownRoad {{ posted with elapsedSecondsFromPostingAtOtherEnd := some 86399 }} = .ruledOut ∧
    checkedFilmNoticeConditions ownRoad {{ posted with elapsedSecondsFromPostingAtOtherEnd := none }} = .unverified ∧
    checkedFilmNoticeConditions ownRoad {{ posted with effectiveDurationSeconds := 86401 }} = .ruledOut ∧
    checkedFilmNoticeConditions {{ ownRoad with protectedPedestrianAccess := .ruledOut }} posted = .ruledOut := by decide +kernel

private def qualifyingTraining : SpecialForcesDrivingEvidence :=
  ⟨.established, .established, .established, .ruledOut, .unverified, .established⟩

private def responseWithUnverifiedTraining : SpecialForcesDrivingEvidence :=
  {{ qualifyingTraining with
     trainingSomeoneToDriveAtHighSpeed := .ruledOut
     respondingOrPractisingResponseToNationalSecurityEmergency := .established }}

example : requiresSpecialForcesExemption .order .established = .established ∧
    requiresSpecialForcesExemption .order .ruledOut = .ruledOut ∧
    requiresSpecialForcesExemption .notice .established = .ruledOut ∧
    qualifyingTraining.qualifies = .established ∧
    ({{ qualifyingTraining with driverIsMemberOfSpecialForces := .ruledOut }} : SpecialForcesDrivingEvidence).qualifies = .ruledOut ∧
    responseWithUnverifiedTraining.qualifies = .unverified := by decide +kernel

private def equipment : EquipmentPermissionEvidence :=
  ⟨.established, .established, .established, .established, .ruledOut⟩

example : checkedEquipmentPermission equipment = .established ∧
    checkedEquipmentPermission {{ equipment with obstructsOrMakesProtectedAccessExitOrUseLessConvenient := .established }} = .ruledOut ∧
    chargeWithinReasonableGrantingExpenses 2000 2000 = true ∧ chargeWithinReasonableGrantingExpenses 2001 2000 = false ∧
    permittedEquipmentUse .established .established .unverified = .unverified ∧
    permittedEquipmentUse .established .established .ruledOut = .ruledOut ∧
    filmRestrictionOffence .established .ruledOut .ruledOut .established = .established ∧
    filmRestrictionOffence .ruledOut .established .ruledOut .ruledOut = .ruledOut := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(json.loads(args.capture.read_bytes()))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.FilmingOnHighways2014"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The filming law replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Verified both local Acts, the Buckinghamshire powers transfer, and the order, notice and equipment rules.")


if __name__ == "__main__":
    main()
