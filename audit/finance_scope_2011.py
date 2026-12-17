"""Finance Act 2011 historical commencement, separate from application and amendment effects."""

import argparse
import json
import re
from collections import Counter
from dataclasses import asdict
from datetime import date
from pathlib import Path

from . import primary_lifecycle as life
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .investments_2011 import sunday_after
from .primary_cohort import appointment_sources
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import (
    TERRITORIES,
    Authority,
    authorities,
    index_variants,
    raw_effects,
    read_in,
)
from .provision_commencement import effect_record
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, OfficialSources, xml_url

ACT, BASIS = "ukpga/2011/11", "ukpga/1978/30"
ASSENT, FIRST, DATA = "2011-07-19", "2011-07-20", "2012-04-01"
SUNDAY = str(sunday_after(date.fromisoformat(ASSENT)))
OUTPUT = Path("results/2026-12-11/primary-2011/finance")
PINS = {
    "enacted": "78aefabaf25dda399c04f3b706b627fc9bc5ae8bd7d58da5e8daac49113042c3",
    FIRST: "631af2ed7761d67a026a3ec8527b59434eb3897de7ca4e528a9a7de62781acc9",
    DATA: "e7770736ae5649078d9351ccae770a5deafb9ad86583204029d6446d84864be4",
    BASIS: "a85013c75123b9614e52672e34866cba83d753982c0708c955f7e425b1fd2b33",
}
# Only the Act's own provisions. No date here is propagated into a target Act.
DEFAULT_SECTIONS = (
    1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 15, 17, 18, 21, 22, 23, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37,
    38, 39, 40, 41, 44, 45, 46, 47, 48, 50, 51, 52, 53, 55, 56, 57, 58, 59, 60, 61, 62, 64, 65, 66, 67, 69, 70,
    71, 72, 73, 74, 75, 76, 77, 78, 80, 81, 82, 83, 85, 86, 87, 90, 91, 92, 93,
)
RESERVED = {
    "deemedAmendment": (4, 13, 16, 19, 54, 63), "amendmentsOnly": (14, 20, 88),
    "deemedSectionOrSubsections": (24, 68, 79), "conditionalOmission": (29,),
    "appointedTaxPeriods": (49,), "otherOrdersAndElection": (89,),
}
EXCEPTIONS = {
    3: (31,), 14: (17,), 16: (58, 59), 19: (16, 18, 20, 22, 25),
    21: (3, 6), 24: (2,), 25: (17, 18),
}
ORDERS = {
    "uksi/2011/2459": (42, 6, "2011-10-12", "2011-10-13",
                       "5fe68dd3d053ec7f83312945da12b0864833a6f20f2bf6f1dc0cc608f3906c51"),
    "uksi/2011/2280": (43, 12, "2011-09-14", "2011-09-15",
                       "dfa4f5b1f36d0c00d2ccd384a9b8d7d9bcaf6e3c38c58a7ca7c04e3a55e0efe7"),
}
CUE = re.compile(r"\b(?:came|comes?|coming|brought|enters?|entered) into (?:force|effect|operation)\b"
                 r"|\bcommenc\w+\b", re.IGNORECASE)


def excepted(n):
    return tuple(f"schedule/{n}/paragraph/{p}" for p in EXCEPTIONS.get(n, ()))


def partition():
    out = {}
    groups = {**RESERVED, "default": DEFAULT_SECTIONS, "firstSunday": (84,), "order": (42, 43)}
    for reason, numbers in groups.items():
        for n in numbers:
            key = f"section/{n}"
            require(1 <= n <= 93 and key not in out, f"Overlapping or invalid section {n}")
            out[key] = reason
    for n in range(1, 27):
        out[f"schedule/{n}"] = "dataPowers" if n == 23 else "default"
    require(len(out) == 119, "Review missing Finance Act provisions")
    return out


def root_of(path):
    return "/".join(path.split("/")[:2])


def classify(path, table):
    name = table[root_of(path)]
    if path.startswith("schedule/") and any(life.overlapping(path, p) for p in excepted(int(path.split("/")[1]))):
        return "scheduleException"
    return name


def original_words(doc, index):
    require(doc.digest == PINS["enacted"] and doc.url == xml_url(ACT, "enacted"), "Original Act changed")
    actual = provisions(doc)
    require(actual.paths == index.paths and actual.parts == index.parts
            and all(p in index.paths for n in EXCEPTIONS for p in excepted(n)), "Wrong Finance Act index")
    require([e.get("Date") for e in doc.root.iter(META + "EnactmentDate")] == [ASSENT]
            and printed_date(text(next(doc.root.iter(LEG + "DateOfEnactment")))) == (ASSENT,), "Check assent")
    return {p: " ".join(v) for p, v in source_words(doc, ACT).items()}


def host_checks(w, table):
    require(set(map(root_of, w)) == set(table), "Host inventory changed")
    require(w["section/84/4"] ==
            "This section comes into force on the first Sunday after the day on which this Act is passed."
            and SUNDAY == "2011-07-24", "Review the Sunday appointment")
    require(w["schedule/23/paragraph/65/1"] == "This Schedule—" and
            w["schedule/23/paragraph/65/1/a"] == "comes into force on 1 April 2012, and"
            and w["schedule/23/paragraph/65/1/b"].endswith("subject to paragraph 3(2).")
            and "before 1 April 2012" in w["schedule/23/paragraph/65/2"], "Review the data powers and saving")
    require(w["schedule/5/paragraph/7/2/e"] == "section 29 of this Act."
            and "6 December 2010" in w["section/29/3"]
            and "on or after the commencement date" in w["schedule/5/paragraph/7/3"]
            and "before the commencement date" in w["schedule/5/paragraph/7/4"]
            and w["schedule/5/paragraph/6/3"].endswith("the day on which this Act is passed."),
            "Check the conditional omission of s.29")
    require(all("at 6 pm on 23 March 2011" in w[k] for k in ("section/16/2", "section/19/7"))
            and "Subsections (2) and (3) are treated" in w["section/79/6"]
            and "accounting periods beginning on or after such day" in w["section/49/6"]
            and "The amendments made by this section come into force" in w["section/88/9"]
            and "immediately after the coming into force of the first order" in w["section/89/1"],
            "Check times, deeming and amendment-only dates")
    require("tax year 2011-12" in w["section/42/7"] and "2007-08 or an earlier tax year" in w["section/42/8"]
            and "expenditure incurred on or after 1 April 2011" in w["section/43/13"]
            and all("periods of account ending on or after 1 January 2011" in w[f"schedule/19/paragraph/{n}"]
                    for n in ("4/8", "5/4")), "Check application thresholds")
    cues = {k: v for k, v in w.items() if CUE.search(v)}
    retained = {k for k in cues if classify(k, table) == "default"}
    require(len(cues) == 60 and len(retained) == 38 and {k for k in retained if "into force" in cues[k].lower()} ==
            {"schedule/13/paragraph/31"} and w["schedule/13/paragraph/31"] ==
            "The amendments made by this Schedule come into force on the day on which this Act is passed.",
            "Review commencement words before applying defaults")
    return cues


def basis(sources):
    doc = sources.document(BASIS, ASSENT)
    w = source_words(doc, BASIS)
    require(doc.digest == PINS[BASIS] and w["section/4"] == ("An Act or provision of an Act comes into force—",)
            and w["section/4/b"] ==
            ("where no provision is made for its coming into force, at the beginning of the day on which the Act receives the Royal Assent.",)
            and "to any Act passed after" in w["section/22/1"][0] and "1st January 1979" in w["section/26"][0],
            "Recheck the Interpretation Act default")
    return doc.url


def check_feeds(sources):
    feed = feed_for(sources, ACT)
    require(feed["complete"] and feed["unique_entries"] == 417, "Incomplete or changed Act feed")
    records = [effect_record(x, AS_OF) for *_, x in raw_effects(sources, feed)]
    require(len(records) == 417 and all(e["affected_act"] == ACT for e in records), "Unexpected effects")
    own, = [e for e in records if e["affecting_act"] == ACT]
    require(own["type"] == "omitted" and own["affected_path"] == ACT + "/section/29"
            and own["affecting_label"] == "Sch. 5 para. 7(2)(e)"
            and own["stages"][0]["attributes"]["OtherQualification"] == "Sch. 5 para. 7(3)(4)",
            "Check s.29 and its qualifying terms")
    require(sum(e["affecting_act"] == "uksi/2011/3015" for e in records) == 36,
            "Recheck the bank levy amendments")
    starts = {}
    for e in records:
        if e["type"] != "coming into force":
            continue
        st, = e["stages"]
        item = e["affecting_act"]
        require(item not in starts and e["affecting_path"] == item + "/article/2", "Review commencement links")
        if item == "uksi/2011/2934":
            require(st["attributes"].get("OtherQualification") == "for the purposes of the amendments made by that section",
                    "Review the s.88 amendment-only appointment")
        else:
            require(not st["additional_scope"], "Check the appointment scope")
        starts[item] = [e["affected_path"], st["day"], st["qualification"]]
    require(starts == {**{k: [f"{ACT}/section/{n}", day, "whole"] for k, (n, _, _, day, _) in ORDERS.items()},
                       "uksi/2011/2934": [ACT + "/section/88", "2011-12-30", "qualified"]},
            "Unexpected appointment or qualification")
    return starts


def variants(doc):
    records, _ = index_variants(doc.root, ACT, "")
    rows = [(p.removeprefix(ACT + "/"), variant) for p, _, _, variant, _ in records]
    require(len(rows) == len(dict(rows)), "Unexpected duplicate addresses")
    return dict(rows)


def historical(original, table, sources):
    early, later = (sources.document(ACT, d) for d in (FIRST, DATA))
    for day, doc in ((FIRST, early), (DATA, later)):
        require(doc.url == xml_url(ACT, day) and doc.digest == PINS[day], "Review historical edition")
    groups = {p.get("id").replace("-", "/"): g for g in early.root.iter(LEG + "P1group")
              for p in g.findall(LEG + "P1") if p.get("id", "").startswith("section-")}
    groups.update({n.get("id").replace("-", "/"): n for n in early.root.iter(LEG + "Schedule") if n.get("id")})
    departures = {k: g.get("RestrictStartDate") for k, g in groups.items() if g.get("RestrictStartDate") != ASSENT}
    require(set(groups) == set(table) and departures == {
        "section/24": "2011-03-31", "section/42": "2011-10-13", "section/43": "2011-09-15",
        "section/68": "2011-04-06", "section/79": "2011-04-01", "section/84": SUNDAY,
        "schedule/19": "2011-12-14", "schedule/23": DATA,
    }, "Review departures from the assent day")
    # The July selection contains later bank-levy text. Never read an earlier display
    # by discarding a parent's date restriction. Preserve the affected exclusions.
    schedules, = early.root.iter(LEG + "Schedules")
    changed = {n.get("id").replace("-", "/") for n in groups["schedule/19"].iter(LEG + "P1")
               if n.get("RestrictStartDate") == "2011-12-14"}
    require(early.root.get("RestrictEndDate") == SUNDAY and schedules.get("RestrictStartDate") == "2011-12-14"
            and changed == set(excepted(19)) and any("2011/3015" in text(n)
            for n in early.root.iter(LEG + "Commentary")), "Review the early schedules wrapper")
    original_paths, first, last = variants(original), variants(early), variants(later)
    missing = {f"schedule/19/paragraph/{base}/{letter}" for base in ("16/3", "18/11", "20/11", "22/3", "25/4")
               for letter in "abcd"}
    require(len(original_paths) == 3960 and first.keys() == last.keys() == original_paths.keys() - missing
            and all(classify(p, table) == "scheduleException" for p in missing), "Review address differences")
    for path, variant in last.items():
        name = classify(path, table)
        if name in {"default", "firstSunday", "dataPowers", "order"}:
            require(all(read_in(variant, DATA, t) == "displayedWording" for t in TERRITORIES),
                    f"Review April publication at {path}")
            if name == "default" and path.startswith("section/"):
                require(all(read_in(first[path], FIRST, t) == "displayedWording" for t in TERRITORIES),
                        f"Review July section publication at {path}")
    return {"early_root_starts_other_than_assent": departures,
            "early_schedules_wrapper_start": schedules.get("RestrictStartDate"),
            "early_edition_end": early.root.get("RestrictEndDate"), "absent_original_addresses": sorted(missing)}


def whole(clause, day, path, exclusions=()):
    return Authority(clause, day, (f"{ACT}/{path}",), tuple(f"{ACT}/{p}" for p in exclusions), None, "whole")


def direct(table, original_url, rule_url):
    result = []
    for path, kind in table.items():
        if kind == "default":
            exclusions = excepted(int(path.split("/")[1])) if path.startswith("schedule/") else ()
            result.append(life.SourceRule(whole(BASIS + "/section/4/b", ASSENT, path, exclusions),
                                          "statutoryDefaultFinance2011", rule_url))
    for path, clause, day in (("section/84", "section/84/4", SUNDAY),
                              ("schedule/23", "schedule/23/paragraph/65/1/a", DATA)):
        result.append(life.SourceRule(whole(f"{ACT}/{clause}", day, path), "expressFinance2011", original_url))
    return tuple(result)


def review(original, index, sources):
    w = original_words(original, index)
    table = partition()
    cues = host_checks(w, table)
    result = direct(table, original.url, basis(sources))
    return result, {"act": ACT, "assent": ASSENT, "published_starts": check_feeds(sources),
                    "historical": historical(original, table, sources), "root_decisions": table,
                    "exceptions": [p for n in EXCEPTIONS for p in excepted(n)], "timing_phrases": cues,
                    "application_and_savings": {k: w[k] for k in (
                        "section/29/3", "section/29/4", "section/42/7", "section/42/8", "section/43/13", "section/49/6",
                        "schedule/5/paragraph/7/2/e", "schedule/5/paragraph/7/3", "schedule/5/paragraph/7/4",
                        "schedule/19/paragraph/4/8", "schedule/19/paragraph/5/4",
                        "schedule/23/paragraph/65/1/b", "schedule/23/paragraph/65/2")}}


def rules(original, index, sources) -> tuple[life.SourceRule, ...]:
    return review(original, index, sources)[0]


def check_order(order, words, sources):
    item = order["item"]
    n, sub, made, appointed, sha = ORDERS[item]
    capture = sources.document(item, "made")
    require(capture.digest == sha and capture.url == xml_url(item, "made")
            and order["order_xml"] == order["appointment_edition"] == reference(capture)
            and order["parent"] == ACT and order["made"] == made and order["enabling_acts"] == [ACT],
            "Recheck the order identity")
    preamble, acts = enabling_sources(capture)
    require(acts == [ACT] and preamble == "The Treasury make the following Order in exercise of the power "
            f"conferred by section {n}({sub}) of the Finance Act 2011."
            and words[f"section/{n}/{sub}"] == "This section comes into force on such day as the Treasury may by order appoint.",
            "Review Treasury power")
    require([e.get("Date") for e in capture.root.iter(META + "Made")] == [made] ==
            [e.get("Date") for e in capture.root.iter(LEG + "DateSigned")]
            and [printed_date(text(e)) for e in capture.root.iter(LEG + "MadeDate")] == [(made,)]
            and made < appointed, "Check making date")
    clauses = source_words(capture, item)
    sentence, = clauses["article/2"]
    require(set(clauses) == {"article/1", "article/2"} and printed_date(sentence) == (appointed,)
            and f"is the day appointed for the coming into force of section {n} of the Finance Act 2011" in sentence,
            "Review appointed subject and day")
    return whole(f"{item}/article/2", appointed, f"section/{n}"), reference(capture)


def supplemental(owner, orders, index, sources):
    if owner != ACT:
        return ()
    result = []
    for order in orders:
        item = order["item"]
        feed = order.get("order_change_feed") or {}
        if (item not in ORDERS or order.get("status") != "read"
                or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") != [] or not feed.get("complete")
                or not feed.get("pages") or feed.get("unique_entries") != 0):
            continue
        require(feed["path"] == f"/changes/affected/{item}/data.feed" and feed == feed_for(sources, item),
                "Check later effects on the Treasury order")
        words = original_words(sources.document(ACT, "enacted"), index)
        result.append(check_order(order, words, sources))
    return tuple(result)


def verify(sources):
    doc = sources.document(ACT, "enacted")
    index = provisions(doc)
    direct_rules, result = review(doc, index, sources)
    captures = {k: reference(sources.document(k, "made")) for k in ORDERS}
    controls = {k: feed_for(sources, k) for k in ORDERS}
    orders = appointment_sources(ACT, doc, set(ORDERS), captures, controls, sources, index, {})
    pairs = supplemental(ACT, orders, index, sources)
    row = {"act": ACT, "readings": [], "whole_act_appointments": []}
    generic = authorities(row, orders, index, sources)
    require(len(pairs) == 2 and all(generic[a.clause] == [(a, ref)] for a, ref in pairs)
            and len(generic) == 2, "Generic and independently read orders differ")
    combined = direct_rules + tuple(life.SourceRule(a, "order", ref["url"]) for a, ref in pairs)
    by_root = life.path_index(combined)
    table = partition()
    counts = Counter()
    for path in variants(doc):
        status = classify(path, table)
        ids = by_root[f"{ACT}/{root_of(path)}"]
        for territory in TERRITORIES:
            hits = [i for i in ids if life.scope_covers(combined[i].authority, f"{ACT}/{path}", territory)]
            require(len(hits) == int(status in {"default", "order", "firstSunday", "dataPowers"}),
                    f"Unexpected coverage at {path}")
        counts[status] += 1
    require(len(direct_rules) == 102 and all(counts[k] == v for k, v in
            {"default": 3133, "order": 31, "firstSunday": 7, "dataPowers": 404}.items()), "Review address counts")
    result.update(address_counts=dict(counts), direct_rules=[asdict(r) for r in direct_rules],
                  orders=[asdict(a) for a, _ in pairs], order_controls=controls,
                  official_source_hashes=dict(sorted(sources.used.items())), reader_sha256=digest(Path(__file__)))
    return json.loads(json.dumps(result))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(OfficialSources(CACHE / "official", offline=True))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "Finance Act replay differs")
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "sources.json", receipt)
    print(receipt["address_counts"])
