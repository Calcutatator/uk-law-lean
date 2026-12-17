"""Check commencement authorities and provision evidence for a primary cohort."""

import argparse
import json
import re
from collections import Counter, defaultdict
from contextlib import ExitStack
from dataclasses import asdict, replace
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from . import northern_ireland_2016_assent as assent_2016
from . import primary_2018_commencement as reviewed_2018
from . import primary_lifecycle as lifecycle
from . import provision_assessment as assessment
from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import (
    EMPLOYMENT_ENFORCEMENT,
    EMPLOYMENT_LEAVE,
    enabling_sources,
    parent_title,
    read_appointments,
    source_words,
)
from .commencement_catalogue import proof_batches as appointment_proofs
from .environment_act_2021 import ACT as ENVIRONMENT_ACT
from .environment_act_2021 import reviewed_environment
from .instrument_date_audit import official_evidence, verified_making_day
from .northern_ireland_2022_assent import reconciled_assent, validate_assent_sources
from .primary_2019_commencement import MODELS as MODELS_2019
from .primary_2019_commencement import REVIEWS as REVIEWS_2019
from .primary_2019_commencement import reviewed_scope as reviewed_scope_2019
from .primary_2023_orders import (
    FRAUD_OLD,
    FRAUD_REPLACEMENT,
    fraud_appointments,
    removal_witnesses,
    review_removal,
)
from .primary_2024_events import (
    REPEAL,
    RWANDA,
    TRADE,
    TRADE_EXCLUSIONS,
    UNCRC,
    UNCRC_APPOINTED_EXCEPTIONS,
    UNCRC_ASSENT_EXCEPTIONS,
)
from .primary_cohort_events import LOCAL as CEMETERY
from .primary_cohort_events import WELSH as WELSH_EVENT
from .primary_cohort_events import WELSH_TARGET
from .primary_cohort_publication import legal_material
from .primary_cohort_sources import CATALOGUE, SECONDARY, WORK, catalogue
from .primary_commencement import (
    AS_OF,
    DAY,
    MAKER,
    MIXED_ASSENT_PERIOD,
    NUMBER,
    ORDERS,
    VERB,
    Rule,
    clause_rules,
    clean,
    effect_evidence,
    expected_day,
    prove,
    welsh_counterpart,
    whole_act_appointments,
)
from .primary_scope import printed_date
from .procurement import TRANSITION as PROCUREMENT_TRANSITION
from .procurement import reconciled_appointment_edition, transition_appointments
from .provision_commencement import day_term
from .provision_versions import edition
from .recovered_appointments import Order, Timing, provisions, require
from .sentencing_2020 import ACT as SENTENCING_ACT
from .sentencing_2020 import MODEL as SENTENCING_MODEL
from .sentencing_2020 import ORDER as SENTENCING_ORDER
from .sentencing_2020 import ordinary_commencement as sentencing_commencement
from .sources import CACHE, LEG, OfficialSources, identifier
from .welsh_registration_appointment import EVIDENCE as WELSH_REGISTRATION
from .welsh_registration_appointment import ORDER as REGISTRATION_ORDER
from .welsh_registration_appointment import PARENT as REGISTRATION_ACT

OUTPUT = Path("results/2026-12-11/primary-2025")
FIRE_SAFETY_ACT = "ukpga/2021/24"
FIRE_SAFETY_WALES_ORDER = "wsi/2021/1092"
FIRE_SAFETY_ENGLAND_ORDER = "uksi/2022/544"
APPROPRIATION_ACTS_2021 = {"ukpga/2021/6", "ukpga/2021/27"}
RETROACTIVE_APPROPRIATION = re.compile(
    rf"^The (?:increases? for which this section provides|adjustments made by virtue of this section|"
    rf"appropriations and other provision made by sections? [0-9]+ to [0-9]+) "
    rf"(?:is|are) to be treated as having had effect from the beginning of (?P<day>{DAY})\.$",
    re.IGNORECASE,
)
HEADING = re.compile(r"\b(?<!pre-)(?:commencement|coming into (?:force|operation))\b", re.IGNORECASE)
DIRECT_SUBJECT = re.compile(
    r"^(?:this (?:Act|Measure|Part|Chapter|section|paragraph)|sections? \d|Parts? \d|"
    r"Schedules? \d|paragraphs? \d|the amendments? made by)\b", re.IGNORECASE,
)
ASSENT_EVENT = (r"(?:(?:the day of )?Royal Assent|receiving Royal Assent|(?:the day )?(?:on which )?(?:(?:this Act|it) receives Royal Assent|"
                r"(?:this (?:Act|Measure)|it) is passed))")
SINGLE_DAY = re.compile(
    rf"(?:on {DAY}|on the day of Royal Assent|on the day after {ASSENT_EVENT}|"
    rf"on {ASSENT_EVENT}|(?:at the end of (?:the period of )?{NUMBER} (?:days?|months?|years?) "
    rf"beginning with|{NUMBER} (?:days?|months?|years?) after) {ASSENT_EVENT})", re.IGNORECASE,
)
IN_PART = re.compile(r"^in (?P<part>Part [0-9]+[A-Z]?)(?:,\s*(?P<scope>.+)|[—–])$", re.IGNORECASE)
STRUCTURAL_EXCEPTION = re.compile(r"^(?P<scope>this Part|Part [0-9]+),? except(?: for)? (?P<excluded>.+?)$", re.IGNORECASE)
PART_OMITTING_SECTION = re.compile(
    r"^(?P<part>Part [0-9]+[A-Z]?) \((?:other than|except) (?P<section>section [0-9]+[A-Z]?)\)$", re.IGNORECASE,
)
WITH_UNNUMBERED_SCHEDULE = re.compile(r"^(?P<section>section [0-9]+[A-Z]?) \(including the Schedule\)$", re.IGNORECASE)

# The originals of these Acts were checked for an express commencement
# provision. Financial authority for a specified year is a separate question.
DEFAULT_REVIEWED = frozenset({
    "nia/2021/4", "nia/2021/5", "ukpga/2021/6", "ukpga/2021/8", "ukpga/2021/9",
    "ukpga/2021/13", "ukpga/2021/27", "ukpga/2021/28", "ukpga/2021/29",
    "ukpga/2023/1", "ukpga/2023/2", "ukpga/2023/3", "ukpga/2023/5",
    "ukpga/2023/23", "ukpga/2023/27", "ukpga/2023/31", "ukpga/2023/43",
    "nia/2024/1", "nia/2024/4", "ukpga/2024/1", "ukpga/2024/4", "ukpga/2024/23",
    "nia/2025/1", "nia/2025/4", "ukpga/2025/3", "ukpga/2025/6", "ukpga/2025/19",
})

# These provisions explicitly qualify a wider commencement clause elsewhere in
# the same section. The schedules include the referred-to paragraph's address.
EXCEPTIONS = {
    ("asc/2025/3", "section/9/2"): ("section/9/3", "schedule/1/paragraph/22/2/a/i",
                                  "paragraph 22(2)(a)(i) of Schedule 1 comes into force when"),
}
OTHER_PROVISIONS = {
    ("ukpga/2025/14", "section/12/2"): "section/12/1",
    ("ukpga/2025/20", "section/15/2"): "section/15/1",
    ("ukpga/2025/27", "section/4/1"): "section/4/2",
}


def authority_passages(capture, owner):
    wording = {p: clean(" ".join(blocks)) for p, blocks in source_words(capture, owner).items()}
    headings = {}
    body = capture.root.find(f"./{LEG}Primary/{LEG}Body")
    require(body is not None, f"No body at {capture.url}")
    for group in body.iter(LEG + "P1group"):
        title, section = group.find(LEG + "Title"), group.find(LEG + "P1")
        if title is None or section is None:
            continue
        label = clean("".join(title.itertext()))
        if re.fullmatch(r"section-[0-9A-Za-z]+", section.get("id", "")) and HEADING.search(label):
            headings[section.attrib["id"].replace("-", "/")] = label
    passages = {p: words for p, words in wording.items()
                if "/".join(p.split("/")[:2]) in headings or (DIRECT_SUBJECT.match(words) and VERB.search(words))
                or (owner in APPROPRIATION_ACTS_2021 and RETROACTIVE_APPROPRIATION.fullmatch(words))}
    return wording, passages, headings


def checked_timing(wording):
    if retroactive := RETROACTIVE_APPROPRIATION.fullmatch(wording):
        day, = printed_date(retroactive["day"])
        yield Rule("temporalApplication", "namedDay", day)
        return
    rules = clause_rules(wording, "")
    for rule in rules:
        # A commencement passage can name two different clocks or use Royal
        # Assent only inside the description of another event. Only an exact
        # day expression supplies the unqualified date used by the projection.
        if rule.role == "commencement" and rule.timing in {
            "namedDay", "daysFromAssent", "monthsFromAssent", "monthsAndDaysBeginningFromAssent",
        }:
            verb = VERB.search(wording)
            tail = wording[verb.end():] if verb else wording
            tail = re.split(r":|, (?:except that|or if|subject to)\b| and has effect\b", tail, maxsplit=1, flags=re.IGNORECASE)[0]
            expression = tail.strip(" .;,—–")
            timing_pattern = MIXED_ASSENT_PERIOD if rule.timing == "monthsAndDaysBeginningFromAssent" else SINGLE_DAY
            if not timing_pattern.fullmatch(expression):
                yield Rule("commencement", "unresolved", day_evidence=tail.strip())
                continue
        yield rule


def exact_members(path, clauses, index):
    members = {}
    for member, text in clauses.items():
        if member.rpartition("/")[0] != path:
            continue
        words = text.rstrip(";.")
        if exception := PART_OMITTING_SECTION.fullmatch(words):
            part = lifecycle.resolved_subject(exception["part"], path, index)
            omitted = lifecycle.resolved_subject(exception["section"], path, index)
            if omitted and set(omitted) <= set(part[1:]):
                # The Part address includes the omitted section. Only the
                # remaining section addresses are roots for this member.
                roots = tuple(root for root in part[1:] if root not in omitted)
                if roots:
                    members[member] = roots
            continue
        if including := WITH_UNNUMBERED_SCHEDULE.fullmatch(words):
            roots = lifecycle.resolved_subject(including["section"], path, index)
            if roots and "schedule" in index.paths:
                members[member] = (*roots, "schedule")
            continue
        roots = lifecycle.resolved_subject(text, path, index)
        if roots:
            members[member] = roots
            continue
        if group := IN_PART.fullmatch(words):
            part = lifecycle.resolved_subject(group["part"], path, index)
            if group["scope"]:
                subroots = lifecycle.resolved_subject(group["scope"], path, index)
                children = {member: subroots} if subroots else {}
            else:
                children = exact_members(member, clauses, index)
            members.update({address: claims for address, claims in children.items()
                            if all(any(assessment.within(container, scope) for container in part) for scope in claims)})
    return members


def structural_subject(path, wording, clauses, index):
    verb = VERB.search(wording)
    if not verb:
        return (), {}
    subject = wording[:verb.start()].strip(" ,.;")
    if re.fullmatch(r"this (?:Act|Measure)(?: may be cited as .+ and)?", subject, re.IGNORECASE):
        return ("",), {}
    lead = re.fullmatch(r"(?:(this section) and )?the following(?: (?:sections|provisions)(?: of this Act)?)?",
                        subject, re.IGNORECASE)
    if lead:
        members = exact_members(path, clauses, index)
        own = lifecycle.resolved_subject("this section", path, index) if lead[1] else ()
        after = re.search(r"Royal Assent:\s*(.+?)[.]?$", wording, re.IGNORECASE)
        if after:
            own += lifecycle.resolved_subject(after[1], path, index)
        return tuple(dict.fromkeys((*own, *(r for paths in members.values() for r in paths)))), members
    # A comma may introduce a different kind of citation in a list. Preserve
    # numeric shorthand within each individual citation.
    with_substitutions = re.sub(r", (this (?:section|Part)|and (?:section|Schedule|Part))\b", r" and \1",
                                subject, flags=re.IGNORECASE).replace("and and ", "and ")
    return lifecycle.resolved_subject(with_substitutions, path, index), {}


def source_scopes(owner, path, wording, clauses, index):
    if delegate := OTHER_PROVISIONS.get((owner, path)):
        later = clauses[delegate]
        require("appoint" in later and ("other provisions" in wording or "rest of this Act" in wording
                                        or wording.endswith("subject to subsection (2).")),
                f"The commencement exception changed at {owner}/{path}")
        excluded, leaves = structural_subject(delegate, later, clauses, index)
        children = {p for p in clauses if p.rpartition("/")[0] == delegate}
        if excluded and (not children or children == leaves.keys()):
            return ("",), excluded, {}
        return (), (), {}
    verb = VERB.search(wording)
    if verb and (exception := STRUCTURAL_EXCEPTION.fullmatch(wording[:verb.start()].strip(" ,.;"))):
        included = lifecycle.resolved_subject(exception["scope"], path, index)
        excluded = lifecycle.resolved_subject(exception["excluded"], path, index)
        if included and excluded and all(any(assessment.within(root, p) for root in included) for p in excluded):
            return included, excluded, {}
    if assessment.SUBSTANTIVE_LIMIT.search(wording) or re.search(
        r"\b(?:for (?:remaining|other|the sole) purposes|and has effect|if|until)\b", wording, re.IGNORECASE,
    ):
        return (), (), {}
    included, members = structural_subject(path, wording, clauses, index)
    excluded = ()
    if exception := EXCEPTIONS.get((owner, path)):
        source, target, lead = exception
        require(lead in clauses[source] and target in index.paths, f"The commencement qualification changed at {owner}/{path}")
        excluded = (target,)
    return included, excluded, members


def primary_readings(owner, original, dated, index, sources, defaults, cases, assent_review=None):
    maker = MAKER[owner.split("/", 1)[0]]
    if assent_review:
        reconcile_date = assent_2016.reconciled_assent if owner in assent_2016.RECORDS else reconciled_assent
        assent = reconcile_date(owner, original, dated, assent_review)
    else:
        assent = lifecycle.read_assent(original)
    # Legislation (Wales) Act 2019 s. 3(1), as amended by S.I. 2019/1333.
    if maker == "welshAct" and owner != "anaw/2019/4" and assent["day"] < "2020-01-01":
        maker = "welshPrimaryUnder1978"
    wording, clauses, headings = authority_passages(original, owner)
    revised = authority_passages(dated, owner)[0] if dated else None
    differences = sorted(p for p in clauses if revised is not None and revised.get(p) != clauses[p])
    changed_sections = {"/".join(p.split("/")[:2]) for p in differences}
    result = {"act": owner, "maker": maker, "assent": assent, "headings": headings, "authority_text": clauses,
              "current_authority_differences": differences, "readings": [], "unparsed": []}
    rules = []

    def record(path, rule, included=(), excluded=(), members=None):
        outcome = expected_day(maker, assent["day"], rule)
        cases.append((maker, assent["day"], rule, outcome))
        result["readings"].append({"clause": path, "rule": asdict(rule), "outcome": outcome,
                                   "included": included, "excluded": excluded})
        if outcome[:2] != ("dated", "commencement") or not included:
            return
        source, url = (f"{owner}/{path}", original.url) if path else defaults[maker]
        inside = tuple(f"{owner}/{p}" if p else owner for p in included)
        outside = tuple(f"{owner}/{p}" for p in excluded)
        rules.append(lifecycle.SourceRule(assessment.Authority(source, outcome[2], inside, outside, None, "whole"),
                                         "expressClause" if path else "statutoryDefault", url))
        for member, roots in (members or {}).items():
            # Bind a feed's precise citation to the corresponding member of a
            # list. The exclusion still applies within the member's scope.
            rules.append(lifecycle.SourceRule(assessment.Authority(f"{owner}/{member}", outcome[2],
                         tuple(f"{owner}/{p}" for p in roots), outside, None, "whole"), "expressListMember", url))

    if owner in DEFAULT_REVIEWED or (owner == assent_2016.BUDGET and assent_review):
        require(not headings and not any(DIRECT_SUBJECT.match(w) and VERB.search(w) for w in wording.values()),
                f"An express commencement candidate needs review at {owner}")
        record(None, Rule("commencement", "statutoryDefault"), ("",))
    if owner == assent_2016.DEPARTMENTS and assent_review:
        require("section/3" in index.paths, "The Departments Act commencement section is missing")
        record(None, Rule("commencement", "statutoryDefault"), ("section/3",))
    for path, text in clauses.items():
        timings = tuple(checked_timing(text))
        if not timings:
            if VERB.search(text):
                result["unparsed"].append(path)
            continue
        stable = "/".join(path.split("/")[:2]) not in changed_sections
        scope = source_scopes(owner, path, text, clauses, index) if stable else ((), (), {})
        for rule in timings:
            record(path, rule, *scope)
    return result, tuple(dict.fromkeys(rules)), wording, revised


def reviewed_order_edition(item, original, controls, sources):
    if not controls.get("complete"):
        return "orderEffectCoverageIncomplete", None, []
    changes = [assessment.effect_record(effect, AS_OF) for *_, effect in assessment.raw_effects(sources, controls)
               if effect.get("Type", "").casefold() != "coming into force" or identifier(effect.get("AffectingURI", "")) != item]
    if not changes:
        return "noLaterOrderEffectRecorded", None, changes
    if item == PROCUREMENT_TRANSITION and (revised := reconciled_appointment_edition(sources, original, changes)):
        return "datedAmendmentReconciled", revised, changes
    signatures = {(r["affecting_act"], r["affecting_label"], r["affected_label"], r["type"]) for r in changes}
    if item == REGISTRATION_ORDER and signatures == {
        ("wsi/2026/117", "art. 2(a)", "art. 2 heading", "words omitted"),
        ("wsi/2026/117", "art. 2(b)", "art. 2", "words substituted"),
    } and len(changes) == 2:
        receipt = json.loads(WELSH_REGISTRATION.read_bytes())
        require(receipt["order"]["sha256"] == original.digest, "The Welsh registration order differs from the checked original")
        for key in ("revised", "amendment", "trigger_instrument"):
            assessment.pinned(sources, receipt[key])
        return "datedAmendmentReconciled", receipt["revised"], changes
    if item == "uksi/2026/3" and signatures == {
        ("uksi/2026/323", "reg. 9(2)", "reg. 2(10)(c)", "omitted"),
        ("uksi/2026/323", "reg. 9(3)(a)", "reg. 2(13)(b)", "word substituted"),
        ("uksi/2026/323", "reg. 9(3)(b)", "reg. 2(13)(b)", "words omitted"),
    } and len(changes) == 3:
        receipt = json.loads(EMPLOYMENT_LEAVE.read_bytes())
        require(receipt["order"]["sha256"] == original.digest, "The reviewed Employment Rights original differs")
        dated = assessment.pinned(sources, receipt["dated_order"])
        before, after = source_words(original, item), source_words(dated, item)
        difference = {p for p in before.keys() | after.keys() if before.get(p) != after.get(p)}
        require(difference == {"regulation/2/10/c", "regulation/2/13/b"} and "regulation/2/10/c" not in after
                and "104K(6)(d)" in " ".join(before["regulation/2/13/b"])
                and "104K(6)(d)" not in " ".join(after["regulation/2/13/b"]), "The January employment appointments need review")
        return "datedAmendmentReconciled", receipt["dated_order"], changes
    if item == "uksi/2026/323" and signatures == {("uksi/2026/954", "reg. 5", "reg. 7(2)", "word substituted")} and len(changes) == 1:
        receipt = json.loads(EMPLOYMENT_ENFORCEMENT.read_bytes())
        dated_reference = receipt["instruments"][item]["capture"]
        dated = assessment.pinned(sources, dated_reference)
        before, after = source_words(original, item), source_words(dated, item)
        path = "regulation/7/2"
        require(before.keys() == after.keys() and before[path] == ("Where this paragraph applies—",)
                and after[path] == ("Where this regulation applies—",) and all(before[p] == after[p] for p in before if p != path),
                "The amended employment transition affects different wording")
        return "datedAmendmentReconciled", dated_reference, changes
    if item == "ssi/2025/393" and len(changes) == 1:
        change, = changes
        if (change["type"], change["affecting_act"], change["affected_label"]) == ("words substituted", "ssi/2026/66", "reg. 2(2)"):
            amender = sources.document("ssi/2026/66", "made")
            revised = sources.document(item, str(AS_OF))
            amendment_words = source_words(amender, "ssi/2026/66")
            before = source_words(original, item)
            after = source_words(revised, item)
            clause = "regulation/2/2"
            old_text, new_text = " ".join(before[clause]), " ".join(after[clause])
            require("come into force on 11 February 2026" in " ".join(amendment_words["regulation/1"])
                    and 'for “23 March 2026” substitute “11 February 2026”' in " ".join(amendment_words[clause])
                    and old_text.replace("23 March 2026", "11 February 2026") == new_text
                    and before.keys() == after.keys() and all(before[p] == after[p] for p in before if p != clause),
                    "The revised Scottish victims' appointment needs review")
            return "datedAmendmentReconciled", {"url": revised.url, "sha256": revised.digest}, changes
    if item == "ssi/2025/106" and len(changes) == 1:
        change, = changes
        if (change["type"], change["affecting_act"], change["affected_label"]) == ("entries omitted", "ssi/2025/260", "sch. Pt. 3"):
            amender = sources.document("ssi/2025/260", "made")
            revised = sources.document(item, str(AS_OF))
            amendments = source_words(amender, "ssi/2025/260")
            before, after = election_tables(original), election_tables(revised)
            omitted = {f"Section {n}" for n in (*range(47, 58), 59)}
            require("omit the entries for sections 47 to 57 and 59" in " ".join(amendments["regulation/2"])
                    and "come into force on 30 September 2025" in " ".join(amendments["regulation/1/1"])
                    and "1 October 2025" in " ".join(source_words(original, item)["regulation/2/1/c"])
                    and before["1"] == after["1"] and before["2"] == after["2"]
                    and set(before["3"]) - set(after["3"]) == omitted
                    and set(after["3"]) <= set(before["3"]), "The omissions in the Scottish election order require review")
            return "datedAmendmentReconciled", {"url": revised.url, "sha256": revised.digest}, changes
    return "laterOrderEffectsNeedReview", None, changes


def election_tables(capture):
    tables = {}
    for part in capture.root.iter(LEG + "Part"):
        if not (match := re.fullmatch(r"schedule-part-(\d+)", part.get("id", ""))):
            continue
        rows = [tuple(plain("".join(node.itertext())) for node in row) for row in part.iter()
                if row.tag.rsplit("}", 1)[-1] == "tr"]
        require(rows[:2] == [("Column 1", "Column 2"), ("(Provisions of the Act)", "(Subject matter)")],
                f"The appointment table headings changed at {capture.url}")
        tables[match[1]] = tuple(label for label, _ in rows[2:] if label != "...")
    return tables


def election_appointments(order):
    opening = "regulation/2/1" if order.item == "ssi/2025/106" else "regulation/3/1"
    require("day appointed for the coming into force of the provisions of the Act specified in" in order.at(opening),
            f"The appointment introduction changed at {order.capture.url}")
    records = []
    available = election_tables(order.capture)
    used = set()
    for clause, wording in order.clauses(opening):
        match = re.fullmatch(rf"column 1 of the table in Part (\d+) of the schedule is ({DAY})(?:, and|[,\.])?", wording)
        require(match is not None, f"The table appointment date changed at {order.item}/{clause}")
        part, text = match.groups()
        day, = printed_date(text)
        used.add(part)
        timing = Timing(day, "namedDay", clause)
        for label in available[part]:
            citation = label.removesuffix(" and the schedule")
            appointment = order.appointment(clause, timing, [citation])
            if citation != label:
                schedule, = (p for p in order.index.paths if re.fullmatch(r"schedule(?:/\d+)?", p))
                appointment["included"].append(schedule)
                appointment["provision_citations"].append("the schedule")
            records.append({**appointment, "table_part": part, "table_row": label})
    require(used == available.keys(), f"A table appointment was omitted at {order.capture.url}")
    return records


def order_appointments(order):
    if order.item == PROCUREMENT_TRANSITION:
        return transition_appointments(order)
    if order.item in {FRAUD_OLD, FRAUD_REPLACEMENT}:
        return fraud_appointments(order)
    if order.item in {"ssi/2025/106", "ssi/2025/260"}:
        return election_appointments(order), []
    if order.item == FIRE_SAFETY_WALES_ORDER:
        require("section 4(2)(b) of the Fire Safety Act 2021" in order.authority_words
                and "the Welsh Ministers may by regulations made by statutory instrument appoint" in
                " ".join(source_words(order.parent, FIRE_SAFETY_ACT)["section/4/2/b"]),
                "The Welsh Fire Safety appointment's territorial authority differs")
        stages, unresolved = read_appointments(order, parent_title(order.parent))
        require(len(stages) == 1 and stages[0]["clause"] == "regulation/2"
                and stages[0]["included"] == ["section/1"] and not stages[0]["requirements"],
                "The Welsh Fire Safety appointment scope differs")
        return [{**stages[0], "territories": ("wales",), "territorial_authority": f"{FIRE_SAFETY_ACT}/section/4/2/b"}], unresolved
    if order.item == "uksi/2025/904":
        extent = "regulation/1/3"
        words = order.at(extent)
        require(words == "These Regulations extend to England and Wales, Scotland and Northern Ireland, except paragraph 23 of "
                "Schedule 12A to the Data Protection Act 2018 (inserted by Schedule 14 of the Act, commenced by regulation 2(z)), "
                "which extends to England and Wales and Northern Ireland only.", "The Data Act extent exception changed")
        group, = (node for node in order.parent.root.iter(LEG + "P1") if node.get("id") == "schedule-14-paragraph-1")
        require(any(plain("".join(node.itertext())) == "23" for patch in group.iter(LEG + "BlockAmendment")
                    for node in patch.iter(LEG + "Pnumber")), "The excluded Data Act insertion moved")
        introduction = order.at("regulation/2")
        qualifier = ", so far as not already in force (see section 142(2)(h) of the Act),"
        require(qualifier in introduction, "The Data Act remainder wording changed")
        basic = {**order.words, extent: ("These Regulations extend to England and Wales, Scotland and Northern Ireland.",),
                 "regulation/2": (introduction.replace(qualifier, ""),)}
        parsed, unresolved = read_appointments(replace(order, words=basic), parent_title(order.parent))
        stages = [{**stage, "remainder": True, "wording": {**stage["wording"], "regulation/2": introduction}}
                  for stage in parsed]
        target, = (stage for stage in stages if stage["clause"] == "regulation/2/z")
        require(target["included"] == ["schedule/14"] and not target["excluded"], "The Schedule 14 appointment changed")
        rest_uk = {**target, "territories": ("england", "wales", "northernIreland"), "other_source_clauses": [extent]}
        scotland = {**target, "territories": ("scotland",), "excluded": ["schedule/14/paragraph/1"],
                    "other_source_clauses": [extent]}
        note = {"clause": extent, "wording": words,
                "reason": "the Scottish extent within the block inserting Schedule 12A needs a provision-by-provision reading"}
        return [*(stage for stage in stages if stage is not target), rest_uk, scotland], [*unresolved, note]
    try:
        return read_appointments(order, parent_title(order.parent))
    except ValueError as error:
        if not str(error).startswith("Unresolved extent "):
            raise
        return [], [{"clause": "extent", "wording": "", "reason": str(error)}]


def appointment_sources(owner, original, items, captures, controls, sources, index, earlier):
    rows = []
    for item in sorted(items):
        prior = earlier.get(item, {})
        source = captures.get(item, prior.get("order_xml"))
        result = {"item": item, "original": source}
        rows.append(result)
        if prior.get("status") == "revoked_before_appointment":
            result.update(status=prior["status"], replacement=prior["replacement"], revocation_day=prior["revocation_day"])
            continue
        if not source or not source.get("sha256"):
            result["status"] = "originalUnavailable"
            continue
        original_order = assessment.pinned(sources, source)
        later = controls.get(item, {})
        status, reviewed, changes = reviewed_order_edition(item, original_order, later, sources)
        result.update(authority_status=status, order_change_feed=later, later_order_effects=changes)
        if status == "laterOrderEffectsNeedReview" and (removal := review_removal(sources, item, original_order, changes)):
            result["appointment_removal"] = removal
            reviewed = removal["revised"]
            if reviewed is None:
                result.update(status="revokedBeforeFirstAppointment", authority_status="revokedBeforeFirstAppointment")
                continue
            result["authority_status"] = "datedAmendmentReconciled"
        dated = reviewed or (prior.get("dated_order_xml") if prior.get("parent") == owner else None)
        order = assessment.pinned(sources, dated) if dated else original_order
        preamble, parents = enabling_sources(order)
        result["enabling_acts"] = parents
        if owner not in parents:
            result["status"] = "enablingCitationUnresolved"
            continue
        _, anchors = official_evidence(sources, {original_order.url: original_order.digest}, AS_OF)
        made, reason = verified_making_day(anchors[item], AS_OF)
        if made is None and not anchors[item][0]["metadata_making_days"]:
            signatures = {e.attrib.get("Date") for e in original_order.root.iter(LEG + "DateSigned")}
            printed = set(anchors[item][0]["printed_making_days"])
            if len(printed) == 1 and signatures == printed and (checked := date.fromisoformat(next(iter(printed)))) <= AS_OF:
                made, reason = checked, "printedMakingDayAndSignature"
        if made is None:
            result.update(status="makingDayUnresolved", reason=reason)
            continue
        model = Order(item, order, original, index, preamble, made, source_words(order, item))
        stages, unresolved = order_appointments(model)
        result.update(status="read", parent=owner, order_xml=source, appointment_edition=dated or source,
                      made=made.isoformat(), making_day_basis=reason, appointments=stages, unresolved=unresolved)
        if dated:
            result["dated_order_xml"] = dated
            original_model = Order(item, original_order, original, index, preamble, made, source_words(original_order, item))
            original_stages, _ = order_appointments(original_model)
            result["original_appointments_changed_by_later_effects"] = [stage for stage in original_stages if stage not in stages]
    return rows


def event_authorities(owner, row, original, index, sources, events):
    if owner == reviewed_2018.CONTINUITY and (facts := events.get("reviewed_2018", {}).get(owner)):
        clause = "section/21"
        reading, = (r["outcome"] for r in row["readings"] if r["clause"] == clause)
        require(original.digest == facts["original"]["sha256"]
                and reading == ("dated", "commencement", facts["start_day"]),
                "The Welsh continuity Act's original commencement differs")
        # The dated edition marks the whole Act repealed. The reviewed
        # effects and original text establish its historical commencement.
        authority = assessment.Authority(f"{owner}/{clause}", facts["start_day"], (owner,), (), None, "whole")
        return (lifecycle.SourceRule(authority, "reviewedHistoricalWholeActStart", original.url),)
    if owner == CEMETERY and (facts := events.get("general_cemetery")):
        require(facts["act_xml"]["sha256"] == original.digest, "The cemetery event authority differs from the original")
        if "section/1/2" not in row["current_authority_differences"]:
            exclusions = tuple(f"{owner}/{p}" for p in facts["ordinary_exclusions"])
            return (lifecycle.SourceRule(assessment.Authority(f"{owner}/section/1/2", facts["ordinary_day"],
                                         (owner,), exclusions, None, "whole"), "generalDayWithEventExceptions", original.url),)
    if owner == WELSH_EVENT and (facts := events.get("welsh_planning")):
        require(facts["act_xml"]["sha256"] == original.digest, "The Welsh event authority differs from the original")
        assessment.pinned(sources, facts["commencement_order"])
        assessment.pinned(sources, facts["linked_xml"])
        if "section/9/3" not in row["current_authority_differences"]:
            return (lifecycle.SourceRule(assessment.Authority(f"{owner}/section/9/3", facts["target_day"],
                                         (f"{owner}/{WELSH_TARGET}",), (), None, "whole"), "linkedStatutoryEvent", original.url),)
    if owner == RWANDA and (facts := events.get("rwanda")):
        require(facts["act_xml"]["sha256"] == original.digest, "The Rwanda treaty commencement authority differs")
        return (lifecycle.SourceRule(assessment.Authority(f"{owner}/section/10/1", facts["start_day"],
                                     (owner,), (), None, "whole"), "linkedTreatyEntry", original.url),)
    if owner == TRADE and (facts := events.get("cptpp")):
        require(facts["act_xml"]["sha256"] == original.digest, "The CPTPP commencement authority differs")
        exclusions = tuple(facts["ordinary_exclusions"])
        require(exclusions == TRADE_EXCLUSIONS and all(p in index.paths for p in exclusions),
                "The CPTPP commencement exclusions differ")
        assessment.pinned(sources, facts["dated_act_xml"])
        if not any(path.startswith("section/7/") for path in row["current_authority_differences"]):
            return (
                lifecycle.SourceRule(assessment.Authority(f"{owner}/section/7/1", facts["start_day"], (owner,),
                                     tuple(f"{owner}/{p}" for p in exclusions), None, "whole"), "linkedTreatyEntry", original.url),
                lifecycle.SourceRule(assessment.Authority(f"{owner}/section/7/2/c", row["assent"]["day"],
                                     (f"{owner}/section/5/3", f"{owner}/section/5/7"), (), None, "whole"),
                                     "expressListMember", original.url),
            )
    if owner == UNCRC and (facts := events.get("uncrc")):
        require(facts["act_xml"]["sha256"] == original.digest, "The Scottish UNCRC commencement authority differs")
        for key in ("dated_act_xml", "early_order"):
            assessment.pinned(sources, facts[key])
        require(not list(assessment.raw_effects(sources, facts["early_order_changes"])), "The early UNCRC instrument has effects")
        covered = (*facts["assent_exceptions"], *facts["appointed_exceptions"])
        require(covered == (*UNCRC_ASSENT_EXCEPTIONS, *UNCRC_APPOINTED_EXCEPTIONS)
                and all(p in index.paths for p in covered), "The UNCRC commencement exclusions differ")
        if not any(path.startswith("section/47/") for path in row["current_authority_differences"]):
            return (lifecycle.SourceRule(assessment.Authority(f"{owner}/section/47/2/a", facts["ordinary_day"],
                                         (owner,), tuple(f"{owner}/{p}" for p in covered), None, "whole"),
                                         "sixMonthsAfterAssentWithEarlierStarts", original.url),)
    return ()


def event_ending(owner, sources, feed, events):
    if owner == assent_2016.BUDGET and feed.get("complete") and (facts := events.get("assents", {}).get(owner)):
        repeal = facts["repeal"]
        source = {key: repeal[key] for key in ("url", "sha256")}
        assessment.pinned(sources, source)
        effect, = (assessment.effect_record(item, AS_OF) for *_, item in assessment.raw_effects(sources, feed))
        require((effect["type"], effect["affected_label"], effect["affecting_act"], effect["affecting_label"],
                 [(stage["day"], stage["qualification"]) for stage in effect["stages"]])
                == ("repealed", "Act", assent_2016.REPEAL, "Sch. 5", [(repeal["day"], "whole")]),
                "The 2016 Budget Act repeal differs from the effects feed")
        return {"clause": f"{assent_2016.REPEAL}/schedule/5", "commencement_clause": events["default"]["clause"],
                "source": source, "effect": effect["attributes"]["URI"],
                "whole_act_boundary": {"boundary": "beginsDay", "day": repeal["day"]}}
    if owner == reviewed_2018.CONTINUITY and (facts := events.get("reviewed_2018", {}).get(owner)):
        feeds_path = reviewed_2018.OUTPUT / "transition-feeds.json"
        require(digest(feeds_path) == events["feeds_sha256"] and facts["effects"] == feed,
                "The Welsh continuity repeal review uses different effects feeds")
        observed = reviewed_2018.continuity(sources, json.loads(feeds_path.read_bytes()))
        require(json.loads(json.dumps(observed)) == facts, "The Welsh continuity repeal evidence differs")
        require(facts["start_records"] + 1 == feed["unique_entries"],
                "The Welsh continuity Act has further effects requiring review")
        return {
            "clause": f"{reviewed_2018.REPEAL_ORDER}/regulation/2",
            "commencement_clause": f"{reviewed_2018.REPEAL_ORDER}/regulation/1/2",
            "source": {key: facts["order"][key] for key in ("url", "sha256")},
            "effect": facts["repeal_record"]["attributes"]["URI"],
            "whole_act_boundary": {"boundary": "beginsDay", "day": facts["repeal_day"]},
        }
    if owner != RWANDA or not (facts := events.get("rwanda")):
        return None
    for key in ("repeal_source", "dated_repeal_source"):
        assessment.pinned(sources, facts[key])
    effects = [assessment.effect_record(effect, AS_OF) for *_, effect in assessment.raw_effects(sources, feed)
               if effect.get("Type", "").casefold() != "coming into force"]
    require(len(effects) == 1, "The Rwanda repeal is no longer the sole recorded later effect")
    effect, = effects
    require((effect["type"], effect["affected_label"], effect["affecting_act"], effect["affecting_label"],
             effect["attributes"].get("URI"), [s["day"] for s in effect["stages"]])
            == ("repealed", "Act", REPEAL, "s. 40", facts["repeal_effect_uri"], [facts["repeal_day"]]),
            "The verified repeal differs from the effects feed")
    return {"clause": f"{REPEAL}/section/40", "commencement_clause": f"{REPEAL}/section/65/3/a",
            "source": facts["repeal_source"], "effect": facts["repeal_effect_uri"],
            "whole_act_boundary": {"boundary": "beginsDay", "day": facts["repeal_day"]}}


def rwanda_extent(material, original, facts):
    source, current = material
    clause = facts["passages"]["section/9/1"]
    require(clause == "This Act extends to England and Wales, Scotland and Northern Ireland, subject as follows."
            and facts["amending_sections"] == ["section/7"], "The Act's original territorial extent changed")
    territories = tuple(assessment.TERRITORIES)
    require(all(v["extent"] in (None, territories) for edition in material for variants in edition.values() for v in variants),
            "The published Rwanda Act has an unexpected territorial reading")
    excluded = tuple(f"{RWANDA}/{p}" for p in facts["amending_sections"])
    corrected = {path: [dict(v, extent=territories) for v in variants] for path, variants in source.items()
                 if not any(assessment.within(root, path) for root in excluded)}
    return ({**source, **corrected}, current), {"source": {"url": original.url, "sha256": original.digest},
                                  "clause": f"{RWANDA}/section/9/1", "territories": territories,
                                  "original_addresses": len(corrected), "separate_amendment_extent": excluded}


def analyse_act(owner, entry, manifest, controls, events, sources, earlier, defaults, datasets, cases):
    original = assessment.pinned(sources, entry["original"])
    published = entry.get("dated", {})
    dated = assessment.pinned(sources, published) if "sha256" in published else None
    if dated:
        version = edition(dated.root)
        require(version is not None and version["act"] == owner and version["scope"] == "whole"
                and version["edition_selector"] == str(AS_OF), f"The date-specific capture is not a whole Act at {dated.url}")
    index = provisions(original)
    row, own_rules, words, revised = primary_readings(owner, original, dated, index, sources, defaults, cases["timing"],
                                                     assent_review=events.get("assents", {}).get(owner))
    feed = entry.get("effects", {})
    reviewed_ending = event_ending(owner, sources, feed, events)
    own_rules += event_authorities(owner, row, original, index, sources, events)
    reviewed_appointments = []
    if owner == ENVIRONMENT_ACT and (environment := events.get("environment_2021")):
        require(dated is not None, "The Environment Act scope review needs the dated edition")
        direct, environment_appointments, environment_receipt = reviewed_environment(
            sources, original, dated, feed, manifest["orders"], controls, index,
        )
        require(json.loads(json.dumps(environment_receipt)) == environment, "The Environment Act scope receipt differs")
        own_rules += direct
        reviewed_appointments.extend((rule, environment_receipt["northern_ireland"]["original"])
                                     for rule in environment_appointments)
        row["environment_commencement"] = {
            "two_month_feed_records": environment_receipt["feed_checks"]["two_month_records"],
            "northern_ireland_order": environment_receipt["northern_ireland"]["original"],
            "assembly_approval": environment_receipt["northern_ireland"]["assembly_approval"],
        }
    if owner == SENTENCING_ACT and (sentencing := events.get("sentencing_2020")):
        require(dated is not None, "The Sentencing Act scope review needs the dated edition")
        source = manifest["orders"][SENTENCING_ORDER]
        order = assessment.pinned(sources, source)
        rule, verified = sentencing_commencement(sources, original, dated, feed, order, controls[SENTENCING_ORDER], index)
        require(json.loads(json.dumps(verified)) == sentencing, "The Sentencing Act scope receipt differs")
        reviewed_appointments.append((rule, source))
        row["sentencing_commencement"] = {"instrument": source, "records_checked": verified["feed_records"],
                                         "general_date": verified["general_day"], "excluded": rule.authority.excluded}
    if scope := events.get("reviewed_2019", {}).get(owner):
        require(dated is not None, f"The commencement review needs the dated edition of {owner}")
        rules, verified = reviewed_scope_2019(sources, owner, original, dated, feed, manifest["orders"], controls, index)
        require(verified == scope, f"The reviewed commencement evidence differs at {owner}")
        reviewed_appointments.extend(rules)
        row["reviewed_commencement"] = verified["rules"]
    publisher = effect_evidence(sources, feed) if feed.get("complete") else []
    known_items = {r["affecting_act"] for r in publisher if SECONDARY.fullmatch(r["affecting_act"] or "")}
    known_items.update(item for item, o in earlier.items() if o.get("parent") == owner and o.get("order_xml"))
    known_items.update(o["replacement"] for item, o in earlier.items()
                       if item in known_items and o.get("status") == "revoked_before_appointment")
    orders = appointment_sources(owner, original, known_items, manifest["orders"], controls, sources, index, earlier)
    if owner == FIRE_SAFETY_ACT and revised is not None and words["section/4/5"] == revised.get("section/4/5"):
        trigger = next((order for order in orders if order["item"] == FIRE_SAFETY_ENGLAND_ORDER
                        and order.get("authority_status") == "noLaterOrderEffectRecorded"
                        and order.get("status") == "read"), None)
        if trigger is not None:
            require(words["section/4/5"] ==
                    "Section 3 comes into force at the same time as section 1 comes fully into force in relation to premises in England.",
                    "The Fire Safety guidance commencement condition differs")
            stage, = trigger["appointments"]
            require(stage["clause"] == "regulation/2" and stage["territories"] == ("england",)
                    and stage["included"] == ["section/1"] and not (stage["requirements"] or stage["excluded"] or stage["remainder"]),
                    "The English Fire Safety appointment does not establish a full start for section 1")
            authority = assessment.Authority(f"{owner}/section/4/5", stage["day"], (f"{owner}/section/3",), (), None, "whole")
            own_rules += (lifecycle.SourceRule(authority, "linkedEnglishFullCommencement", original.url),)
            row["linked_section_3_commencement"] = {"clause": authority.clause, "trigger": trigger["order_xml"],
                                                    "trigger_clause": stage["clause"], "day": stage["day"]}
    bindings = defaultdict(list)
    for rule in own_rules:
        bindings[rule.authority.clause].append((rule.authority, entry["original"]))
    # Revised and original order dates are comparable with the Act's feed
    # once the original has been checked for amendments and revocations.
    cleared = {r["item"] for r in orders if r.get("authority_status") in {"noLaterOrderEffectRecorded", "datedAmendmentReconciled"}}
    whole_appointments = whole_act_appointments(sources, owner, parent_title(original), orders)
    appointment_row = {"act": owner, "readings": [],
                       "whole_act_appointments": [a for a in whole_appointments if a["item"] in cleared]}
    appointment_bindings = assessment.authorities(appointment_row, [r for r in orders if r["item"] in cleared], index, sources)
    for clause, rules in appointment_bindings.items():
        bindings[clause].extend(rules)
    for rule, source in reviewed_appointments:
        bindings[rule.authority.clause].append((rule.authority, source))
    if owner == REGISTRATION_ACT and REGISTRATION_ORDER in cleared:
        receipt = json.loads(WELSH_REGISTRATION.read_bytes())
        require(receipt["parent"]["sha256"] == original.digest and receipt["targets"] == ["section/3", "section/4"],
                "The Welsh registration commencement targets differ")
        for leaf, target in zip("ab", receipt["targets"], strict=True):
            clause = f"{REGISTRATION_ORDER}/article/2/{leaf}"
            authority = assessment.Authority(clause, receipt["revised_day"], (f"{owner}/{target}",), (), None, "whole")
            bindings[clause].append((authority, receipt["revised"]))
        row["appointment_subject_to_statutory_conditions"] = {
            "conditions": f"{owner}/section/72/5", "appointment_source": receipt["revised"],
            "trigger_source": receipt["trigger_instrument"], "day": receipt["revised_day"], "targets": receipt["targets"],
        }
    original_paths = assessment.publication(original, owner, dated=False)
    current_paths = assessment.publication(dated, owner, dated=True) if dated else {}
    legal_paths, extent_authority = legal_material(owner, original, dated, index, (original_paths, current_paths))
    if reviewed_ending and owner == RWANDA:
        legal_paths, extent_authority = rwanda_extent(legal_paths, original, events["rwanda"])
    annotations = assessment.future_annotations(dated, owner) if dated else {}
    row["publisher_commencements"] = publisher
    if feed.get("complete"):
        addresses = original_paths.keys() | current_paths.keys() | {f"{owner}/{p}" for p in index.paths}
        evidence = assessment.indexed_effects(sources, row, feed, index, addresses,
                                              bindings, datasets["stages"], datasets["changes"], cases["stages"])
    else:
        evidence = ({}, {}, {}, {}, {}, [("affectedChangesFeedIncomplete", None)], Counter())
    verified_orders = [
        lifecycle.SourceRule(a, "appointmentWithOrderChangesChecked", source["url"])
        for readings in appointment_bindings.values()
        for a, source in readings if a.quality in {"whole", "remainder"}
    ]
    direct_rules = tuple(dict.fromkeys((*own_rules, *verified_orders, *(rule for rule, _ in reviewed_appointments))))
    by_root = lifecycle.path_index(direct_rules)
    endings = lifecycle.read_endings(row, words, revised)
    if reviewed_ending:
        endings.append(reviewed_ending)
    fixed_endings = [lifecycle.Ending(**e["whole_act_boundary"]) for e in endings if e["whole_act_boundary"]]
    require(len(fixed_endings) <= 1, f"More than one whole ending at {owner}")
    ending = fixed_endings[0] if fixed_endings else None
    lifecycle_counts = Counter()

    def provision_reading(provision):
        datasets["provisions"](provision)
        direct = dict(provision, corroborated_dates=(), dates_from_clauses_with_differing_feed_dates=(),
                      remainder_appointments=())
        if reviewed_ending:
            for key in ("later_effects", "unresolved_targets_in_act"):
                direct[key] = [effect for effect in direct[key] if effect != reviewed_ending["effect"]]
        if ending is None and endings:
            direct["unresolved_targets_in_act"] = [*direct["unresolved_targets_in_act"], "endingNeedsReview"]
        reading = lifecycle.project(direct, direct_rules, by_root, legal_paths,
                                    {}, ending, cases["scope"], cases["lifecycle"])
        lifecycle_counts[reading["start"][0]] += 1
        datasets["lifecycle"](reading)

    counts = assessment.project(owner, original_paths, current_paths, bool(dated), annotations,
                                evidence, provision_reading, cases["editions"])
    del row["publisher_commencements"]
    row.update(title=entry["title"], sources={"original": entry["original"], "dated": published, "effects": feed},
               direct_authorities=[asdict(r) for r in direct_rules], orders=orders, whole_act_appointments=whole_appointments, endings=endings,
               counts=dict(counts), lifecycle_counts=dict(lifecycle_counts))
    if extent_authority:
        row["extent_authority"] = extent_authority
    return row


def check_cohort_assents(year, events):
    if not events.get("assents"):
        return ()
    require(events["as_of"] == str(AS_OF), "The assent proof receipt has a different review day")
    if year == 2016:
        assent_2016.validate_assent_sources(events)
        return (Path("audit/northern_ireland_2016_assent.py"),)
    require(year == 2022, "The reviewed assent evidence does not cover this cohort")
    validate_assent_sources(events)
    return (Path("audit/northern_ireland_2022_assent.py"),)


def reconcile(manifest_path, control_path, event_path, welsh_path, output, expect):
    manifest = json.loads(manifest_path.read_bytes())
    owners = catalogue(manifest["year"])
    require(manifest["catalogue_sha256"] == digest(CATALOGUE) and manifest["audit_date"] == str(AS_OF)
            and {r["act"] for r in owners} == manifest["acts"].keys(), "Cohort capture differs from the catalogue")
    require(all("sha256" in r.get("original", {}) for r in manifest["acts"].values()), "Original cohort acquisition is incomplete")
    require(all((entry["title"], entry["source_url"], entry["source_sha256"]) == (
                    capture["title"], capture["source"], capture["catalogue_page_sha256"])
                for entry in owners if (capture := manifest["acts"][entry["act"]])), "Publication catalogue evidence differs")
    sources = OfficialSources(CACHE / "official", offline=True)
    for url, checksum in {entry["source_url"]: entry["source_sha256"] for entry in owners}.items():
        assessment.pinned(sources, {"url": url, "sha256": checksum})
    state = json.loads(control_path.read_bytes()) if control_path else {"as_of": str(AS_OF), "orders": {}}
    require(state["as_of"] == str(AS_OF), "Order effect receipts have a different review day")
    controls = state["orders"]
    events = json.loads(event_path.read_bytes()) if event_path else {}
    require(not events or events["as_of"] == str(AS_OF), "The event proof receipt has a different review day")
    if reviewed := events.get("reviewed_2018"):
        require(manifest["year"] == 2018 and reviewed_2018.CONTINUITY in reviewed,
                "The review does not cover the Welsh continuity Act in the 2018 cohort")
        paths = (*reviewed_2018.MODELS, Path("UKLaw/Interpretation/Periods.lean"))
        require(events["models"] == {str(path): digest(path) for path in paths}
                and events["script_sha256"] == digest(Path(reviewed_2018.__file__)),
                "The reviewed Welsh continuity rules changed")
        proof = events["proof"]
        require(proof["file"] == "CommencementAndSavings.lean"
                and proof["sha256"] == digest(reviewed_2018.OUTPUT / proof["file"]),
                "The checked 2018 commencement proof changed")
    if reviewed := events.get("reviewed_2019"):
        require(manifest["year"] == 2019 and reviewed.keys() == REVIEWS_2019.keys(), "The 2019 commencement subjects differ")
        require(events["models"] == {str(model): digest(model) for model in MODELS_2019},
                "The 2019 reviewed commencement models changed")
    assent_dependencies = check_cohort_assents(manifest["year"], events)
    welsh = json.loads(welsh_path.read_bytes()) if welsh_path else {"as_of": str(AS_OF), "acts": {}}
    require(welsh["as_of"] == str(AS_OF), "The Welsh source receipts have a different review day")
    defaults = lifecycle.legal_defaults(sources)
    earlier = {r["item"]: r for r in json.loads(ORDERS.read_bytes())["orders"]}
    cases = {kind: Counter() for kind in ("stages", "editions", "scope", "lifecycle")}
    cases["timing"] = []
    totals, starts = Counter(), Counter()
    rows = []
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="primary-cohort-", dir=output.parent) as temp:
        work = Path(temp)
        proofs = work / "proofs"
        proofs.mkdir()
        names = ("stages", "changes", "provisions", "lifecycle")
        with ExitStack() as stack:
            datasets = {name: stack.enter_context(assessment.json_lines(work / f"{name}.jsonl.gz")) for name in names}
            for entry in owners:
                owner = entry["act"]
                row = analyse_act(owner, manifest["acts"][owner], manifest, controls, events, sources, earlier, defaults, datasets, cases)
                if editions := welsh["acts"].get(owner):
                    if (original := editions.get("original", {})).get("sha256"):
                        row["welsh_timing"] = welsh_counterpart(sources, {**original, "request": original["url"]}, row)
                    if (dated := editions.get("dated", {})).get("sha256"):
                        capture = assessment.pinned(sources, dated)
                        version = edition(capture.root)
                        require(version is not None and version["language"] == "cy" and version["act"] == owner
                                and version["scope"] == "whole" and version["edition_selector"] == str(AS_OF),
                                f"Unexpected Welsh edition at {capture.url}")
                        row["welsh_dated_edition"] = dated
                rows.append(row)
                totals.update(row["counts"])
                starts.update(row["lifecycle_counts"])
        ledger_names = [f"{name}.jsonl.gz" for name in names] + ["address-segments.json"]
        stage_cases = cases["stages"]
        stage_options = {}
        if manifest["year"] <= 2023:
            stage_cases, stage_labels = assessment.compact_stage_cases(stage_cases)
            stage_options = {"kernel_group_size": 12, "workers": 2}
            ledger_names.append("stage-address-segments.json")
            json_file(work / "stage-address-segments.json", stage_labels)
        checked = prove(cases["timing"], proofs)
        checked += assessment.prove(stage_cases, "Stages",
                                    "RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat",
                                    "fun (r, a, expected, dates, _) => reconcileStart r a == expected && "
                                    "reviewedWholeDays r a == dates", "fun (_, _, _, _, n) => n",
                                    assessment.stage_term, proofs, **stage_options)
        checked += assessment.prove(cases["editions"], "Editions",
                                    "List PlainDate × EditionReading × Bool × ProvisionReading × Nat",
                                    f"fun (d, v, c, r, _) => compareWithEdition {day_term(str(AS_OF))} d v c == r",
                                    "fun (_, _, _, _, n) => n",
                                    assessment.edition_term, proofs)
        labels = lifecycle.address_segments(cases["scope"])
        checked += lifecycle.prove_scopes(cases["scope"], proofs, labels)
        checked += lifecycle.prove_readings(cases["lifecycle"], proofs)
        checked += lifecycle.check_witnesses(removal_witnesses(rows, proofs))
        appointment_dir = proofs / "appointments"
        appointment_dir.mkdir()
        checked_orders = appointment_proofs({"orders": [order for row in rows for order in row["orders"]]},
                                           appointment_dir, write=True)
        checked += [{**proof, "file": f"appointments/{proof['file']}"} for proof in checked_orders]
        require(sum(starts.values()) == 4 * totals["distinct_provisions"], "The ledger is missing territory rows")
        json_file(work / "address-segments.json", labels)
        result = {"as_of": str(AS_OF), "year": manifest["year"], "catalogue_registrations": len(owners),
                  "counts": dict(totals), "lifecycle_counts": dict(starts), "acts": rows,
                  "timing_readings": len(cases["timing"]), "proofs": checked, "in_force_denominator": None,
                  "capture_sha256": digest(manifest_path), "appointment_catalogue_sha256": digest(ORDERS),
                  "order_effect_capture_sha256": digest(control_path) if control_path else None,
                  "event_receipt_sha256": digest(event_path) if event_path else None,
                  "welsh_sources_sha256": digest(welsh_path) if welsh_path else None,
                  "official_source_hashes": sources.used,
                  "model_and_parser_hashes": {str(path): digest(path) for path in (
                      Path(__file__).relative_to(Path.cwd()), assessment.MODEL, assessment.APPOINTMENTS, lifecycle.MODEL,
                      Path("UKLaw/Interpretation/PrimaryCommencement.lean"), Path("audit/primary_commencement.py"),
                      Path("UKLaw/Interpretation/Periods.lean"), Path("audit/primary_cohort_publication.py"),
                      EMPLOYMENT_LEAVE, EMPLOYMENT_ENFORCEMENT, WELSH_REGISTRATION,
                      *((Path("audit/provision_assessment.py"),) if stage_options else ()),
                      *assent_dependencies,
                      *((Path("audit/environment_act_2021.py"), Path("UKLaw/Legislation/EnvironmentActCommencement.lean"),
                         Path("UKLaw/Legislation/NorthernIrelandEnvironmentalPrinciples.lean"))
                        if events.get("environment_2021") else ()),
                      *((Path("audit/sentencing_2020.py"), SENTENCING_MODEL) if events.get("sentencing_2020") else ()),
                      *((Path("audit/primary_2019_commencement.py"), *MODELS_2019) if events.get("reviewed_2019") else ()),
                      *((Path("audit/primary_2018_commencement.py"), *reviewed_2018.MODELS)
                        if events.get("reviewed_2018") else ()),
                      *((Path("audit/procurement.py"), Path("audit/primary_2023_orders.py"),
                         Path("UKLaw/Interpretation/EventCommencement.lean")) if manifest["year"] == 2023 else ()),
                  )},
                  "ledger_hashes": {name: digest(work / name) for name in ledger_names}}
        result = json.loads(json.dumps(result))
        require(expect is None or result == json.loads(expect.read_bytes()), "The cohort proof replay differs")
        json_file(work / "coverage.json", result)
        output.mkdir(exist_ok=True)
        (output / "proofs").mkdir(exist_ok=True)
        for file in proofs.rglob("*.lean"):
            target = output / "proofs" / file.relative_to(proofs)
            target.parent.mkdir(exist_ok=True, parents=True)
            file.replace(target)
        for name in (*result["ledger_hashes"], "coverage.json"):
            (work / name).replace(output / name)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=WORK / "2025" / "sources.json")
    parser.add_argument("--order-changes", type=Path)
    parser.add_argument("--events", type=Path)
    parser.add_argument("--welsh-editions", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = reconcile(args.capture, args.order_changes, args.events, args.welsh_editions, args.output, args.expect)
    print(json.dumps({k: result[k] for k in ("catalogue_registrations", "counts", "lifecycle_counts", "timing_readings")}, indent=2))


if __name__ == "__main__":
    main()
