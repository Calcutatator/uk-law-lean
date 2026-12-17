"""Collect scoped commencement readings from the public corpus and check them in Lean."""

import argparse
import hashlib
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict
from datetime import date
from itertools import batched
from pathlib import Path

import duckdb

from .bulk_inputs import digest
from .clml import plain, read_document
from .event_commencement import (
    APPLIES_ENGLAND, ORDINARY_WORDS, Appointment, Scope, Trigger, apply_year_change, first_thursday,
    read_schedule, read_start, scan_bulk_opening, trigger_day,
)
from .primary_scope import DEFAULT_RUN, RESULTS, printed_date, proper_date, write_rows
from .provision_commencement import atomic_label_path, day_term
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

OUTPUT = RESULTS / "electoral-commencement"
AS_OF = "2026-12-11"
SECTION_37 = "ukpga/1983/2/section/37"
Y14 = ("uksi/2013/2277", "uksi/2013/2063")
Y09 = ("uksi/2008/2857", "uksi/2008/3102")
Y04 = ("uksi/2004/222", "uksi/2004/217")
Y25 = "uksi/2025/137"
Y26 = "uksi/2026/96"
REVOKES_Y26 = "uksi/2026/142"
SURREY_CHANGE = "uksi/2026/264"
RULES = ("UKLaw/Core.lean", "UKLaw/Interpretation/EventCommencement.lean",
         "UKLaw/Interpretation/InstrumentDates.lean", "audit/event_commencement.py",
         "audit/electoral_commencement.py", "audit/instrument_dates.py", "audit/clml.py")
BULK_PATTERN = rf"(?is)(?:{ORDINARY_WORDS}|day of the poll at the ordinary election)"
ARTICLE = re.compile(r"(?:article|regulation)/([1-9][0-9]*[A-Z]?)$")
SUBSTITUTION = re.compile(r'\bfor [“\"]([1-9][0-9]{3})[”\"] substitute [“\"]([1-9][0-9]{3})[”\"]')
RELATION = {"qualifies": "established", "other": "ruledOut", "unknown": "unverified"}
READINGS = {"needs_making_day": "needsMakingDay", "needs_laying_day": "needsLayingDay",
            "needs_ordinary_day": "needsOrdinaryDay", "needs_territory": "needsTerritory",
            "needs_purpose": "needsPurpose", "needs_subdivision": "needsSubdivision", "invalid_day": "invalidDay", "unknown_timing": "unknownTiming",
            "no_clause": "noClause", "overlap": "overlap"}


def sha_text(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()


def write_json(path: Path, content) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(content, ensure_ascii=False, indent=2) + "\n")


def collect_bulk(run: Path) -> tuple[list[dict], list[Path]]:
    shards = sorted((run / "shards").glob("shard=*/*.parquet"))
    if not shards:
        raise ValueError(f"No staged parquet corpus under {run}")
    with duckdb.connect(str(run / "corpus.duckdb"), read_only=True, config={"threads": 6}) as db:
        candidates = db.execute("""
            select a.act, a.path, a.origin, left(a.text,16001), c.title from read_parquet(?) a
            join catalogue c on a.act=c.act
            where c.act like 'uksi/%' and (a.path=a.act or regexp_matches(a.path[length(a.act)+1:],
                  '^/(?:article|regulation|paragraph|section)/[1-8](/|$)'))
              and regexp_matches(left(a.text,16000), ?)
              and regexp_matches(left(a.text,16000), '(?i)(?:comes?|com(?:m)?encements?|coming) (?:into force|into operation)|commencement')
            order by a.act, a.path, a.origin, a.text
        """, [[str(p) for p in shards], BULK_PATTERN]).fetchall()
    items = []
    for act, path, origin, text, title in candidates:
        # Avoid promoting an incomplete phrase at the boundary to a complete one.
        prefix = text if len(text) <= 16000 else text[:16000].rpartition("\n")[0]
        clauses, issues = scan_bulk_opening(prefix, path.removeprefix(act + "/"), title or "")
        years = sorted(set(map(int, re.findall(rf"{ORDINARY_WORDS}[^.;]{{0,50}}?\bin ([1-9][0-9]{{3}})", prefix, re.I))))
        items.append({"act": act, "path": path, "title": title, "origin": origin, "prefix_sha256": sha_text(prefix),
                      "prefix_length": len(prefix), "candidate_years": years,
                      "appointments": [asdict(clause) for clause in clauses], "issues": issues})
    return items, [*shards, run / "corpus.duckdb"]


def read_sources(manifest: dict, sources: OfficialSources) -> tuple[dict, list[dict]]:
    docs = {}
    for row in manifest["official_xml"]:
        cap = sources.document(row["item"], row["edition"])
        if cap.url != row["url"] or cap.digest != row["sha256"]:
            raise ValueError(f"Official capture differs at {row['url']}")
        key = (row["item"], row["edition"])
        if key in docs:
            raise ValueError(f"Duplicate CLML receipt at {row['url']}")
        docs[key] = read_document(cap, AS_OF, include_prospective=True, include_act_citations=True)
    effects = []
    observed = set()
    for row in manifest["feeds"]:
        found = 0
        for page in row["pages"]:
            cap = sources.read(page["url"])
            if cap.digest != page["sha256"]:
                raise ValueError(f"Effects feed fingerprint differs at {cap.url}")
            actual = list(cap.root.iter(META + "Effect"))
            if len(actual) != page["effect_entries"]:
                raise ValueError(f"Effects feed total differs at {cap.url}")
            found += len(actual)
            for e in actual:
                # A row can legitimately appear in both the affecting and affected feeds.
                k = (row["path"], e.get("EffectId", ""))
                if not k[1] or k in observed:
                    raise ValueError(f"Missing or duplicate effect identity for {cap.url}")
                observed.add(k)
                effects.append({"feed": row["path"], "url": cap.url, "sha256": cap.digest, **e.attrib})
        if row["complete"] and found != row["unique_entries"]:
            raise ValueError(f"The feed has non-effect or multiple-effect entries at {row['path']}")
    return docs, effects


def only_passage(doc, path: str) -> str:
    exact = [p.text for p in doc.passages if p.source.path == f"{doc.act}/{path}"]
    if len(exact) != 1:
        raise ValueError(f"Expected a single passage at {doc.act}/{path}")
    return exact[0]


def article_text(doc, number: int) -> str:
    root = f"{doc.act}/article/{number}"
    return " ".join(p.text for p in doc.passages if p.source.path == root or p.source.path.startswith(root + "/"))


def paired_date(doc, metadata: str, printed: str, *, class_required: str = "") -> str:
    root = doc.capture.root
    meta = [proper_date(n.get("Date", "")) for n in root.iter(META + metadata)
            if not class_required or n.get("Class") == class_required]
    published = {p for n in root.iter(LEG + printed) for p in printed_date(plain("".join(n.itertext())))}
    if len(meta) == 1 and meta[0] and published == {meta[0].isoformat()} and meta[0].isoformat() <= AS_OF:
        return meta[0].isoformat()
    return ""


def official_item(doc, item: str, edition: str) -> dict:
    nodes = defaultdict(list)
    for p in doc.passages:
        nodes[p.source.path.removeprefix(doc.act + "/")].append(p.text)
    declared = sorted({m[1] for p in doc.targets if (m := ARTICLE.fullmatch(p.removeprefix(doc.act + "/")))})
    title_node = doc.capture.root.find(f".//{LEG}SecondaryPrelims/{LEG}Title")
    title = plain("".join(title_node.itertext())) if title_node is not None else ""
    english = any(APPLIES_ENGLAND.search(text) for path, ts in nodes.items() if re.match(r"(?:article|regulation)/[12](?:/|$)", path)
                  for text in ts)
    english = english or any(plain("".join(p.itertext())).casefold() == "local government, england"
                             for p in doc.capture.root.iter(LEG + "Subject"))
    appointments, unknown = read_schedule(nodes, english, title)
    split = {r.split("/")[0] for a in appointments for r in a.scope.articles if "/" in r}
    subprovisions = sorted({m[1] for p in doc.targets if (m := re.fullmatch(
        r"(?:article|regulation)/([1-9][0-9]*[A-Z]?/[1-9][0-9]*[A-Z]?)", p.removeprefix(doc.act + "/")))
                             and m[1].split("/")[0] in split})
    return {"act": doc.act, "source_item": item, "edition": edition, "url": doc.capture.url, "sha256": doc.capture.digest,
            "title": title, "articles": declared, "subprovisions": subprovisions,
            "whole_item": item == doc.act, "has_english_context": english, "unresolved_clauses": unknown,
            "made": paired_date(doc, "Made", "MadeDate"),
            "laid": paired_date(doc, "Laid", "LaidDate", class_required="UnitedKingdomParliament"),
            "appointments": [asdict(a) for a in appointments]}


def date_context(rows: list[dict]) -> dict[int, date]:
    return {r["year"]: date.fromisoformat(r["day"]) for r in rows}


def calendar_evidence(docs: dict, manifest: dict) -> tuple[list[dict], list[dict]]:
    s37 = docs[SECTION_37, AS_OF]
    base, alternate = only_passage(s37, "section/37/1/a"), only_passage(s37, "section/37/1/b")
    if "first Thursday in May" not in base or "Secretary of State by order" not in alternate:
        raise ValueError("The scoped reading of section 37(1) differs from its capture")
    used = []
    for row in manifest["modern_calendar"]:
        year = row["year"]
        day = first_thursday(year).isoformat()
        if day != row["day"] or row["condition"] not in {"reported ordinary day", "published future timetable"}:
            raise ValueError(f"The reviewed modern source and statutory default disagree for {year}")
        used.append({**row, "rule": "first_thursday", "rule_source": s37.capture.url})
    historic = []
    for year, pair, expected in ((2004, Y04, "2004-06-10"), (2009, Y09, "2009-06-04"), (2014, Y14, "2014-05-22")):
        law, poll = (docs[(entry, "made")] for entry in pair)
        # Older originals do not use one locator consistently for their operative paragraph.
        operative = " ".join(p.text for p in law.passages)
        day_words = {"June", "May"}
        poll_dates = {d for p in poll.passages if "the poll" in p.text.casefold()
                      and any(m in p.text for m in day_words) for d in printed_date(p.text)}
        if str(year) not in operative or "ordinary day of election" not in operative or "parliamentary" not in operative.casefold():
            raise ValueError(f"No verified election-day substitution in {law.capture.url}")
        if poll_dates != {expected}:
            raise ValueError(f"European poll date differs at {poll.capture.url}: {poll_dates}")
        row = {"year": year, "day": expected, "rule": "substituted", "condition": "only for categories named in the order",
               "sources": [law.capture.url, poll.capture.url], "default_day": first_thursday(year).isoformat()}
        if year == 2004:
            if "all local government areas in England" not in only_passage(law, "article/2/1"):
                raise ValueError("The 2004 calendar requires the all-England displacement clause")
            row["condition"] = "all English local government areas under article 2(1)"
            used.append(row)
        historic.append(row)
    return sorted(used, key=lambda row: row["year"]), historic


def appointment(data: dict) -> Appointment:
    return Appointment(Scope(data["scope"]["kind"], tuple(data["scope"]["articles"])), Trigger(**data["trigger"]),
                       Trigger(**data["earlier"]) if data["earlier"] else None,
                       data["path"], data["trigger_path"], tuple(data["wording"]))


def get_date(value: str) -> date | None:
    return date.fromisoformat(value) if value else None


def effective(item: dict, article: str, calendar: dict[int, date]) -> str:
    r, day = read_start(list(map(appointment, item["appointments"])), article, "other",
                        get_date(item["made"]), get_date(item["laid"]), calendar)
    if r != "day" or not day:
        raise ValueError(f"No established date for the selected authority {item['act']} article {article}: {r}")
    return day


def capitalization_key(text: str) -> str:
    return plain(text).strip(" .;,").casefold().removeprefix("the ")


def amendment_ledger(docs: dict, original: dict, current: dict, effects: list[dict], date_rows: list[dict]) -> dict:
    calendar = date_context(date_rows)
    activated = effective(original[Y25], "5", calendar)
    staged_y26 = effective(original[Y26], "5", calendar)
    revoked = effective(original[REVOKES_Y26], "2", calendar)
    surrey_start = effective(original[SURREY_CHANGE], "42", calendar)
    scheduled_clauses = list(map(appointment, original[Y26]["appointments"]))
    if len(scheduled_clauses) != 1 or scheduled_clauses[0].scope != Scope("all") or scheduled_clauses[0].earlier:
        raise ValueError("The revoked order requires a uniform commencement for all its recorded effects")
    revocation_text = only_passage(docs[REVOKES_Y26, "made"], "article/2")
    if capitalization_key(revocation_text.removesuffix(" is revoked.")) != capitalization_key(original[Y26]["title"]) or not revoked < staged_y26:
        raise ValueError("The collected revocation must apply to the postponement order before its commencement")
    amendments = []
    for effect in effects:
        if effect["feed"] != f"/changes/affecting/{Y25}/data.feed" or effect["Type"] != "word substituted":
            continue
        act = identifier(effect["AffectedURI"])
        target_path = atomic_label_path(act, effect["AffectedProvisions"])
        source_path = atomic_label_path(Y25, effect["AffectingProvisions"])
        if not target_path or not source_path:
            raise ValueError(f"Unresolved locator in {effect['EffectId']}")
        source = docs[Y25, "made"]
        named = only_passage(source, source_path.removeprefix(Y25 + "/"))
        parent = only_passage(source, "article/5/1") if re.fullmatch(r".+/article/5/1/[a-g]", source_path) else named
        if capitalization_key(original[act]["title"]) not in capitalization_key(named):
            raise ValueError(f"Order title differs in the amendment at {source_path}")
        if removed := SUBSTITUTION.search(parent):
            row = {"act": act, "source": Y25, "source_path": source_path, "affected_path": target_path,
                   "from": int(removed[1]), "to": int(removed[2]), "commencement": activated,
                   "citation": effect["EffectId"]}
            locator = target_path.removeprefix(act + "/")
            loc = re.search(r"in article (\d+(?:\(\w+\))*)", parent, re.I)
            if loc is None:
                raise ValueError(f"No provision locator found in {source_path}")
            if source_path.endswith("/5/3"):
                old = only_passage(docs[act, "made"], locator)
                if str(row["from"]) not in old or "ordinary day" not in old:
                    raise ValueError(f"Schedule year not found at {target_path}")
                row["scope"] = "election_schedule"
            else:
                checked_locator = atomic_label_path(act, f"article {loc[1]}")
                if checked_locator != target_path:
                    raise ValueError(f"Substitution locator inconsistent with the official effect at {target_path}")
                row["scope"] = "commencement"
            amendments.append(row)
        else:
            raise ValueError(f"No year substitution at {source_path}")
    if Counter(row["scope"] for row in amendments) != {"commencement": 8, "election_schedule": 3}:
        raise ValueError("The effect feed did not capture the eleven year changes in article 5")
    surrey = "uksi/2024/1177"
    surrey_text = only_passage(docs[SURREY_CHANGE, "made"], "article/42")
    next_step = SUBSTITUTION.search(surrey_text)
    if next_step is None or capitalization_key(original[surrey]["title"]) not in capitalization_key(surrey_text) or "article 1(3)(b)" not in surrey_text:
        raise ValueError("No matching Surrey substitution at article 42")
    amendments.append({"act": surrey, "source": SURREY_CHANGE, "source_path": f"{SURREY_CHANGE}/article/42",
                       "affected_path": f"{surrey}/article/1/3/b", "from": int(next_step[1]), "to": int(next_step[2]),
                       "commencement": surrey_start, "scope": "commencement"})
    by_act = {act: list(map(appointment, row["appointments"])) for act, row in original.items()}
    for step in sorted(amendments, key=lambda a: (a["commencement"], a["act"], a["affected_path"])):
        if step["scope"] != "commencement":
            continue
        a = step["act"]
        path = step["affected_path"].removeprefix(a + "/")
        before = by_act[a]
        after = apply_year_change(before, path, step["from"], step["to"])
        if after is None:
            raise ValueError(f"Original schedule does not support substituting the year at {step['affected_path']}")
        former_day, subsequent_day = (calendar[step[y]].isoformat() for y in ("from", "to"))
        if not step["commencement"] < former_day or not step["commencement"] <= AS_OF:
            raise ValueError(f"The replacement was not in force before the displaced appointment at {step['affected_path']}")
        step.update({"path": path, "original_day": former_day, "substituted_day": subsequent_day,
                     "before_schedule": [asdict(app) for app in before], "after_schedule": [asdict(app) for app in after]})
        by_act[a] = after
    crosscheck = []
    for a, printed in current.items():
        if a not in by_act or not printed["appointments"]:
            continue
        final = {app.trigger_path: app.trigger for app in by_act[a]}
        displayed = {app.trigger_path: app.trigger for app in map(appointment, printed["appointments"])}
        for path, value in displayed.items():
            if path in final and value.kind == final[path].kind == "ordinary":
                crosscheck.append({"act": a, "path": path, "url": printed["url"], "sha256": printed["sha256"],
                                   "ledger_year": final[path].year, "revised_text_year": value.year,
                                   "matches": value == final[path]})
    pending = [{"effect_id": e["EffectId"], "act": identifier(e["AffectedURI"]), "target": e.get("AffectedProvisions", ""),
                "authority": e.get("AffectingProvisions", ""), "type": e["Type"], "reported_applied": e.get("Applied", ""),
                "feed": e["url"], "sha256": e["sha256"]}
               for e in effects if e["feed"] == f"/changes/affecting/{Y26}/data.feed"]
    if len(pending) != 42 or any(e["reported_applied"] != "false" for e in pending):
        raise ValueError("The set of recorded effects of the revoked order differs from the reviewed feed")
    before_state = {"suspended_order": Y26, "scheduled": staged_y26, "repealing_order": REVOKES_Y26,
                    "revoked": revoked, "recorded_effects": pending}
    return {"year_changes": amendments, "crosschecks_with_revised_xml": crosscheck,
            "revoked_before_start": before_state}


def name_map(raw: str) -> str:
    return json.dumps(raw, ensure_ascii=False)


def lean_optional(day: str) -> str:
    return f"(some {day_term(day)})" if day else "none"


def trigger_term(trigger: Trigger) -> str:
    match trigger.kind:
        case "ordinary":
            if trigger.area not in {"england", "other", "unspecified"} or not 1 <= trigger.year <= 9999:
                raise ValueError(f"Invalid ordinary day {trigger}")
            term = f".ordinaryDay .{trigger.area} {trigger.year}"
        case "after_laying": term = f".daysAfterLaying {trigger.offset}"
        case "after_making": term = f".instrumentDate (.daysAfterMaking {trigger.offset})"
        case "named": term = f".instrumentDate (.namedDay {day_term(trigger.day)})"
        case "later_of": term = f".instrumentDate (.laterOf {day_term(trigger.day)} {trigger.offset})"
        case "invalid": term = ".instrumentDate .invalidDay"
        case "unknown": term = ".instrumentDate .unresolved"
        case _: raise ValueError(f"Unknown trigger {trigger}")
    return f"({term})"


def scope_term(scope: Scope) -> str:
    if scope.kind == "all" and not scope.articles:
        return ".all"
    if scope.kind not in {"only", "except"} or not scope.articles:
        raise ValueError(f"Invalid scope {scope}")
    return f"(.{scope.kind} [{', '.join(map(name_map, scope.articles))}])"


def schedule_term(apps: list[dict]) -> str:
    terms = []
    for a in map(appointment, apps):
        earlier = f"(some {trigger_term(a.earlier)})" if a.earlier else "none"
        terms.append(f"⟨{scope_term(a.scope)}, {trigger_term(a.trigger)}, {earlier}, {name_map(a.trigger_path)}⟩")
    return "[" + ", ".join(terms) + "]"


def reading_term(result: list | tuple) -> str:
    kind, day = result
    if kind == "day" and proper_date(day):
        return f"(.day {day_term(day)})"
    if day:
        raise ValueError(f"Unexpected day for {result}")
    return f".{READINGS[kind]}"


def facts_term(made: str, laid: str, rows: list[dict]) -> str:
    calendars = []
    old = set()
    for row in rows:
        if row["year"] in old:
            raise ValueError(f"Two rules for year {row['year']}")
        old.add(row["year"])
        match row["rule"]:
            case "first_thursday": rule = ".firstThursdayInMay"
            case "substituted": rule = f".substitutedDay {day_term(row['day'])}"
            case _: raise ValueError(f"Unknown election calendar rule {row}")
        calendars.append(f"({row['year']}, {rule})")
    return f"(⟨{lean_optional(made)}, {lean_optional(laid)}, [{', '.join(calendars)}]⟩ : Facts)"


def add_readings(bulk: list, captures: list, dates: list[dict]) -> None:
    calendar = date_context(dates)
    for row in bulk:
        for app in row["appointments"]:
            app["bulk_readings"] = {key: trigger_day(Trigger(**app[key]), None, None, calendar)
                                     for key in ("trigger", "earlier") if app[key] is not None}
    for cap in captures:
        made, laid = get_date(cap["made"]), get_date(cap["laid"])
        apps = list(map(appointment, cap["appointments"]))
        cap["readings"] = []
        if not apps:
            continue
        for article in [*cap["articles"], *cap["subprovisions"]]:
            for relation in RELATION:
                result = read_start(apps, article, relation, made, laid, calendar)
                cap["readings"].append({"article": article, "relation": relation, "result": result})


def verify_baked_readings(bulk: list, captures: list, dates: list[dict]) -> None:
    # The CLI can replay without the source archives, while a full rebuild
    # additionally pins the source bytes and reruns the wording extraction.
    raw_bulk = [{**r, "appointments": [{k:v for k,v in a.items() if k != "bulk_readings"}
                                       for a in r["appointments"]]} for r in bulk]
    raw_caps = [{k:v for k,v in r.items() if k != "readings"} for r in captures]
    add_readings(raw_bulk, raw_caps, dates)
    pack = lambda data: json.dumps(data, sort_keys=True)
    if pack(raw_bulk) != pack(bulk) or pack(raw_caps) != pack(captures):
        raise ValueError("An embedded reading differs from its stored wording model")


HEADER = """-- Rebuilt by python -m audit.electoral_commencement.
import UKLaw.Interpretation.EventCommencement

open UKLaw UKLaw.Interpretation.EventCommencement

set_option maxHeartbeats 0
set_option maxRecDepth 8192

"""


def generated_checks(bulk: list, captures: list, dates: list[dict], history: list[dict], amendments: dict) -> tuple[dict, dict]:
    verify_baked_readings(bulk, captures, dates)
    classes = defaultdict(list)
    date_facts = facts_term("", "", dates)
    for row in dates:
        if row["rule"] == "first_thursday":
            classes["calendar"].append(f"firstThursday {row['year']} == {day_term(row['day'])}")
        else:
            classes["calendar"].append(f"ordinaryDay {date_facts} {row['year']} == (.day {day_term(row['day'])})")
    for row in history:
        facts = facts_term("", "", [row])
        year = row["year"]
        classes["calendar"].extend((f"ordinaryDay {facts} {year} == (.day {day_term(row['day'])})",
                                    f"firstThursday {year} == {day_term(row['default_day'])}"))
    for row in bulk:
        for app in row["appointments"]:
            for key, result in sorted(app["bulk_readings"].items()):
                expr = trigger_term(Trigger(**app[key]))
                classes["bulk"].append(f"readTrigger {date_facts} {expr} == {reading_term(result)}")
    for row in captures:
        if not row["readings"]:
            continue
        facts = facts_term(row["made"], row["laid"], dates)
        schedule = schedule_term(row["appointments"])
        for check in row["readings"]:
            query = name_map(check["article"])
            finding = RELATION[check["relation"]]
            expect = reading_term(check["result"])
            classes["official"].append(f"readStart {schedule} {facts} {query} .{finding} == {expect}")
    for a in amendments["year_changes"]:
        if a["scope"] != "commencement":
            continue
        before_term = schedule_term(a["before_schedule"])
        after_term = schedule_term(a["after_schedule"])
        source, target = day_term(a["commencement"]), day_term(a["original_day"])
        classes["amendments"].append(f"compare ({source} : Std.Time.PlainDate) {target} == .lt")
        path = name_map(a["path"])
        classes["amendments"].append(f"changeYear {before_term} {path} {a['from']} {a['to']} == some {after_term}")
        classes["amendments"].append(f"ordinaryDay {date_facts} {a['to']} == (.day {day_term(a['substituted_day'])})")
    change = amendments["revoked_before_start"]
    start, revoked = day_term(change["scheduled"]), day_term(change["revoked"])
    for e in change["recorded_effects"]:
        # Every row is linked to the same authority. Activation is an input
        # shared by all these effects, whose individual labels are retained.
        classes["amendments"].append(f"activation {start} (some {revoked}) {day_term(AS_OF)} == .revokedBeforeStart")
    if "surrey_abolition" in amendments:
        abolish = day_term(amendments["surrey_abolition"]["day"])
        switched = next(a for a in amendments["year_changes"] if a["source"] == SURREY_CHANGE)
        classes["amendments"].append(f"compare ({abolish} : Std.Time.PlainDate) {day_term(switched['substituted_day'])} == .lt")
    files = {}
    counts = {}
    for group, raw in sorted(classes.items()):
        unique = list(dict.fromkeys(raw))
        counts[group] = {"checks_referenced": len(raw), "distinct_checks": len(unique)}
        for i, batch in enumerate(batched(unique, 70)):
            payload = ",\n  ".join(f"({condition})" for condition in batch)
            files[f"{group}-{i:03}.lean"] = HEADER + f"example : ([\n  {payload}\n] : List Bool).all id = true := by decide +kernel\n"
    return files, counts


def verify_lean(work: Path, generated: dict) -> dict:
    work.mkdir(parents=True, exist_ok=True)
    paths = []
    for name, text in generated.items():
        path = work / name
        path.write_text(text)
        paths.append(path)
    def run(p: Path):
        process = subprocess.run(["lake", "env", "lean", str(p)], capture_output=True, text=True)
        if process.returncode:
            raise RuntimeError(f"Lean failed for {p}\n{process.stdout}{process.stderr}")
        return p.name, digest(p)
    with ThreadPoolExecutor(max_workers=5) as pool:
        return dict(pool.map(run, paths))


def source_setup(manifest: dict, sources: OfficialSources) -> tuple[list, list, list, dict]:
    docs, effects = read_sources(manifest, sources)
    dates, historic = calendar_evidence(docs, manifest)
    captures = [official_item(doc, item, edition) for (item, edition), doc in sorted(docs.items())
                if doc.act.startswith("uksi/")]
    original = {cap["act"]: cap for cap in captures if cap["edition"] == "made" and cap["whole_item"]}
    revised = {cap["act"]: cap for cap in captures if cap["edition"] == AS_OF}
    steps = amendment_ledger(docs, original, revised, effects, dates)
    surrey = docs[SURREY_CHANGE, "made"]
    heading, abolished = only_passage(surrey, "article/3"), only_passage(surrey, "article/3/a")
    days = printed_date(heading)
    if len(days) != 1 or "County of Surrey is abolished as a local government area" not in abolished:
        raise ValueError("Missing territorial abolition in article 3 of the Surrey order")
    steps["surrey_abolition"] = {"day": days[0], "path": f"{SURREY_CHANGE}/article/3/a", "url": surrey.capture.url}
    return dates, historic, captures, steps


def totals(bulk: list, captures: list, steps: dict) -> dict:
    parsed = [row for row in bulk if row["appointments"]]
    original = [row for row in captures if row["edition"] == "made" and row["whole_item"]]
    event_orders = [row for row in original if any(a["trigger"]["kind"] == "ordinary" for a in row["appointments"])]
    by_reading = Counter(r["result"][0] for d in event_orders for r in d["readings"])
    return {"bulk_candidate_items": len({d["act"] for d in bulk}), "bulk_candidate_rows": len(bulk),
            "bulk_items_with_supported_event_clauses": len({d["act"] for d in parsed}),
            "bulk_supported_event_clause_recordings": sum(len(d["appointments"]) for d in parsed),
            "bulk_text_issues": dict(Counter(problem for d in bulk for problem in d["issues"])),
            "official_whole_made_items": len(original), "official_event_orders": len(event_orders),
            "official_event_clauses": sum(a["trigger"]["kind"] == "ordinary" for d in event_orders for a in d["appointments"]),
            "official_total_appointment_clauses_in_event_orders": sum(len(d["appointments"]) for d in event_orders),
            "official_articles_in_event_orders": sum(len(d["articles"]) for d in event_orders),
            "official_paragraphs_checked_in_split_articles": sum(len(d["subprovisions"]) for d in event_orders),
            "official_purpose_readings_for_event_orders": dict(sorted(by_reading.items())),
            "official_event_orders_with_open_wording": sum(bool(d["unresolved_clauses"]) for d in event_orders),
            "official_other_orders_with_open_wording": sum(bool(d["unresolved_clauses"]) for d in original if d not in event_orders),
            "commencement_year_changes_checked": sum(a["scope"] == "commencement" for a in steps["year_changes"]),
            "election_schedule_year_changes_outside_model": sum(a["scope"] == "election_schedule" for a in steps["year_changes"]),
            "revoked_before_start_effects": len(steps["revoked_before_start"]["recorded_effects"]),
            "revised_text_crosschecks": len(steps["crosschecks_with_revised_xml"]),
            "revised_text_crosschecks_matching": sum(r["matches"] for r in steps["crosschecks_with_revised_xml"])}


def load_rows(path: Path) -> list:
    import gzip
    with gzip.open(path, "rt", encoding="utf-8") as f:
        return [json.loads(line) for line in f]


def main() -> None:
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--run", type=Path, default=DEFAULT_RUN)
    cli.add_argument("--output", type=Path, default=OUTPUT)
    cli.add_argument("--work", type=Path, default=DEFAULT_RUN / "electoral-commencement")
    cli.add_argument("--official-cache", type=Path, default=CACHE / "official")
    cli.add_argument("--replay", action="store_true", help="Rebuild Lean checks from saved ledgers without corpus archives")
    cli.add_argument("--check-xml", action="store_true", help="Re-extract the proof inputs from cached official XML when replaying")
    args = cli.parse_args()
    out = args.output
    out.mkdir(parents=True, exist_ok=True)
    manifest_path = out / "source-receipts.json"
    manifest = json.loads(manifest_path.read_text())
    coverage_path = out / "coverage.json"
    bulk_path = out / "bulk-candidates.jsonl.gz"
    official_path = out / "official-readings.json"
    src = OfficialSources(args.official_cache, offline=True)
    if args.replay:
        coverage = json.loads(coverage_path.read_text())
        for key in ("rules", "outputs"):
            for subpath, sha in coverage[key].items():
                if digest(Path(subpath) if key == "rules" else out / subpath) != sha:
                    raise ValueError(f"Changed {key} contents at {subpath}")
        bulk = load_rows(bulk_path)
        sheet = json.loads(official_path.read_text())
        dates, history, caps, steps = [sheet[k] for k in ("calendar", "historical_calendar", "captures", "amendments")]
        if args.check_xml:
            rebuilt = source_setup(manifest, src)
            add_readings([], rebuilt[2], rebuilt[0])
            if json.dumps((dates, history, caps, steps), sort_keys=True) != json.dumps(rebuilt, sort_keys=True):
                raise ValueError("Official XML re-extraction differs from the ledger")
    else:
        dates, history, caps, steps = source_setup(manifest, src)
        bulk, inputs = collect_bulk(args.run)
        add_readings(bulk, caps, dates)
    proofs, checks = generated_checks(bulk, caps, dates, history, steps)
    kernels = verify_lean(args.work, proofs)
    counts = totals(bulk, caps, steps)
    if args.replay:
        if (kernels, checks, counts) != (coverage["kernel_batches"], coverage["checks"], coverage["counts"]):
            raise ValueError("Coverage or proof module handles differ from the saved evidence")
    else:
        write_rows(bulk_path, bulk)
        write_json(official_path, {"calendar": dates, "historical_calendar": history, "captures": caps, "amendments": steps})
        write_json(coverage_path, {"as_of": AS_OF, "counts": counts, "checks": checks,
                                   "kernel_batches": kernels, "scope_is_complete": False,
                                   "current_force_classified": False,
                                   "rules": {p: digest(Path(p)) for p in RULES},
                                   "inputs": {str(p): digest(p) for p in inputs},
                                   "outputs": {p.name: digest(p) for p in (manifest_path, bulk_path, official_path)}})
    print(json.dumps({"counts": counts, "checks": checks, "lean_kernel_batches": len(kernels)}, indent=2))


if __name__ == "__main__":
    main()
