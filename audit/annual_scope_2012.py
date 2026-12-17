"""Reviewed 2012 commencement scopes and independently sourced repeal boundaries."""

import json
from dataclasses import asdict, replace
from pathlib import Path

from . import annual_orders_2012 as instruments
from . import annual_timing_2012 as timing
from . import civil_aviation_2012 as aviation
from . import finance_scope_2012 as finance
from . import health_orders_2012 as health
from . import land_registration_2012 as land
from . import legal_aid_orders_2012 as aid
from . import local_government_finance_2012 as local
from . import ni_budget_2012 as ni
from . import olympic_trading_2012 as trading
from . import primary_lifecycle as life
from . import provision_assessment as audit
from . import welfare_appointments_2012 as welfare
from .annual_timing_2012 import sections
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages, source_scopes
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

YEAR = 2012
ROOT = timing.ROOT
DEPENDENCIES = (Path("audit/annual_scope_2012.py"), Path("audit/ni_budget_2012.py"),
                Path("audit/olympic_trading_2012.py"), trading.OUTPUT / "capture.json",
                Path("audit/annual_orders_2012.py"), instruments.REVIEW, Path("audit/health_orders_2012.py"),
                Path("audit/land_registration_2012.py"), Path("audit/legal_aid_orders_2012.py"),
                Path("audit/local_government_finance_2012.py"), Path("audit/welfare_appointments_2012.py"),
                Path("UKLaw/Legislation/WelfareAppointments2012.lean"), Path("UKLaw/Interpretation/EventCommencement.lean"),
                Path("audit/finance_scope_2012.py"), Path("audit/civil_aviation_2012.py"),
                trading.MODEL, ni.MODEL, land.MODEL)

EXTRA_CONTROLS = {
    "uksi/2026/409": ("b4260f813404cf09caa2e54fc11d8145c13a874ba998c5dc75d7e9e9be2142d5", "article/2/1",
                      "(Commencement No. 35) (Abolition of Benefits) Order 2025 is amended as follows."),
    "uksi/2026/813": ("3a4687ca1f26c0c496f7389bdc8ccb27b9ca1f269989fcb166b9114fde3b7e1a", "article/2",
                      "(Commencement No. 30 and Transitory Provisions) Order 2018—"),
}


def extra_controls(sources):
    # The 2026 catalogue adds these two amending instruments independently
    # of the coming-into-force feed. Neither gives a freestanding start.
    for item, (sha, path, text) in EXTRA_CONTROLS.items():
        doc = sources.document(item, "made")
        require(doc.digest == sha and "ukpga/2012/5" in enabling_sources(doc)[1]
                and text in " ".join(source_words(doc, item)[path]), f"Check additional control {item}")
    return tuple(EXTRA_CONTROLS)


LIMITS = {
    ("asp/2012/3", "section/12/2"): "section 10(1) only so far as introducing paragraph 1",
    ("asp/2012/8", "section/129/1"): "section 101(1) only for the specified insertions",
    ("ukpga/2012/5", "section/150/1"): "deemed effect of particular amendments in sections 103, 108 and 109",
    ("ukpga/2012/7", "section/306/1"): "early exercise of powers under (d)",
    ("ukpga/2012/9", "section/120/4"): "section 115(2) only as regards Schedule 10 Part 2",
    ("ukpga/2012/9", "section/120/5"): "sections 115(1) and (2) only for particular Schedule Parts",
    ("ukpga/2012/11", "section/44/2"): "section 44(3) separately limits how the amendments have effect",
    ("ukpga/2012/19", "section/110/2"): "section 76(5) only as to paragraphs 1 and 7",
    ("ukpga/2012/23", "section/21/1"): "separate exercise of powers under (2) and early starts under (3)",
}


def additions(owner, path, index):
    """The full enacted XML and authority wording are pinned in the timing review."""
    s = sections

    def part(name):
        return (name, *index.parts[name])

    key = owner, path
    if key == ("anaw/2012/1", "section/3/b"):
        yield "", ("",), ()
    elif key == ("asp/2012/3", "section/12/2"):
        yield "", ("schedule/2/paragraph/1",), ()
    elif key == ("asp/2012/6", "section/5/2"):
        yield "", ("",), s(5, 6)
    elif key == ("asp/2012/8", "section/129/1"):
        yield "a", s(1, "2/1/c", "2/2", "2/3", 4, 7, 37, 38, "40/1", "40/3", "40/4",
                     "84/1", "84/2/a", "84/10", 88, 89, "98/4", 99) + ("schedule/1", "schedule/4"), ()
        yield "b", s("101/2", 113, 117, "122/3", "122/4", 123), ()
        require(index.parts["part/3"] == s(*range(124, 131)), "Check Scottish Part 3")
        yield "c", index.parts["part/3"], s(128)
    elif key == ("asp/2012/11", "section/5/1"):
        yield "", ("",), s(4)
    elif key == ("ukpga/2012/5", "section/150/1"):
        yield "b", s(103) + ("schedule/12",), ()
        yield "c", s(108), ()
        yield "d", s(109), ()
        yield "f", part("part/7"), ("schedule/14",)
    elif key == ("ukpga/2012/5", "section/150/2"):
        yield "b", s(60) + part("schedule/14/part/6"), ()
        yield "f", s(127) + part("schedule/14/part/13"), ()
        yield "j", s(145) + ("schedule/13",), ()
    elif key == ("ukpga/2012/7", "section/306/1"):
        yield "c", part("part/12"), ()
    elif key == ("ukpga/2012/9", "section/120/4"):
        yield "b", part("schedule/10/part/2"), ()
    elif key == ("ukpga/2012/9", "section/120/5"):
        yield "b", s(113) + part("schedule/9/part/12") + part("schedule/10/part/10"), ()
        yield "c", s(*(f"115/{n}" for n in range(3, 8)), *range(116, 122)), ()
    elif key == ("ukpga/2012/11", "section/44/2"):
        yield "b", index.parts["part/3"], s("25/7", 32) + ("schedule/2",)
    elif key == ("ukpga/2012/14", "schedule/26/paragraph/7/2"):
        yield "", ("schedule/26/paragraph/4", "schedule/26/paragraph/6"), ()
    elif key == ("ukpga/2012/19", "section/110/2"):
        yield "a", ("schedule/10/paragraph/1", "schedule/10/paragraph/7"), ()
    elif key == ("ukpga/2012/23", "section/21/1"):
        yield "", ("",), s(*range(16, 23))


def reviewed_start_rules(owner, row, original, dated, index, defaults, sources):
    words, clauses, _ = authority_passages(original, owner)
    current = authority_passages(dated, owner)[0] if dated else None
    direct, members, deferred = [], [], []
    require(all(words[p] == text for p, text in row["authority_text"].items()), f"Clause changed at {owner}")
    changed = sorted(p for p in row["authority_text"] if current is not None and current.get(p) != words[p])

    def record(clause, day, includes, excludes, basis, url, quality="whole", member=False):
        require(includes and all(not p or p in index.paths for p in (*includes, *excludes)),
                f"Invalid subject at {clause}: {includes} except {excludes}")
        roots = tuple(f"{owner}/{p}" if p else owner for p in includes)
        excepted = tuple(f"{owner}/{p}" for p in excludes)
        rule = life.SourceRule(audit.Authority(clause, day, roots, excepted, None, quality), basis, url)
        (members if member else direct).append(rule)

    direct.extend(local.defaults(owner, original, index, sources, defaults))
    direct.extend(finance.defaults(owner, original, index, sources, defaults))
    if owner == "ukpga/2012/20":
        require(words["section/5/3"].startswith("Sections 1 to 4 of this Act come into force on such day")
                and row["maker"] == "parliamentAct", "Check extent of delegated commencement")
        clause, url = defaults[row["maker"]]
        record(clause, row["assent"]["day"], sections(5), (), "statutoryDefaultForExcludedSections", url)
    if owner == ni.DUTY:
        require("except this section and section 4" in words["section/3"]
                and row["maker"] == "northernIrelandAct", "Check NI duty exception")
        clause, url = defaults[row["maker"]]
        record(clause, row["assent"]["day"], sections(3, 4), (), "statutoryDefaultForExcludedSections", url)

    for reading in row["readings"]:
        if reading["outcome"][:2] != ["dated", "commencement"]:
            continue
        path, day = reading["clause"], reading["outcome"][2]
        included, excluded = tuple(reading["included"]), tuple(reading["excluded"])
        if path is None:
            clause, url = defaults[row["maker"]]
            require(reading["authority"] == [clause, url], "Default rule differs")
            record(clause, day, included, excluded, "statutoryDefault", url)
            continue
        key = owner, path
        require(path in row["authority_text"], "Unattested clause")
        if path in changed:
            if key not in {("asp/2012/1", "section/12/1"), ("ukpga/2012/15", "section/2/2")}:
                deferred.append({"clause": path, "open": "changed authority"})
                continue
            require(day == row["assent"]["day"], "Review historical commencement")
        clause = f"{owner}/{path}"
        if included:
            record(clause, day, included, excluded, "historicalEnactedClause", original.url)
            _, _, resolved = source_scopes(owner, path, words[path], clauses, index)
            for leaf, roots in resolved.items():
                if roots and set(roots) <= set(included):
                    record(f"{owner}/{leaf}", day, roots, excluded, "enactedListMember", original.url, member=True)
        extra = tuple(additions(owner, path, index))
        if key in LIMITS or not (extra or included):
            deferred.append({"clause": path, "open": LIMITS.get(key, reading.get("subject", "amendments only"))})
        for letter, roots, exceptions in extra:
            quality = "remainder" if key == ("ukpga/2012/23", "section/21/1") else "whole"
            record(clause, day, roots, exceptions, "reviewedScope", original.url, quality)
            if letter:
                member = f"{path}/{letter}"
                require(member in row["authority_text"], f"Missing limb {owner}/{member}")
                record(f"{owner}/{member}", day, roots, exceptions, "reviewedListMember", original.url, quality, True)
    return (tuple(dict.fromkeys(direct)), tuple(dict.fromkeys(members)), words, current,
            {"changed_clauses": changed if current is not None else None, "limitations": deferred})


def adjust_bindings(owner, bindings, original, sources):
    if owner == "ukpga/2012/9":
        words = authority_passages(original, owner)[0]
        require("Welsh Ministers may by order" in words["section/120/2"]
                and "schools in Wales and further education institutions in Wales" in words["section/120/3/a"]
                and words["section/120/3/b"] == "sections 39(1), 40, 41 and 43 to 46 so far as they confer functions on the Welsh Ministers,"
                and "legislative competence of the National Assembly for Wales, the Welsh Ministers" in words["section/46"],
                "Review Welsh functions and institutional scope")
        for clause, linked in bindings.items():
            item = clause.split("/article/")[0]
            if item not in ("uksi/2012/1205", "uksi/2013/2104"):
                continue
            revised = []
            for rule, ref in linked:
                preamble, parents = enabling_sources(audit.pinned(sources, ref))
                require("Secretary of State" in preamble and "section 120(1)" in preamble and owner in parents,
                        "Check order-making powers")
                if item == "uksi/2013/2104" and audit.within(item + "/article/2", clause):
                    require(set(rule.included) <= {f"{owner}/section/{n}" for n in (26, 27, 28)},
                            "Review biometric information scope")
                    rule = replace(rule, territories=("england",))
                elif any(audit.within(f"{owner}/section/{n}", path) for n in ("39/1", 40, 41, 43, 44, 46)
                         for path in rule.included):
                    # A reservation of functions cannot be translated into a
                    # territorial split. Section 45 limits powers, it grants none.
                    rule = replace(rule, quality="qualified")
                revised.append((rule, ref))
            bindings[clause] = revised
        return
    if owner != "ukpga/2012/20":
        return
    words = authority_passages(original, owner)[0]
    require(words["section/5/4/a"] == "so far as this Act extends to England and Wales, the Secretary of State;"
            and words["section/5/4/b"] == "so far as this Act extends to Scotland, the Scottish Ministers.",
            "Check territorial appointment powers")
    for item, article, minister, areas in (
        ("ssi/2014/34", "2", "The Scottish Ministers", ("scotland",)),
        ("uksi/2013/2460", "3", "The Secretary of State", ("england", "wales")),
    ):
        clause = f"{item}/article/{article}"
        revised = []
        for authority, ref in bindings.get(clause, ()):
            preamble, parents = enabling_sources(audit.pinned(sources, ref))
            require(owner in parents and preamble.startswith(minister) and "section 5(3)" in preamble
                    and authority.territories in (None, areas), "Wrong appointing authority or area")
            revised.append((replace(authority, territories=areas), ref))
        if revised:
            bindings[clause] = revised


def supplemental(owner, orders, index, sources):
    for reader in (ni, instruments, health, land, aid, aviation):
        yield from reader.supplemental(owner, orders, index, sources)


def reviewed_changes(owner, orders, index, sources):
    for reader in (health, aid, welfare):
        yield from reader.reviewed_changes(owner, orders, index, sources)


def additional_proofs(acts, proofs):
    path = proofs / "WelfareAppointments.lean"
    path.write_text(welfare.proof(acts))
    return [(path, {"file": path.name, "sha256": timing.digest(path), "checks": 5})]


def endings(owner, row, words, current, sources):
    require(not life.read_endings(row, words, current), f"Check additional statutory ending in {owner}")
    details, boundaries = [], {}
    if owner == trading.ACT:
        data = trading.evidence(OfficialSources(CACHE / "official", offline=True),
                                json.loads((trading.OUTPUT / "capture.json").read_bytes()))
        require(row["assent"]["day"] == data["assent"] and "repealed immediately after" in words["section/3/1"],
                "Review Olympic repeal")
        for number in data["repealed_sections"]:
            path = f"{owner}/section/{number}"
            boundaries[path] = life.Ending("beginsDay", data["repeal"])
            details.append({"authority": f"{owner}/section/3/1", "target": path, "ending": asdict(boundaries[path])})
    elif owner in (ni.FIRST, ni.SECOND):
        evidence = ni.verified_repeal(sources, owner)
        boundaries[owner] = life.Ending("beginsDay", evidence["day"])
        details.append({"authority": evidence["clause"], "target": owner, "ending": asdict(boundaries[owner]),
                        "evidence": evidence})
    return boundaries, details


def record_endings(owner, boundaries, changes, details):
    identifiers = {}
    for entry in changes:
        record = entry["record"]
        if record["type"] != "repealed" or len(entry["targets"]) != 1:
            continue
        root, = entry["targets"]
        if root not in boundaries:
            continue
        stage, = record["stages"]
        if owner == trading.ACT:
            require(record["affecting_act"] == owner and record["affecting_label"] == "s. 3(1)", "Olympic repeal")
        else:
            require(owner in (ni.FIRST, ni.SECOND) and record["affecting_act"] == ni.REPEAL
                    and record["affecting_label"] == "Sch. 4" and root == owner
                    and record["attributes"]["EffectId"] == details[0]["evidence"]["effect_id"], "NI repeal")
        require(stage["day"] == boundaries[root].day and stage["qualification"] == "whole"
                and root not in identifiers, f"Unexpected ending record in {owner}")
        identifiers[root] = record["attributes"]["URI"]
    require(identifiers.keys() == boundaries.keys(), f"Missing ending confirmation at {owner}")
    return identifiers
