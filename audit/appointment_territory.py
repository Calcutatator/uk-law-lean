"""Read which UK territories a commencement instrument's appointments cover."""

import re
from dataclasses import dataclass

from .appointed_commencement import NUMBER, SUBSECTION_CHAIN, ProvisionIndex
from .recovered_appointments import require

AREA = {"england": "england", "wales": "wales", "scotland": "scotland", "northern ireland": "northernIreland"}
UK_AREAS = tuple(AREA.values())
AREA_NAMES = {"great britain": UK_AREAS[:3], "the united kingdom": UK_AREAS, "united kingdom": UK_AREAS}
INSTRUMENT = r"these (?:regulations|rules)|this (?:order|instrument)|they"
CITED_CLAUSE = r"(?:regulations?|articles?|rules?)"
EXTENT_SUBJECT = rf"(?:{CITED_CLAUSE}|this (?:regulation|article|rule|part)|parts?|paragraphs?)"
EXTENT_SENTENCE = re.compile(
    r"^(?P<subject>.+?)\s+(?P<negative>(?:do|does) not\s+)?(?P<also>also\s+)?"
    r"(?P<verb>extend(?:s)?(?: and appl(?:y|ies))?|appl(?:y|ies))\s+"
    r"(?:only\s+)?(?:to|in relation to(?: premises in)?|in)\s+(?P<areas>.+)$", re.IGNORECASE,
)
COMBINED_APPLICATION = re.compile(r"\s+and appl(?:y|ies) (?:in relation to|in|to) (.+)$", re.IGNORECASE)
FOLLOWING = re.compile(r"^the following provisions(?: in| of) (?:these regulations|this order|these rules)$", re.IGNORECASE)
SUBJECT_TO = re.compile(r"^subject to (?:paragraphs? |sub-paragraphs? ).+?,\s+(?=(?:" + INSTRUMENT + r")\b)", re.IGNORECASE)
SUBJECT_TO_END = re.compile(r",?\s+subject (?:as follows|to the following provisions|to (?:paragraphs?|sub-paragraphs?) .+)$",
                            re.IGNORECASE)
LINKED_PARAGRAPHS = re.compile(rf"subject to (?:sub-)?paragraphs? (?P<labels>{SUBSECTION_CHAIN})", re.IGNORECASE)
INLINE_EXCEPTION = re.compile(
    rf",?\s+except(?: for)?\s+(?P<label>{CITED_CLAUSE} .+?)(?:,)?\s+which (?P<words>(?:also )?"
    r"(?:extend(?:s)?|appl(?:y|ies)) .+)$", re.IGNORECASE,
)
LIMIT = re.compile(r",?\s+(?P<except>except\s+)?(?:in\s+)?so far as (?:it|they) "
                   r"(?:relates? to|commences?|brings? into force)\s+(?P<target>.+)$", re.IGNORECASE)
SUBCLAUSE = re.compile(rf"^paragraphs? (?P<labels>{SUBSECTION_CHAIN}) of (?P<kind>{CITED_CLAUSE}) (?P<root>{NUMBER})$", re.IGNORECASE)
SCHEDULE_CLAUSE = re.compile(r"^in the schedule, (paragraphs? .+)$", re.IGNORECASE)
LOCAL_CLAUSE = re.compile(
    rf"^(?:in\s+)?(?:{CITED_CLAUSE}|this (?:regulation|article|rule|part)|parts?)\b"
    rf"|^paragraphs? .+ of (?:{CITED_CLAUSE}|schedule)\b", re.IGNORECASE,
)
PARTIAL_APPOINTMENT = re.compile(rf"^in (?P<locus>{CITED_CLAUSE} [^,]+), the commencement of .+$", re.IGNORECASE)
DEPENDENT_EXTENT = re.compile(r"^(.+?) (?:has|have) the same extent as .+$", re.IGNORECASE)
APPOINTING_AMENDMENT = re.compile(rf"^an amendment or repeal brought into force by (?P<locus>{CITED_CLAUSE} .+)$", re.IGNORECASE)
ORDER_AMENDMENT = re.compile(
    r"^(?:an amendment(?:, modification or revocation)?|the amendments?) "
    r"(?:made by (?:these regulations|the schedule)|brought into effect by paragraphs? .+)$", re.IGNORECASE,
)
EXTENT_LIST = re.compile(rf"^(?P<locus>{CITED_CLAUSE} [^—–,]+?)(?:,\s*(?:for the purposes of the commencement of|so far as it relates to))?\s*[—–]$", re.IGNORECASE)
OUTSIDE_UK = re.compile(
    r"(?:,\s*(?:and\s+)?|\s+and\s+)the Isle of Man(?:,)? and the British overseas territories"
    r"(?:,?\s+except Gibraltar|\s+\(except Gibraltar\))?$", re.IGNORECASE,
)
OUTSIDE_UK_ONLY = re.compile(r"^the Isle of Man and the British Overseas Territories(?:\s*\((?:excluding|except) Gibraltar\)|\s+except Gibraltar)?$", re.IGNORECASE)
ADDITIONAL_OUTSIDE_UK = re.compile(r",\s+but so far as it relates to .+ it also extends to (?P<areas>.+)$", re.IGNORECASE)
COMMENCEMENT = re.compile(r"\bcomes? into (?:force|operation)\b", re.IGNORECASE)
GEOGRAPHICAL = re.compile(r"^(?:England|Wales|Scotland|Northern Ireland|Great Britain|(?:the )?United Kingdom)\b", re.IGNORECASE)


def parse_areas(words: str) -> tuple[str, ...]:
    # Keep the source wording in the receipt. The model here projects the
    # stated extent onto England, Wales, Scotland and Northern Ireland.
    wording = OUTSIDE_UK.sub("", words.strip()).casefold()
    if wording in AREA_NAMES:
        return AREA_NAMES[wording]
    names = re.split(r"\s*(?:,\s*(?:and\s+)?|\s+and\s+)\s*", wording)
    require(bool(names) and all(n in AREA for n in names), f"Unresolved extent {words!r}")
    return tuple(dict.fromkeys(AREA[n] for n in names))


def intersection(*scopes: tuple[str, ...] | None) -> tuple[str, ...] | None:
    limited = [s for s in scopes if s is not None]
    if not limited:
        return None
    result = tuple(area for area in limited[0] if all(area in other for other in limited))
    require(bool(result), "The recorded territorial conditions do not overlap")
    return result


def within(parent: str, child: str) -> bool:
    return parent == child or child.startswith(parent + "/")


@dataclass(frozen=True)
class TerritoryRule:
    source: str
    loci: tuple[str, ...]
    kind: str
    change: str
    areas: tuple[str, ...]
    target: str | None = None
    except_target: bool = False


def local_paths(index, subject, path):
    subject = re.sub(rf"\b({CITED_CLAUSE})\s+\((\d+)\)(?=\()", r"\1 \2", subject, flags=re.IGNORECASE)
    if local := SUBCLAUSE.fullmatch(subject):
        subject = f"{local['kind']} {local['root']}" + local["labels"]
    if schedule := SCHEDULE_CLAUSE.fullmatch(subject):
        subject = f"{schedule[1]} of the schedule"
    parts = re.split(rf"(?:,\s*(?:and\s+)?|\s+and\s+)(?={EXTENT_SUBJECT}\b)",
                     subject, flags=re.IGNORECASE)
    found = []
    for item in parts:
        if re.fullmatch(r"this (?:regulation|article|rule)", item, re.IGNORECASE):
            found.append("/".join(path.split("/")[:2]))
        elif item.casefold() == "this part":
            parents = [part for part, members in index.parts.items() if any(within(member, path) for member in members)]
            require(len(parents) == 1, f"Unresolved extent Part at {path}")
            found.extend(index.parts[parents[0]])
        else:
            found.extend(index.resolve(item))
    return tuple(dict.fromkeys(found))


def read_territory_rules(words, instrument_parts=None):
    paths = dict.fromkeys("/".join(path.split("/")[:end]) for path in words for end in range(2, len(path.split("/")) + 1))
    index = ProvisionIndex(tuple(dict.fromkeys([*paths, *(instrument_parts or {})])), instrument_parts or {})
    rules = []
    linked = {}
    amendment_extent = set()

    def add(source, subject, verb, change, areas, target=None, except_target=False):
        scope = () if re.fullmatch(INSTRUMENT, subject, re.IGNORECASE) else local_paths(index, subject, source)
        if not re.fullmatch(INSTRUMENT, subject, re.IGNORECASE):
            require(bool(scope), f"Unresolved extent subject at {source}: {subject!r}")
        kinds = ["extent", "application"] if " and " in verb else ["extent" if verb.startswith("extend") else "application"]
        for kind in kinds:
            rules.append(TerritoryRule(source, scope, kind, change, areas, target, except_target))

    for path, passages in words.items():
        if not re.match(r"^(?:(?:regulation|article|rule)/\d+[A-Za-z]*)\b", path):
            continue
        words_at_path = " ".join(passages).strip()
        # A citation-and-extent list can put the subject in its parent.
        if re.match(r"^(?:extends?|appl(?:y|ies))\s+(?:to|in)\b", words_at_path, re.IGNORECASE):
            parent = " ".join(words.get(path.rpartition("/")[0], ())).strip(" —–")
            if re.fullmatch(INSTRUMENT, parent, re.IGNORECASE):
                words_at_path = parent + " " + words_at_path
        sentence = SUBJECT_TO.sub("", words_at_path).rstrip(".; ")
        if COMMENCEMENT.search(sentence):
            continue
        enclosing = path.rpartition("/")[0]
        parent = EXTENT_LIST.fullmatch(" ".join(words.get(enclosing, ())))
        if dependent := DEPENDENT_EXTENT.fullmatch(sentence):
            subject = dependent[1].rstrip(" ,")
            if ORDER_AMENDMENT.fullmatch(subject):
                amendment_extent.add(path)
            elif appointment := APPOINTING_AMENDMENT.fullmatch(subject):
                add(path, appointment["locus"], "extend", "depends", ())
            elif parent:
                add(path, parent["locus"], "extend", "depends", (), subject)
            elif LOCAL_CLAUSE.match(subject):
                local = LIMIT.search(subject)
                add(path, subject[:local.start()].rstrip(" ,") if local else subject, "extend", "depends", (),
                    local["target"] if local else None)
            continue
        extent = EXTENT_SENTENCE.fullmatch(sentence)
        if not extent:
            continue
        subject, areas = extent["subject"], extent["areas"]
        if not (re.fullmatch(INSTRUMENT, subject, re.IGNORECASE) or LOCAL_CLAUSE.match(subject)
                or FOLLOWING.fullmatch(subject) or SCHEDULE_CLAUSE.fullmatch(subject) or parent):
            if OUTSIDE_UK_ONLY.fullmatch(areas):
                amendment_extent.add(path)
            continue
        if not GEOGRAPHICAL.match(areas):
            continue
        change = "exclude" if extent["negative"] else "add" if extent["also"] else "replace"
        verb = extent["verb"].lower()
        if reference := LINKED_PARAGRAPHS.search(words_at_path):
            root = path.split("/", 2)
            linked[path] = index.resolve(f"{root[0]} {root[1]}{reference['labels']}")
        elif any(tail in areas.casefold() for tail in ("subject as follows", "subject to the following provisions")):
            later = [p for p in words if p.rpartition("/")[0] == path.rpartition("/")[0]]
            linked[path] = tuple(p for p in later[later.index(path) + 1:]
                                 if re.search(r"\b(?:extend|extends|extent|apply|applies)\b", " ".join(words[p]), re.IGNORECASE)
                                 or EXTENT_LIST.fullmatch(" ".join(words[p])))
        areas = SUBJECT_TO_END.sub("", areas)
        if additional := ADDITIONAL_OUTSIDE_UK.search(areas):
            require(OUTSIDE_UK_ONLY.fullmatch(additional["areas"]) is not None, f"Unresolved extent addition at {path}")
            areas = areas[:additional.start()]
        if parent:
            local = LIMIT.fullmatch(" " + subject)
            target = local["target"] if local else subject
            if re.search(r"\bof that schedule\b", target, re.IGNORECASE):
                schedules = {m.casefold() for sibling, value in words.items() if sibling.rpartition("/")[0] == enclosing
                             for m in re.findall(r"\bschedule \d+[A-Za-z]*\b", " ".join(value), re.IGNORECASE)}
                require(len(schedules) == 1, f"Unresolved extent Schedule at {path}")
                target = re.sub(r"\bthat schedule\b", next(iter(schedules)), target, flags=re.IGNORECASE)
            add(path, parent["locus"], verb, change, parse_areas(areas.removesuffix(" only")), target.rstrip(" ,"))
            continue
        if FOLLOWING.fullmatch(subject):
            require(areas.endswith(("—", "–")), f"Unresolved extent list at {path}")
            members = [p for p in words if p.rpartition("/")[0] == path]
            require(bool(members), f"Unresolved extent list at {path}")
            scope = parse_areas(areas.rstrip("—– "))
            for member in members:
                body = re.sub(r"[.;,]?\s+(?:and|or)$", "", " ".join(words[member]).rstrip(".;, "), flags=re.IGNORECASE)
                local = LIMIT.search(body)
                add(member, body[:local.start()] if local else body, verb, change, scope,
                    local["target"] if local else None, bool(local and local["except"]))
            continue
        if excepted := INLINE_EXCEPTION.search(areas):
            areas = areas[:excepted.start()]
            exception = EXTENT_SENTENCE.fullmatch(f"{excepted['label']} {excepted['words']}")
            require(exception is not None, f"Unresolved extent exception at {path}")
        else:
            exception = None
        if application := COMBINED_APPLICATION.search(areas):
            add(path, subject, "apply", change, parse_areas(application[1].removesuffix(" only")))
            areas = areas[:application.start()]
        local = LIMIT.search(subject) or LIMIT.search(areas)
        if local:
            if local.string == subject:
                subject = subject[:local.start()]
            else:
                areas = areas[:local.start()]
        if inner := PARTIAL_APPOINTMENT.fullmatch(subject):
            subject = inner["locus"]
        add(path, subject.rstrip(" ,"), verb, change, parse_areas(areas.strip(" ,").removesuffix(" only")),
            local["target"] if local else None, bool(local and local["except"]))
        if exception:
            add(path, exception["subject"], exception["verb"].lower(), "add" if exception["also"] else "replace",
                parse_areas(exception["areas"].removesuffix(" only")))
    ruled_sources = {rule.source for rule in rules} | amendment_extent
    for path, referenced in linked.items():
        require(bool(referenced) and all(any(within(target, source) for source in ruled_sources) for target in referenced),
                f"Unresolved extent qualifier at {path}")
    return tuple(rules)


def applies_to_clause(rule, clause):
    return not rule.loci or any(within(locus, clause) for locus in rule.loci)


def declared_scope(rules, clause):
    by_kind = {"extent": None, "application": None}
    for kind in by_kind:
        applicable = [r for r in rules if r.kind == kind]

        def rank(rule):
            return (max((path.count("/") + 1 for path in rule.loci if within(path, clause)), default=0), rule.target is not None)

        replacements = {}
        for rule in sorted(applicable, key=lambda rule: (rank(rule), rule.change != "replace")):
            prior = by_kind[kind]
            if rule.change == "replace":
                previous = replacements.setdefault(rank(rule), set(rule.areas))
                require(previous == set(rule.areas), f"Unresolved conflicting {kind} clauses at {clause}")
                by_kind[kind] = rule.areas
            elif rule.change == "add":
                require(prior is not None, f"Unresolved extent with an unstated baseline at {clause}")
                by_kind[kind] = tuple(dict.fromkeys((*prior, *rule.areas)))
            elif rule.change == "exclude":
                by_kind[kind] = tuple(a for a in (UK_AREAS if prior is None else prior) if a not in rule.areas)
            elif rule.change == "depends":
                raise ValueError(f"Unresolved extent follows the amended provisions at {rule.source}")
    return intersection(*by_kind.values())


def order_extent(words, clause=None):
    try:
        rules = read_territory_rules(words)
        if clause is None:
            require(not any(r.loci for r in rules), "A clause is required for an order with territorial exceptions")
            clause = ""
        require(not any(locus.startswith(clause + "/") for rule in rules for locus in rule.loci),
                f"An appointment at {clause} includes a narrower territorial clause")
        selected = [r for r in rules if applies_to_clause(r, clause)]
        require(not any(r.target is not None for r in selected), f"A provision is required for the territorial clause at {clause}")
        return declared_scope(selected, clause)
    except ValueError as exc:
        raise ValueError(f"Unresolved extent in the order: {exc}") from exc


def subject_provisions(index, citation):
    candidate = re.sub(r"\s+(?:of|to) the Act(?:\s+\([^()]*\))?$", "", citation.rstrip(" ,"), flags=re.IGNORECASE)
    parts = re.split(r"\s+and (?=(?:sections?|schedules?|parts? \d+ of schedule|paragraphs?)\b)", candidate, flags=re.IGNORECASE)
    return tuple(dict.fromkeys(path for part in parts for path in index.resolve(part)))


def apply_territory_rules(order, rules, stage):
    clause = stage["clause"]
    if clause.startswith("schedule/") and "/table/row/" in clause:
        clause = stage["date_clause"]
    require(not any(loc.startswith(clause + "/") for r in rules for loc in r.loci),
            f"An appointment at {clause} includes a narrower territorial clause")
    candidates = [r for r in rules if applies_to_clause(r, clause)]
    if not candidates:
        require(not any(r.loci and r.change in {"replace", "add"} for r in rules),
                f"Unresolved extent of {clause} in an instrument with distinct territorial clauses")
        return [stage], []
    targets = {}
    for rule in candidates:
        if rule.target is None:
            continue
        try:
            targets[rule] = subject_provisions(order.index, rule.target)
        except ValueError:
            targets[rule] = ()
    records, notes = {}, {}
    for root in stage["included"]:
        relevant = []
        for rule in candidates:
            if rule.target is None:
                relevant.append(rule)
                continue
            paths = targets[rule]
            if not paths or any(p != root and within(root, p) for p in paths):
                notes[rule.source] = {"clause": rule.source, "wording": order.at(rule.source),
                                      "reason": f"Part of the territorial scope of {clause} needs a provision-level reading"}
                require(rule.change == "exclude", f"Unresolved extent of {clause} at {rule.source}")
                # Whole scope still follows for territories unaffected by
                # this exclusion. The other territories need finer evidence.
                relevant.append(rule)
            elif any(within(p, root) for p in paths) != rule.except_target:
                relevant.append(rule)
        scope = intersection(declared_scope(relevant, clause), stage["territories"])
        relevant_sources = tuple(dict.fromkeys(r.source for r in relevant))
        key = (scope, relevant_sources)
        records.setdefault(key, []).append(root)
    result = [{**stage, "included": included, "territories": scope,
               "wording": {**stage["wording"], **{path: order.at(path) for path in paths}}}
              for (scope, paths), included in records.items()]
    return result, list(notes.values())
