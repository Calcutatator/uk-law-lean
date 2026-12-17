"""Reviewed Finance Act 2012 defaults, kept distinct from tax periods and other timing rules."""

import argparse
import json
import re
from collections import Counter
from pathlib import Path

from . import primary_lifecycle as life
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import (
    TERRITORIES,
    Authority,
    index_variants,
    raw_effects,
    read_in,
)
from .provision_commencement import effect_record
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, OfficialSources, xml_url

ACT, BASIS, ASSENT = "ukpga/2012/14", "ukpga/1978/30", "2012-07-17"
OUTPUT = Path("results/2026-12-11/primary-2012/finance")
PINS = {
    "original": "74d49ea267bf22dd02e1dbe968d5c2782a750094e7a1236800f376ea49a503ed",
    "assent": "04448b65191db261aba013e57ad8ada63d89b9da016bfdcaa09225a8b7aa3cd1",
    "basis": "384b32409d8f00f977859f0b1c90acd572604a04a9fffa7f9a0a0f6d198bca0b",
}

# The lists are positive reviewed scopes for this fixed edition. An unfamiliar
# root or changed source must be reviewed before it can enter any default.
SCOPES = {
    "general": (8, 19, 20, 21, 31, 36, 38, 42, 44, 45, 47, 48, 183, 187, 190, 191, 194, 197, 198, 202,
                203, 204, 209, 214, 215, 217, 219, 220, 221, 225, 226, 228, 229),
    "taxYearOrTransaction": (1, 2, 3, 4, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 22, 23, 24, 25, 32, 33,
                             34, 35, 37, 41, 46, 53, 181, 188, 189, 192, 193, 195, 199, 200, 201, 205, 208,
                             212, 213, 216, 222),
    "accountingPeriods148": tuple(range(55, 149)),
    "accountingPeriods178": tuple(range(150, 179)),
    "straddlingPeriods": (149, 179),
}
SCHEDULES = {
    "taxAndAmendmentSchedule": (1, 2, 3, 4, 5, 6, 9, 11, 12, 13, 21, 23, 25, 27, 28, 29, 30, 31, 33, 35, 37),
    "partTwoTransition": (16, 17),
    "partThreeTransition": (18, 19),
    "machineGamesWithExceptions": (24,),
}
RESERVED_SECTIONS = {
    "deemedOrRetrospective": (5, 18, 50, 52, 54, 182, 185, 186, 206, 210, 224),
    "dependentOnSpecifiedDay": (26, 27, 28, 29, 30),
    "introducesReservedSchedule": (39, 40, 43, 49, 51, 180, 184, 196, 207, 211, 227),
    "treatyOrAppointment": (218, 223),
}
RESERVED_SCHEDULES = {
    "delegatedOrMixed": (7, 8, 14, 22, 32, 38, 39),
    "datedDeemedOrMixed": (10, 15, 20, 26, 34),
    "treaty": (36,),
}
# Paragraph 25 is marked prospective at assent. Paragraphs 28 and 37 refer
# to other Acts' commencement. Paragraph 66 includes a separate deemed start.
EXCEPTIONS = tuple(f"schedule/24/paragraph/{n}" for n in (25, 28, 37, 66))
CUE = re.compile(r"\b(?:came|comes?|coming|brought|enters?|entered) into (?:force|effect|operation)\b"
                 r"|\bcommenc\w+\b", re.IGNORECASE)


def scope_table():
    table = {}
    for kind, last, allowed, reserved in (("section", 229, SCOPES, RESERVED_SECTIONS),
                                          ("schedule", 39, SCHEDULES, RESERVED_SCHEDULES)):
        for accepted, groups in ((True, allowed), (False, reserved)):
            for name, numbers in groups.items():
                for n in numbers:
                    key = f"{kind}/{n}"
                    require(1 <= n <= last and key not in table, f"Overlapping or invalid scope {key}")
                    table[key] = (accepted, name)
    require(len(table) == 268, "Finance scope partition incomplete")
    return table


def root_of(path):
    return "/".join(path.split("/")[:2])


def selected(table, path):
    return table.get(root_of(path), (False,))[0] and not any(life.overlapping(path, p) for p in EXCEPTIONS)


def check_basis(sources, defaults):
    clause, url = defaults["parliamentAct"]
    require(clause == BASIS + "/section/4/b" and url == xml_url(BASIS + "/section/4", str(AS_OF)),
            "Wrong Interpretation Act basis")
    historic = sources.document(BASIS, ASSENT)
    terms = source_words(historic, BASIS)
    current = source_words(sources.read(url), BASIS)
    require(historic.digest == PINS["basis"] and terms["section/4"] == ("An Act or provision of an Act comes into force—",)
            and terms["section/4/b"] == current["section/4/b"] ==
            ("where no provision is made for its coming into force, at the beginning of the day on which the Act receives the Royal Assent.",)
            and "any Act passed after" in terms["section/22/1"][0] and "1st January 1979" in terms["section/26"][0],
            "Recheck the default rule and its temporal extent")
    return clause, url


def check_clauses(words, table):
    require(set(map(root_of, words)) == set(table), "Unexpected host provision inventory")
    for clause, exception in (("section/148/1", 149), ("section/178", 179)):
        require(words[clause] == f"The provisions of this Part (other than section {exception}) have effect in "
                "relation to accounting periods of companies beginning on or after 1 January 2013.",
                "Check the accounting-period rule")
    require("Schedule 17 in relation to times before that date" in words["section/148/2"]
            and all("end instead on 31 December 2012" in words[f"section/{n}/1"] for n in (149, 179))
            and "for the tax year 2013-14" in words["section/1/6"]
            and "playing of machine games on or after 1 February 2013" in words["schedule/24/paragraph/66/2"]
            and "Schedule 36 comes into force" in words["section/218/2"]
            and "Treasury may by order appoint" in words["section/223/2"], "Check application or delegated scope")
    # These three cross-references describe transitions. None appoints a day.
    transitional = {"section/147", "section/177", "schedule/17/paragraph/37/1"}
    cues = {k: t for k, t in words.items() if CUE.search(t)}
    require(len(cues) == 57 and {k for k in cues if selected(table, k)} == transitional
            and all("in connection with the coming into force" in words[k] for k in transitional),
            "Review host commencement words")
    return cues


def historical_guard(doc, index, table):
    require(doc.digest == PINS["assent"] and doc.url == xml_url(ACT, ASSENT), "Assent-day edition changed")
    groups = {p.get("id").replace("-", "/"): g for g in doc.root.iter(LEG + "P1group")
              for p in g.findall(LEG + "P1") if p.get("id", "").startswith("section-")}
    groups.update({n.get("id").replace("-", "/"): n for n in doc.root.iter(LEG + "Schedule") if n.get("id")})
    require(set(groups) == set(table), "Historical root inventory differs")
    for key, (include, _) in table.items():
        group = groups[key]
        if include:
            require(group.get("RestrictStartDate") == ASSENT and not group.get("Status") and key in index.paths,
                    f"Review the historical start at {key}")
    entries, _ = index_variants(doc.root, ACT, "")
    entries = list(entries)
    paths = [path.removeprefix(ACT + "/") for path, *_ in entries]
    duplicates = {k: v for k, v in Counter(paths).items() if v > 1}
    require(len(set(paths)) == 6435 and duplicates == {f"schedule/32/paragraph/21/{k}": 2 for k in "ab"}
            and not any(selected(table, p) for p in duplicates), "Historical addresses changed")
    matched = Counter()
    for path, (_, _, _, variant, _) in zip(paths, entries, strict=True):
        if selected(table, path):
            require(all(read_in(variant, ASSENT, t) == "displayedWording" for t in TERRITORIES),
                    f"Non-ordinary assent edition at {path}")
            matched[table[root_of(path)][1]] += 1
    require(sum(matched.values()) == 4450, "Review the bounded Finance Act defaults")
    return dict(matched), set(paths)


def publisher_guard(sources, table):
    feed = feed_for(sources, ACT)
    require(feed["complete"] and feed["unique_entries"] == 359, "Incomplete or changed Finance Act feed")
    records = [effect_record(x, AS_OF) for *_, x in raw_effects(sources, feed)]
    schedules = Counter()
    for record in records:
        require(record["affected_act"] == ACT, "Different affected Act")
        if record["type"] != "coming into force":
            continue
        label = re.match(r"Sch\. (\d+) para\.", record["affected_label"])
        require(label and not selected(table, "schedule/" + label[1]), "Possible contrary commencement")
        schedules[label[1]] += 1
    require(schedules == {"7": 4, "8": 3, "22": 17, "26": 2, "38": 58}, "Changed commencement inventory")
    return dict(schedules)


def review(original, index, sources, defaults):
    require(original.digest == PINS["original"] and original.url == xml_url(ACT, "enacted"), "Original Act changed")
    assent, = [e.get("Date") for e in original.root.iter(META + "EnactmentDate")]
    require(assent == ASSENT and printed_date(text(next(original.root.iter(LEG + "DateOfEnactment")))) == (ASSENT,),
            "Assent discrepancy")
    clause, url = check_basis(sources, defaults)
    table = scope_table()
    actual = provisions(original)
    require(index.paths == actual.paths and index.parts == actual.parts and set(EXCEPTIONS) <= set(index.paths)
            and all(index.parts[f"part/{part}"] == tuple(f"section/{n}" for n in numbers)
                    for part, numbers in ((2, range(55, 150)), (3, range(150, 180)))), "Part boundaries changed")
    words = {p: " ".join(v) for p, v in source_words(original, ACT).items()}
    cues = check_clauses(words, table)
    historical = sources.document(ACT, ASSENT)
    counts, addresses = historical_guard(historical, index, table)
    enacted, _ = index_variants(original.root, ACT, "")
    require({p.removeprefix(ACT + "/") for p, *_ in enacted} == addresses, "Original and assent inventories differ")
    starts = publisher_guard(sources, table)
    rules = []
    for key, (include, name) in table.items():
        if include:
            excludes = tuple(f"{ACT}/{p}" for p in EXCEPTIONS) if key == "schedule/24" else ()
            a = Authority(clause, ASSENT, (f"{ACT}/{key}",), excludes, None, "whole")
            rules.append(life.SourceRule(a, "statutoryDefaultFinance2012_" + name, url))
    return tuple(rules), {"act": ACT, "assent": assent, "default_authority": clause, "paths_by_group": counts,
                          "included": {k: v for k, (ok, v) in table.items() if ok}, "except": list(EXCEPTIONS),
                          "reserved": {k: v for k, (ok, v) in table.items() if not ok},
                          "host_timing_phrases": cues, "published_starts_by_schedule": starts,
                          "application_examples": {k: words[k] for k in ("section/1/6", "section/148/1", "section/148/2",
                              "section/149/1", "section/178", "section/179/1", "schedule/24/paragraph/66/2")}}


def defaults(owner, original, index, sources, defaults) -> tuple[life.SourceRule, ...]:
    if owner != ACT:
        return ()
    return review(original, index, sources, defaults)[0]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    doc = sources.document(ACT, "enacted")
    authority = {"parliamentAct": (BASIS + "/section/4/b", xml_url(BASIS + "/section/4", str(AS_OF)))}
    rules, result = review(doc, provisions(doc), sources, authority)
    result["official_source_hashes"] = dict(sorted(sources.used.items()))
    result["reader_sha256"] = digest(Path("audit/finance_scope_2012.py"))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Finance audit replay differs")
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "sources.json", result)
    print(f"{len(rules)} bounded rules, {sum(result['paths_by_group'].values())} original addresses.")


if __name__ == "__main__":
    main()

