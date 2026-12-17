"""Reviewed scope of historical commencements in the 2013 primary cohort."""

from dataclasses import asdict
from pathlib import Path

from . import primary_lifecycle as life
from . import provision_assessment as assessment
from .primary_cohort import authority_passages, source_scopes
from .recovered_appointments import require
from .reviewed_timing_2013 import sections
from .scottish_assent_2013 import FRANCHISE

ROOT = Path("results/2026-12-11/primary-2013")
# The reviewed original texts and catalogue are frozen together. An alternative
# version needs review of the exceptions as well as a fresh timing run.
ORIGINALS = "ae7d27aea07e4efbc83098af04367f90a478f1f4bd8007173160c9b2c0bc29a9"
REFERRALS = {
    ("ukpga/2013/13", "section/22/1"): ("section 9 rule power", "section 15(4) and Schedule 1 regulation powers"),
    ("ukpga/2013/18", "section/20/2"): ("section 19(1) only in relation to Schedule 3 paragraph 4",),
    ("ukpga/2013/22", "section/61/11"): ("section 20 only in relation to Schedule 13 Part 5",),
    ("ukpga/2013/24", "section/103/1"): ("instrument-making purposes in subsection (1)(i)",),
    ("ukpga/2013/24", "section/103/2"): ("sections 63 and 73 only to the stated extent",),
    ("ukpga/2013/27", "section/35/2"): ("section 1(1) limited to insertion of section 62B",),
    ("anaw/2013/1", "section/100/3"): ("section 99 only as to the specified paragraphs",),
    ("nia/2013/7", "section/15/1"): ("section 14 requires a purpose split and section 13(1) requires a separate order",),
    ("ukpga/2013/29", "section/203/8"): ("Finance Act 2014 section 119(4) records retrospective repeal",),
    ("ukpga/2013/29", "section/182/6"): ("date for the amendments only",),
    ("ukpga/2013/29", "schedule/29/paragraph/52"): ("date for the Part 3 amendments only",),
}


def special_members(owner, path, index):
    """Return additional scopes and their originating subclauses.

    Schedule Parts and chapters may have paragraphs or sections at sibling
    addresses. An exclusion on a structural label alone will not reach them.
    """
    s = sections
    def part(name):
        return (name, *index.parts[name])

    key = owner, path
    if key == ("anaw/2013/4", "section/75/1"):
        yield "d", ("schedule/3",), ()
    elif key == ("anaw/2013/4", "section/75/2"):
        yield "d", s(*range(51, 55), *range(59, 63), *range(64, 68), 73, 74) + ("schedule/1", "schedule/2"), ()
    elif key == ("anaw/2013/5", "section/21/4"):
        for letter, number in zip("abcd", (1, 2, 21, 22), strict=True):
            yield letter, s(number), ()
    elif key == ("anaw/2013/7", "section/14/2"):
        yield "", ("",), s(*range(3, 12))
    elif key == ("asp/2013/5", "section/56/1"):
        require(index.parts["part/8"] == s(*range(52, 58)), "Scottish Part 8 changed")
        yield "", s(52, 54, 55, 56, 57), ()
    elif key == ("nia/2013/1", "section/4/3"):
        yield "", ("",), s(2)
    elif key == ("nia/2013/3", "section/10/1"):
        yield "", ("",), s(4, "5/1")
    elif key == ("nia/2013/7", "section/15/1"):
        # The whole of Schedule 4 cannot be dated. Its second Part has no
        # corresponding paragraphs under the two excluded Parts.
        yield "", s(3, 6, 7, 8, 10, 11, 12, "13/2", "13/3", "13/4", "13/5", 15, 16) + ("schedule/4/part/2",), ()
    elif key == ("ukpga/2013/18", "section/20/2"):
        yield "b", ("schedule/3/paragraph/4",), ()
        yield "c", s("19/2"), ()
        yield "d", s(20), ()
    elif key == ("ukpga/2013/19", "section/25/2"):
        yield "", s(22, 23, 24, 25, 26), ()
    elif key == ("ukpga/2013/22", "section/61/11"):
        yield "a", part("schedule/13/part/5"), ()
        yield "c", s(48), s("48/6/a")
    elif key == ("ukpga/2013/24", "section/103/2"):
        yield "a", part("part/1"), ()
        yield "b", s(12, 13, 15, 17, 18, 20, 21, 22), ()
        for letter, number in zip("cde", (62, 64, 97), strict=True):
            yield letter, s(number), ()
        yield "f", ("schedule/17/paragraph/7", "schedule/17/paragraph/8"), ()
        yield "g", part("schedule/21/part/1") + part("schedule/21/part/2"), ()
    elif key == ("ukpga/2013/25", "section/41/1"):
        yield "a", s(29) + ("schedule/9",), ()
        yield "b", s(33) + ("schedule/11",), ()
        yield "c", s(*range(37, 43)), ()
    elif key == ("ukpga/2013/26", "section/17/6"):
        yield "", s(15, "16/4", "16/5", "16/6", "16/7", "16/8", 17), ()
    elif key == ("ukpga/2013/27", "section/35/2"):
        yield "", s(4, 7, 9, 16, 19, 26, 32, 33, 35, 36) + ("schedule/2", "schedule/4"), ()
    elif owner == "ukpga/2013/32" and path in ("section/156/2", "section/156/3"):
        chapters = {"a": 5, "b": 6, "d": 8} if path.endswith("/2") else {"b": 1, "c": 2, "d": 3, "e": 4, "g": 9}
        for letter, number in chapters.items():
            chapter = f"part/2/chapter/{number}"
            yield letter, (chapter, *index.chapters[chapter]), ()
        if path.endswith("/2"):
            require(index.parts["part/5"] == s(*range(131, 139)), "Energy Act Part 5 changed")
            yield "e", index.parts["part/5"], s("138/1", "138/4", "138/5")
        else:
            yield "n", part("part/7"), ()
    elif key == ("ukpga/2013/33", "section/148/2"):
        yield "", s(131, 138) + ("schedule/9",), ("schedule/9/paragraph/4",)


def reviewed_start_rules(owner, timing, original, dated, index, defaults):
    words, clauses, _ = authority_passages(original, owner)
    current = authority_passages(dated, owner)[0] if dated else None
    direct, members, deferred = [], [], []
    changed = sorted(path for path in timing["authority_text"]
                     if current is not None and current.get(path) != words[path])

    def record(clause, day, includes, excludes, basis, url, quality="whole", member=False):
        if not includes:
            return
        require(all(not p or p in index.paths for p in (*includes, *excludes)), f"Invalid subject at {clause}")
        roots = tuple(f"{owner}/{p}" if p else owner for p in includes)
        excepted = tuple(f"{owner}/{p}" for p in excludes)
        rule = life.SourceRule(assessment.Authority(clause, day, roots, excepted, None, quality), basis, url)
        (members if member else direct).append(rule)

    for reading in timing["readings"]:
        if reading["outcome"][:2] != ["dated", "commencement"]:
            continue
        path, day = reading["clause"], reading["outcome"][2]
        included, excluded = tuple(reading["included"]), tuple(reading["excluded"])
        if path is None:
            clause, url = defaults[timing["maker"]]
            require(reading["authority"] == [clause, url], "Default rule differs")
            record(clause, day, included, excluded, "statutoryDefault", url)
            continue
        require(words[path] == timing["authority_text"][path], f"Authority text changed at {path}")
        key = owner, path
        if key in REFERRALS:
            deferred.append({"clause": path, "open": REFERRALS[key]})
        if path in changed:
            # Three original clauses took effect on assent before their
            # later omission. Section 13 of the Scottish Franchise Act
            # started the next day and its historical text was verified.
            historical = {("asp/2013/11", "section/70/1"), ("ukpga/2013/5", "section/6/2"),
                          ("ukpga/2013/9", "section/3/2")}
            if key not in historical and owner != FRANCHISE:
                deferred.append({"clause": path, "open": ["changed authority"]})
                continue
            require(owner == FRANCHISE or day == timing["assent"]["day"], "Historical commencement needs review")
        clause = f"{owner}/{path}"
        if included:
            record(clause, day, included, excluded, "historicalEnactedClause", original.url)
            _, _, resolved = source_scopes(owner, path, words[path], clauses, index)
            for leaf, roots in resolved.items():
                if set(roots) <= set(included):
                    record(f"{owner}/{leaf}", day, roots, excluded, "enactedListMember", original.url, member=True)
        for letter, roots, exceptions in special_members(owner, path, index):
            quality = "remainder" if key == ("ukpga/2013/24", "section/103/2") else "whole"
            record(clause, day, roots, exceptions, "reviewedScope", original.url, quality)
            if letter:
                member = f"{path}/{letter}"
                require(member in words and words[member] == timing["authority_text"][member], f"Missing limb {owner}/{member}")
                record(f"{owner}/{member}", day, roots, exceptions, "reviewedListMember", original.url, quality, True)
    return (tuple(dict.fromkeys(direct)), tuple(dict.fromkeys(members)), words, current,
            {"changed_clauses": changed if current is not None else None, "limitations": deferred})


def endings(owner, timing, words, current, previous):
    found = life.read_endings(timing, words, current)
    details = []
    boundaries = {}
    if owner == FRANCHISE:
        require(found and found[0]["path"] == f"{owner}/section/14", "Check the Scottish cessation clause")
        day = previous["scottish_assent_review"][owner]["cessation"]
        boundaries[owner] = life.Ending("onDay", day)
        details.append({"authority": f"{owner}/section/14", "target": owner, "ending": asdict(boundaries[owner])})
    elif owner == "ukpga/2013/27":
        require(words["section/7/4"] == current["section/7/4"] and
                "and subsection (5) of this section, are repealed at the end of 30 April 2016." in words["section/7/4"],
                "Check the planning expiry provision")
        path = f"{owner}/section/7/5"
        boundaries[path] = life.Ending("endsDay", "2016-04-30")
        details.append({"authority": f"{owner}/section/7/4", "target": path, "ending": asdict(boundaries[path])})
    elif owner == "ukpga/2013/10":
        require(len(found) == 2 and all(r["path"].startswith(f"{owner}/schedule/1/paragraph/1/") for r in found),
                "Check the licence expiry rules")
        details.append({"kind": "licenceExpiryOnly", "paths": [r["path"] for r in found]})
    else:
        require(not found, f"Check an additional statutory ending at {owner}")
    return boundaries, details
