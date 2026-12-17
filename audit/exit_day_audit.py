"""Reconcile exit-day start clauses with the Withdrawal Agreement Act."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from datetime import date, time, timedelta
from hashlib import sha256
from itertools import batched

from .bulk import json_file
from .clml import plain
from .commencement_catalogue import source_words
from .financial_repeal_proofs import lean_date
from .financial_status import read_effects
from .instrument_dates import CITED, DIRECT, WHOLE
from .primary_scope import printed_date, proper_date, write_rows
from .reul_audit import AS_OF, RESULT, plate_text
from .sources import CACHE, LEG, META, OfficialSources, identifier

INPUT = RESULT.parent / "instrument-commencement" / "instruments.jsonl.gz"
OUTPUT = RESULT.parent / "exit-day-commencement"
WORK = CACHE / "exit-day"
ACT = "ukpga/2020/1"
EXIT = date(2020, 1, 31)
IP = date(2020, 12, 31)
ANCHORS = {"exit day": "exitDay", "ip completion day": "ipCompletionDay",
           "implementation period completion day": "ipCompletionDay"}
EVENT = "|".join(ANCHORS)
MENTIONS = re.compile(rf"\b(?:{EVENT})\b", re.IGNORECASE)
AT_EVENT = re.compile(rf"(on|immediately before|immediately after) ({EVENT})")
CIVIL_ADJACENT = re.compile(rf"(?:on )?the day (immediately before|before|after) (?:that on which )?({EVENT})(?: falls)?")
LATER = re.compile(rf"on (?:whichever is )?the later of ({EVENT}) or (?:on )?(.+)")
DAY_AFTER_MAKING = re.compile(r"the day after the day on which (?:these regulations are|they are|it is) made")
MADE_OFFSET = re.compile(r"(\d+) days? after being made")
LAYING_OFFSET = re.compile(r"the (\d+)(?:st|nd|rd|th) day after the day on which "
                          r"(?:these regulations are|they (?:are|were)) laid(?: before parliament)?")
QUALIFIER = re.compile(r"\s*,?\s+(?=(?:subject to|except|apart from|and have effect)\b)")
CITED_QUALIFIED = re.compile(r"may be cited as .+? and ((?:save for|subject to) .+?) comes? into (?:force|operation) (.+)")
LATER_PART = re.compile(r"[^,]+, (?:apart from|except for) ([^,]+),? which comes? into (?:force|operation) (.+)")
SCOPE_PARAGRAPH = "Sch. 5 para. 1(1)"
OVERRIDE_WORDS = "paragraph 1(1) of schedule 5 to the european union (withdrawal agreement) act 2020 does not apply"
SELF = {"uksi/2020/56", "uksi/2020/61", "uksi/2020/90", "uksi/2020/91", "ssi/2020/18", "wsi/2020/104"}
WALES_ORDER, WALES_TARGET = "wsi/2020/93", "wsi/2019/115"
VAT_ORDER, VAT_TARGET = "uksi/2020/87", "uksi/2019/513"
POTATOES_ORDER, POTATOES_TARGET = "wsi/2020/1573", "wsi/2019/738"
ALIASES = {"uksi/2020/93": WALES_ORDER, "uksi/2020/104": "wsi/2020/104"}
NUMBERING = {
    "uksi": ("uksi/1948/1", "regulation-3", "calendar year in which they are made"),
    "wsi": ("uksi/1948/1", "regulation-3", "calendar year in which they are made"),
    "ssi": ("ssi/2011/195", "regulation-3", "calendar year in which it was made"),
    "nisr": ("nisi/1979/1573", "article-5", "forthwith to send to the Department for registration"),
}
PRINTED_TIME = re.compile(r"\b(1[0-2]|[1-9])(?:[.:]([0-5]\d))?\s*([ap])\.?m\.?", re.IGNORECASE)
OPENING = re.compile(r"^(?:regulation|article|rule)/1(?:/|$)")


def receipt(capture):
    return {"url": capture.url, "sha256": capture.digest}


def require(text, *phrases):
    for phrase in phrases:
        if phrase.casefold() not in text.casefold():
            raise ValueError(f"Expected {phrase!r} in {text!r}")


def normalized(words):
    return plain(words).casefold().replace("dayand", "day and").replace("schedule5", "schedule 5").replace(" ,", ",")


def authorities(sources, feed):
    provision = sources.document(f"{ACT}/schedule/5/paragraph/1", AS_OF)
    words = plate_text(provision, "schedule-5-paragraph-1")
    require(words, "made before exit day", "or any other enactment", "immediately before IP completion day",
            "does not apply so far as it is expressly disapplied", "particular cases or descriptions of case")
    start = sources.document("uksi/2020/75", "made")
    require(plate_text(start, "regulation-3"), "come into force immediately before exit day",
            "paragraph 1(1) and (2) of Schedule 5")
    exit_definition = sources.document("ukpga/2018/16/section/20", "2020-12-31")
    ip_definition = sources.document(f"{ACT}/section/39", AS_OF)
    require(plate_text(exit_definition, "section-20"), "31 January 2020 at 11.00 p.m.")
    require(plate_text(ip_definition, "section-39"), "“IP completion day” means 31 December 2020 at 11.00 p.m")
    numbering = {}
    for series, (item, path, phrase) in NUMBERING.items():
        capture = sources.document(item, "2019-12-31")
        require(plate_text(capture, path), phrase)
        if series == "nisr":
            require(plate_text(capture, "article-6"), "separate series of numbers being kept for each year")
        numbering[series] = {**receipt(capture), "provision": path}

    effects = read_effects({"item": ACT, "effects": feed}, sources)
    disapplications = {
        row["affecting_act"]: row for row in effects
        if row["type"] == "disapplied" and row["attributes"].get("AffectedProvisions") == SCOPE_PARAGRAPH
    }
    if set(disapplications) != SELF | {WALES_ORDER, VAT_ORDER}:
        raise ValueError("The disapplications in the captured changes feeds require review")

    annotated, link_errors = {}, []
    for node in provision.root.iter(LEG + "Commentary"):
        if node.get("Type") != "C":
            continue
        wording = plain("".join(node.itertext()))
        if not wording.startswith(SCOPE_PARAGRAPH + " disapplied"):
            continue
        [citation] = [identifier(n.attrib["URI"]) for n in node.iter(LEG + "Citation") if n.get("URI")]
        order = ALIASES.get(citation, citation)
        annotated[order] = node.attrib["id"]
        for n in node.iter(LEG + "CitationSubRef"):
            printed = identifier(n.attrib["URI"])
            if not printed.startswith(citation + "/"):
                actual_document = sources.document(order, "made")
                intended_provision = n.attrib["SectionRef"]
                require(normalized(plate_text(actual_document, intended_provision)), OVERRIDE_WORDS)
                expected = order + "/" + intended_provision.replace("-", "/")
                if intended_provision != "regulation-1-2" or printed != "uksi/2020/93/regulation/1/2":
                    raise ValueError(f"Review unexpected editorial link {printed} for {order}")
                link_errors.append({"annotation": node.attrib["id"], "wording": wording,
                                    "published_target": printed, "intended_target": expected,
                                    "source": receipt(provision), "intended_source": receipt(actual_document)})
    if set(annotated) != set(disapplications):
        raise ValueError("Dated annotations and changes feed disagree on which instruments disapply deferral")

    original = {}
    for order, effect in sorted(disapplications.items()):
        doc = sources.document(order, "made")
        path = {VAT_ORDER: "regulation-3", WALES_ORDER: "regulation-2"}.get(order, "regulation-1")
        text = plate_text(doc, path)
        require(normalized(text), OVERRIDE_WORDS)
        target = {VAT_ORDER: VAT_TARGET, WALES_ORDER: WALES_TARGET}.get(order, order)
        if target != order and target not in {identifier(n.get("URI", "")) for n in doc.root.iter(LEG + "Citation")}:
            raise ValueError(f"{order}: the cited target is not {target}")
        scope = {"kind": "wholeInstrument"}
        if order == VAT_ORDER:
            require(plate_text(doc, "regulation-2"), "Exit day is the day appointed",
                    "regulation 4(1) and (2)", "regulation 2, so far as relating to regulation 4(1) and (2)")
            require(text, "does not apply to regulation 2")
            require(plate_text(sources.document(target, "made"), "regulation-1"),
                    "the Treasury may by regulations under section 52", "appoint")
            scope = {"kind": "scopedVATAppointment", "whole": ["4/1", "4/2"], "qualified": ["2"]}
        elif order == WALES_ORDER:
            require(text, "does not apply to the Elections (Wales) (Amendment) (EU Exit) Regulations 2019")
            require(plate_text(doc, "regulation-1"), "come into force on the day after the day on which they are made")
        else:
            require(normalized(text), "into force immediately before exit day" if order == "uksi/2020/56" else "into force on exit day")
        original[order] = {"target": target, "scope": scope, "wording": text, "provision": path,
                           "source": receipt(doc), "effect_id": effect["effect_uri"], "annotation": annotated[order]}
    return {"deferral": receipt(provision), "commencement": receipt(start), "exit_day": receipt(exit_definition),
            "ip_completion_day": receipt(ip_definition), "numbering": numbering, "official_effects": feed,
            "disapplications": original, "seed_potatoes": seed_potato_history(sources),
            "exit_definition_history": exit_definition_history(sources),
            "editorial_links": sorted(link_errors, key=lambda row: row["intended_target"])}


def exit_definition_history(sources):
    original = sources.document("ukpga/2018/16/section/20", "enacted")
    require(plate_text(original, "section-20-1"), "“exit day” means 29 March 2019 at 11.00 p.m.")
    edits = []
    for item, moment, names, prior in (
        ("uksi/2019/718", ("2019-03-28", "12:40:00"), ("22 May 2019", "12 April 2019"), ("2019-03-29",)),
        ("uksi/2019/859", ("2019-04-11", "15:15:00"), ("31 October 2019",), ("2019-04-12", "2019-05-22")),
        ("uksi/2019/1423", ("2019-10-30", "14:06:00"), ("31 January 2020",), ("2019-10-31",)),
    ):
        doc = sources.document(item, "made")
        operative = plate_text(doc, "regulation-1")
        change = plate_text(doc, "regulation-2")
        require(operative, "come into force immediately after they are made")
        require(change, "Section 20 of the European Union (Withdrawal) Act 2018", *names)
        if paired_date(doc, "Made", "MadeDate") != moment:
            raise ValueError(f"{item}: making metadata and printed date or clock disagree")
        edits.append({"authority": receipt(doc), "made_day": moment[0], "made_time": moment[1],
                      "prior_days": list(prior), "commencement": operative, "substitution": change})
    return {"original": receipt(original), "edits": edits}


def seed_potato_history(sources):
    authored = sources.document(POTATOES_TARGET, "made")
    amended = sources.document(POTATOES_TARGET, AS_OF)
    amendment = sources.document(POTATOES_ORDER, "made")
    proposed = plate_text(authored, "regulation-1-3")
    start = plate_text(amendment, "regulation-1-2-b")
    changes = {section: plate_text(amendment, section) for section in ("regulation-2-2", "regulation-2-4")}
    require(proposed, "Regulations 3 and 4 come into force on the day one year after the day on which exit day falls")
    require(start, "regulations 2 and 4 come into force immediately before implementation period completion day")
    require(changes["regulation-2-2"], "omit “, apart from regulations 3 and 4,”", "omit paragraph (3)")
    require(changes["regulation-2-4"], "Omit regulations 3 and 4")
    if POTATOES_TARGET not in {identifier(n.get("URI", "")) for n in amendment.root.iter(LEG + "Citation")}:
        raise ValueError(f"{POTATOES_ORDER}: could not confirm the identified seed potato regulations")
    if any(plate_text(amended, path).strip(" .…") for path in ("regulation-1-3", "regulation-3", "regulation-4")):
        raise ValueError(f"Unexpected operative text for the omitted provisions at {amended.url}")
    feed = json.loads((WORK / "wsi-2019-738.json").read_text())
    effects = read_effects({"item": POTATOES_TARGET, "effects": feed}, sources)
    placements = {"reg. 1(3)", "reg. 3", "reg. 4"}
    omissions = [row for row in effects if row["affecting_act"] == POTATOES_ORDER and row["type"] == "omitted"
                 and row["affected_label"] in placements]
    if len(omissions) != 3:
        raise ValueError("The changes feed did not identify all three seed potato omissions")
    return {"target": POTATOES_TARGET, "original": receipt(authored), "dated": receipt(amended),
            "original_second_stage": proposed, "amendment": receipt(amendment), "commencement": start,
            "changes": changes, "official_effects": feed, "omissions": omissions,
            "recorded_commencements": [row for row in effects if row["type"] == "coming into force"
                                       and row["affected_label"] in placements]}


def paired_date(doc, metadata, plate):
    if doc is None:
        return "", ""
    prelims = doc.root.find(f"{LEG}Secondary/{LEG}SecondaryPrelims")
    if prelims is None:
        return "", ""
    elements = list(doc.root.iter(META + metadata))
    if len(elements) != 1:
        return "", ""
    [details] = elements
    transcribed = [plain(" ".join(n.itertext())) for n in prelims.findall(LEG + plate)]
    printed = {d for text in transcribed for d in printed_date(text)}
    day = details.get("Date", "")
    if printed != {day} or not proper_date(day):
        return "", ""
    stamp = details.get("Time", "")
    if stamp:
        printed_times = {
            time(int(hour) % 12 + (12 if meridiem.casefold() == "p" else 0), int(minute or 0))
            for text in transcribed for hour, minute, meridiem in PRINTED_TIME.findall(text)
        }
        # A same-day making needs agreement on the time, as well as the date.
        if printed_times != {time.fromisoformat(stamp)}:
            stamp = ""
    return day, stamp


def commencement_words(words, is_exception):
    text = normalized(words).rstrip(". ")
    if is_exception and " and " + OVERRIDE_WORDS in text:
        text = text.partition(" and " + OVERRIDE_WORDS)[0]
    text = re.sub(r"^(these rules) shall be cited as ", r"\1 may be cited as ", text)
    if match := re.fullmatch(r"these regulations, (apart from [^,]+), come into force (.+)", text):
        return match[2], match[1]
    if match := WHOLE.fullmatch(text):
        body = match["body"]
        if clause := DIRECT.fullmatch(body) or CITED.fullmatch(body):
            return clause["when"], (match["scope"] or "").strip(" ,")
        if scoped := CITED_QUALIFIED.fullmatch(body):
            return scoped[2], scoped[1]
    if match := re.fullmatch(r"the title of these regulations is .+? and they come into force (.+)", text):
        return match[1], ""
    return "", ""


def formula(words, is_exception):
    when, leading = commencement_words(words, is_exception)
    if when and MENTIONS.search(when) is None:
        return {"kind": "otherTrigger"}, leading
    if when == "on exit day, or, if they are made on or after exit day, on the day after the day on which they are made":
        return {"kind": "exitUnlessMadeLater"}, leading
    if (later := LATER_PART.fullmatch(when)) and AT_EVENT.fullmatch(later[2]):
        when, tail = later[2], later[1]
    elif qualifier := QUALIFIER.search(when):
        when, tail = when[:qualifier.start()].rstrip(" ,"), when[qualifier.end():]
    else:
        tail = ""
    scope = " ".join(filter(None, (leading, tail)))
    when = re.sub(r" \(within the meaning of section 20 of the european union \(withdrawal\) act 2018\s*\)$", "", when)
    when = when.removesuffix(" within the meaning of section 39(1) of the eu (withdrawal agreement) act 2020")
    if match := AT_EVENT.fullmatch(when):
        anchor = ANCHORS[match[2]]
        if match[1] == "immediately after":
            return {"kind": "immediatelyAfter", "anchor": anchor}, scope
        return {"kind": "atEvent", "anchor": anchor,
                "relation": {"on": "on", "immediately before": "immediatelyBefore"}[match[1]]}, scope
    if match := CIVIL_ADJACENT.fullmatch(when):
        kind = "calendarDaysBefore" if match[1].endswith("before") else "calendarDaysAfter"
        return {"kind": kind, "anchor": ANCHORS[match[2]], "offset": 1}, scope
    if when == "on the twentieth day after exit day":
        return {"kind": "calendarDaysAfter", "anchor": "exitDay", "offset": 20}, scope
    if match := LATER.fullmatch(when):
        if DAY_AFTER_MAKING.fullmatch(match[2]):
            basis, offset = "making", 1
        elif relative := MADE_OFFSET.fullmatch(match[2]):
            basis, offset = "making", int(relative[1])
        elif relative := LAYING_OFFSET.fullmatch(match[2]):
            basis, offset = "laying", int(relative[1])
        else:
            return {"kind": "unresolved"}, scope
        return {"kind": "laterOfEventAndDaysAfter", "anchor": ANCHORS[match[1]], "basis": basis, "offset": offset}, scope
    return {"kind": "unresolved"}, scope


def assessment(rule, facts):
    kind, anchor = rule["kind"], rule.get("anchor", "exitDay")
    if kind == "unresolved":
        return {"gap": "commencementText"}
    if kind == "otherTrigger":
        return {"kind": "outsideRule"}
    day = EXIT if anchor == "exitDay" else IP
    if kind == "calendarDaysBefore":
        return {"kind": "civilDay", "day": (day - timedelta(days=rule["offset"])).isoformat()}
    if kind == "exitUnlessMadeLater":
        if facts["made_before_exit"] == "ruledOut" and facts["making"]["kind"] == "exact":
            start = date.fromisoformat(facts["making"]["day"]) + timedelta(days=1)
            return {"kind": "civilDay", "day": start.isoformat()}
        if facts["made_before_exit"] != "established":
            return {"gap": "instrumentMakingTime"}
    if anchor == "exitDay" and facts["disapplied"] == "ruledOut":
        if facts["made_before_exit"] == "unverified":
            return {"gap": "instrumentMakingTime"}
        if facts["made_before_exit"] == "established":
            day = IP
    if kind == "calendarDaysAfter":
        return {"kind": "civilDay", "day": (day + timedelta(days=rule["offset"])).isoformat()}
    if kind == "calendarYearsAfter":
        return {"kind": "civilDay", "day": day.replace(year=day.year + rule["offset"]).isoformat()}
    if kind == "laterOfEventAndDaysAfter":
        evidence = facts[rule["basis"]]
        if evidence["kind"] == "unknown":
            return {"gap": "instrumentMakingTime"}
        other = date.fromisoformat(evidence["day"]) + timedelta(days=rule["offset"])
        if other > day:
            return {"kind": "civilDay", "day": other.isoformat()} if evidence["kind"] == "exact" else {"gap": "instrumentMakingTime"}
    boundary = "afterEvent" if kind == "immediatelyAfter" else (
        "beforeEvent" if rule.get("relation") == "immediatelyBefore" else "atEvent")
    return {"kind": boundary, "day": day.isoformat(), "clock": "23:00:00"}


def original_capture(sources, act):
    try:
        return sources.document(act, "made")
    except FileNotFoundError:
        if act == "uksi/2019/1366":
            return sources.document(f"{act}/regulation/1", "made")
        return None


def date_fact(day, bound=None):
    if day:
        return {"kind": "exact", "day": day}
    if bound:
        return {"kind": "noLaterThan", "day": bound.isoformat()}
    return {"kind": "unknown"}


def source_facts(act, doc, authority):
    year = int(act.split("/")[1])
    made, stamp = paired_date(doc, "Made", "MadeDate")
    laid, _ = paired_date(doc, "Laid", "LaidDate")
    bound = date(year, 12, 31) if year < EXIT.year else None
    if made and (making_day := date.fromisoformat(made)) == EXIT:
        before = "unverified" if not stamp else "established" if time.fromisoformat(stamp) < time(23) else "ruledOut"
    elif made:
        before = "established" if making_day < EXIT else "ruledOut"
    else:
        before = "established" if bound else "unverified"
    return {"making": date_fact(made, bound), "laying": date_fact(laid), "made_before_exit": before,
            "under_enactment": "established", "disapplied": "established" if authority else "ruledOut"}


def reading(act, wording, origin, doc, authority, **extra):
    rule, scope = formula(wording, authority is not None)
    if not any(s["origin"] != "mirror" for s in origin):
        rule = {"kind": "unresolved"}
    facts = source_facts(act, doc, authority)
    return {"act": act, "wording": wording, "sources": origin, "qualification": scope, "formula": rule,
            "evidence": facts, "original_capture": receipt(doc) if doc else None,
            "disapplication": authority, "reading": assessment(rule, facts), **extra}


def recover_opening(row, doc, override):
    if doc is None or "gap" not in row["reading"]:
        return row
    alternatives = [
        reading(row["act"], words, [{"origin": "original_CLML", **receipt(doc), "path": locator}],
                doc, override, cohort=row["cohort"], title=row["title"],
                screening={"wording": row["wording"], "sources": row["sources"],
                           "attribution_issue": row.get("attribution_issue", "")})
        for locator, passages in source_words(doc, row["act"]).items()
        if OPENING.match(locator) or (row["act"], locator) == ("ssi/2019/131", "regulation/2")
        for words in passages if MENTIONS.search(words) and not words.startswith(("“", "‘", '"'))
    ]
    resolved = [candidate for candidate in alternatives if "gap" not in candidate["reading"]]
    return resolved[0] if len(resolved) == 1 else row


def ledger(path, sources, verified):
    disapplications = verified["disapplications"]
    whole_overrides = {row["target"]: row for row in disapplications.values() if row["scope"]["kind"] == "wholeInstrument"}
    with gzip.open(path, "rt", encoding="utf-8") as data:
        for line in data:
            entry = json.loads(line)
            act = entry["act"]
            matching = [clause for clause in entry["clauses"] if MENTIONS.search(clause["wording"])]
            if not matching:
                continue
            doc = original_capture(sources, act)
            for clause in matching:
                override = whole_overrides.get(act)
                row = reading(act, clause["wording"], clause["sources"], doc, override,
                              cohort="instrument_date_screen", title=entry["title"])
                if clause["attribution_issue"]:
                    row.update(formula={"kind": "unresolved"}, reading={"gap": "commencementText"},
                               attribution_issue=clause["attribution_issue"])
                yield recover_opening(row, doc, override)

    for act in (WALES_TARGET, "uksi/2020/56"):
        doc = sources.document(act, "made")
        words = next(plain("".join(n.itertext())) for n in doc.root.iter(LEG + "Text")
                     if MENTIONS.search("".join(n.itertext())) and "into force" in "".join(n.itertext()))
        yield reading(act, words, [{"origin": "original_CLML", **receipt(doc), "path": "regulation/1"}], doc,
                      disapplications[WALES_ORDER if act == WALES_TARGET else act], cohort="official_override")

    doc = sources.document(VAT_ORDER, "made")
    words = plate_text(doc, "regulation-2")
    facts = source_facts(VAT_ORDER, doc, disapplications[VAT_ORDER])
    rule = {"kind": "atEvent", "anchor": "exitDay", "relation": "on"}
    yield {"act": VAT_TARGET, "wording": words, "sources": [{"origin": "original_CLML", **receipt(doc), "path": "regulation/2"}],
           "qualification": "Regulation 4(1) and (2), and regulation 2 so far as relating to those paragraphs",
           "formula": rule, "reading": assessment(rule, facts), "evidence": facts, "original_capture": receipt(doc),
           "disapplication": disapplications[VAT_ORDER], "cohort": "official_override"}

    doc = sources.document(POTATOES_TARGET, "made")
    words = verified["seed_potatoes"]["original_second_stage"]
    rule = {"kind": "calendarYearsAfter", "anchor": "exitDay", "offset": 1}
    facts = source_facts(POTATOES_TARGET, doc, None)
    yield {"act": POTATOES_TARGET, "wording": words, "sources": [
        {"origin": "original_CLML", **receipt(doc), "path": "regulation/1/3"}],
           "qualification": "Regulations 3 and 4", "formula": rule, "reading": assessment(rule, facts),
           "evidence": facts, "original_capture": receipt(doc), "disapplication": None,
           "cohort": "official_second_stage", "disposition": "omitted_before_scheduled_start"}


def formula_term(rule):
    kind = rule["kind"]
    if kind in {"unresolved", "otherTrigger", "exitUnlessMadeLater"}:
        return f".{kind}"
    term = f".{kind} .{rule['anchor']}"
    if "relation" in rule:
        term += f" .{rule['relation']}"
    if "basis" in rule:
        term += f" .{rule['basis']}"
    if "offset" in rule:
        term += f" {rule['offset']}"
    return term


def date_term(evidence):
    return f".{evidence['kind']}" + (f" {lean_date(evidence['day'])}" if "day" in evidence else "")


def proposition(row):
    facts, observed = row["evidence"], row["reading"]
    fact_term = (f"⟨{date_term(facts['making'])}, {date_term(facts['laying'])}, .{facts['made_before_exit']}, "
                 f".{facts['under_enactment']}, .{facts['disapplied']}⟩")
    if "gap" in observed:
        outcome = f".needsEvidence .{observed['gap']}"
    elif observed["kind"] == "outsideRule":
        outcome = ".outsideRule"
    else:
        day = lean_date(observed["day"])
        time_term = day if observed["kind"] == "civilDay" else f"⟨{day}, 82800⟩"
        outcome = f".established (.{observed['kind']} {time_term})"
    return f"readFormula ({formula_term(row['formula'])}) {fact_term} = {outcome}"


def prove(rows, evidence, work, jobs):
    work.mkdir(parents=True, exist_ok=True)
    propositions = list(dict.fromkeys(proposition(row) for row in rows))
    for row in evidence["editorial_links"]:
        propositions.append(f"{json.dumps(row['published_target'])} ≠ {json.dumps(row['intended_target'])}")
    second_stage = next(row for row in rows if row.get("disposition") == "omitted_before_scheduled_start")
    scheduled = lean_date(second_stage["reading"]["day"])
    propositions.append(f"compare (seedPotatoOmission.calendarDay) {scheduled} = .lt")
    for edit in evidence["exit_definition_history"]["edits"]:
        made = lean_date(edit["made_day"])
        instant = time.fromisoformat(edit["made_time"])
        seconds = instant.hour * 3600 + instant.minute * 60 + instant.second
        for prior in edit["prior_days"]:
            previous = lean_date(prior)
            propositions.append(f"UKLaw.ExitDayCommencement.strictlyBefore (.at ⟨{made}, {seconds}⟩) "
                                f"(.at ⟨{previous}, 82800⟩) = .established")
    tasks = []
    for i, batch in enumerate(batched(propositions, 32), 1):
        file = work / f"ExitDay{i:02d}.lean"
        file.write_text("import UKLaw.Legislation.ExitDayInstrumentStarts\n"
                        "open UKLaw.ExitDayInstrumentStarts\n\n"
                        + "\n".join(f"example : {prop} := by decide +kernel" for prop in batch) + "\n",
                        encoding="utf-8")
        tasks.append((file, len(batch)))

    def replay(task):
        path, count = task
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "checks": count, "sha256": sha256(path.read_bytes()).hexdigest()}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(replay, tasks))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replay", action="store_true", help="Replay Lean from the saved evidence readings")
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    path = OUTPUT / "readings.jsonl.gz"
    if args.replay:
        coverage = json.loads((OUTPUT / "coverage.json").read_text())
        for name, digest in coverage["artifacts"].items():
            if sha256((OUTPUT / name).read_bytes()).hexdigest() != digest:
                raise ValueError(f"Saved evidence changed at {name}")
        with gzip.open(path, "rt", encoding="utf-8") as zipped:
            rows = [json.loads(line) for line in zipped]
        evidence = json.loads((OUTPUT / "authorities.json").read_text())
        proof = prove(rows, evidence, WORK / "proofs", args.jobs)
        if proof != coverage["proof_batches"]:
            raise ValueError("Regenerated proof hashes differ")
        print(f"Replayed {sum(batch['checks'] for batch in proof)} checks for {len(rows)} readings")
        return
    sources = OfficialSources(CACHE / "official", offline=True)
    evidence = authorities(sources, json.loads((WORK / "ukpga-2020-1.json").read_text()))
    rows = list(ledger(INPUT, sources, evidence))
    proof = prove(rows, evidence, WORK / "proofs", args.jobs)
    OUTPUT.mkdir(parents=True, exist_ok=True)
    write_rows(path, rows)
    json_file(OUTPUT / "authorities.json", evidence)
    json_file(OUTPUT / "sources.json", sources.used)
    coverage = {
        "as_of": AS_OF.isoformat(), "readings": len(rows), "instruments": len({row["act"] for row in rows}),
        "screening_input_sha256": sha256(INPUT.read_bytes()).hexdigest(),
        "by_cohort": dict(Counter(row["cohort"] for row in rows)),
        "by_result": dict(Counter((row["reading"].get("kind") or row["reading"]["gap"]) for row in rows)),
        "by_anchor_day": dict(Counter(row["reading"].get("day", row["reading"].get("gap", "outsideRule"))
                                      for row in rows)),
        "qualified_readings": sum(bool(row["qualification"]) for row in rows),
        "official_openings_recovered": sum("screening" in row for row in rows),
        "original_captures": sum(bool(row["original_capture"]) for row in rows),
        "editorial_links": len(evidence["editorial_links"]), "disapplications": len(evidence["disapplications"]),
        "proof_batches": proof,
        "artifacts": {name: sha256((OUTPUT / name).read_bytes()).hexdigest()
                      for name in (path.name, "authorities.json", "sources.json")},
    }
    json_file(OUTPUT / "coverage.json", coverage)
    print(json.dumps(coverage, indent=2))


if __name__ == "__main__":
    main()
