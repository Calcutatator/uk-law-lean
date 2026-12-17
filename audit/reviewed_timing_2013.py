"""Reviewed timing clauses where the general reader needs additional evidence for 2013."""

from collections import Counter
from dataclasses import asdict
from pathlib import Path

from . import scottish_assent_2013 as scotland
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages, checked_timing
from .primary_cohort_sources import appointment_items, feed_for
from .primary_commencement import AS_OF, MAKER, Rule, expected_day, prove, read_assent
from .primary_scope import printed_date
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import LEG, xml_url

HOUSING = "ukpga/2013/3"
LOCAL = {f"ukla/2013/{i}": f"section/{n}/3" for i, n in enumerate((5, 5, 6, 7), 1)}
SUPPLY = {
    "ukpga/2013/12": {"section/2/4": "2012-04-01", "section/3/8": "2012-04-01",
                      "section/4/3": "2011-04-01", "section/5/9": "2011-04-01"},
    "ukpga/2013/28": {"section/6": "2013-04-01"},
}
# Only the listed originals were reviewed for absence of another commencement
# provision. A change to the original requires a renewed reading.
ORIGINALS = {
    "asp/2013/2": "af433f90fbc2e17af18f82a8bdb0c31177ace2a0177333ee20cb7d4add65bb03",
    "asp/2013/13": "04c638fe7e81df25df177e6cb6ba93f2ffa0bf8bfc36c91694238eea9a726525",
    "nia/2013/4": "5d1735dae98ab5683b3fdd3a30b097481b8f39e76161717603f963d93bb3e60c",
    "nia/2013/6": "a0fd181e62c9fb3ac1e1b2802b7fda6ed34d5ab954121bf7e7d815d4b4625f16",
    "nia/2013/9": "f12a23243118e7019f9b293090a93886f4c570f1cc9bc8bbe99855f0e7714124",
    "ukla/2013/1": "497b9917116c26bdde3de15a36d2fdf55437de2db6d2f60fa3f033f70522b318",
    "ukla/2013/2": "89006012cbaa0dbf84bfa04f6fdb04297c97f7a34d32b19f0d5a572ade8cae0e",
    "ukla/2013/3": "2967f601747d09126f590197e247801414c8dfc1de04f108e0fca912ce96a9f2",
    "ukla/2013/4": "869991f59be8afff9a3d9b983c8a13aeb1cd7689fc2eaf295cf41a3708ae2288",
    "ukla/2013/7": "24b3c6273ef6bf22fae94b8acb1c9401d7d72834e80b1723e5d3848ddcaed773",
    "ukpga/2013/3": "b0487547072884978b7a3acb6d4e363eb4b7589bce6626cf1e4a6d6e5299b5ca",
    "ukpga/2013/12": "fb65ae912e1015adcc722d5ec1da3a01bbe2c93a881bcb74af9462b1e88f7f73",
    "ukpga/2013/28": "79c06e08d86222e03e88bf831c6b0b5957df1d1c2353ca3007473ccc880dcb5c",
}
SOURCES = tuple(map(Path, (
    "audit/primary_timing_capture.py", "audit/reviewed_timing_2013.py", "audit/scottish_assent_2013.py",
    "audit/primary_lifecycle.py", "audit/primary_scope.py", "audit/primary_cohort_sources.py",
    "audit/primary_cohort_events.py", "audit/remote_gambling_2014.py", "audit/collect_effects.py",
    "audit/commencement_catalogue.py", "audit/provision_commencement.py", "audit/provision_assessment.py",
    "audit/sources.py", "UKLaw/Interpretation/Commencement.lean", "UKLaw/Core.lean",
    "audit/church_appointments_2013.py", "UKLaw/Legislation/ChurchAppointments2013.lean",
))) + (scotland.MODEL,)


def readings(owner, original, sources, defaults, cases, reviews):
    require(original.url == xml_url(owner, "enacted") and original.digest == ORIGINALS[owner],
            f"Review the original text again for {owner}")
    words, clauses, headings = authority_passages(original, owner)
    maker = MAKER[owner.split("/")[0]]
    if owner in scotland.BILLS:
        reviews[owner] = scotland.review(sources, owner, original)
        assent = reviews[owner]["assent"]
    else:
        assent = read_assent(original)
    result = {"act": owner, "maker": maker, "assent": assent, "headings": headings, "authority_text": clauses,
              "current_authority_differences": None, "readings": [], "unparsed": []}

    def add(path, rule, included=(), excluded=(), **evidence):
        if path:
            clauses[path] = words[path]
        outcome = expected_day(maker, assent["day"], rule)
        cases.append((maker, assent["day"], rule, outcome))
        result["readings"].append({"clause": path, "rule": asdict(rule), "outcome": outcome,
                                   "included": included, "excluded": excluded, **evidence})

    if owner in scotland.BILLS:
        for path, wording in list(clauses.items()):
            for rule in checked_timing(wording):
                if owner == scotland.FOI:
                    sections = range(6, 9) if path == "section/7/1" else range(1, 6)
                    add(path, rule, tuple(f"section/{s}" for s in sections))
                else:
                    add(path, rule, ("",))
        if owner == scotland.FRANCHISE:
            add("section/13/2", Rule("temporalApplication", "namedDay", reviews[owner]["application_from"]),
                subject="first day for young voter applications")
        require(len(result["readings"]) == 2, f"The expected commencement clauses differ at {owner}")
        return result

    require(owner == HOUSING or (not headings and not clauses), f"New commencement candidate for {owner}")
    roots = ("section/12",) if owner == HOUSING else ("",)
    add(None, Rule("commencement", "statutoryDefault"), roots, authority=defaults[maker])
    if owner == HOUSING:
        require(words["section/12/3"] == "The provisions of this Act, apart from this section, come into force—",
                "Section 12 exclusion needs review")
        for letter, territory, authority in (("a", "England", "Secretary of State"), ("b", "Wales", "Welsh Ministers")):
            path = f"section/12/3/{letter}"
            require(f"in relation to {territory}, on such day as the {authority} may by order appoint" in words[path],
                    f"Appointment power differs in {territory}")
            add(path, Rule("commencement", "byAppointment", authority), ("",), ("section/12",),
                in_relation_to=territory, purpose_specific_orders_permitted=True)
    if owner in LOCAL:
        path = LOCAL[owner]
        require("remains in force" in words["section/3"] and "shall have no effect until" in words[path],
                f"Local application provisions differ for {owner}")
        clauses["section/3"] = words["section/3"]
        add(path, Rule("temporalApplication", "statutoryEvent", "", words[path]),
            subject="first commencement of penalty levels", council_resolution_also_required=True)
    for path, expected in SUPPLY.get(owner, {}).items():
        require("treated as having had effect from the beginning of" in words[path]
                and printed_date(words[path]) == (expected,) and expected < assent["day"],
                f"Appropriation effect differs at {owner}/{path}")
        add(path, Rule("temporalApplication", "namedDay", expected), subject="specified retrospective adjustments")
    return result


# Each supplementary reading is restricted to a reviewed original. In
# particular a BID start or a financial-year boundary is not an Act start.
TRANSITIONS = {
    "ukpga/2013/22": ("schedule/16/paragraph/7", "offences and commencement of the paragraph 5 amendment"),
    "ukpga/2013/24": ("schedule/17/paragraph/20", "new or amended listing entries and paragraph 8"),
    "ukpga/2013/27": ("section/16/5", "applications sent before the start of section 16"),
    "ukpga/2013/33": ("schedule/9/paragraph/18", "financial years starting on or after amendments by paragraphs 15 to 17"),
}
ADDITIONAL = {
    "ukpga/2013/22": "cbc2e3aa92cea8660c45f921f7add3ffa9c8083af2b4000dca1a6c59405d2643",
    "ukpga/2013/24": "04551daf38cbaa042ea84c92ce05f61c0201290a4f45a818868270f5a10ea3c9",
    "ukpga/2013/27": "7ede3e3c5ebae22473b715b53c7e457c88d35e0742c6c73ba064b88405f0059f",
    "ukpga/2013/33": "d692bedd4ad87323a6e28ee47c206e63d5280454bb234c61a5ad8ba6f2e6a0c8",
    "anaw/2013/1": "508ab70cc646579772c8f81c3d077cd479d0133323d18676d16a54b1fc6b5394",
    "anaw/2013/3": "df46c285fc78be3674c5414b780472686d084488148a8d1f10affc60f663e35f",
    "anaw/2013/5": "4a547d2c74ac87fb4c56e56fdbf13c90954b7af7fecc4a97f8660ba76ad81a07",
    "anaw/2013/7": "3ae82dbf78e4d02592bb42c6a198b29118822257c00639edf2ddee088bc51e49",
    "nia/2013/5": "a782bf30aaa7bedfbbe4fdb594697a2ee5ffad75d39d190d488108d46073a1a4",
    "nia/2013/7": "e83080596118cb0e3d339f8019d0bf63b1f9fcede9990166a4ac343d46d20b2a",
    "nia/2013/8": "262d8c07e406752e9c2b129d178c62e6d95fa506965e9283ee6571bdb47c8a2a",
    "ukcm/2013/2": "6819438fde4ee401ce354d5c14d792bb00c36b9a7a95e729707540be4d9edb79",
    "ukla/2013/5": "ed09da805f01373ebca88413b80750cc58bd051cdaf32e7df9426d9918fd6cd5",
    "ukpga/2013/1": "32fcb5c24399042bbabd61a35a22acc9765114e04b63e57e8d7793b3113e580e",
    "ukpga/2013/4": "a7bccb6e23747bd1bb4b0eebb73015c03a889e81d2b242833613cec022b7383e",
    "ukpga/2013/7": "fa4bd30a363927cca9a4a3dcb39e05fb27df79fa59e02b6c072d044591b1fe54",
    "ukpga/2013/10": "2686e14d428fc00253d256c3510c754e68f348b2a706d45f64034919ffbe5b19",
    "ukpga/2013/19": "9d40617005591348728a995df1eb969106b26af42ebc41b0308006daefc114fd",
    "ukpga/2013/21": "90204c9d46e9133d5cce7e2e8d4c87812cd7dcfe8c24d0fe33e792c1a06397f9",
    "ukpga/2013/29": "037d6067cd4609ffc24f5754ed48e02d9dae2b7afd4238b8ec15736c18c64b29",
}


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def refine(owner, original, timing, defaults, cases, sources):
    require(original.digest == ADDITIONAL[owner] and original.url == xml_url(owner, "enacted"),
            f"Review the supplemental timing at {owner}")
    words, _, _ = authority_passages(original, owner)
    original_rows = timing["readings"]
    require(len(original_rows) == len(cases), "Timing cases do not match readings")
    timing["readings"] = []
    removed = []
    replaced = set()
    maker, assent = timing["maker"], timing["assent"]["day"]
    old_cases = cases[:]
    cases.clear()

    def retire(path, reason="reviewed wording"):
        if path in replaced:
            return
        replaced.add(path)
        matches = [r for r in original_rows if r["clause"] == path]
        if path in timing["unparsed"]:
            timing["unparsed"].remove(path)
            matches.append({"clause": path, "outcome": ["unparsed"]})
        require(len(matches) == 1, f"No unique initial reading of {owner}/{path}")
        removed.append({"reason": reason, "initial": matches[0]})

    def add(path, rule, included=(), excluded=(), *, new=False, **evidence):
        if not new:
            retire(path)
        if path:
            timing["authority_text"][path] = words[path]
        outcome = expected_day(maker, assent, rule)
        cases.append((maker, assent, rule, outcome))
        timing["readings"].append({"clause": path, "rule": asdict(rule), "outcome": outcome,
                                   "included": included, "excluded": excluded, **evidence})

    start = Rule("commencement", "daysFromAssent", 0)
    following = Rule("commencement", "daysFromAssent", 1)
    two_months = Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 2, 0))
    welsh = Rule("commencement", "byAppointment", "Welsh Ministers")
    minister = Rule("commencement", "byAppointment", "Secretary of State")

    if owner in TRANSITIONS:
        path, subject = TRANSITIONS[owner]
        add(path, Rule("temporalApplication", "statutoryEvent", "", words[path]), subject=subject)
    elif owner == "anaw/2013/1":
        add("section/100/1", following, sections(1, 100, 101))
        add("section/100/2", Rule("commencement", "namedDay", "2013-04-01"), sections(88, 89, 90, 92, 93))
        members = tuple(f"schedule/5/paragraph/{n}" for n in (31, 33, "34/1", "34/3", 35, 36))
        add("section/100/3", two_months, sections(*range(32, 38), 91, 94, 95) + members,
            partial="section 99 only in relation to these paragraphs")
    elif owner == "anaw/2013/3":
        add("section/35/2", welsh, ("",), sections(30, 35, 36))
        retire("schedule/3/paragraph/13/3", "saving for a former Auditor General and a qualifying sum")
    elif owner == "anaw/2013/5":
        immediate = sections(1, 2, 21, 22)
        add("section/21/1", welsh, ("",), immediate)
        add("section/21/2", Rule("earliestAppointment", "monthsAndDaysBeginningFromAssent", (0, 24, 0)),
            ("",), immediate)
        add("section/21/3", Rule("earliestAppointment", "statutoryEvent", "", words["section/21/3"]),
            ("section/14/3/b",), also_requires="section/21/2")
        add("section/21/4", start, immediate)
    elif owner == "anaw/2013/7":
        add("section/14/1", welsh, sections(*range(3, 12)))
    elif owner == "nia/2013/5":
        require(timing["headings"] == {"section/11": "Commencement of BID arrangements"},
                "Check for express commencement of the Act itself")
        add(None, Rule("commencement", "statutoryDefault"), ("",), new=True, authority=defaults[maker])
        retire("section/11/2", "council duty to make BID arrangements by the relevant time")
        add("section/11/3", Rule("temporalApplication", "statutoryEvent", "", words["section/11/3"]),
            subject="BID arrangements under ballot-approved proposals")
        timing["authority_text"]["section/5/1"] = words["section/5/1"]
    elif owner == "nia/2013/7":
        add("section/8/5", Rule("temporalApplication", "daysFromAssent", 1), sections(8),
            subject="excludes offences committed before section 8 operated")
    elif owner == "nia/2013/8":
        add("section/12/1", start, sections(1, "2/5", 3, 4, 5, 7, 8, 9, 10, 12, 13))
    elif owner == "ukcm/2013/2":
        add("section/10/2", start, sections(10), basis="printed passing day")
        add("section/10/2", Rule("commencement", "byAppointment", "Archbishops of Canterbury and York jointly"),
            ("",), sections(10))
    elif owner == "ukla/2013/5":
        add("section/1/3", Rule("commencement", "byAppointment", "London authority"),
            sections(4, 5, *range(7, 15)), ("section/4/13",), area_specific=True)
        add("section/1/2", two_months, ("",), sections(4, 5, *range(7, 15)))
        add("section/1/2", two_months, ("section/4/13",), basis="exception to section 1(3)(a)")
    elif owner == "ukpga/2013/1":
        add("section/5/3", start, sections(5, 6))
        add("section/5/3", minister, ("",), sections(5, 6))
        retire("section/2/6", "trust creation before or after commencement does not exclude it")
    elif owner == "ukpga/2013/4":
        add("section/7/2", minister, ("",))
    elif owner == "ukpga/2013/7":
        immediate = sections(*range(17, 23))
        add("section/21/1", minister, ("",), immediate)
        add("section/21/3", start, immediate)
    elif owner == "ukpga/2013/10":
        require("except section 20 and this section" in words["section/23/2"], "Check the appointment exceptions")
        add(None, Rule("commencement", "statutoryDefault"), sections(20, 23), new=True, authority=defaults[maker])
        add("section/23/2", minister, ("",), sections(20, 23))
    elif owner == "ukpga/2013/19":
        add("section/25/1", minister, sections(*range(1, 22)), also_includes="the Schedules")
    elif owner == "ukpga/2013/21":
        for path, subject in (("section/8/3", "dissolution or change in membership on or after this day"),
                              ("section/8/4/b", "proceedings ongoing on this day or commenced afterwards")):
            add(path, Rule("temporalApplication", "daysFromAssent", 1), ("",),
                sections(3) if path.endswith("/b") else (), subject=subject)
    elif owner == "ukpga/2013/29":
        order = sources.document("uksi/2013/759", "made")
        preamble, acts = enabling_sources(order)
        appointed = source_words(order, "uksi/2013/759")["article/2"][0]
        appointed_day, = printed_date(appointed)
        authority = sources.document("ukpga/1995/4/section/55", assent)
        enabling = source_words(authority, "ukpga/1995/4")["section/55/9"][0]
        require("section 55(9)" in preamble and "ukpga/1995/4" in acts and "in an order made by the Board" in enabling
                and "section 55 Finance Act 1995" in appointed and appointed_day == "2013-04-06"
                and not changes(sources, feed_for(sources, "uksi/2013/759"), "uksi/2013/759"),
                "Check the Finance Act appointed date again")
        add("schedule/9/paragraph/6/2", Rule("deemedCommencement", "namedDay", appointed_day),
            appointed_by=order.url, order_text=appointed, enabling=authority.url, enabling_text=enabling)
        for path in ("section/66/4", "schedule/18/paragraph/22/1", "schedule/23/paragraph/38"):
            add(path, Rule("commencement", "byAppointment", "Treasury"))
        anchor = "schedule/29/paragraph/51"
        day, = printed_date(words[anchor])
        require(day == "2014-01-01" and words["schedule/29/paragraph/52"].endswith("on that date."),
                "The Part 3 date no longer follows the preceding paragraph")
        add(anchor, Rule("temporalApplication", "namedDay", day), new=True, subject="Parts 1 and 2, relevant payments")
        add("schedule/29/paragraph/52", Rule("commencement", "namedDay", day), subject="Part 3 amendments")
        path = "schedule/38/paragraph/7/1"
        first, = printed_date(words[path])
        add(path, Rule("temporalApplication", "namedDay", first), subject="prescribed accounting periods beginning on or after")
    else:
        raise ValueError(f"No reviewed timing instructions for {owner}")

    timing["reviewed_replacements"] = removed
    for row, case in zip(original_rows, old_cases, strict=True):
        if row["clause"] not in replaced:
            timing["readings"].append(row)
            cases.append(case)


def boundary_review(sources, acts, work):
    owner = "nia/2013/8"
    report = acts[owner]
    assent = report["assent"]["day"]
    act = sources.document(owner, str(AS_OF))
    interpretation = sources.document("apni/1954/33/section/39", assent)
    period = source_words(interpretation, "apni/1954/33")["section/39/2"][0]
    note, = [plain("".join(n.itertext())) for n in act.root.iter(LEG + "Commentary")
             if "s. 2(6) in operation" in plain("".join(n.itertext()))]
    require("that day shall not be included" in period and "at 8.8.2013 see s. 12(2)" in note
            and "at 8.9.2013 see s. 12(3)" in note, "Review the Northern Ireland period evidence")
    cases, pairs = [], []
    for months in (1, 2):
        clause = f"section/12/{months + 1}"
        require("after the day" in report["authority_text"][clause], "New period wording")
        alternatives = []
        for rule in (Rule("commencement", "monthsFromAssent", months),
                     Rule("commencement", "monthsAndDaysBeginningFromAssent", (1, months, 0))):
            reading = expected_day(report["maker"], assent, rule)
            cases.append((report["maker"], assent, rule, reading))
            alternatives.append(reading[2])
        require(alternatives == [f"2013-0{months+7}-08", f"2013-0{months+7}-09"], "Alternative dates changed")
        pairs.append({"clause": clause, "publisher": alternatives[0], "exclusion_reading": alternatives[1]})
    sub = work / "conditional"
    sub.mkdir()
    proof, = prove(cases, sub)
    name = "AlternativeDates.lean"
    (sub / proof["file"]).replace(work / name)
    proof["file"] = name
    return {"act": owner, "dates": pairs, "annotation": note, "interpretation": period, "resolved": False}, proof


def effect_inventory(sources, acts):
    records, counts, effect_types = {}, {}, Counter()
    external = Counter()
    for owner in acts:
        feed = feed_for(sources, owner)
        rows = changes(sources, feed, owner)
        require(len(rows) == feed["unique_entries"] == feed["total_reported"], f"Check the count at {owner}")
        external.update(r["affecting_act"] for r in rows if r["type"] == "coming into force"
                        and r["affecting_act"] != owner)
        counts[owner] = len(rows)
        records[owner] = {"effects": feed}
        effect_types.update(row["type"] for row in rows)
    appointments = appointment_items(sources, {"acts": records})
    return {"by_act": counts, "total": sum(counts.values()), "types": dict(effect_types),
            "candidate_instruments": sorted(appointments),
            "other_cited_authorities": {k: v for k, v in external.items() if k not in appointments},
            "scope": "Published incoming effects. The instrument list is limited to the supported secondary series."}
