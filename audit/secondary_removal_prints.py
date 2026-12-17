"""Read exact commencement and ending clauses from original instrument prints."""

import re
import subprocess

from .bulk_inputs import digest
from .clml import plain
from .instrument_dates import DAY, TIME, calendar_day, parse_opening, title_key
from .ni_revocation_tables import PAGES, START, recover_scheduled
from .published_inventory import historical_links
from .recovered_appointments import require
from .sources import ATOM, CACHE, identifier

WORK = CACHE / "secondary-cohort-effects/2026"
PROVISION = re.compile(r"^[ \t]*(?P<number>[1-9][0-9]*)\.[ \t]*(?P<opening>\S.*)$", re.MULTILINE)
BODY_END = re.compile(r"^\s*(?:SCHEDULE\b|EXPLANATORY NOTE\b|Signed by authority\b)", re.MULTILINE)
FOOTNOTE = re.compile(r"\(([a-z]) *\)$")
REVOCATION = re.compile(rf"^(?P<title>.+) (?:is|are) (?:hereby )?revoked(?: on (?P<day>{DAY}))?\.$", re.IGNORECASE)
IMMEDIATE = re.compile(r"^(?:This Order|These Regulations) may be cited as (?P<title>.+) and (?:it |they )?"
                       r"comes? into (?:force|operation) with immediate effect\.$", re.IGNORECASE)
CESSATION_WITHOUT_CONJUNCTION = re.compile(
    rf"^This Order may be cited as (?P<title>.+ Order \d{{4}}) comes into force on (?P<start>{DAY}) "
    rf"and ceases to have effect on (?P<end>{DAY})\.$", re.IGNORECASE)
MADE = re.compile(rf"^\s*Made\s*[-–—\s]+(?:(?:at )(?P<time>{TIME}) on )?(?P<day>{DAY})[ \t]*$", re.MULTILINE | re.IGNORECASE)
CITATION = re.compile(r"^(?P<series>S\.?\s*(?:S\.?\s*I\.?|I\.?|R\.?))\s+(?P<year>\d{4})"
                      r"\s*(?:/|No\.)\s*(?P<number>\d+)(?:[.;]|$|(?= as amended by S\.I\. ))", re.IGNORECASE)
CLOCK12 = re.compile(r"(?P<hour>\d{1,2})(?:[.:](?P<minute>\d{2}))?\s*(?P<meridiem>[ap])\.?m\.?", re.IGNORECASE)
CLOCK24 = re.compile(r"(?P<hour>\d{2})(?P<minute>\d{2})\s+hours", re.IGNORECASE)


def clock_time(clock):
    if match := CLOCK12.fullmatch(clock):
        hour, minute = int(match["hour"]), int(match["minute"] or 0)
        format_ = {"a": "am", "p": "pm"}[match["meridiem"].casefold()]
        require(1 <= hour <= 12 and minute < 60, f"Unusable clock reading {clock!r}")
        seconds = (hour % 12 + 12 * (format_ == "pm")) * 3600 + minute * 60
    elif match := CLOCK24.fullmatch(clock):
        hour, minute = int(match["hour"]), int(match["minute"])
        format_ = "hours24"
        require(hour < 24 and minute < 60, f"Unusable clock reading {clock!r}")
        seconds = hour * 3600 + minute * 60
    else:
        return None
    return {"wording": clock, "format": format_, "hour": hour, "minute": minute, "seconds": seconds}


def read_print(sources, item, note, registration, work=WORK):
    page = sources.read(registration["source_url"])
    require(page.digest == registration["source_sha256"], f"Catalogue page changed for {item}")
    entry, = (n for n in page.root.findall(ATOM + "entry") if identifier(n.findtext(ATOM + "id", "")) == item)
    require(note["url"] in historical_links(entry, item).original_prints, f"No advertised original at {note['url']}")
    file = work / (item.replace("/", "-") + ".pdf")
    require(digest(file) == note["sha256"], f"Official print differs at {note['url']}")
    first = subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "1", str(file), "-"], text=True)
    _, year, number = item.split("/")
    require(re.search(rf"^[ \t]*{year}\s+No\.\s+{number}\b", first, re.MULTILINE), f"Printed identity differs at {note['url']}")
    return first


def first_page_provisions(first):
    begin = PROVISION.search(first)
    if not begin:
        return {}
    end = BODY_END.search(first, begin.start())
    body = first[begin.start():end.start()] if end else first[begin.start():]
    provisions = {}
    for match in PROVISION.finditer(body):
        lines = [match["opening"], *body[match.end():].splitlines()[1:]]
        wording = []
        for line in lines:
            if not line.strip() or line.lstrip().startswith("(") and not wording:
                break
            wording.append(line.strip())
            if line.rstrip().endswith(".") and not line.rstrip().endswith("(No."):
                value = plain(" ".join(wording))
                # Only a self-contained sentence at this exact numbered address
                # can supply one of the compact readings below.
                if not value.startswith("("):
                    provisions.setdefault(match["number"], []).append(value)
                break
    return {key: words[0] for key, words in provisions.items() if len(words) == 1}


def print_anchor(first):
    matches = list(MADE.finditer(first))
    if len(matches) == 1:
        return calendar_day(matches[0]["day"]), clock_time(matches[0]["time"] or "")
    return "", None


def revocation_name(first, printed, subject, expected):
    if foot := FOOTNOTE.search(printed):
        cite = printed_citation(first, foot[1])
        if not cite or cite["item"] != subject:
            return False
        printed = printed[:foot.start()]
    return title_key(printed) == expected


def parse_first_page(first, path, item, subject, own_title, subject_title):
    section = re.fullmatch(r"(?:article|regulation|rule)/([1-9][0-9]*)", path)
    if not section:
        return None, None
    provisions = first_page_provisions(first)
    wording = provisions.get(section[1], "")
    if item == subject:
        clauses = parse_opening(wording)
        if len(clauses) == 1 and (clause := clauses[0]).end_day and title_key(clause.cited_title) == own_title:
            boundary = "endsDay" if re.search(r"\buntil the end of\b", clause.wording, re.IGNORECASE) else "onDay"
            ending = {"day": clause.end_day, "boundary": boundary, "source": "printed_cessation_clause"}
            authority = {"clause": path, "wording": clause.wording, "shape": "self_expiry",
                         "written_start_day": clause.day, "page": 1}
            return authority, ending
        if section[1] == "1" and (written := CESSATION_WITHOUT_CONJUNCTION.fullmatch(wording)):
            start_day, end_day = calendar_day(written["start"]), calendar_day(written["end"])
            if title_key(written["title"]) == own_title and start_day and end_day and start_day < end_day:
                authority = {"clause": path, "wording": wording, "shape": "self_expiry_missing_conjunction",
                             "written_start_day": start_day, "page": 1}
                return authority, {"day": end_day, "boundary": "onDay", "source": "printed_cessation_clause"}
    elif (subject_title and (revokes := REVOCATION.fullmatch(wording))
          and revocation_name(first, revokes["title"], subject, subject_title)):
        authority = {"clause": path, "wording": wording, "shape": "named_revocation", "page": 1}
        boundary = print_start(first, provisions, own_title, revokes["day"])
        return authority, boundary
    return None, None


def print_start(first, provisions, own_title, explicit_day):
    if explicit_day and (day := calendar_day(explicit_day)):
        return {"day": day, "boundary": "onDay", "source": "printed_revocation_clause"}
    opening = provisions.get("1", "")
    clauses = parse_opening(opening)
    if len(clauses) != 1 or title_key(clauses[0].cited_title) != own_title:
        return None
    clause, = clauses
    if clause.day and clause.kind == "namedDay":
        result = {"day": clause.day, "boundary": "onDay", "source": "printed_commencement_clause", "wording": opening}
        if clock := clock_time(clause.time):
            result["clock"] = clock
        return result
    if IMMEDIATE.fullmatch(opening):
        day, clock = print_anchor(first)
        if day and clock:
            return {"day": day, "boundary": "onDay", "source": "printed_immediate_effect_on_making",
                    "clock": clock, "wording": opening}
    return None


def printed_citation(page, code):
    """Footnote letters restart on each page. Accept a unique citation on the relevant page only."""
    lines = re.findall(rf"^[ \t]*\({code}\)[ \t]+([^\r\n]+)", page, re.MULTILINE)
    lines = [text for text in lines if CITATION.match(text)]
    if len(lines) != 1 or not (cite := CITATION.match(lines[0])):
        return None
    series = {"ssi": "ssi", "si": "uksi", "sr": "nisr"}[re.sub(r"[.\s]", "", cite["series"]).lower()]
    return {"text": lines[0].strip(), "item": f"{series}/{cite['year']}/{int(cite['number'])}"}


def preamble_reference(first, title):
    # The citation is in the preamble rather than the revocation clause.
    # Require the preceding name to equal the full operative title.
    start = PROVISION.search(first)
    if not start:
        return None
    preamble = plain(first[:start.start()])
    hits = [m for m in re.finditer(r"(?=(\bThe [^\n]{1,250}?Regulations \d{4})\(([a-z])\)\.)", preamble, re.IGNORECASE)
            if title_key(m[1]) == title]
    if len(hits) == 1 and (citation := printed_citation(first, hits[0][2])):
        return {"title": hits[0][1], "page": 1, **citation}
    return None


def original_name(item, titles, print_text):
    first, source = print_text[item]
    opening = first_page_provisions(first)["1"]
    clause, = parse_opening(opening)
    require(title_key(clause.cited_title) == titles[item], f"Original citation for {item} differs")
    return {"item": item, "opening": opening, "source": source}


def paired_names(page, text, codes, names, subject, titles):
    notes = []
    for code, name in zip(codes, names, strict=True):
        note = printed_citation(page, code)
        require(note and title_key(name) == titles.get(note["item"]), "The paired revocation names disagree")
        notes.append(note)
    require(len({note["item"] for note in notes}) == len(notes), "Duplicate revocation targets")
    cited, = (note for note in notes if note["item"] == subject)
    return {"wording": text, "footnote": cited, "shape": "named_revocation"}


def reviewed_print(row, print_text, titles, unambiguous, work, effect):
    """Recover exact mislocated clauses and preserve conflicts between name and citation."""
    item, subject, path = row["authority"], row["subject"], row["source_clause"]
    first, source = print_text[item]
    title = titles[item]
    if item in PAGES:
        return recover_scheduled(row, work, source, titles, effect)
    target = titles.get(subject)
    authority, boundary = parse_first_page(first, path, item, subject, title,
                                           target if target in unambiguous else "")
    opening = first_page_provisions(first)
    if item == "uksi/2026/54" and path == "regulation/3":
        match = re.fullmatch(r"(.+ Regulations 2025)\(b\) and (the .+ Regulations 2025)\(c\) are revoked\.", opening["3"])
        require(match, "Missing two-instrument revocation")
        authority = {**paired_names(first, opening["3"], "bc", match.groups(), subject, titles),
                     "clause": path, "page": 1}
        boundary = print_start(first, opening, title, None)
    if item == "uksi/2025/899" and path in {"regulation/3/a", "regulation/3/b"}:
        match = re.fullmatch(r"The following regulations are revoked— \(a\) (.+?)\(b\), and \(b\) (.+?)\(c\)\.", opening["3"])
        require(match and title_key(match[1 if path.endswith("/a") else 2]) == target, "Wrong revocation paragraph")
        authority = {**paired_names(first, opening["3"], "bc", match.groups(), subject, titles),
                     "clause": path, "page": 1, "shape": "printed_revocation_list"}
        boundary = print_start(first, opening, title, None)
    if item in {"uksi/2025/806", "uksi/2025/697"} and path == "regulation/2":
        actual = REVOCATION.fullmatch(opening["2"])
        cite = printed_citation(first, "a")
        require(actual and cite and cite["item"] == subject, "Revocation preamble or wording changed")
        name = title_key(actual["title"])
        original = original_name(subject, titles, print_text)
        if item == "uksi/2025/806":
            named = "uksi/2025/800"
            require(subject == "uksi/2025/799" and name == titles[named] and name in unambiguous
                    and name != target and preamble_reference(first, name)["item"] == subject,
                    "Coventry printed name or citation changed")
            row["identity_review"] = {"issue": "feed_matches_footnote_but_not_operative_title",
                                      "named": [named], "footnote": cite, "cited_original": original,
                                      "named_original": original_name(named, titles, print_text)}
        else:
            require(subject == "uksi/2025/689" and name != target and name == target.replace("perthshire", "")
                    and "(Dunning (Emergency) Regulations 2025(a)." in plain(first), "Dunning mismatch changed")
            row["identity_review"] = {"issue": "operative_title_shortened", "citation": cite,
                                      "cited_original": original}
        authority = {"shape": "named_revocation", "wording": opening["2"], "page": 1, "clause": path}
        boundary = print_start(first, opening, title, None)
    if (item, subject, path) == ("ssi/2026/339", "ssi/2026/3369", "article/1"):
        require(subject not in titles and effect["type"] == "ceases to have effect"
                and "S.S.I. 2026/339" in effect["attributes"]["Notes"], "Unconfirmed Dundee identity")
        authority, boundary = parse_first_page(first, path, item, item, title, title)
        require(authority and boundary, "Dundee article 1 is unavailable")
        row["identity_review"] = {"issue": "unregistered_feed_target", "original_subject": item,
                                  "note": effect["attributes"]["Notes"]}
    elif (item, subject, path) == ("uksi/2026/783", "uksi/2026/780", "regulation/1"):
        citation = preamble_reference(first, target)
        require(citation and citation["item"] == subject and IMMEDIATE.fullmatch(opening["1"])
                and target in unambiguous, "The original cited in the Swansea preamble differs")
        authority, boundary = parse_first_page(first, "regulation/2", item, subject, title, target)
        require(authority and boundary, "No unique operative revocation in regulation 2")
        row["address_review"] = "feed_cites_commencement_instead_of_revocation"
    elif item != subject and authority is None and target and re.fullmatch(r"(?:article|regulation)/[1-9]\d*", path):
        # Search only the body, ending at a schedule or explanatory material.
        pdf = work / (item.replace("/", "-") + ".pdf")
        pages = subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "4", str(pdf), "-"],
                                        text=True).split("\f")[1:]
        candidates = []
        for n, page in enumerate(pages, 2):
            end = BODY_END.search(page)
            body = page[:end.start()] if end else page
            text = first_page_provisions(body).get(path.partition("/")[2], "")
            if match := REVOCATION.fullmatch(text):
                candidates.append((n, page, text, match))
            if end:
                break
        if len(candidates) == 1:
            n, page, text, match = candidates[0]
            name = match["title"]
            foot = FOOTNOTE.search(name)
            cite = printed_citation(page, foot[1]) if foot else None
            bare = name[:foot.start()] if foot else name
            named = [k for k, v in titles.items() if v == title_key(bare)]
            accept = named == [subject] and (not foot or cite and cite["item"] == subject)
            if (item, subject, path) == ("uksi/2025/314", "uksi/2025/290", "regulation/3"):
                require(n == 2 and named == [subject] and foot and foot[1] == "b" and not cite and
                        re.findall(r"^\s*\(b\)\s+(S\.I[,\.] [^\n]+)", page, re.MULTILINE) == ["S.I, 2025/290."],
                        "Malformed footnote or original name changed")
                cite = {"text": "S.I, 2025/290.", "item": subject, "punctuation": "comma_after_I",
                        "control": original_name(subject, titles, print_text)}
                accept = True
            if item == "uksi/2024/1382" and path == "regulation/3":
                pair = re.fullmatch(r"(.+ Regulations 2024)\(a\) and (the .+ Regulations 2024)\(b\)", name)
                require(pair and n == 2, "Unrecognized paired revocation")
                notes = [(printed_citation(page, code), title_key(label)) for code, label in zip("ab", pair.groups())]
                require(all(note and titles.get(note["item"]) == key for note, key in notes),
                        "The paired revocation citations and titles disagree")
                cite, = (note for note, key in notes if note["item"] == subject and key == target)
                accept = True
            if (item, subject, path) == ("ssi/2026/45", "ssi/2026/22", "article/4"):
                require(n == 2 and named == [subject] and cite and cite["item"] == "uksi/2026/22"
                        and titles[cite["item"]] != target, "The New Cumnock series conflict differs")
                # The earlier order's own citation supplies independent title evidence.
                prior = first_page_provisions(print_text[subject][0])
                clause, = parse_opening(prior["1"])
                require(title_key(clause.cited_title) == target, "The earlier order's title differs")
                row["identity_review"] = {"issue": "footnote_series_conflict", "named": named,
                                          "footnote": cite, "named_print_sha256": print_text[subject][1]["sha256"]}
                accept = True
            if (item, subject, path) == ("ssi/2026/297", "ssi/2026/291", "article/7"):
                notice = ("This Scottish Statutory Instrument has been made and published in substitution of "
                          "S.S.I. 2026/291 which did not reflect the signed version of that instrument.")
                require(n == 3 and named == ["ssi/2026/29"] and cite and cite["item"] == subject
                        and notice in plain(first), "The Scottish substitution or title discrepancy differs")
                row["identity_review"] = {"issue": "operative_title_competes_with_notice_and_footnote",
                                          "named": named, "footnote": cite, "notice": notice}
                # Date of article 7 only. Do not select either candidate as its proven target.
                accept = True
            if accept:
                source = {**source, "scope": "opening_and_revocation_pages", "pages": [1, n]}
                authority = {"clause": path, "wording": text, "shape": "named_revocation", "page": n}
                if cite:
                    authority["footnote"] = cite
                boundary = print_start(first, opening, title, match["day"])
                if (item, subject, path) == ("uksi/2025/997", "uksi/2025/926", "article/5"):
                    timing = re.match(rf"This Order— \(a\) may be cited as (.+?); \(b\) comes into force on ({DAY}) "
                                      rf"and ceases to have effect at midnight on ({DAY});", opening["1"])
                    require(timing and title_key(timing[1]) == title and calendar_day(timing[2])
                            and cite["item"] == subject, "Drought Order commencement or citation changed")
                    boundary = {"day": calendar_day(timing[2]), "boundary": "onDay", "clause": "article/1/b",
                                "source": "printed_commencement_clause", "wording": timing[0]}
    if item == "uksi/2025/927" and authority and not boundary:
        clause = IMMEDIATE.fullmatch(opening["1"])
        stamps = re.findall(r"^[ \t]*(?:Made[ \t-]+at|At)\s+(15\.48 p\.m\. on 23rd July 2025)\b", first, re.MULTILINE)
        require(clause and title_key(clause["title"]) == title and len(stamps) == 2,
                "The incompatible hour and meridiem no longer appear in both places")
        boundary = {"day": calendar_day(stamps[0].partition(" on ")[2]), "boundary": "onDay",
                    "source": "printed_immediate_effect_on_making", "wording": opening["1"],
                    "unresolved_clock": stamps[0], "clause": "regulation/1"}
    if item == "uksi/2025/1035" and path == "regulation/2":
        cite = preamble_reference(first, target)
        actual = REVOCATION.fullmatch(opening["2"])
        require(cite and cite["item"] == subject and actual and
                title_key(actual["title"].replace("(No. 2) (Emergency)", "(Emergency) (No. 2)")) == target,
                "Unconfirmed transposition in revocation")
        authority = {"shape": "named_revocation", "wording": opening["2"], "page": 1, "clause": path}
        boundary = print_start(first, opening, title, None)
        row["identity_review"] = {"issue": "operative_title_transposition", "citation": cite}
    if item == "uksi/2025/1294" and path.startswith("regulation/2/"):
        match = re.search(r"2\. The following regulations are revoked— \(a\) (.+?), \(b\) (.+?)\(c\), and \(c\) (.+?)\(d\)\.", plain(first))
        require(match and path.split("/")[-1] in {"a", "b", "c"}, "Missing list item")
        index = "abc".index(path.split("/")[-1])
        name = match[index + 1]
        cite = printed_citation(first, "acd"[index])
        require(cite and cite["item"] == subject, "The listed revocation citation differs")
        if index == 0:
            preamble = preamble_reference(first, target)
            require(preamble and preamble["item"] == subject and title_key("Air " + name.removeprefix("the ")) == target,
                    "Unconfirmed missing word in the first listed title")
            row["identity_review"] = {"issue": "operative_title_missing_word", "citation": preamble}
        else:
            require(title_key(name) == target, "Listed title differs")
        authority = {"shape": "printed_revocation_list", "wording": name, "page": 1, "clause": path,
                     "operative_wording": match[0], "footnote": cite}
        boundary = print_start(first, opening, title, None)
    if item == "nisr/2026/31" and authority and not boundary:
        clause, = START.finditer(plain(first))
        require(title_key(clause[1]) == title and calendar_day(clause[2]), "Unexpected Coalisland citation")
        boundary = {"day": calendar_day(clause[2]), "source": "printed_commencement_clause",
                    "boundary": "onDay", "clause": "article/1/1", "wording": clause[0]}
    if authority and item != subject and authority["shape"] == "named_revocation":
        citation = preamble_reference(first, target)
        if citation:
            authority["preamble_reference"] = citation
            if citation["item"] != subject:
                row["identity_review"] = {"issue": "preamble_citation_conflict", "footnote": citation,
                                          "named": [subject]}
    return authority, boundary, source
