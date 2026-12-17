"""Reviewed provision scopes in the two 2011 primary inventories."""

from dataclasses import asdict, replace
from pathlib import Path

from . import annual_timing_2011 as timing
from . import effects_2011 as effects
from . import finance_scope_2011 as finance
from . import justice_commencement_2011 as justice
from . import localism_orders_2011 as local
from . import measure_scope_2011 as measures
from . import ni_budget_2011 as ni
from . import ni_orders_2011 as northern
from . import olympic_amendment_2011 as olympic
from . import pensions_orders_2011 as pensions
from . import police_reform_orders_2011 as police
from . import police_repetition_2011 as repetition
from . import primary_lifecycle as life
from . import provision_assessment as audit
from . import repeals_2011 as repeals
from . import scotland_amendments_2011 as amendments
from . import scotland_orders_2011 as scottish
from . import uk_orders_2011 as uk
from .bulk_inputs import digest
from .primary_cohort import authority_passages, source_scopes
from .primary_commencement import Rule, expected_day
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

YEAR = 2011
ROOT = timing.ROOT
DEPENDENCIES = (Path("audit/annual_scope_2011.py"), Path("audit/effects_2011.py"), *olympic.FILES,
                Path("audit/ni_budget_2011.py"), ni.MODEL, Path("audit/finance_scope_2011.py"),
                Path("audit/ni_orders_2011.py"), northern.REVIEW, *measures.DEPENDENCIES,
                Path("audit/justice_commencement_2011.py"), justice.MODEL, Path("audit/localism_orders_2011.py"),
                Path("audit/repeals_2011.py"), Path("audit/scotland_orders_2011.py"), scottish.REVIEW,
                Path("audit/uk_orders_2011.py"), uk.REVIEW, Path("audit/pensions_orders_2011.py"),
                Path("audit/police_reform_orders_2011.py"), Path("audit/scotland_amendments_2011.py"),
                Path("audit/police_repetition_2011.py"), repetition.MODEL)


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def paras(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


# Each entry identifies the clause which leaves the named original sections
# outside its commencement subject. A Scottish default is the following day.
EXCLUSIONS = {
    "asp/2011/1": ("206/2", (*range(193, 203), 204, 205, 206)),
    "asp/2011/3": ("33/2", (31, 32, 33)),
    "asp/2011/6": ("43/1", (1, 42, 43)),
    "asp/2011/7": ("19/3", (18, 19)),
    "asp/2011/9": ("116/1", (1, 2, 3, 7, 114, 115, 116)),
    "asp/2011/10": ("21/1", (20, 21, 22)),
    "asp/2011/13": ("5/2", (4, 5)),
    "asp/2011/15": ("19/2", (19,)),
    "asp/2011/16": ("17/3", (17,)),
    "nia/2011/4": ("9/2", (9,)),
    "nia/2011/5": ("12/1", (12, 13, 14)),
    "nia/2011/6": ("36/1", (36, 37)),
    "nia/2011/9": ("18/1", (18, 19)),
    "nia/2011/13": ("17/1", (17, 18)),
    "nia/2011/15": ("40/1", (40, 41, 42)),
    "nia/2011/16": ("59", (56, 59, 60)),
    "nia/2011/18": ("18", (16, 18, 19)),
    "nia/2011/20": ("34", (34, 35)),
    "nia/2011/21": ("20", (20, 21)),
    "nia/2011/22": ("25/1", (25, 26, 27)),
    "nia/2011/23": ("78", (75, 76, 78, 79)),
    "nia/2011/25": ("254/1", (250, 251, 254, 255)),
    "nia/2011/28": ("4/1", ("4/1", 5)),
    "ukpga/2011/7": ("4/2", (4,)),
    olympic.ACT: ("10/1", (10,)),
}
LIMITS = {
    "nia/2011/20": "Commencement of sections 1–33 does not expressly identify the schedules.",
    "nia/2011/24": "Section 110 and repeal table entries in Schedule 8 depend on their precise subject.",
    "ukpga/2011/4": "An appointment of Part 2 alone does not establish a date for Schedules 3–5.",
    "ukpga/2011/5": "Section 64(2)–(6) starts on making. Schedule 12 paragraph 39(2) depends partly on a scheme.",
    "ukpga/2011/16": "SI 2012/873 art.2(b)(iii) lists section 108 under Part 2. The section appears in Part 3.",
    "ukpga/2011/24": "Section 30(1)–(2) starts at 00:02. Section 30(3) and Schedule 6 have a selective start.",
    finance.ACT: "Separate review of host provisions, changes, deeming and temporal application.",
    "ukpga/2011/19": "Section 38(1) concerns exercise of powers only. Section 29 distinguishes retrospective effect.",
    "ukpga/2011/20": "Only identified whole provisions. Powers, partial introductions and table entries remain distinct.",
    "ukpga/2011/21": "Section 75(3) repeals insertions into another Act.",
    olympic.ACT: "Section 10(9) restricts application of sections 4–8 to English matters within England and Wales extent.",
}


def additions(owner, path, index):
    """Extra subjects on pinned list limbs, with exceptions and territorial limits."""
    s = sections
    key = owner, path
    if key == ("asp/2011/2", "section/80/1"):
        yield "", s(77, 79, 80, 81), (), None
    elif key == ("asp/2011/13", "section/5/2"):
        yield "", ("",), s(4, 5), None
    elif key == ("nia/2011/1", "section/28/1"):
        yield "a", ("schedule/1",), (), None
        yield "b", ("schedule/3",), (), None
    elif key == ("nia/2011/3", "section/6/2"):
        yield "a", s("4/2") + ("schedule",), (), None
    elif key == ("nia/2011/10", "section/47/1"):
        yield "", s(35, 36, 42, 43, 44, 47, 48), (), None
    elif key == ("nia/2011/17", "section/38/1"):
        yield "b", s(16, *range(18, 25)) + ("schedule/3", "schedule/4"), (), None
    elif key == ("nia/2011/24", "section/111/1"):
        yield "h", paras(7, 1, 3, 5, 11), (), None
    elif key == ("nia/2011/24", "section/111/2"):
        yield "c", paras(7, 12, 15), (), None
    elif key == ("ukpga/2011/1", "section/19/2"):
        yield "", ("",), s(9) + ("part/1", "schedule/10", "schedule/12/part/1"), None
    elif key == ("ukpga/2011/5", "section/93/2"):
        yield "a", s(43) + ("schedule/4",), (), None
        yield "b", s(66) + ("schedule/9",), (), None
    elif key == ("ukpga/2011/12", "section/21/1"):
        require(index.parts["part/3"] == s(*range(18, 23)), "Check EU Act Part 3")
        yield "", s(15) + ("part/3", *index.parts["part/3"]), (), None
    elif key == ("ukpga/2011/16", "section/121/4"):
        yield "d", s(119, 120, 121, 122), (), None
    elif owner == "ukpga/2011/16" and path.startswith("section/121/5/"):
        numbers = {"a": (1, 2, 7, "8/1", "8/2/a", "8/3/a", "8/4", 9),
                   "b": (4, "8/2/b", "8/3/b", "8/5"), "c": (3, 5, 6)}
        yield "", paras(1, *numbers[path[-1]]), (), None
    elif key == ("ukpga/2011/19", "section/38/3"):
        yield "a", ("schedule/1",), (), None
    elif key == ("ukpga/2011/20", "section/240/1"):
        england, chapter = "part/1/chapter/8", "part/8/chapter/2"
        require(index.chapters[england] == s(*range(38, 44)) and index.chapters[chapter] == s(*range(196, 223)),
                "Review chapter boundaries")
        yield "b", (england, *index.chapters[england]), (), ("england",)
        yield "l", index.chapters[chapter], s("197/3/e", "197/3/f", "197/5"), None
        yield "m", tuple(f"schedule/25/part/{n}" for n in (6, 8, 14, 17, 29)), (), None
    elif key == ("ukpga/2011/20", "section/240/5"):
        yield "b", paras(4, 57, 58), (), None
        yield "h", s("109/1/b", *(f"109/{i}" for i in range(2, 7))) + paras(8, 1, "13/1", 18, 19), (), None
        yield "p", s(234, 235, 236, 238, 239, 240, 241), (), None
        yield "q", ("schedule/25/part/15",), (), None
    elif key == (olympic.ACT, "section/10/1"):
        yield "", s(*range(1, 10)), (), None


def default_day(row):
    outcome = expected_day(row["maker"], row["day"], Rule("commencement", "statutoryDefault"))
    require(outcome[:2] == ("dated", "commencement"), "Unproved default route")
    return outcome[2]


def exclude_partial_groups(owner, index, authority):
    """CLML addresses can place paragraphs beside the Part that contains them."""
    if not authority.excluded:
        return authority
    extra = []
    for group, children in sorted((index.parts | index.chapters).items()):
        path = f"{owner}/{group}"
        if not any(audit.within(root, path) for root in authority.included):
            continue
        if any(life.overlapping(path, x) for x in authority.excluded):
            continue
        if any(life.overlapping(f"{owner}/{child}", x) for child in children for x in authority.excluded):
            extra.append(path)
    return replace(authority, excluded=authority.excluded + tuple(extra))


def reviewed_start_rules(owner, row, original, dated, index, defaults, sources):
    words, clauses, _ = authority_passages(original, owner)
    current = authority_passages(dated, owner)[0]
    require(row["act"] == owner and row["original"]["sha256"] == original.digest and
            all(words[path] == text for path, text in row["authority_text"].items()), f"Unpinned rule in {owner}")
    changed = sorted(p for p in row["authority_text"] if current.get(p) != words[p])
    review = {"changed_clauses": changed, "limitations": [LIMITS[owner]] if owner in LIMITS else []}
    if owner == repetition.ACT:
        review["repeated_appointment"] = repetition.evidence(sources, original, dated, row)
    if owner == justice.ACT:
        review["repeated_appointment"] = justice.evidence(sources, original, dated, row)
    if owner.startswith("mwa/"):
        direct = measures.direct(owner, row, original, dated, index, sources)
        return direct, (), words, current, review
    if owner == finance.ACT:
        rules = tuple(replace(r, authority=exclude_partial_groups(owner, index, r.authority))
                      for r in finance.rules(original, index, sources))
        return rules, (), words, current, review
    direct, members = [], []

    def record(clause, day, roots, excluded=(), basis="historicalEnactedClause", areas=None, member=False, url=None):
        require(roots and all(not p or p in index.paths for p in (*roots, *excluded)),
                f"Check target at {clause} {roots} except {excluded}")
        included = tuple(f"{owner}/{p}" if p else owner for p in roots)
        exceptions = tuple(f"{owner}/{p}" for p in excluded)
        authority = audit.Authority(clause, day, included, exceptions, areas, "whole")
        (members if member else direct).append(life.SourceRule(authority, basis, url or original.url))

    if owner.startswith("asp/") and owner in EXCLUSIONS:
        statute = "asp/2010/10"
        scope = authority_passages(sources.document(statute, "enacted"), statute)[0]
        require("include references to a provision" in scope["section/1/6"]
                and "provides otherwise" in scope["section/1/2/a"]
                and "otherwise requires" in scope["section/1/2/b"], "Check Scottish default scope")
    if owner in EXCLUSIONS:
        path, subjects = EXCLUSIONS[owner]
        require("section/" + path in row["authority_text"], "Review excluded subjects")
        clause, url = defaults[row["maker"]]
        record(clause, default_day(row), sections(*subjects), basis="defaultOutsideStatedSubject", url=url)
        review["default_exclusion"] = f"{owner}/section/{path}"

    for reading in row["readings"]:
        path, result = reading["clause"], reading["outcome"]
        if result[:2] == ["dated", "fallback"] and owner == effects.PROPERTY:
            require(path == "section/33/2" and result[2] == "2012-10-01", "Check fallback date")
            scoped = effects.section12(sources, timing.read(ROOT / "primary-timing/coverage.json")["acts"])
            require(scoped["fallback"] == words[path] and index.parts["part/2"] == sections(*range(16, 28)),
                    "Review Scottish appointments")
            # Sections 1 and 10 had split dates. Only untouched subsections take the fallback.
            roots = sections("1/2", 12, *range(17, 25), 27)
            record(f"{owner}/{path}", result[2], roots, basis="fallbackAfterBothOrders")
            continue
        if result[:2] != ["dated", "commencement"]:
            continue
        day = result[2]
        if path is None:
            clause, url = defaults[row["maker"]]
            require(owner in timing.DEFAULTS and row["default_source"] == [clause, url]
                    and day == default_day(row), "Check whole Act default")
            record(clause, day, ("",), basis="statutoryDefault", url=url)
            continue
        require(path in row["authority_text"], "Unattested clause")
        if path in changed:
            require(owner in ("ukpga/2011/12", "ukpga/2011/14") and day == row["day"],
                    f"Review intervening amendment at {owner}/{path}")
        clause = f"{owner}/{path}"
        if owner == "nia/2011/3" and path == "section/6/3":
            require(day == timing.tourism(sources, words)["derived"], "Unverified Tourism trigger")
        inc, exc, leaves = source_scopes(owner, path, words[path], clauses, index)
        if (owner, path) == ("ukpga/2011/24", "section/38/1"):
            require(inc == ("",) and words[path].endswith("subject as follows."), "Review Public Bodies s.38")
            exc = sections(10, 11, 30, *range(35, 40)) + ("part/1", "part/2", "part/3", "schedule/6")
        if inc:
            record(clause, day, inc, exc)
            for leaf, roots in leaves.items():
                if roots and set(roots) <= set(inc):
                    record(f"{owner}/{leaf}", day, roots, exc, "enactedListMember", member=True)
        extra = tuple(additions(owner, path, index))
        require(inc or extra or (owner, path) == ("ukpga/2011/19", "section/38/1"), f"Unmapped day at {clause}")
        for letter, roots, exclusions, areas in extra:
            record(clause, day, roots, exclusions, "reviewedScope", areas)
            if letter:
                require(f"{path}/{letter}" in row["authority_text"], f"Check limb at {clause}")
                record(f"{clause}/{letter}", day, roots, exclusions, "reviewedListMember", areas, True)
    return tuple(dict.fromkeys(direct)), tuple(dict.fromkeys(members)), words, current, review


def endings(owner, row, words, current, sources):
    found = life.read_endings(row, words, current)
    allowed = {"ukpga/2011/21": ["section/75/3"], olympic.ACT: ["section/10/2"]}
    require([entry["path"].removeprefix(owner + "/") for entry in found] == allowed.get(owner, []),
            f"Review a further ending in {owner}")
    if owner in repeals.CASES:
        evidence = repeals.verify(sources, owner)
        # One day-level upper boundary for the complete enactment. Keep
        # the 23:00 GMT event distinct from the first fully repealed day.
        bounds = {owner: life.Ending("beginsDay", evidence["day"])}
        for path in evidence["earlier_paths"]:
            bounds[f"{owner}/{path}"] = life.Ending("beginsDay", evidence["earlier_day"])
        return bounds, [{k: evidence[k] for k in ("day", "earlier_day", "earlier_paths", "event_day",
                                                 "second_of_day", "clause", "effect_id", "uri", "savings",
                                                 "intervening")}]
    if owner in (ni.FIRST, ni.SECOND):
        checked = ni.verified_repeal(sources, owner)
        boundary = life.Ending("beginsDay", checked["day"])
        return {owner: boundary}, [{"authority": checked["clause"], "target": owner,
                                    "ending": asdict(boundary), "effect_id": checked["effect_id"]}]
    if owner == olympic.ACT:
        reviewed = olympic.evidence(OfficialSources(CACHE / "official", offline=True))
        boundary = life.Ending("beginsDay", reviewed["first_repealed_day"])
        effect = reviewed["change"]
        return ({root: boundary for root in reviewed["roots"]},
                [{"authority": effect["affecting_path"], "targets": reviewed["roots"], "ending": asdict(boundary),
                  "last_day": reviewed["last_day"], "effect_id": effect["id"], "savings": effect["savings"]}])
    return {}, found


def record_endings(owner, boundaries, changes, details):
    if not boundaries:
        return {}
    change, = [e for e in changes if e["record"]["id"] == details[0]["effect_id"]]
    record = change["record"]
    if owner in repeals.CASES:
        require(record["attributes"]["URI"] == details[0]["uri"] and record["affected_act"] == owner
                and change["review_at_snapshot"] and record["type"] == "repealed"
                and change["targets"] == (owner,) and record["affecting_act"] == repeals.CASES[owner][0]
                and change["target_basis"] == "explicitWholeItem", "Check complete repeal record")
        return {root: details[0]["uri"] for root in boundaries}
    stage, = record["stages"]
    require(change["review_at_snapshot"] and record["type"] == "repealed"
            and record["affecting_path"] == details[0]["authority"] and record["affected_act"] == owner
            and set(change["targets"]) == boundaries.keys() and stage["qualification"] == "whole",
            "Wrong scope of statutory ending")
    if owner == olympic.ACT:
        require(record["savings"] == details[0]["savings"] and stage["day"] == details[0]["last_day"]
                and record["affecting_act"] == owner and change["target_basis"] == "linkedRangeInStructuralOrder",
                "Check the last day of the Olympic period")
    else:
        require(owner in (ni.FIRST, ni.SECOND) and record["affecting_act"] == ni.REPEAL
                and stage["day"] == boundaries[owner].day and not record["savings"], "Check budget repeal")
    return {root: record["attributes"]["URI"] for root in boundaries}


def property_orders(owner, orders, index, sources):
    table = effects.orders(sources)
    for order in orders:
        item = order["item"]
        require(item in table and order["order_change_feed"] == table[item]["later_changes"],
                f"Different property factors control at {item}")
        dates = {"ssi/2011/328": "2011-09-23", "ssi/2012/149": "2012-07-01"}
        if item == "ssi/2011/328":
            groups = {"whole": ("1/3", 2, "10/5", 14, 15, 25, 26), "qualified": (3, 7, 13)}
        else:
            groups = {"whole": ("1/1", 4, 5, 6, 8, 9, "10/1", "10/2", "10/3", "10/4", 11, 16),
                      "remainder": (3, 7, 13)}
        for quality, numbers in groups.items():
            roots = sections(*numbers)
            require(set(roots) <= set(index.paths) and dates[item] >= order["made"], "Invalid schedule dates")
            yield audit.Authority(f"{item}/article/2/1", dates[item], tuple(f"{owner}/{p}" for p in roots),
                                  (), ("scotland",), quality), order["original"]


def verified_preamble(owner, order, index, sources):
    from .primary_cohort import (
        enabling_sources,
        official_evidence,
        order_appointments,
        source_words,
        verified_making_day,
    )
    from .recovered_appointments import Order
    item = order["item"]
    if order["status"] != "enablingCitationUnresolved" or order["authority_status"] != "noLaterOrderEffectRecorded":
        return False
    ref = order["original"]
    doc = audit.pinned(sources, ref)
    if not northern.verified_parent(owner, item, doc.root):
        return False
    original = sources.document(owner, "enacted")
    _, anchors = official_evidence(sources, {doc.url: doc.digest}, timing.AS_OF)
    made, reason = verified_making_day(anchors[item], timing.AS_OF)
    require(made is not None, f"Unverified making day for {item}")
    preamble, _ = enabling_sources(doc)
    stages, unresolved = order_appointments(Order(item, doc, original, index, preamble, made, source_words(doc, item)))
    order.update(status="read", parent=owner, parent_basis="checkedEnablingPreambleAndFootnote",
                 order_xml=ref, appointment_edition=ref, made=made.isoformat(), making_day_basis=reason,
                 appointments=stages, unresolved=unresolved)
    return True


class ActPolicy:
    """One instance per parent so the generic and reviewed bindings cannot leak across Acts."""

    reviewed_start_rules = staticmethod(reviewed_start_rules)
    endings = staticmethod(endings)
    record_endings = staticmethod(record_endings)

    def __init__(self):
        self.replacement = None

    def supplemental(self, owner, orders, index, sources):
        reader = None
        if owner.startswith("mwa/"):
            reader = measures.supplemental
        elif owner == effects.PROPERTY:
            reader = property_orders
        elif owner in scottish.ACTS:
            reader = scottish.supplemental
        elif owner in uk.ACTS:
            reader = uk.supplemental
        elif owner == pensions.ACT:
            reader = pensions.supplemental
        if reader is not None:
            self.replacement = tuple((exclude_partial_groups(owner, index, a), ref)
                                     for a, ref in reader(owner, orders, index, sources))
            return
        if owner == "nia/2011/3" and any(o["item"] == northern.TOURISM for o in orders):
            require(northern.tourism_trigger(owner, orders, index, sources) == "2011-04-11", "Tourism event differs")
        for reader in (finance, northern, local, police):
            yield from reader.supplemental(owner, orders, index, sources)

    def reviewed_changes(self, owner, orders, index, sources):
        for reader in (scottish, amendments, uk):
            amended = tuple(reader.reviewed_changes(owner, orders, index, sources))
            if amended:
                require(self.replacement is not None, "Missing replacement scope")
                self.replacement += amended
                yield from amended
        yield from police.reviewed_changes(owner, orders, index, sources)
        yield from local.reviewed_changes(owner, orders, index, sources)
        yield from northern.reviewed_changes(owner, orders, index, sources)
        for order in orders:
            if verified_preamble(owner, order, index, sources):
                yield from northern.supplemental(owner, [order], index, sources)

    def adjust_bindings(self, owner, bindings, original, sources):
        police.adjust_bindings(owner, bindings, original, sources)
        local.adjust_bindings(owner, bindings, original, sources)
        if owner == repetition.ACT:
            repetition.adjust(bindings)
        if owner == justice.ACT:
            justice.adjust(bindings)
        if self.replacement is not None:
            bindings.clear()
            for authority, ref in self.replacement:
                bindings[authority.clause].append((authority, ref))


def additional_proofs(acts, proofs):
    timing_rows = timing.read(ROOT / "primary-timing/coverage.json")["acts"]
    actual = {a["act"]: a for a in acts}
    lines = ["import UKLaw.Interpretation.PrimaryCommencement", "open UKLaw.Interpretation.PrimaryCommencement", ""]
    for owner in EXCLUSIONS:
        row = timing_rows[owner]
        rule, = [r for r in actual[owner]["direct_authorities"] if r["basis"] == "defaultOutsideStatedSubject"]
        recorded = rule["authority"]
        require(recorded["day"] == default_day(row) and recorded["included"] ==
                tuple(f"{owner}/{p}" for p in sections(*EXCLUSIONS[owner][1])), "Missing default scope")
        lines.extend([f"-- {owner}", (f"example : readClause .{row['maker']} {day_term(row['day'])} .commencement "
                      f".statutoryDefault .unconditional = .dated .commencement {day_term(recorded['day'])} "
                      ":= by decide +kernel")])
    path = proofs / "ExcludedSubjects.lean"
    path.write_text("\n".join(lines) + "\n")
    return [(path, {"file": path.name, "sha256": digest(path), "checks": len(EXCLUSIONS)}),
            justice.witness(acts, proofs), repetition.witness(acts, proofs)]
