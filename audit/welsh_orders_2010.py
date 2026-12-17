"""Reconcile the 2010 Welsh Measures' incoming appointments with both original languages."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from copy import deepcopy
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010 as originals
from . import welsh_timing_2010 as direct
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort import appointment_sources, authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

OUTPUT = originals.ROOT / "welsh-orders"
MEASURES = originals.OUTPUT / "sources.json"
PRINTS = CACHE / "primary-cohorts/2010/welsh-orders"
AMENDED, SOCIAL, LEVY, WEST = "wsi/2010/2582", "wsi/2011/849", "wsi/2011/2802", "wsi/2012/191"
AMENDING = "wsi/2011/577"
PRINT_CHECKS = {
    AMENDED: (7, "erthyglau 3, 4 a 5", "Subject to articles 3, 4 and 5,"),
    SOCIAL: (5, "DARPARIAETHAU MESUR CODI FFIOEDD", "PROVISONS OF THE SOCIAL CARE"),
    LEVY: (2, "Transitional and Saving Provisions)", "Transitional and Saving Povisions) Order 2011."),
    WEST: (5, "(a) Sir Gaerfyrddin;", "(a) Carmarthen;"),
}
COUNTY = "ukpga/1972/70/schedule/4"
EXTRA = [(AMENDED, str(AS_OF)), (AMENDING, "made"), (AMENDING, "made/welsh"),
         ("wsi/2017/113", "made"), ("uksi/2024/148", "made"), (COUNTY, "2012-03-31")]
PINS = {
    MEASURES: "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2",
}
CAPTURE_SHA = "136de9a634930ef9a41cba27ed4779d398c74d2ac526cab67c55cd8b5a1b9b98"
DEPENDENCIES = set(originals.DEPENDENCIES) | set(PINS) | set(map(Path, (
    "audit/welsh_orders_2010.py", "audit/welsh_timing_2010.py", "audit/local_act_prints.py",
    "audit/primary_cohort.py", "audit/commencement_catalogue.py", "audit/remote_gambling_2014.py",
    "audit/primary_scope.py", "audit/provision_assessment.py", "audit/clml_bulk.py",
    "UKLaw/Legislation/WelshOrders2010.lean", "UKLaw/Legislation/WelshTiming2010.lean",
    "UKLaw/Legislation/RemunerationBoard2010.lean", "UKLaw/Interpretation/Periods.lean",
)))
# Parent, order, and the precise articles from which to read the clocks.
PLAN = {
    "wsi/2010/1699": (1, {"2/2": "firstAreas"}),
    AMENDED: (1, {"2": "childCare"}),
    "wsi/2010/2994": (1, {"2": "childPoverty"}),
    WEST: (1, {"2/2": "regulationRemainder", "3/2": "cardiffVale", "4/2": "west", "5/2": "section12"}),
    "wsi/2012/2453": (1, {"2": "playAssessment"}),
    "wsi/2013/18": (1, {"2/1": "swanseaArea"}),
    "wsi/2013/1830": (1, {"2/1": "julyRemainder", "3/1": "julyAreas"}),
    "wsi/2014/373": (1, {"2/1": "lastAreas"}),
    "wsi/2014/1606": (1, {"2/1": "guidance", "2/2": "playDuty"}),
    "wsi/2025/1193": (1, {"2": "interpretation"}),
    SOCIAL: (2, {"2": "charges"}),
    LEVY: (3, {"2/1": "levyPowers", "2/2": "levyRemainder"}),
    "wsi/2011/2842": (5, {"2": "carerEarly", "3": "carerLater"}),
    "wsi/2011/3046": (7, {"2": "advocates", "3": "informal", "4": "schemes"}),
    "wsi/2012/1397": (7, {"2": "care"}),
    "wsi/2012/2411": (7, {"2": "primaryCare"}),
    "wsi/2011/476": (8, {"2": "waste"}),
}
POWERS = {
    1: ("75/3", "75(3)", "71", "a county council or a county borough council in Wales"),
    2: ("18/3", "18(3)", "1/1", "A local authority in Wales"),
    3: ("18/2", "18", "18/2", "Welsh Ministers"),
    5: ("11", "11", "2/3/a", "Local Health Board established under section 11 of the National Health Service (Wales) Act"),
    7: ("55/3", "55(3)", "13/1/c", "a local authority in Wales"),
    8: ("21/1", "21(1)", "17/1", "a county or county borough council in Wales"),
}
CY_MONTHS = ("Ionawr", "Chwefror", "Mawrth", "Ebrill", "Mai", "Mehefin", "Gorffennaf",
             "Awst", "Medi", "Hydref", "Tachwedd", "Rhagfyr")
NEXT = {"regulationRemainder", "carerEarly", "julyRemainder"}
LOCAL = {"firstAreas", "cardiffVale", "west", "swanseaArea", "julyAreas", "lastAreas"}
MENTAL = {
    "advocates": (31, 32, 34, 35, 37, 39, 40, 44, "53/1", 54, "schedule/1", "schedule/2"),
    "informal": (31, 33, 34, 36, 38, 39, 40, "53/1", 54, "schedule/1", "schedule/2"),
    "schemes": (1, 2, 4, 5, 11, 43, 45),
    "care": (*range(12, 31), 41, 42, 43, 46, 47),
    "primaryCare": (3, 6, 7, 8, 9, 10, 17, 18, 41, 42, 43, 47, 48),
}
MENTAL_PARTIAL = {
    "advocates": {31, 34, 39, 40, "53/1", 54, "schedule/1", "schedule/2"},
    "schemes": {43}, "care": {17, 18, 41, 42, 43, 47},
}
MENTAL_REST = {
    "advocates": {32}, "informal": {31, 33, 34, 39, 40, "53/1", 54, "schedule/1", "schedule/2"},
    "schemes": {45}, "care": {15, 16, 23, 26, 29, 46}, "primaryCare": {7, 17, 18, 41, 42, 43, 47},
}


def capture(sources):
    def ref(item, version):
        doc = sources.document(item, version)
        return {"url": doc.url, "sha256": doc.digest}

    state = {}
    for item in sorted(PLAN):
        state[item] = {"original": ref(item, "made"), "original_cy": ref(item, "made/welsh"),
                       "changes": feed_for(sources, item)}
        require(state[item]["changes"]["complete"], f"Missing change controls for {item}")
    docs = [ref(*key) for key in EXTRA]
    prints = {}
    for item in PRINT_CHECKS:
        doc = sources.document(item, "made")
        alt, = doc.root.iter(META + "Alternative")
        url = alt.get("URI", "").replace("http:", "https:")
        file = PRINTS / url.rsplit("/", 1)[1]
        listing = sources.read(f"{TNA}/{item}/resources")
        if not sources.offline:
            download_pdf(url, file, sources)
        prints[item] = {"url": url, "sha256": digest(file), "resources": {"url": listing.url, "sha256": listing.digest}}
    return {"orders": state, "additional": docs, "prints": prints}


def validate_capture(state):
    stamp = sha256(json.dumps(state, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()
    require(stamp == CAPTURE_SHA, f"Check Welsh order receipts {stamp}")


def check_changes(order, state, sources):
    item = order["item"]
    feed = state["orders"][item]["changes"]
    require(order["order_change_feed"] == feed == feed_for(sources, item) and feed["complete"],
            f"Missing or changed order control at {item}")
    history = changes(sources, feed, item)
    if item != AMENDED:
        require(order["authority_status"] == "noLaterOrderEffectRecorded" and not history
                and not order["later_order_effects"], f"Review later changes at {item}")
        return []
    require(order["authority_status"] == "laterOrderEffectsNeedReview", "Review status of amended order")
    later = [e for e in history if e["type"] != "coming into force"]
    require(len(history) == 27 and len(later) == 4 and later == order["later_order_effects"]
            and all(e["affecting_act"] == AMENDED for e in history if e not in later),
            "Check scope of order changes")
    expected = {
        ("art. 5", AMENDING, "inserted", "2011-03-04"), ("Sch. 4", AMENDING, "inserted", "2011-03-04"),
        ("Sch. 4 para. 2", "wsi/2017/113", "revoked", "2017-03-13"),
        ("Sch. 4 para. 24", "uksi/2024/148", "revoked", "2024-04-01"),
    }
    require({(e["affected_label"], e["affecting_act"], e["type"], e["stages"][0]["day"]) for e in later} == expected
            and all(len(e["stages"]) == 1 and e["attributes"]["Applied"] == "true"
                    and e["attributes"]["WelshApplied"] == "false" for e in later), "Check four amendments")
    revised, insert, insert_cy, revoke2, revoke24 = [pinned(sources, x) for x in state["additional"][:5]]
    before = source_words(pinned(sources, order["original"]), item)
    after = source_words(revised, item)
    require(before["article/2"] == after["article/2"] and "articles 3, 4 and 5" in before["article/2"][0]
            and "article/5" not in before and "comes into force on 1 April 2011" in after["article/5"][0]
            and ["".join(w.split()) for w in before["schedule/1"]] == ["".join(w.split()) for w in after["schedule/1"]],
            "Recheck the appointment and table")
    for doc, day, date_text in [(insert, "4 March 2011", "1 April 2011"), (insert_cy, "4 Mawrth 2011", "1 Ebrill 2011")]:
        art = doc.root.find(".//*[@id='article-2']")
        require(day in text(art) and date_text in text(art) and "4" in text(art)
                and [m.get("Date") for m in doc.root.iter(META + "Made")] == ["2011-03-01"],
                "Review inserted article and Schedule")
    for doc, schedule, label in ((revoke2, 4, "Paragraph 2 of Schedule 4 to the Order"),
                                 (revoke24, 3, "Paragraph 24 of Schedule 4.")):
        table = doc.root.find(f".//*[@id='schedule-{schedule}']")
        cells, = [[text(c) for c in tr] for tr in table.iter() if tr.tag.endswith("}tr") and "2010/2582" in text(tr)]
        require(cells[-1] == label, "Check the limited revocations")
    return [{"id": e["id"], "target": e["affected_label"], "act": e["affecting_act"],
             "authority": e["affecting_label"], "type": e["type"], "stage": e["stages"][0]["attributes"]} for e in later]


def s(*values):
    return [f"section/{n}" for n in values]


def p(*values):
    return [f"schedule/1/paragraph/{n}" for n in values]


def clock(stage, made, en, cy):
    if stage in NEXT:
        require("day after the day on which this Order is made" in en and (
            "drannoeth" in cy or "diwrnod ar ôl" in cy),
                f"Check relative date at {stage}")
        return str(date.fromisoformat(made) + timedelta(days=1))
    day, = printed_date(en)
    d = date.fromisoformat(day)
    require(f"{d.day} {CY_MONTHS[d.month-1]} {d.year}" in cy and day >= made, f"Check bilingual day at {stage}")
    return day


def children(words, base):
    level = base.count("/") + 1
    return [(k, v[0]) for k, v in words.items() if k.startswith(base + "/") and k.count("/") == level]


def named_targets(lines):
    paths = []
    for _, line in lines:
        match = re.match(r"(Adran|Section|Atodlen|Schedule) (\d+)(?:\s*\((\d+)\))?", line, re.IGNORECASE)
        require(match, f"Cannot parse target in {line}")
        noun, number, part = match.groups()
        stem = "schedule" if noun.lower() in {"atodlen", "schedule"} else "section"
        paths.append(f"{stem}/{number}" + (f"/{part}" if part else ""))
    return paths


def selection(stage, base, en, cy):
    # Every appointment and its qualification come from an operative clause.
    # No feed qualification alone supplies a date.
    rows = []

    def add(roots, quality="whole", at=base, parallel=None, exclusions=()):
        rows.append({"roots": roots, "quality": quality, "clause": at, "clause_cy": parallel or at,
                     "excluded": list(exclusions)})

    def paired(root, expected):
        left, right = children(en, root), children(cy, root)
        require(named_targets(left) == named_targets(right) == expected, f"Check parallel subjects at {stage}")
        return zip(expected, left, right, strict=True)

    if stage == "firstAreas":
        require("local authority areas" in en["article/2/1"][0] and "awdurdod lleol" in cy["article/2/1"][0]
                and "except" in en["schedule/1/paragraph/2"][0] and "eithrio" in cy["schedule/1/paragraph/2"][0],
                "Check first areas and exceptions")
        paired("schedule/1/paragraph", s(*range(57, 66)))
        add(s(*range(57, 66)), "qualified", exclusions=s("58/6/b", "58/6/c", "58/6/d"))
    elif stage in ("childCare", "charges"):
        key, bounds = ("schedule/1", range(19, 57)) if stage == "childCare" else ("schedule", range(1, 17))
        for words in (en, cy):
            nums = [int(m[1]) for line in words[key] if (m := re.fullmatch(r"(?:Adran|Section) (\d+)", line, re.IGNORECASE))]
            require(nums == list(bounds), f"Check complete schedule range at {stage}")
        add(s(*bounds))
        if stage == "childCare":
            for words in (en, cy):
                require([re.findall(r"\d+", w) for w in words[key][-4:]] ==
                        [["72", "1"], ["1", "18", "21", "28"], ["73", "2"], ["1989", "2002", "2006"]],
                        "Check specified paragraphs and repeals")
            add(p(*range(1, 19), *range(21, 29)))
            add([*s(72, 73), "schedule/2"], "qualified")
    elif stage == "childPoverty":
        for path, (left, line), (right, welsh) in paired(base, s(2, 4, 5, 6, 17, 18)):
            if path == "section/2":
                require("Welsh authorities" in line and "awdurdodau Cymreig" in welsh, "Check partial section 2")
            add([path], "qualified" if path == "section/2" else "whole", left, right)
    elif stage == "regulationRemainder":
        paths = s("58/2", "60/1", "62/2", 63)
        paired("schedule/1/paragraph", paths)
        require("not already in force" in en[base][0] and "eisoes" in cy[base][0], "Check Part 3 remainder")
        add(paths, "remainder")
    elif stage in {"cardiffVale", "west", "swanseaArea", "julyAreas", "lastAreas"}:
        article = base.rsplit("/", 1)[0]
        require("local authority areas" in en[article + "/1"][0] and "awdurdod lleol" in cy[article + "/1"][0],
                f"Check locality at {stage}")
        if stage in ("cardiffVale", "west"):
            require("section 58(6)" in " ".join(en["schedule/2"]) and "58(6)" in " ".join(cy["schedule/2"]),
                    "Check excluded paragraphs")
        else:
            require("58" in en[article + "/2/b"][0] and "58" in cy[article + "/2/b"][0],
                    "Check Part 3 list")
        later = stage in {"julyAreas", "lastAreas"}
        add(s(57, 58, 59, 60, 61, 62, 64, 65), "qualified",
            exclusions=s("58/2", "58/6/b", "58/6/c", "58/6/d", "60/1", "62/2",
                         *(["58/10", "59/2"] if later else [])))
    elif stage == "section12":
        require("Section 12" in en[base][0] and "adran 12" in cy[base][0].lower(), "Check section 12")
        add(s(12))
    elif stage == "playAssessment":
        require("exception of subsections (3) and (4)" in en[base][0] and "eithrio" in cy[base][0]
                and "(3)" in cy[base][0] and "(4)" in cy[base][0], "Check play exclusions")
        add(s("11/1", "11/2", "11/5", "11/6"))
    elif stage == "julyRemainder":
        require("not already in force" in en[base][0] and "eisoes" in cy[base][0], "Check July remainder")
        for path, (left, _), (right, _) in paired("article/2/2", s("58/10", "59/2")):
            add([path], "remainder", left, right)
    elif stage in {"guidance", "playDuty", "interpretation", "waste"}:
        tag, roots = {"guidance": ("70", s(70)), "playDuty": ("11(3)", s("11/3", "11/4")),
                      "interpretation": ("71", s(71)), "waste": ("3", s(3))}[stage]
        require(all(tag in words[base][0] and (stage != "playDuty" or "(4)" in words[base][0]) for words in (en, cy)),
                f"Review subject at {stage}")
        add(roots)
    elif stage == "levyPowers":
        require(all("4(3)" in w[base][0] and "5(4)" in w[base][0] for w in (en, cy)), "Check levy powers")
        add(s("4/3", "5/4"))
    elif stage == "levyRemainder":
        require("remaining sections" in en[base][0] and "gweddill yr adrannau" in cy[base][0], "Review levy remainder")
        add(s(1, 2, 3, "4/1", "4/2", "4/4", "4/5", "4/6", "5/1", "5/2", "5/3", "5/5", *range(6, 17)))
        add(["schedule/1", "schedule/2"], "qualified")
    elif stage == "carerEarly":
        require("Subject to article 3" in en[base][0] and "erthygl 3" in cy[base][0], "Review carers remainder")
        add(s(1, "2/1", "2/3", "2/4", "2/5", "3/1", "3/2", 4, 5, "6/4", 8, 10, 11, 12))
    elif stage == "carerLater":
        for path, (left, phrase), (right, welsh) in paired(base, s("2/2", "3/3", "6/1", 7, 9)):
            if path == "section/6/1":
                require("(3)" in phrase and "(3)" in welsh, "Check section 6(1) to (3)")
                add(s("6/1", "6/2", "6/3"), "whole", left, right)
            else:
                add([path], "whole", left, right)
    else:
        expected = [n if str(n).startswith("schedule/") else f"section/{n}" for n in MENTAL[stage]]
        for num, (path, (left, phrase), (right, welsh)) in zip(MENTAL[stage], paired(base, expected), strict=True):
            if num in MENTAL_PARTIAL.get(stage, set()):
                require("so far as" in phrase and "graddau" in welsh, f"Review partial mental health scope at {left}")
                quality = "qualified"
            elif num in MENTAL_REST[stage]:
                quality = "remainder"
            else:
                quality = "whole"
            add([path], quality, left, right)
    return rows


def parent_context(owner, parent, sources):
    number = int(owner.split("/")[-1])
    if number not in POWERS:
        return None
    clock_path, cited, local_path, local = POWERS[number]
    words = authority_passages(parent, owner)[0]
    original_cy = pinned(sources, parent_inputs()[owner]["original_cy"])
    power_cy = authority_passages(original_cy, owner)[0]["section/" + clock_path]
    power = words["section/" + clock_path]
    require("Welsh Ministers by order" in power and "Weinidogion Cymru drwy orchymyn" in power_cy
            and local in words["section/" + local_path],
            f"Review appointment and the Welsh setting at {owner}")
    if number == 3:
        require("red meat industry in Wales" in text(next(parent.root.iter(LEG + "LongTitle"))), "Review levy area")
    return {"enabling": owner + "/section/" + clock_path, "citation": cited, "wording": power, "wording_cy": power_cy,
            "welsh_context": owner + "/section/" + local_path, "anchor": local}


def read_order(owner, context, order, index, state, sources):
    item = order["item"]
    n, plan = PLAN[item]
    receipt = state["orders"][item]
    require(owner == order["parent"] == f"mwa/2010/{n}" and order["status"] == "read"
            and order["original"] == order["order_xml"] == order["appointment_edition"] == receipt["original"],
            f"Check order identity and source at {item}")
    control = check_changes(order, state, sources)
    original, welsh = (pinned(sources, receipt[k]) for k in ("original", "original_cy"))
    made = order["made"]
    d = date.fromisoformat(made)
    for doc, version, lang in [(original, "made", "en"), (welsh, "made/welsh", "cy")]:
        signed, = doc.root.iter(LEG + "DateSigned")
        date_line, = doc.root.iter(LEG + "MadeDate")
        require(doc.url == xml_url(item, version) and identifier(doc.root.get("DocumentURI", "")) == item + "/" + version
                and doc.root.get("{http://www.w3.org/XML/1998/namespace}lang", "en") == lang
                and [m.get("Date") for m in doc.root.iter(META + "Made")] == [made] and signed.get("Date") == made,
                f"Check making, identity and language at {item}")
        for line in (date_line, signed):
            require((printed_date(text(line)) == (made,) if lang == "en"
                     else f"{d.day} {CY_MONTHS[d.month-1]} {d.year}" in text(line)), f"Review printed making day {item}")
    power, acts = enabling_sources(original)
    power_cy, _ = enabling_sources(welsh)
    require(acts == [owner] and "Welsh Ministers" in power and "Gweinidogion Cymru" in power_cy
            and context["citation"] in power and context["citation"] in power_cy,
            f"Check enabling references at {item}")
    en, raw = [source_words(doc, item) for doc in (original, welsh)]
    # Preserve the source's /section paths in citations, using /article
    # only as an internal alignment key for the parallel text.
    cy_paths = {k.replace("section/", "article/", 1): k for k in raw}
    require(len(cy_paths) == len(raw), "Ambiguous Welsh numbering")
    cy = {k: raw[v] for k, v in cy_paths.items()}
    clocks, bindings = {}, []
    for path, stage in plan.items():
        base = "article/" + path
        line, parallel = en[base][0], cy[base][0]
        day = clock(stage, made, line, parallel)
        require("into force" in line or item == LEVY, f"Review operative day {item}/{path}")
        clocks[stage] = {"clause": item + "/" + base, "clause_cy": item + "/" + cy_paths[base],
                         "day": day, "english": line, "welsh": parallel}
        if stage in LOCAL:
            label = "article/3" if stage == "firstAreas" else base.rpartition("/")[0] + "/1"
            areas = [[line for _, line in children(w, label)] for w in (en, cy)]
            require(len(areas[0]) == len(areas[1]) > 0, "Review local authority areas")
            clocks[stage]["area_lists"] = areas
        for binding in selection(stage, base, en, cy):
            require(binding["roots"] and all(p in index.paths for p in binding["roots"] + binding["excluded"]),
                    f"Check original Measure paths for {stage}")
            clause = binding["clause"]
            parallel = cy_paths[binding["clause_cy"]]
            bindings.append({**binding, "stage": stage, "owner": owner, "order": item,
                             "basis": "appointmentWithOrderChangesChecked", "day": day,
                             "clause": item + "/" + clause, "clause_cy": item + "/" + parallel,
                             "url": f"{TNA}/{item}/{clause}/made", "url_cy": f"{TNA}/{item}/{parallel}/made/welsh",
                             "territories": ["wales"]})
    return {"owner": owner, "made": made, "power": power, "power_cy": power_cy, "clocks": clocks,
            "changes": control, "bindings": bindings, "days": sorted(c["day"] for c in clocks.values())}


def effects_for(order, rows):
    days = {c["day"]: name for name, c in order["clocks"].items()}
    require(len(days) == len(order["clocks"]), "Ambiguous date across articles")
    recorded = []
    for e in rows:
        stage, = e["stages"]
        name = days[stage["day"]]
        clause = order["clocks"][name]["clause"]
        article = clause.split("/article/")[-1].split("/")[0]
        require(e["affected_act"] == order["owner"] and e["affecting_act"] == clause.split("/article/")[0]
                and re.match(rf"art\. {article}\b", e["affecting_label"]) and stage["attributes"]["Applied"] == "true"
                and stage["attributes"]["WelshApplied"] == "true" and e["attributes"]["AffectedExtent"] == "E+W"
                and e["attributes"].get("AffectedTerritorialApplication") == (None if name == "interpretation" else "W"),
                f"Check published authority and scope at {e['id']}")
        recorded.append({"id": e["id"], "target": e["affected_label"], "article": e["affecting_label"], "clock": name,
                         "day": stage["day"], "qualification": stage["attributes"]["Qualification"],
                         "extent": e["attributes"]["AffectedExtent"],
                         "application": e["attributes"].get("AffectedTerritorialApplication")})
    require({e["day"] for e in recorded} == days.keys() and len(recorded) == len({e["id"] for e in recorded}),
            "Check order stage coverage")
    for name in order["clocks"]:
        records = [e for e in recorded if e["clock"] == name]
        rules = [b for b in order["bindings"] if b["stage"] == name]
        # Independently compare named subjects, accounting for composite
        # subsections and schedule paragraph expansions in the changes feed.
        expected = set()
        for rule in rules:
            for root in rule["roots"]:
                parts = root.split("/")
                if parts[0] == "section":
                    expected.add("s. " + parts[1])
                elif name == "levyRemainder" or (name in MENTAL and parts[1] == "1"):
                    high = (22 if parts[1] == "1" else 7) if name == "levyRemainder" else 8
                    expected.update(f"Sch. {parts[1]} para. {i}" for i in range(1, high + 1))
                elif len(parts) == 4:
                    expected.add("Sch. " + parts[1] + " para. " + parts[3])
                else:
                    expected.add("Sch. " + parts[1])
        require(expected == {e["target"].split("(")[0] for e in records} and len(records) == len(expected),
                f"Check subjects for {name}")
        if name in LOCAL:
            require(all(e["qualification"] == "for specified purposes" for e in records),
                    "A local appointment cannot become a whole Wales start")
        if name in MENTAL or name in {"childPoverty", "carerLater"}:
            for r in records:
                _, letter = r["article"].split("(")
                pos = ord(letter[0]) - ord("a")
                root, = rules[pos]["roots"][:1]
                target = ("s. " if root.startswith("section/") else "Sch. ") + root.split("/")[1]
                require(re.split(r"\(| para\.", r["target"])[0] == target, f"Wrong limb at {r['id']}")
    return recorded


def authority(row, index):
    owner = row["owner"]
    require(all(p in index.paths for p in row["roots"] + row["excluded"]), "Check the parent Measure index")
    return Authority(row["clause"], row["day"], tuple(owner + "/" + p for p in row["roots"]),
                     tuple(owner + "/" + p for p in row["excluded"]), tuple(row["territories"]), row["quality"])


def parent_inputs():
    require(all(digest(p) == sha for p, sha in PINS.items()), "Review the eight Measure captures")
    return originals.read(MEASURES)["measures"]


def matched(owner, orders, index, sources, amended):
    if not owner.startswith("mwa/2010/"):
        return
    state = originals.read(OUTPUT / "sources.json")
    validate_capture(state)
    context = parent_context(owner, pinned(sources, parent_inputs()[owner]["original"]), sources)
    for order in orders:
        item = order["item"]
        require(item in PLAN and PLAN[item][0] == int(owner.split("/")[-1]), "Unreviewed Measure order")
        if (item == AMENDED) != amended:
            continue
        if order.get("status") != "read" or order.get("authority_status") != (
            "laterOrderEffectsNeedReview" if amended else "noLaterOrderEffectRecorded"
        ):
            continue
        result = read_order(owner, context, order, index, state, sources)
        for row in result["bindings"]:
            yield authority(row, index), state["orders"][item]["original"]


def supplemental(owner, orders, index, sources):
    yield from matched(owner, orders, index, sources, False)


def reviewed_changes(owner, orders, index, sources):
    yield from matched(owner, orders, index, sources, True)


def print_review(sources, state):
    proofs = {}
    for item, (page, first, second) in PRINT_CHECKS.items():
        info = state["prints"][item]
        doc = pinned(sources, state["orders"][item]["original"])
        welsh = pinned(sources, state["orders"][item]["original_cy"])
        listing = pinned(sources, info["resources"])
        container, = listing.root.findall(".//*[@id='content']")
        require("There are no associated documents for this legislation." in text(container)
                and "Correction slips if issued will be listed separately" in text(container)
                and not list(doc.root.iter(META + "CorrectionSlip")) and not list(welsh.root.iter(META + "CorrectionSlip"))
                and [e.get("href") for e in container.iter() if e.get("href", "").endswith(".pdf")] ==
                [info["url"].removeprefix(TNA)], "Check published correction slips")
        file = PRINTS / info["url"].rsplit("/", 1)[1]
        require(digest(file) == info["sha256"], "Review print capture")
        pages = [" ".join(p.split()) for p in subprocess.check_output(
            ["pdftotext", "-layout", str(file), "-"], text=True).split("\f")]
        require(first in pages[page-1] and second in pages[page-1], "Different wording in original print")
        proofs[item] = {**info, "pdf_page": page, "printed_page": page, "phrases": [first, second],
                        "listed_correction_slips": 0, "downloaded_bytes": file.stat().st_size,
                        "metadata_bytes": int(next(doc.root.iter(META + "Alternative")).get("Size"))}
        if item == SOCIAL:
            require(second in text(next(doc.root.iter(LEG + "Schedule"))) and "yw the Gorchymyn" in pages[3]
                    and "yw the Gorchymyn" in source_words(welsh, item)["article/1/1"][0], "Check both print issues")
            proofs[item]["welsh_title"] = {"pdf_page": 4, "clause": "article/1/1", "phrase": "yw the Gorchymyn"}
        if item == LEVY:
            require("Saving Povisions" in source_words(doc, item)["article/1/1"][0], "Check operative title")
        if item == WEST:
            local = pinned(sources, state["additional"][-1])
            row, = [[text(c) for c in tr] for tr in local.root.iter() if tr.tag.endswith("}tr")
                    and "Carmarthenshire" in text(tr)]
            require(row == ["Carmarthenshire Sir Gaerfyrddin", "The districts of Carmarthen, Llanelli and Dinefwr."]
                    and source_words(doc, item)["article/4/1/a"] == ("Carmarthen;",)
                    and source_words(welsh, item)["article/4/1/a"] == ("Sir Gaerfyrddin;",),
                    "Review county and district wording")
            proofs[item]["county_table"] = row
    return proofs


def analyze(sources, state):
    validate_capture(state)
    parents = parent_inputs()
    controls = {k: v["changes"] for k, v in state["orders"].items()}
    refs = {k: v["original"] for k, v in state["orders"].items()}
    records, acts = {}, {}
    for owner, row in sorted(parents.items()):
        doc = pinned(sources, row["original"])
        index = provisions(doc)
        context = parent_context(owner, doc, sources)
        by_order = defaultdict(list)
        for event in changes(sources, row["effects"], owner):
            if event["type"] == "coming into force" and event["affecting_act"] != owner:
                by_order[event["affecting_act"]].append(event)
        require(by_order.keys() == {k for k, (n, _) in PLAN.items() if owner == f"mwa/2010/{n}"},
                f"Review Welsh appointments for {owner}")
        bindings = []
        for order in appointment_sources(owner, doc, by_order, refs, controls, sources, index, {}):
            item = order["item"]
            result = read_order(owner, context, order, index, state, sources)
            result["stages"] = effects_for(result, by_order[item])
            for binding in result["bindings"]:
                authority(binding, index)
            bindings.extend(result.pop("bindings"))
            records[item] = result
        acts[owner] = {"orders": sorted(by_order), "power": context, "bindings": bindings}
    require(len(acts) == 8 and records.keys() == PLAN.keys(), "Review the Welsh roster")
    counts = {"measures": len(acts), "orders": len(records), "dates": sum(len(e["days"]) for e in records.values()),
              "entries": sum(len(e["stages"]) for e in records.values()),
              "stages": sum(len(e["stages"]) for e in records.values()),
              "areas": sum(len(c["area_lists"][0]) for e in records.values() for c in e["clocks"].values()
                           if "area_lists" in c)}
    counts["roots_by_quality"] = dict(sorted(Counter(b["quality"] for a in acts.values()
                                                   for b in a["bindings"] for _ in b["roots"]).items()))
    require(counts["entries"] == 293 and counts["dates"] == 26 and counts["areas"] == 22,
            "Check inventory counts")
    notes = print_review(sources, state)
    return {"as_of": str(AS_OF), "counts": counts, "acts": acts, "orders": records, "print_checks": notes,
            "capture_fingerprint": CAPTURE_SHA, "dependencies": {str(p): digest(p) for p in sorted(DEPENDENCIES)},
            "in_force_denominator": None}


def verify(sources):
    state = capture(sources)
    return analyze(sources, state)


def bindings(owner, evidence=None):
    if evidence is None:
        evidence = verify(OfficialSources(CACHE / "official", offline=True))
    return deepcopy(evidence["acts"][owner]["bindings"])


def proof(data):
    lines = ["import UKLaw.Legislation.WelshOrders2010", "", "open UKLaw UKLaw.Legislation",
             "open UKLaw.Legislation.WelshOrders2010", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    for item, order in data["orders"].items():
        _, year, number = item.split("/")
        parent = direct.MEASURES[int(order["owner"].split("/")[-1]) - 1]
        made = day_term(order["made"])
        lines.append("-- " + item)
        for stage, detail in order["clocks"].items():
            day = day_term(detail["day"])
            check(f"parent .{stage} = .{parent} ∧ instrument .{stage} = ({year}, {number})")
            check(f"day {made} .{stage} = {day} ∧ compare (day {made} .{stage}) {made} ≠ .lt")
            dates = [entry["day"] for entry in order["stages"] if entry["clock"] == stage]
            check("([" + ", ".join(day_term(d) for d in dates) + "] : List Std.Time.PlainDate).all "
                  f"(fun d => d == day {made} .{stage}) = true")
        queries = []
        for binding in data["acts"][order["owner"]]["bindings"]:
            if binding["order"] != item:
                continue
            stage, quality = binding["stage"], binding["quality"]
            for path in binding["roots"]:
                root = direct.lean_root(path)
                expected = "some " + day_term(binding["day"]) if quality == "whole" else "none"
                queries.append(f"scope .{stage} ({root}) = .{quality}")
                queries.append(f"originalStart {made} .{parent} .{stage} ({root}) .established = {expected}")
        for offset in range(0, len(queries), 20):
            check("\n  " + " ∧\n  ".join(queries[offset:offset+20]))
    check("scope .childCare (.para 1 19) = .absent ∧ scope .childCare (.para 1 20) = .absent")
    check("scope .levyRemainder (.sub 4 3) = .absent ∧ scope .levyRemainder (.sub 5 4) = .absent")
    check("scope .carerEarly (.sub 2 2) = .absent ∧ scope .carerLater (.sub 2 2) = .whole")
    check("scope .schemes (.sec 45) = .remainder ∧ scope .schemes (.sec 43) = .qualified")
    check("scope .advocates (.sec 31) = .qualified ∧ scope .informal (.sec 31) = .remainder")
    check("scope .primaryCare (.sec 17) = .remainder ∧ scope .care (.sec 17) = .qualified")
    check(" + ".join(str(len(v["stages"])) for v in data["orders"].values()) + " = 293")
    return "\n".join(lines) + "\n"


def report(data):
    summary = []
    for item, order in sorted(data["orders"].items()):
        summary.append(f"| {order['owner'][-1]} | [{item[4:]}]({TNA}/{item}/made) "
                       f"· [Cymraeg]({TNA}/{item}/made/welsh) | {order['made']} | {', '.join(order['days'])} "
                       f"| {len(order['stages'])} |")
    table = "\n".join(summary)
    counts = data["counts"]["roots_by_quality"]
    return f"""# Commencement orders for the 2010 Welsh Measures

Seventeen orders give 26 commencement dates across six Measures. The reader matches
all 293 incoming order stages to their English and Welsh operative dates, article numbers
and principal subjects. Measures 4 and 6 have no incoming commencement order. Their
[original dates](../welsh-timing/README.md) are checked separately.

| Measure | Order | Made | Appointed days | Stages |
|---|---|---|---|---:|
{table}

## What the dates cover

The [receipt](coverage.json) separates {counts['whole']} appointments of complete original
roots from {counts['remainder']} covering only a remainder and {counts['qualified']}
qualified roots. Repeated roots at different stages count separately. A remainder can
support a latest date for commencement without fixing the first day for every purpose.
A local or purpose-limited rule cannot date the whole provision. All positive results
are restricted to Wales. Wider territorial commencement stays unverified.

* **Children and Families.** The six local stages list 22 area names. The record preserves
  both language lists and the exclusions from section 58. There is no inference that the
  lists provide complete geographic coverage. The January 2012 and July 2013 next-day
  provisions reach remaining powers separately. November 2012 and July 2014 split section
  11 on play opportunities. [Order 2025/1193 article 2]({TNA}/wsi/2025/1193/article/2/made)
  appoints all of section 71 on 19 November. The entry records E+W extent without an
  application code. The original [section 71]({TNA}/mwa/2010/1/section/71/enacted) defines
  the local authority by reference to Welsh councils, and identifies Local Health Boards
  and regulations made by Welsh Ministers. This supports a Wales-only query here. It does
  not decide the operation of that interpretation section in England.
* **Child care changes.** [Order 2010/2582 article 2]({TNA}/{AMENDED}/article/2/made) refers
  to articles 3–5. As made it ended at article 4. [Order 2011/577]({TNA}/{AMENDING}/article/2/made)
  added article 5 and Schedule 4 on 4 March 2011 before the 1 April appointments.
  [Order 2017/113]({TNA}/wsi/2017/113/schedule/4/made) and [Order 2024/148]({TNA}/uksi/2024/148/schedule/3/made)
  revoked paragraphs 2 and 24 of Schedule 4. The 2017 financial-year qualification and
  all four change entries are retained. The changes were marked applied in English and
  unapplied in Welsh. The bilingual original dates and the English revised article 2
  and appointment table agree. This checks commencement only. The savings, transitions
  and consequential amendments need separate application analysis.
* **Social Care Charges, Carers and Waste.** The first appoints sections 1–16. The carers
  rule takes effect the day after making apart from the listed provisions delayed to
  January 2012, including the duty to implement a strategy in section 2(2). Their Welsh
  context comes from the charging authority in section 1(1) and the Welsh Local Health
  Boards in section 2(3)(a) respectively. The Waste order names section 3 and expressly
  applies in relation to Wales.
* **Red Meat Industry.** Article 2(1) appoints sections 4(3) and 5(4). The other sections
  still awaiting appointment follow on 1 April 2012, subject to articles 3 and 4.
  The English and Welsh text both say remaining sections. The feed also lists 29 schedule
  paragraphs. Those schedules are held back from whole-date findings. The order expressly
  applies in relation to Wales.
* **Mental Health.** The order stages distinguish compulsory and informal advocacy, Part 1
  exceptions and powers already commenced to the extent provided by section 55(2)(b).
  Section 45 receives only a remainder reading despite a later whole-section feed label.
  Sections 32 and 33 likewise retain the feed qualification. Section 13(1)(c) includes a
  local authority in Wales. This scope leaves possible cross-border effects open.

## Original wording observations

These are separate from the current wording register. The study establishes the parent
appointments. It does not establish continuing force of each order's own heading or title.
The four official resources pages reviewed list no correction slips.

* [Order 2011/849, pages 4–5]({data['print_checks'][SOCIAL]['url']}#page=4) has “yw the Gorchymyn”
  in Welsh article 1(1) and “PROVISONS” in the English schedule heading.
* [Order 2011/2802, page 2]({data['print_checks'][LEVY]['url']}#page=2) gives “Saving Povisions”
  in article 1(1) and “Saving Provisions” in the heading.
* [Order 2012/191, page 5]({data['print_checks'][WEST]['url']}#page=5) names “Carmarthen”
  and “Sir Gaerfyrddin” in article 4(1)(a). [Local Government Act 1972 Schedule 4]({TNA}/{COUNTY}/2012-03-31)
  pairs Sir Gaerfyrddin with Carmarthenshire and lists Carmarthen as one of its constituent
  former districts. The model preserves this difference without deciding the territorial reading.
* [Order 2010/2582, page 7]({data['print_checks'][AMENDED]['url']}#page=7) confirms the earlier reference
  to article 5 in both languages. The 2011 insertion resolves it before the appointments.

The [source inventory](sources.json) pins both original languages of all 17 orders, the
changes feeds, additional amendment and place-name evidence, and print hashes.
The [Lean checks](Checked.lean) compare each clock, the scope of every exported root,
changes-control premises and negative cases. The reader supplies the mapping of text
to rules. The two language versions can use different paragraph letters or address
prefixes. The receipt preserves their actual paths. Reproduce the four files with
`python -m audit.welsh_orders_2010 --expect` using the captured cache, Lean and Poppler.
"""


def run(output=OUTPUT, expected=None, download=False):
    sources = OfficialSources(CACHE / "official", offline=not download, timeout=45)
    state = capture(sources)
    data = analyze(sources, state)
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.WelshOrders2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        json_file(work / "sources.json", state)
        data["capture_sha256"] = digest(work / "sources.json")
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
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["counts"])
