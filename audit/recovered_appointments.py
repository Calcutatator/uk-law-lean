"""Verify provision-level appointments in orders found during source recovery."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from dataclasses import dataclass
from datetime import date, timedelta
from pathlib import Path
from xml.etree import ElementTree as ET

from .appointed_commencement import CITATION, LOCAL_PARAGRAPHS, LOCAL_SUBPARAGRAPHS, LOCAL_SUBSECTIONS, NUMBER, ProvisionIndex
from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML, plain, read_document
from .collect_effects import collect_feed, effects_in_entry
from .gap_recovery import OUT
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_scope import printed_date
from .provision_commencement import LINK_KINDS, day_term
from .published_inventory import AS_OF
from .sources import ATOM, CACHE, LEG, META, Capture, OfficialSources, identifier

OUTPUT = OUT / "appointed-commencement"
LEAN_DATA = Path("UKLaw/Legislation/RecoveredAppointments.lean")
RECOVERED = {
    "nisr/2026/217": ("nia/2026/11", "32(2)"),
    "nisr/2026/220": ("nia/2026/9", "47(2)"),
    "ssi/2026/136": ("asp/2019/8", "12(2) and (3)"),
    "ssi/2026/368": ("asp/2025/15", "47(2) and (3)"),
    "uksi/2026/1293": ("ukpga/2025/36", "155 and 159(3) and (4)"),
    "uksi/2026/1297": ("ukpga/2026/20", "255(1) and (5)"),
    "uksi/2026/14": ("ukpga/2025/23", "7(2), (3) and (4)"),
    "uksi/2026/262": ("ukpga/2023/50", "240(1) and (2)"),
    "uksi/2026/292": ("ukpga/2025/34", "118(1)(z5)"),
    "wsi/2026/78": ("asc/2025/2", "56(4) and (5)"),
}
RELATED = {
    "ssi/2026/119": ("asp/2025/15", "47(2)"),
    "uksi/2026/1067": ("ukpga/2025/23", "7(2)"),
}
RELATIVE_DAY = "on the day after the day on which these Regulations are made"
TERRITORIES = ("england", "wales", "scotland", "northernIreland")
REMAINDER = {"so far as not already in force", "to the extent not already in force",
             "so far as it is not already in force"}
POWER_START = {
    "nia/2026/11": (32, "section/32/1", 1, None, "This section and section 31 and 33"),
    "nia/2026/9": (47, "section/47/1", 1, "part/3", "This Part and Part 1"),
    "asp/2019/8": (12, "section/12/1", 1, None, "This section and sections 11 and 13"),
    "asp/2025/15": (47, "section/47/1", 1, "part/3", "This Part, and section 11"),
    "ukpga/2025/36": (159, "section/159/1/d", 0, None, "sections 154 to 158, this section and section 160"),
    "ukpga/2026/20": (255, "section/255/2/k", 0, "part/17", "this Part except sections 246, 247 and 250"),
    "ukpga/2025/23": (7, "section/7/1/b", 0, None, "this section"),
    "ukpga/2023/50": (240, "section/240/4/z5", 0, "part/12", "this Part"),
    "ukpga/2025/34": (118, "section/118/6/b", 0, None, "sections 116 to 119"),
    "asc/2025/2": (56, "section/56/1/a", 1, "part/6", "this Part, except section 49"),
}


def text(node: ET.Element) -> str:
    return plain("".join(node.itertext()))


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def provisions(capture) -> ProvisionIndex:
    document = read_document(capture, "enacted", include_prospective=True)
    act = document.act
    body = capture.root.find(f"./{LEG}Primary/{LEG}Body")
    if body is None:
        body = capture.root.find(f"./{LEG}Secondary/{LEG}Body")
    if body is None:
        raise ValueError(f"Parent Act has no body: {capture.url}")
    parts = {}
    for part in capture.root.iter(LEG + "Part"):
        path = identifier(part.get("IdURI", "")).removeprefix(act + "/")
        if re.fullmatch(rf"part/{NUMBER}", path):
            prefixes = tuple(f"{act}/{kind}/" for kind in ("section", "article", "regulation", "rule"))
        elif match := re.fullmatch(rf"(schedule/{NUMBER})/part/{NUMBER}", path):
            prefixes = (f"{act}/{match[1]}/paragraph/",)
        else:
            continue
        parts[path] = tuple(p for n in part.iter(LEG + "P1")
                            if (p := identifier(n.get("IdURI", ""))).startswith(prefixes) and p in document.targets)
    headings = {}
    schedule_references = {}
    chapters = {}
    for chapter in capture.root.iter(LEG + "Chapter"):
        path = identifier(chapter.get("IdURI", "")).removeprefix(act + "/")
        if re.fullmatch(rf"part/{NUMBER}/chapter/{NUMBER}", path):
            chapters[path] = tuple(p.removeprefix(act + "/") for node in chapter.iter(LEG + "P1")
                                   if (p := identifier(node.get("IdURI", ""))).startswith(f"{act}/section/") and p in document.targets)
    titled = {LEG + name for name in ("P1group", "P1", "Part", "Schedule")}
    for node in capture.root.iter():
        if node.tag not in titled:
            continue
        title = node.find(LEG + "Title")
        if title is None and node.tag == LEG + "Schedule":
            title = node.find(f"./{LEG}TitleBlock/{LEG}Title")
        division = node.find(LEG + "P1") if node.tag == LEG + "P1group" else node
        path = identifier(division.get("IdURI", "")) if division is not None else ""
        if path in document.targets:
            if title is not None:
                headings[path.removeprefix(act + "/")] = text(title)
            if node.tag == LEG + "Schedule" and (reference := node.find(LEG + "Reference")) is not None:
                schedule_references[path.removeprefix(act + "/")] = text(reference)
    return ProvisionIndex(tuple(p.removeprefix(act + "/") for p in document.targets),
                          {k: tuple(p.removeprefix(act + "/") for p in v) for k, v in parts.items()}, headings,
                          schedule_references, chapters)


def inserted_exceptions(parent) -> list[str]:
    act = identifier(parent.root.get("IdURI", ""))
    target = f"{act}/section/7/11"
    sections = [n for n in parent.root.iter(LEG + "P2") if identifier(n.get("IdURI", "")) == target]
    require(len(sections) == 1, f"Unable to locate the amendment at {target}")
    quotations = [n for b in sections[0].iter(LEG + "BlockAmendment") for n in b.iter(LEG + "P1")
                  if n.findtext(LEG + "Pnumber") == "38A"]
    require(len(quotations) == 1, "Expected one inserted section 38A in section 7(11)")
    numbered = [n.findtext(LEG + "Pnumber") for n in quotations[0].iter(LEG + "P3")]
    require(numbered == ["a", "b", "c", "d"], "Inserted section 38A paragraphs changed")
    return [f"section/7/11/inserted-section/38A/{letter}" for letter in numbered[:2]]


def citation_and_qualifier(source: str, container: str = "", index: ProvisionIndex | None = None) -> tuple[str, str]:
    source = source.strip()
    if match := CITATION.match(source):
        citation = match[0]
    elif (section := re.fullmatch(rf"section/({NUMBER})", container)) and (match := LOCAL_SUBSECTIONS.match(source)):
        citation = f"{match[0]} of section {section[1]}"
    elif (schedule := re.fullmatch(rf"schedule(?:/({NUMBER})(?:/part/{NUMBER})?)?", container)) and (match := LOCAL_PARAGRAPHS.match(source)):
        scope = f"schedule {schedule[1]}" if schedule[1] else "the schedule"
        citation = f"{match[0]} of {scope}"
    elif (paragraph := re.fullmatch(rf"schedule(?:/({NUMBER}))?/paragraph/({NUMBER})", container)) and (match := LOCAL_SUBPARAGRAPHS.match(source)):
        scope = f"schedule {paragraph[1]}" if paragraph[1] else "the schedule"
        citation = f"paragraph {paragraph[2]}{match['chain']} of {scope}"
    else:
        raise ValueError(f"No supported citation at start of {source!r}")
    rest = source[match.end():].strip()
    if rest.startswith("("):
        depth = 0
        for offset, char in enumerate(rest):
            depth += int(char == "(") - int(char == ")")
            if depth == 0:
                heading = rest[1:offset]
                if re.search(r"\b(?:except|unless|subject to|so far as|to the extent|only for)\b", heading, re.I) and (
                        index is None or not index.has_heading(citation, heading)):
                    raise ValueError(f"Unmodelled parenthetical qualification in {source!r}")
                rest = rest[offset + 1:].strip()
                break
        else:
            raise ValueError(f"Unterminated provision heading in {source!r}")
        if match.re is CITATION and match["kind"]:
            continuation = re.match(r"^(to|and)\s+(?=[1-9])", rest, re.I)
            if continuation:
                following, rest = citation_and_qualifier(f"{match['kind']} {rest[continuation.end():]}", index=index)
                other = CITATION.fullmatch(following)
                require(other is not None and other["kind"] == match["kind"],
                        f"Unresolved continuation of {citation!r}")
                citation = f"{citation} {continuation[1]} {other['chain']}"
    rest = rest.strip(" ,;.")
    if rest == "and":
        rest = ""
    return citation, rest


@dataclass(frozen=True)
class Timing:
    day: str
    expression: str
    clause: str


@dataclass
class Order:
    item: str
    capture: Capture
    parent: Capture
    index: ProvisionIndex
    authority_words: str
    made: date
    words: dict[str, tuple[str, ...]]

    def at(self, path: str) -> str:
        return " ".join(self.words[path])

    def clauses(self, prefix: str) -> list[tuple[str, str]]:
        return [(p, self.at(p)) for p in self.words if re.fullmatch(re.escape(prefix) + r"/[a-z]", p)]

    def timing(self, path: str, expected_words: str = "", *, relative: bool = False) -> Timing:
        words = self.at(path)
        require(not expected_words or expected_words in words, f"Timing wording changed at {self.item}/{path}")
        dates = printed_date(words)
        if relative:
            require(RELATIVE_DAY in words and not dates, f"Unresolved relative date at {self.item}/{path}")
            return Timing((self.made + timedelta(days=1)).isoformat(), "dayAfterMaking", path)
        require(len(dates) == 1, f"Expected one calendar day at {self.item}/{path}: {words}")
        return Timing(dates[0], "namedDay", path)

    def appointment(self, path: str, timing: Timing, citations: list[str], qualified: list | None = None,
                    territories: tuple[str, ...] | None = None, exclusions: list[str] | None = None,
                    remainder: bool = False, notes: list[str] | None = None) -> dict:
        included = list(dict.fromkeys(target for cite in citations for target in self.index.resolve(cite)))
        require(bool(included), f"Empty appointment at {self.item}/{path}")
        excluded = exclusions or []
        require(all(any(e.startswith(i + "/") for i in included) for e in excluded),
                f"Unscoped exception at {self.item}/{path}")
        return {"clause": path, "date_clause": timing.clause, "expression": timing.expression, "day": timing.day,
                "provision_citations": citations, "included": included, "excluded": excluded,
                "requirements": qualified or [], "territories": territories, "remainder": remainder,
                "other_source_clauses": notes or []}

    def group(self, prefix: str, timing: Timing, territories: tuple[str, ...] | None = None,
              permitted_remainders: bool = False) -> list[dict]:
        rows = []
        for path, wording in self.clauses(prefix):
            citation, extra = citation_and_qualifier(wording)
            remainder = extra in REMAINDER and permitted_remainders
            require(not extra or remainder, f"Unmodelled qualification at {self.item}/{path}: {extra!r}")
            rows.append(self.appointment(path, timing, [citation], territories=territories, remainder=remainder))
        require(bool(rows), f"No list of provisions at {self.item}/{prefix}")
        return rows


def condition(name: str, *paths: str, holds: bool = True) -> dict:
    return {"fact": name, "holds": holds, "clauses": paths}


def read_order(src: OfficialSources, item: str, act: str, enabling: str) -> Order:
    source = src.document(item, "made")
    parent = src.document(act, "enacted")
    title = parent.root.find(f"./{META}Metadata/{{http://purl.org/dc/elements/1.1/}}title")
    if title is None:
        raise ValueError(f"The parent Act identity has no title at {parent.url}")
    intro = source.root.find(f"./{LEG}Secondary/{LEG}SecondaryPrelims/{LEG}SecondaryPreamble")
    authority = text(intro) if intro is not None else ""
    expected = re.compile(r"\b(?:sections?|articles?) " + re.escape(enabling) + r" of the " + re.escape(text(title)), re.I)
    require(bool(expected.search(authority)), f"Preamble does not cite the reviewed enabling power in {item}: {authority}")
    _, anchors = official_evidence(src, {source.url: source.digest}, AS_OF)
    made, reason = verified_making_day(anchors[item], AS_OF)
    if made is None:
        raise ValueError(f"Unverified date of making for {item}: {reason}")
    doc = read_document(source, "made", include_prospective=True, include_act_citations=True)
    by_path = defaultdict(list)
    for passage in doc.passages:
        if path := passage.source.path.removeprefix(item + "/"):
            by_path[path].append(passage.text)
    return Order(item, source, parent, provisions(parent), authority, made,
                 {p: tuple(words) for p, words in by_path.items()})


def model(order: Order) -> list[dict]:
    o = order
    rows = []
    if o.item == "nisr/2026/217":
        first, second = "article/3/1", "article/3/2"
        include = re.match(r"The appointed day for the coming into operation of (sections \d+ to \d+) of, "
                           r"and (Schedules \d+ and \d+) to, the Act is ", o.at(first))
        single = re.match(r"The appointed day for the coming into operation of (section \d+) of the Act is ", o.at(second))
        require(bool(include and single), f"Unresolved appointed provisions in {o.item}")
        return [o.appointment(first, o.timing(first), list(include.groups())),
                o.appointment(second, o.timing(second), list(single.groups()))]
    if o.item == "nisr/2026/220":
        path = "article/2"
        target = re.match(r"The day appointed for the coming into operation of (Part \d+) of the ", o.at(path))
        require(bool(target), f"Unresolved appointed part in {o.item}")
        return [o.appointment(path, o.timing(path), list(target.groups()))]
    if o.item == "ssi/2026/136":
        path = "regulation/2/1"
        target = re.search(r"coming into force of (section \d+) of the Act", o.at(path))
        require(bool(target) and o.at(path).endswith("for the purpose of hearings in proceedings in the sheriff court where paragraph (2) applies."),
                f"Unresolved sheriff court appointment in {o.item}")
        return [o.appointment(path, o.timing(path), list(target.groups()), [
            condition("hearing in proceedings in the sheriff court", path),
            condition("witness under 16 at the commencement of proceedings", "regulation/2/2", "regulation/2/3/a", "regulation/2/3/b"),
            condition("qualifying petition appearance or indictment", "regulation/3/a", "regulation/3/b"),
        ])]
    if o.item == "ssi/2026/368":
        path = "regulation/2/1"
        timing = o.timing(path, "day appointed for the coming into force")
        require(o.timing("regulation/2/2", "only for that purpose").day == timing.day, "Schedule and purpose dates disagree")
        schedule = o.capture.root.find(f"./{LEG}Secondary/{LEG}Schedules/{LEG}Schedule")
        require(schedule is not None, f"Missing appointment schedule in {o.item}")
        table = [[text(c) for c in r.findall(HTML + "td")] for r in schedule.iter(HTML + "tr") if r.findall(HTML + "td")]
        for i, cells in enumerate(table, 1):
            require(len(cells) == 3, f"Expected a three-column appointment table in {o.item}")
            reference, _, purpose = cells
            citation, extra = citation_and_qualifier(reference)
            locator = f"schedule/table/row/{i}"
            exclusions = []
            if extra:
                require(citation == "Section 7" and extra == "with the exception of inserted section 38A(a) and (b) of the 2016 Act",
                        f"Unmodelled table exception in {o.item}: {extra}")
                exclusions = inserted_exceptions(o.parent)
            require(not purpose or purpose.startswith("For the purpose of making regulations under "),
                    f"Unmodelled schedule purpose in {o.item}: {purpose}")
            stage = o.appointment(locator, timing, [citation],
                                  [condition(purpose, "regulation/2/2", locator)] if purpose else [], exclusions=exclusions)
            stage["table_cells"] = cells
            rows.append(stage)
        require(bool(rows), f"No operative appointment schedule rows in {o.item}")
        return rows
    if o.item == "uksi/2026/1293":
        early = o.timing("regulation/3/1/a", "for the purposes of making regulations under Part 8A", relative=True)
        late = o.timing("regulation/3/1/b", "for all other purposes")
        purpose = "making Education Act 2002 regulations under Part 8A including Schedule 12A"
        for path, wording in o.clauses("regulation/3/2"):
            citation, extra = citation_and_qualifier(wording)
            require(not extra, f"Unmodelled appointment qualification in {o.item}: {extra}")
            rows.extend([o.appointment(path, when, [citation], [condition(purpose, "regulation/3/1/a", "regulation/3/1/b", holds=holds)])
                         for when, holds in ((early, True), (late, False))])
        return [*rows, *o.group("regulation/4", o.timing("regulation/4", "come into force"), permitted_remainders=True)]
    if o.item == "uksi/2026/1297":
        require(o.at("regulation/1/3") == "These Regulations extend only to England and Wales.", f"Extent changed in {o.item}")
        return o.group("regulation/2", o.timing("regulation/2", "come into force"), ("england", "wales"), True)
    if o.item == "uksi/2026/14":
        require(o.at("regulation/1/2") == "These Regulations extend to England and Wales, Scotland and Northern Ireland.",
                f"Extent changed in {o.item}")
        named = [w for w in o.words["regulation/2"] if w.startswith("“the commencement date” means ")]
        require(len(named) == 1 and len(printed_date(named[0])) == 1, f"Ambiguous commencement date in {o.item}")
        require("come into force on the commencement date" in o.at("regulation/4"), f"Defined start not used in {o.item}")
        rows = o.group("regulation/3", o.timing("regulation/3", "come into force"), TERRITORIES)
        second = Timing(printed_date(named[0])[0], "namedDay", "regulation/2")
        for path, wording in o.clauses("regulation/4"):
            citation, extra = citation_and_qualifier(wording)
            exc = []
            if extra:
                require(extra == "except for paragraph 22" and citation == "Schedule 2", f"Unexpected exception in {o.item}")
                exc = list(o.index.resolve("paragraph 22 of Schedule 2"))
            rows.append(o.appointment(path, second, [citation], territories=TERRITORIES, exclusions=exc, notes=["regulation/4"]))
        return rows
    if o.item == "uksi/2026/262":
        timing = o.timing("regulation/2/1", "Subject to paragraph (2)")
        scope_path = "regulation/2/2"
        restriction = re.fullmatch(r"The provisions referred to in sub-paragraphs \(([a-z])\) to \(([a-z])\) "
                                   r"of paragraph \(1\) come into force only so far as they relate to regulated user-to-user services\.",
                                   o.at(scope_path))
        require(bool(restriction), f"Unmodelled service restriction in {o.item}")
        first, last = restriction.groups()
        for path, wording in o.clauses("regulation/2/1"):
            citation, extra = citation_and_qualifier(wording)
            require(extra in {"", "in respect of section 69"}, f"Unmodelled qualification in {o.item}: {extra}")
            qualifications = [condition("regulated user-to-user services", scope_path)] if first <= path[-1] <= last else []
            if extra:
                qualifications += [condition("in respect of section 69", path)]
            rows.append(o.appointment(path, timing, [citation], qualifications))
        return rows
    if o.item == "uksi/2026/292":
        path = "regulation/2"
        citation, extra = citation_and_qualifier(o.at(path))
        require(extra == f"of the Planning and Infrastructure Act 2025 comes into force {RELATIVE_DAY}",
                f"Unmodelled provision or timing in {o.item}")
        return [o.appointment(path, o.timing(path, relative=True), [citation])]
    if o.item == "wsi/2026/78":
        rows = o.group("article/2", o.timing("article/2", "come into force"))
        path = "article/3"
        citation, extra = citation_and_qualifier(o.at(path))
        require(extra.startswith("of the Act comes into force on "), f"Unmodelled appointment in {o.item}")
        rows.append(o.appointment(path, o.timing(path), [citation]))
        path = "article/4"
        citation, extra = citation_and_qualifier(o.at(path))
        require(extra.endswith("for the purposes only of section 37(e) of the Act (but not so as to bring the duties under Part 3 into force)"),
                f"Unmodelled Welsh interpretation clause in {o.item}")
        rows.append(o.appointment(path, o.timing(path), [citation], [condition("interpretation under section 37(e) only", path)]))
        return rows
    if o.item == "ssi/2026/119":
        return o.group("regulation/2/2", o.timing("regulation/2/1", "day appointed for the coming into force"))
    if o.item == "uksi/2026/1067":
        return o.group("regulation/2", o.timing("regulation/2", "come into force"), permitted_remainders=True)
    raise ValueError(f"No rule for {o.item}")


def power_start(order: Order) -> dict:
    doc = read_document(order.parent, "enacted", include_prospective=True, include_act_citations=True)
    section, path, offset, part, phrase = POWER_START[doc.act]
    if part is not None:
        require(f"section/{section}" in order.index.parts[part], f"Power lies outside the commencing part in {doc.act}")
    passages = defaultdict(list)
    for passage in doc.passages:
        passages[passage.source.path.removeprefix(doc.act + "/")].append(passage.text)
    target_words = " ".join(passages[path])
    require(phrase in target_words, f"Power commencement scope changed in {doc.act}/{path}")
    test = r"\bday after\b.*\bRoyal Assent\b" if offset else r"\bon the day on which this Act is passed\b"
    time_path = path if re.search(test, target_words) else path.rsplit("/", 1)[0]
    time_words = " ".join(passages[time_path])
    require(bool(re.search(test, time_words)), f"Power commencement timing changed in {doc.act}/{time_path}")
    metadata = {p.get("Date", "") for p in order.parent.root.iter(META + "EnactmentDate")}
    printed = {d for p in order.parent.root.iter(LEG + "DateOfEnactment") for d in printed_date(text(p))}
    require(len(metadata) == 1 and metadata == printed, f"Assent dates disagree in {doc.act}")
    assent = date.fromisoformat(next(iter(metadata)))
    start = assent + timedelta(days=offset)
    require(start < order.made, f"The appointment was not made after the authorising provision commenced: {order.item}")
    return {"act": doc.act, "enabling_commencement_provision": f"section/{section}",
            "scope_clause": path, "scope_wording": target_words, "timing_clause": time_path, "timing_wording": time_words,
            "assent": assent.isoformat(), "days_after_assent": offset, "start": start.isoformat()}


def effect_evidence(src: OfficialSources, order: str, parent: str, appointments: list[dict]) -> dict:
    feed = collect_feed(src, f"/changes/affecting/{order}/data.feed")
    if not feed["complete"]:
        raise ValueError(f"Changes feed for {order} is incomplete: {feed['error']}")
    rows = []
    days_in_order = {row["day"] for row in appointments}
    for page in feed["pages"]:
        capture = src.read(page["url"])
        require(capture.digest == page["sha256"], f"Changes feed receipt changed at {capture.url}")
        for entry in capture.root.findall(ATOM + "entry"):
            for effect in effects_in_entry(entry):
                if (identifier(effect.get("AffectedURI", "")) != parent or effect.get("Type") not in LINK_KINDS):
                    continue
                require(identifier(effect.get("AffectingURI", "")) == order, f"Unexpected affecting item in {capture.url}")
                stages = [{"day": row.get("Date", ""), "qualification": row.get("Qualification", ""),
                           "day_named_in_order": row.get("Date", "") in days_in_order}
                          for row in effect.iter(META + "InForce")]
                rows.append({"id": effect.get("EffectId", ""), "affected": effect.get("AffectedProvisions", ""),
                             "affecting": effect.get("AffectingProvisions", ""), "extent": effect.get("AffectedExtent", ""),
                             "comments": effect.get("Comments", ""), "stages": stages})
    return {"feed": feed, "parent_commencement_records": rows}


def ledger(src: OfficialSources, recovered: Path) -> dict:
    items = json.loads(recovered.read_bytes())["items"]
    listed = {i["act"]: i for i in items if re.search(r"\(Commencement\b", i["title"], re.I)}
    require(set(listed) == RECOVERED.keys(), "Recovered commencement order cohort differs from the checked cohort")
    orders = []
    for item, (act, enabling) in {**RECOVERED, **RELATED}.items():
        source = read_order(src, item, act, enabling)
        for earlier in listed.get(item, {}).get("assets", ()):
            if earlier["kind"] == "official_original_xml":
                require(source.capture.digest == earlier["sha256"], f"Official source recovery receipt differs at {source.capture.url}")
        stages = model(source)
        power = power_start(source)
        covered_paths = set()
        for row in stages:
            require(row["day"] >= source.made.isoformat(), f"Appointment precedes making in {item}")
            paths = [row["clause"], row["date_clause"], *row["other_source_clauses"],
                     *(p for c in row["requirements"] for p in c["clauses"])]
            covered_paths.update(paths)
            row["wording"] = {p: source.words[p] for p in sorted(set(paths)) if p in source.words}
        orders.append({"item": item, "parent": act, "in_recovery_cohort": item in RECOVERED,
                       "order_xml": {"url": source.capture.url, "sha256": source.capture.digest},
                       "parent_xml": {"url": source.parent.url, "sha256": source.parent.digest},
                       "made": source.made.isoformat(), "cited_powers": enabling, "preamble": source.authority_words,
                       "authority_commencement": power, "appointments": stages,
                       "other_operative_text": {p: words for p, words in source.words.items()
                                                if p not in covered_paths and p != "schedule"},
                       "effects": effect_evidence(src, item, act, stages) if item in RECOVERED else None})
    primary = [row for row in orders if row["in_recovery_cohort"]]
    counts = Counter("future" if a["day"] > AS_OF.isoformat() else "dated_on_or_before_audit"
                     for row in primary for a in row["appointments"])
    totals = {"recovered_orders": len(primary), "related_orders": len(orders) - len(primary),
              "recovered_appointment_readings": sum(counts.values()), "recovered_readings_by_day": dict(sorted(counts.items())),
              "related_appointment_readings": sum(len(o["appointments"]) for o in orders if o not in primary),
              "expanded_source_target_mentions": sum(len(a["included"]) for row in primary for a in row["appointments"]),
              "purpose_or_case_limited_readings": sum(bool(a["requirements"]) for row in primary for a in row["appointments"]),
              "remainder_readings": sum(a["remainder"] for row in primary for a in row["appointments"]),
              "orders_with_no_parent_commencement_records": sum(not o["effects"]["parent_commencement_records"] for o in primary),
              "parent_commencement_records": sum(len(o["effects"]["parent_commencement_records"]) for o in primary)}
    return {"as_of": AS_OF.isoformat(), "recovery_receipt_sha256": digest(recovered), "totals": totals, "orders": orders}


def lean_string(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def lean_list(values) -> str:
    return "[" + ", ".join(values) + "]"


def specification(receipt: dict, *, module: str = "RecoveredAppointments",
                  generator: str = "audit.recovered_appointments") -> tuple[str, str, int]:
    entries, checks, power_checks = [], [], []
    has_textual_limits = any(appointment.get("textually_limited_provisions")
                             for order in receipt["orders"] for appointment in order["appointments"])
    for order in receipt["orders"]:
        made = day_term(order["made"])
        if power := order.get("authority_commencement"):
            power_fields = [day_term(power["assent"]), str(power["days_after_assent"]), day_term(power["start"]), made]
            power_checks.append("⟨" + ", ".join(power_fields) + "⟩")
        for appointment in order["appointments"]:
            day = day_term(appointment["day"])
            when = f".namedDay {day}" if appointment["expression"] == "namedDay" else ".daysAfterMaking 1"
            kind = ".remainder" if appointment["remainder"] else ".ordinary"
            scope = "⟨" + ", ".join(lean_list(map(lean_string, appointment[k])) for k in ("included", "excluded")) + "⟩"
            territories = appointment["territories"]
            areas = "(some " + lean_list("." + t for t in territories) + ")" if territories else "none"
            conditions = lean_list("⟨" + lean_string(c["fact"]) + ", " + str(c["holds"]).lower() + "⟩"
                                   for c in appointment["requirements"])
            fields = [*(lean_string(w) for w in (order["item"], order["parent"], appointment["clause"], appointment["date_clause"])),
                      made, f"⟨{scope}, {when}, {areas}, {conditions}, {kind}⟩"]
            limited_text = appointment.get("textually_limited_provisions", [])
            if has_textual_limits:
                fields.append(lean_list(map(lean_string, limited_text)))
            number = len(entries)
            entries.append("⟨" + ", ".join(fields) + "⟩")
            matches = [(c["fact"], ".established" if c["holds"] else ".ruledOut") for c in appointment["requirements"]]
            territory = f"some .{territories[0]}" if territories else "none"

            def sample(path, result, facts=matches, where=territory):
                context = f"⟨{where}, " + lean_list(f"({lean_string(k)}, {v})" for k, v in facts) + "⟩"
                checks.append(f"⟨{number}, {lean_string(path)}, {context}, {result}⟩")

            excluded = appointment["excluded"]
            for target in appointment["included"]:
                partial = any(p.startswith(target + "/") for p in excluded) or any(t == target or t.startswith(target + "/") for t in limited_text)
                expected = ".partOfProvision" if partial else f".date {day} {kind}"
                sample(target, expected)
            for omitted in excluded:
                sample(omitted, ".outsideScope")
            for path in limited_text:
                if path not in appointment["included"]:
                    sample(path, ".partOfProvision")
            covered = next((p for p in appointment["included"] if all(not x.startswith(p + "/") for x in excluded)
                            and all(t != p and not t.startswith(p + "/") for t in limited_text)), None)
            if covered and matches:
                sample(covered, ".needsCondition", facts=matches[1:])
                key, value = matches[0]
                sample(covered, ".outsideScope", facts=[(key, ".ruledOut" if value == ".established" else ".established"), *matches[1:]])
            if covered and territories:
                sample(covered, ".needsTerritory", where="none")
                other = next((name for name in TERRITORIES if name not in territories), None)
                if other:
                    sample(covered, ".outsideScope", where=f"some .{other}")

    data = "\n".join("  " + e + "," for e in entries)
    text_field = "\n  textuallyLimitedProvisions : List String" if has_textual_limits else ""
    text_argument = " entry.textuallyLimitedProvisions" if has_textual_limits else ""
    model_text = f"""-- Generated by python -m {generator} --write.
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.{module}

open Std.Time UKLaw.Interpretation.AppointedCommencement

structure Entry where
  order : String
  act : String
  clause : String
  dateClause : String
  made : PlainDate
  appointment : Appointment{text_field}
deriving DecidableEq, Repr

def entries : List Entry := [
{data}
]

def forProvision (order provision : String) (context : Context) : List Reading :=
  (entries.filter (·.order == order)).filterMap fun entry =>
    let result := entry.appointment.read provision context (some entry.made){text_argument}
    if result == .outsideScope then none else some result

end UKLaw.{module}
"""
    proof_text = f"""-- Generated by python -m {generator} --write.
import UKLaw.Legislation.{module}

open Std.Time UKLaw UKLaw.{module} UKLaw.Interpretation.AppointedCommencement

set_option maxHeartbeats 0
set_option maxRecDepth 16384

private structure Check where
  index : Nat
  path : String
  context : Context
  expected : Reading

private def checks : List Check := [
{chr(10).join('  ' + r + ',' for r in checks)}
]

private def Check.passes (check : Check) : Bool :=
  match entries[check.index]? with
  | none => false
  | some entry => entry.appointment.read check.path check.context (some entry.made){text_argument} == check.expected

theorem checkedDatesRespectProvisionScopeAndConditions : checks.all Check.passes = true := by
  decide +kernel

private structure Power where
  assent : PlainDate
  daysAfterAssent : Nat
  start : PlainDate
  made : PlainDate

private def powers : List Power := [
{chr(10).join('  ' + r + ',' for r in power_checks)}
]

theorem eachOrderWasMadeAfterTheNamedPowerCommenced : powers.all (fun p =>
    p.assent.addDays (.ofNat p.daysAfterAssent) == p.start && compare p.start p.made == .lt) = true := by
  decide +kernel
"""
    if not power_checks:
        proof_text = proof_text.split("\nprivate structure Power where", 1)[0].rstrip() + "\n"
    return model_text, proof_text, len(checks)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the ledger and Lean source")
    args = parser.parse_args()
    src = OfficialSources(CACHE / "official", offline=True)
    data = ledger(src, OUT / "sources.json")
    model_text, proof_text, n = specification(data)
    proof = OUTPUT / "Verified.lean"
    data_path = OUTPUT / "appointments.json"
    if args.write:
        OUTPUT.mkdir(parents=True, exist_ok=True)
        LEAN_DATA.write_text(model_text, encoding="utf-8")
        proof.write_text(proof_text, encoding="utf-8")
    require(LEAN_DATA.read_text() == model_text and proof.read_text() == proof_text, "Generated Lean source differs from its capture")
    data["lean"] = {"checks": n, "power_checks": len(data["orders"]), "data_sha256": digest(LEAN_DATA),
                    "proof_sha256": digest(proof), "rules_sha256": digest(Path("UKLaw/Interpretation/AppointedCommencement.lean"))}
    if args.write:
        json_file(data_path, data)
    else:
        # JSON arrays are used for ordered sequences in the published ledger.
        require(json.loads(data_path.read_bytes()) == json.loads(json.dumps(data)), "Appointment evidence differs from its ledger")
    subprocess.run(["lake", "build", "UKLaw.Legislation.RecoveredAppointments"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    print(json.dumps({**data["totals"], "lean_checks": n}, indent=2))


if __name__ == "__main__":
    main()
