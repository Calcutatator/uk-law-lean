"""Reconcile all 2010 changes feeds, distinguishing limited, temporary and deemed starts."""

import argparse
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .numbering_2010 import normalized
from .originals_2010 import AS_OF, ROOT, read
from .primary_cohort_sources import feed_for
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .reviewed_timing_2013 import effect_inventory
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = ROOT / "effects"
TIMING, INTAKE = ROOT / "primary-timing/coverage.json", ROOT / "originals/sources.json"
CHURCH = ROOT / "church-appointments/sources.json"
TAX, DRINK, PACKAGING = "ukpga/2010/33", "ukpga/2019/1", "ukpga/2021/26"
PILOT, PENSION = "ukpga/2010/17", "ukpga/2010/37"
FILES = (INTAKE, TIMING, CHURCH, ROOT / "editions/dated-sources.json",
         *map(Path, ("audit/effects_2010.py", "audit/primary_cohort_sources.py", "audit/remote_gambling_2014.py",
                     "audit/reviewed_timing_2013.py", "audit/numbering_2010.py", "audit/collect_effects.py",
                     "UKLaw/Legislation/Returns2010.lean", "UKLaw/Legislation/Superannuation2010.lean",
                     "UKLaw/Interpretation/Commencement.lean", "UKLaw/Core.lean")))


def text(doc, address):
    e, = doc.root.findall(f'.//*[@id="{address}"]')
    return normalized(e)


def appointments(sources, owner):
    return changes(sources, feed_for(sources, owner), owner)


def pilots(sources, rows):
    act = sources.document(PILOT, "enacted")
    authority = text(act, "section-33")
    require("section 33 (pilot schemes" in text(act, "section-59-2")
            and "sections 24 to 32 to come into force for a period of time" in authority
            and "different provision for different areas" in authority
            and "does not affect the provision" in authority, "Review pilot powers")
    orders = {}
    for item, day, printed, areas in (
        ("uksi/2011/1440", "2011-06-30", "30th June 2011",
         ("Oldham Division", "South Manchester Division", "Metropolitan Division", "South Worcestershire", "Wiltshire")),
        ("uksi/2011/2279", "2011-10-07", "7th October 2011",
         ("North Manchester Division", "City of Salford Division", "Bolton Division", "North Worcestershire")),
    ):
        order = sources.document(item, "made")
        preamble, = order.root.iter(LEG + "SecondaryPreamble")
        timing, scope = text(order, "article-2"), text(order, "article-3")
        require("section 33(1) of the Crime and Security Act 2010" in normalized(preamble)
                and "Sections 24 to 30" in timing and "extent provided in article 3" in timing
                and f"from {printed} ending" in timing and "29th June 2012" in timing
                and all(a in scope for a in areas) and not appointments(sources, item), f"Review {item}")
        subset = [r for r in rows if r["affecting_act"] == item]
        require(sorted(r["affected_label"] for r in subset) == [f"s. {n}" for n in range(24, 31)]
                and all(r["affecting_label"] == "art. 2 3" and r["affected_act"] == PILOT
                        and [(st["day"], st["qualification"]) for st in r["stages"]] == [(day, "qualified")]
                        for r in subset), f"Review the seven qualified starts for {item}")
        orders[item] = {"start": day, "last_day": "2012-06-29", "terms": timing, "scope": scope,
                        "areas": list(areas), "effects": [r["id"] for r in subset]}
    require(len(rows) == 14, "Unknown temporary commencement")
    return orders


def pension(sources, rows, timing):
    old, new = (sources.document(PENSION, v) for v in ("enacted", str(AS_OF)))
    order = sources.document("uksi/2010/2996", "made")
    preamble, = order.root.iter(LEG + "SecondaryPreamble")
    made, = order.root.iter(META + "Made")
    saving = text(order, "article-2")
    require("section 4(5)(a) and (8)(b)" in normalized(preamble) and made.get("Date") == "2010-12-16"
            and "comes into force on 21st December 2010" in text(order, "article-1")
            and "Subject to paragraph (2) below, section 3 of the Superannuation Act 2010 is repealed" in saving
            and "before the time at which section 3 of the 2010 Act came into force" in saving
            and "except in so far as the provision has effect by virtue of a scheme made after that time" in saving
            and not appointments(sources, "uksi/2010/2996"), "Review the order and its savings")
    require("before its expiry or repeal" in text(old, "section-4-7")
            and "pensionable earnings for 12 months" in text(old, "section-3-2-a")
            and "pensionable earnings for 15 months" in text(old, "section-3-2-b")
            and "single lump sum payment" in text(old, "section-3-4")
            and "notice of dismissal given after" in text(old, "section-3-5-a")
            and "agreement made after that time" in text(old, "section-3-5-b")
            and "normal rate" in text(old, "section-3-8-b")
            and "a greater number of months" in text(old, "section-3-11")
            and "pensionable earnings for 12 months" in text(new, "section-3-2-a"), "Review the limits")
    times = {r["clause"]: r["outcome"] for r in timing["readings"]}
    row, = rows
    stage, = row["stages"]
    require(times["section/4/2"] == ["dated", "commencement", "2010-12-16"]
            and times["section/4/4"] == ["dated", "conditionalExpiry", "2011-12-16"]
            and row["affected_label"] == "s. 3" and row["type"] == "repealed"
            and row["affecting_act"] == "uksi/2010/2996" and stage["day"] == "2010-12-21"
            and [r["path"] for r in row["savings"]] == ["uksi/2010/2996/article/2/2"], "Review section 3 repeal")
    return {"start": times["section/4/2"][2], "general_repeal": stage["day"],
            "conditional_expiry": times["section/4/4"][2], "effect": row["attributes"]["URI"],
            "loss_saving": text(old, "section-4-7"), "scheme_saving": saving, "dated_text_displayed": True}


def taxes(sources, records, candidates):
    finance = sources.document(TAX, "enacted")
    drinks = sources.document(DRINK, "enacted")
    plastic = sources.document(PACKAGING, "enacted")
    powers = sources.document("ukpga/1978/30/section/4", "2019-02-12")
    order = sources.document("uksi/2021/1409", "made")
    consequence = sources.document("ukpga/2013/29", "enacted")
    revised = sources.document("ukpga/2009/10", str(AS_OF))
    assent, = drinks.root.iter(META + "EnactmentDate")
    require(assent.get("Date") == "2019-02-12" and "beginning of the day" in text(powers, "section-4-b")
            and "for the purposes of soft drinks industry levy" in text(drinks, "section-67-2")
            and "on the day on which this section comes into force" in text(drinks, "section-67-2")
            and "Schedule 10 comes into force on such day as the Treasury may by order appoint" in text(finance, "section-26-2")
            and "Schedule 11 comes into force on such day as the Treasury may by order appoint" in text(finance, "section-27-2"),
            "Review the 2019 start and delegation")
    require("Schedule 15 makes minor and consequential amendments" in text(plastic, "section-82")
            and "Treasury may by regulations appoint" in text(plastic, "section-85-1-a")
            and "on or after 1 April 2022" in text(plastic, "section-85-1-b")
            and "10th December 2021" in text(order, "regulation-3") and "purpose of making any regulations" in text(order, "regulation-3")
            and "1st April 2022" in text(order, "regulation-4") and "all other purposes" in text(order, "regulation-4")
            and not appointments(sources, "uksi/2021/1409"), "Review the packaging dates")
    parts = {10: [], 11: []}
    limited = []
    for r in records:
        if r["affecting_act"] != DRINK or r["type"] != "coming into force":
            continue
        st, = r["stages"]
        require(st["qualification"] == "qualified" and st["day"] == "2019-02-12"
                and r["affecting_label"] == "s. 67(2)" and r["affected_act"] == TAX,
                "Review soft drinks effect")
        limited.append(int(re.fullmatch(r"Sch\. 10 para\. (\d+)", r["affected_label"])[1]))
    for r in candidates:
        require(r["affecting_act"] == PACKAGING and r["affected_act"] == TAX, "Unexpected deemed amendment authority")
        schedule, number = map(int, re.fullmatch(r"Sch\. (10|11) para\. (\d+)", r["affected_label"]).groups())
        parts[schedule].append(number)
        para = {10: 3, 11: 5}[schedule]
        instruction = text(plastic, f"schedule-15-paragraph-{para}-2")
        require(f"Schedule {schedule+45} to FA 2009 made by Schedule {schedule}" in instruction
                and "for the purposes of plastic packaging tax" in instruction
                and ("this paragraph" if para == 3 else "paragraph 4 of this Schedule") + " comes into force" in instruction
                and r["affecting_label"] == f"Sch. 15 para. {para}(2)"
                and [(s["day"], s["qualification"]) for s in r["stages"] if s["day"]] == [("2022-04-01", "qualified")],
                "Review packaging scope")
    require(sorted(limited) == list(range(1, 12)) and sorted(parts[10]) == [*range(2, 10), 11]
            and sorted(parts[11]) == list(range(2, 11)), "Review different feed target sets")
    require("paragraph 10 of Schedule 10" in text(consequence, "schedule-50-paragraph-15")
            and "is repealed" in text(consequence, "schedule-50-paragraph-15")
            and "2014-15 and subsequent tax years" in text(consequence, "schedule-50-paragraph-16-2")
            and "filing date" in text(consequence, "schedule-50-paragraph-16-2")
            and "on or after 6 April 2014" in text(consequence, "schedule-50-paragraph-16-2"),
            "Review paragraph 10 qualification")
    table = text(revised, "schedule-55-paragraph-1")
    test = text(revised, "schedule-55-paragraph-13A")
    require("13A Soft drinks industry levy" in table and "13B Plastic packaging tax" in table
            and "13A, 13B" in test and "less than 6 months but more than 2 months" in test
            and "item 7A" in text(revised, "schedule-55-paragraph-2-1-c"), "Review interval and exclusion")
    return {"drinks_10": sorted(limited), "packaging_10": sorted(parts[10]), "packaging_11": sorted(parts[11]),
            "soft_drinks_start": assent.get("Date"), "packaging_non_regulatory": "2022-04-01",
            "repeal_condition": text(consequence, "schedule-50-paragraph-16-2"),
            "no_whole_schedule_date": True}


def verify(sources):
    acts = read(TIMING)["acts"]
    inventory = read(INTAKE)
    require(acts.keys() == inventory["acts"].keys() | inventory["measures"].keys()
            and len(acts) == 91, "Wrong annual cohort")
    totals = effect_inventory(sources, acts)
    church = read(CHURCH)
    secondary = set(totals["candidate_instruments"])
    require(set(totals["other_cited_authorities"]) == {DRINK, *church["instruments"]}
            and len(secondary) == 161 and totals["total"] == 10911, "Check external authorities")
    flags, feed_counts, snapshots, temp, deemed = Counter(), {}, {}, [], []
    selected = {}
    church_ids = set()
    for owner in acts:
        feed = feed_for(sources, owner)
        rows = changes(sources, feed, owner)
        require(len(rows) == totals["by_act"][owner] and feed["complete"], "Incomplete effects search")
        if owner in inventory["measures"]:
            require(feed == inventory["measures"][owner]["effects"], "Different Welsh feed")
        if owner in (PENSION, TAX):
            selected[owner] = rows
        counted = Counter()
        for row in rows:
            kind = row["type"]
            if kind == "coming into force":
                cited = row["affecting_act"]
                flags[cited] += 1
                if cited == owner:
                    category = "self"
                elif cited in secondary:
                    category = "secondary"
                elif cited in church["instruments"]:
                    category = "church"
                    church_ids.add(row["id"])
                else:
                    require(owner == TAX and cited == DRINK, "Another external authority")
                    category = "other_act"
            elif kind == "coming into force (temp)":
                temp.append(row)
                category = "temporary"
            elif kind == "amendments commenced":
                deemed.append(row)
                category = "amendments"
            else:
                category = "other"
            counted[category] += 1
        snapshots[owner] = feed
        feed_counts[owner] = dict(counted)
    categories = sum((Counter(row) for row in feed_counts.values()), Counter())
    require(church_ids == {x["id"] for x in church["starts"]} and categories["church"] == 30
            and categories.total() == totals["total"] and flags.total() == totals["types"]["coming into force"]
            and secondary <= flags.keys(), "Review category partition")
    return {"year": 2010, "as_of": str(AS_OF), "inventory": totals, "counts": dict(categories),
            "by_act": feed_counts, "feeds": snapshots, "starts_by_authority": dict(sorted(flags.items())),
            "pilots": pilots(sources, temp), "pension": pension(sources, selected[PENSION], acts[PENSION]),
            "deemed": taxes(sources, selected[TAX], deemed), "in_force_denominator": None,
            "hashes": {str(p): digest(p) for p in FILES}, "sources": dict(sorted(sources.used.items()))}


def proof(data):
    lines = ["import UKLaw.Legislation.Returns2010", "import UKLaw.Legislation.Superannuation2010",
             "open Std.Time UKLaw UKLaw.Interpretation UKLaw.Legislation.Returns2010",
             "open UKLaw.Legislation.Superannuation2010", "set_option maxHeartbeats 0"]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    inventory = data["inventory"]
    for owner, row in data["by_act"].items():
        lines.append(f"-- {owner}")
        check(f"{list(row.values())}.sum = {inventory['by_act'][owner]}")
    for category, total in data["counts"].items():
        values = [row.get(category, 0) for row in data["by_act"].values()]
        check(f"{values}.sum = {total}")
    check(f"{list(data['counts'].values())}.sum = {inventory['total']}")
    check(f"{list(data['starts_by_authority'].values())}.sum = {inventory['types']['coming into force']}")
    check(f"{[data['counts'][k] for k in ('self', 'secondary', 'church', 'other_act')]}.sum = "
          f"{inventory['types']['coming into force']}")
    check(f"{list(inventory['types'].values())}.sum = {inventory['total']}")
    for group in data["pilots"].values():
        first, last = map(day_term, (group["start"], group["last_day"]))
        check(f"compare ({first} : PlainDate) {last} = .lt")
        check(f"({last} : PlainDate).addDays 1 = {day_term('2012-06-30')}")
    check(f"commencement1978 .parliamentAct (some {day_term('2019-02-12')}) .noProvision = "
          f".established (.beginningOfDay {day_term(data['deemed']['soft_drinks_start'])})")
    check(f"deemedDay .returns .softDrinks false = some {day_term('2019-02-12')}")
    for schedule in ("returns", "payments"):
        check(f"deemedDay .{schedule} .plasticPackaging true = some {day_term('2021-12-10')}")
        check(f"deemedDay .{schedule} .plasticPackaging false = some {day_term('2022-04-01')}")
        check(f"deemedDay .{schedule} .other false = none")
    for day, expected in (("2022-03-31", "false"), ("2022-04-01", "true")):
        check(f"componentDate {day_term(day)} = {expected}")
    for year, day, expected in ((2013, "2014-04-06", "false"), (2014, "2014-04-05", "false"),
                                (2014, "2014-04-06", "true")):
        check(f"repealApplies {year} {day_term(day)} = {expected}")
    for purpose in ("softDrinks", "plasticPackaging"):
        for month in (2, 3, 5, 6):
            check(f"intervalTest .{purpose} {month} = some {str(2 < month < 6).lower()}")
    p = data["pension"]
    check(f"first = .beginningOfDay {day_term(p['start'])}")
    check(f"repeal = .beginningOfDay {day_term(p['general_repeal'])}")
    check(f"compare repeal.day {day_term(p['conditional_expiry'])} = .lt")
    check("saving (some repeal) (some first) .established = .ruledOut")
    check("saving (some first) none .unverified = .established")
    check("saving (some repeal) (some ⟨⟨2010,12,15,by decide⟩,0⟩) .established = .established")
    check("saving (some repeal) (some ⟨⟨2010,12,15,by decide⟩,0⟩) .ruledOut = .ruledOut")
    check("limit (.compulsory none) .established .established 100 1300 false = some (1200, true)")
    check("limit (.voluntary none) .established .established 100 1500 false = some (1500, false)")
    check("limit (.voluntary none) .established .unverified 100 1600 false = none")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data))
        subprocess.run(["lake", "build", "UKLaw.Legislation.Returns2010", "UKLaw.Legislation.Superannuation2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "coverage.json", data)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Effects evidence or proof changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
