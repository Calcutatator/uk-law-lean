"""Read provision-specific timing, parliamentary events and tables in as-made XML."""

import re
from datetime import date, timedelta

from .clml import plain
from .instrument_dates import DAY, TIME, calendar_day, title_key
from .primary_commencement import AS_OF
from .secondary_removal_prints import IMMEDIATE, clock_time
from .sources import LEG, META, identifier

XHTML = "{http://www.w3.org/1999/xhtml}"
AFTER_LAYING = re.compile(r"^This Order may be cited as (.+) and comes into force the day after the day on which "
                          r"it is laid before Parliament\.$")
MADE_AT = re.compile(rf"at ({TIME}) on ({DAY})", re.IGNORECASE)


def only(words, path):
    lines = words.get(path, ())
    return lines[0] if len(lines) == 1 else ""


def exact_start(words, revocation_path, made, own_title):
    """Match the whole provision that contains the operative words, including listed items."""
    paths = revocation_path.split("/")
    if len(paths) < 2 or paths[0] not in {"article", "regulation", "section", "rule"}:
        return None
    kind, n = paths[:2]
    base = kind + "/1"
    opening = [(k, only(words, k)) for k in words if k.startswith(base + "/") or k == base]
    results = []
    for path, wording in opening:
        def fixed(day, scope, path=path, wording=wording, **extra):
            if parsed := calendar_day(day):
                results.append({"day": parsed, "boundary": "onDay", "source": "scoped_start_as_made",
                                "clause": path, "wording": wording, "includes": scope, "target": int(n), **extra})

        if n.isdigit() and (m := re.fullmatch(rf"{kind} {n} comes into force on ({DAY})\.", wording, re.IGNORECASE)):
            fixed(m[1], [int(n)])
        elif ((m := re.fullmatch(rf"{kind}s (\d+) and (\d+) come into force on ({DAY})\.", wording, re.IGNORECASE))
              and n in (m[1], m[2])):
            fixed(m[3], [int(m[1]), int(m[2])])
        if kind == "regulation" and path.endswith("/a") and path.count("/") == 3:
            parent = path.rsplit("/", 1)[0]
            intro = only(words, parent)
            remainder = only(words, parent + "/b")
            if m := re.fullmatch(rf"as regards regulations (\d+) and (\d+), on ({DAY}); and", wording):
                start = re.fullmatch(r"These Regulations may be cited as (.+) and come into force—", intro)
                if start and title_key(start[1]) == own_title and n in (m[1], m[2]) and re.fullmatch(
                        rf"otherwise on {DAY}\.", remainder):
                    fixed(m[3], [int(m[1]), int(m[2])], opening=intro, remainder=remainder)
            elif m := re.fullmatch(rf"this regulation and regulation (\d+) come into force on ({DAY});(?: and)?", wording):
                if n == m[1] and intro == "These Regulations come into force as follows—":
                    fixed(m[2], [1, int(n)], opening=intro, remainder=remainder)
            elif ((m := re.fullmatch(rf"this regulation and regulations (\d+) and (\d+) on ({DAY});", wording))
                  and n in (m[1], m[2]) and intro == "These Regulations come into force on the following dates—"):
                fixed(m[3], [1, int(m[1]), int(m[2])], opening=intro, remainder=remainder)
        if path == base + "/2":
            title = only(words, base + "/1")
            cited = re.fullmatch(r"This (?:Order|Act of Sederunt) may be cited as (.+)\.", title)
            if cited and title_key(cited[1]) == own_title:
                if m := re.fullmatch(rf"It comes into force on ({DAY})\.", wording):
                    fixed(m[1], [], defined_subject=title)
                if made and wording == "It comes into force on the day after the day on which it is made.":
                    results.append(relative_start(path, wording, made, 1, title))
            if made and wording == "These Regulations come into force on the day after these Regulations are made.":
                results.append(relative_start(path, wording, made, 1, title))
            if ((m := re.fullmatch(rf"This Order comes into force on ({DAY}), with the exception of paragraph \((\d+)\), "
                                   rf"which comes into force on ({DAY})\.", wording)) and revocation_path == base + "/" + m[2]):
                fixed(m[3], [1], specific_paragraph=int(m[2]))
            if m := re.fullmatch(rf"Subject to paragraph \(?(\d+)\)?, these Regulations come into force on ({DAY})\.", wording):
                exception = only(words, base + "/" + m[1])
                other = re.fullmatch(rf"Regulation (\d+) comes into force on ({DAY})\.", exception)
                if other and n != other[1] and n.isdigit():
                    fixed(m[2], [], excludes=[int(other[1])], exception=exception)
        if (path == base + "/1" and kind in ("article", "regulation") and n.isdigit()
                and (m := re.fullmatch(rf"(?:This Order|These Regulations) may be cited as (.+) and, subject to paragraph \(2\), comes? into force "
                                       rf"on ({DAY})\.", wording))):
            exception = only(words, base + "/2")
            other = re.fullmatch(rf"{kind} (\d+)(\(\d+\))?\(b\) and schedule 2 take effect, and {kind} \1(?(2)\2)\(a\) "
                                 rf"and schedule 1 cease to have effect, on ({DAY})\.", exception, re.IGNORECASE)
            if other and n != other[1] and title_key(m[1]) == own_title:
                fixed(m[2], [], excludes=[int(other[1])], exception=exception)
        if path == "regulation/1/2" and (m := re.fullmatch(rf"These Regulations apply in relation to Wales and come into force on ({DAY})\.", wording)):
            fixed(m[1], [], territory="Wales")
        if (path == base and (m := re.fullmatch(rf"The title of this Order is (.+) and it comes into force on ({DAY})\.", wording))
                and title_key(m[1]) == own_title):
            fixed(m[2], [], defined_subject=m[1])
    return results[0] if len(results) == 1 else None


def relative_start(path, wording, made, offset, title):
    return {"day": str(made + timedelta(days=offset)), "boundary": "onDay",
            "source": "days_after_making", "clause": path, "wording": wording, "defined_subject": title,
            "anchor_day": str(made), "offset": offset}


def anchored_start(root, words, made, own_title):
    prelims = root.find(LEG + "Secondary/" + LEG + "SecondaryPrelims")
    if prelims is None or not made:
        return None
    opening = only(words, "article/1/1")
    if (m := AFTER_LAYING.fullmatch(opening)) and title_key(m[1]) == own_title:
        laid = list(root.iter(META + "Laid"))
        printed = prelims.findall(LEG + "LaidDate")
        if len(laid) != 1 or len(printed) != 1 or laid[0].get("Class") != "UnitedKingdomParliament":
            return None
        text = plain(" ".join(printed[0].itertext()))
        match = re.fullmatch(rf"Laid before Parliament (?:at {TIME} on )?({DAY})", text)
        if match and (day := calendar_day(match[1])) and day == laid[0].get("Date") and made.isoformat() <= day <= str(AS_OF):
            return {"day": str(date.fromisoformat(day) + timedelta(days=1)), "boundary": "onDay",
                    "source": "day_after_laying", "clause": "article/1/1", "wording": opening,
                    "anchor_day": day, "offset": 1, "laying": text}
    opening = only(words, "regulation/1")
    if (m := IMMEDIATE.fullmatch(opening)) and title_key(m["title"]) == own_title:
        signatures = list(root.iter(LEG + "DateSigned"))
        printed = prelims.findall(LEG + "MadeDate/" + LEG + "DateText")
        if len(signatures) != 1 or len(printed) != 1:
            return None
        signed = plain(" ".join(signatures[0].itertext()))
        time = plain(" ".join(printed[0].itertext()))
        if signed.casefold() != time.casefold() or not (match := MADE_AT.fullmatch(time)):
            return None
        attribute = signatures[0].get("Date", "")
        if attribute not in {"", "9999-01-01", str(made)}:
            return None
        if calendar_day(match[2]) == str(made) and (clock := clock_time(match[1])):
            return {"day": str(made), "boundary": "onDay", "source": "immediate_effect_on_making",
                    "clause": "regulation/1", "wording": opening, "anchor_day": str(made), "offset": 0,
                    "clock": clock, "signed_text": signed, "signature_date_attribute": attribute}
    return None


def table_authority(root, words, path, target, title):
    """Link the title, citation and extent in one row. A partial row cannot end the whole instrument."""
    if path != "schedule/1" or not target.startswith("wsi/"):
        return None
    clause = only(words, "regulation/2")
    if clause != "The Regulations set out in the table of revocations in Schedule 1 are revoked to the extent set out in that Schedule.":
        return None
    schedules = [s for s in root.iter(LEG + "Schedule") if s.get("id") == "schedule-1"]
    if len(schedules) != 1:
        return None
    matches = []
    for row in schedules[0].iter(XHTML + "tr"):
        cells = row.findall(XHTML + "td")
        if len(cells) != 3:
            continue
        name, number, extent = (plain(" ".join(c.itertext())) for c in cells)
        citations = list(cells[1].iter(LEG + "Citation"))
        if (len(citations) == 1 and identifier(citations[0].get("URI", "")) == target
                and number == "W.S.I. " + target.split("/", 1)[1] and title_key(name) == title and extent == "Fully"):
            matches.append({"shape": "full_table_row", "clause": path, "wording": name,
                            "citation": number, "extent": extent, "governing_clause": "regulation/2",
                            "governing_wording": clause, "application": only(words, "regulation/1/3"),
                            "territory": only(words, "regulation/1/4")})
    return matches[0] if len(matches) == 1 else None


def assembly_day(item, words):
    """Use the verified resolution for this very order, independently of feed timing."""
    import json

    from . import ni_rural_atm, renewable_heat_closure
    if item == renewable_heat_closure.INSTRUMENT:
        evidence = renewable_heat_closure.assembly_approval()
        anchor, path = evidence["day"], "regulation/1/2"
        if only(words, path) != ("These Regulations come into operation on the day following the day "
                                 "on which they are approved by resolution of the Assembly."):
            return None
    elif item in {ni_rural_atm.ORDERS[2025], ni_rural_atm.ORDERS[2026]}:
        year = int(item.split("/")[1])
        assembly = json.loads((ni_rural_atm.OUTPUT / "assembly.json").read_bytes())
        evidence = ni_rural_atm.minutes(year, assembly)
        anchor, path = evidence["resolution_day"], "article/1"
        if not only(words, path).endswith("comes into operation on the day after the day on which it is affirmed by resolution of the Assembly."):
            return None
    else:
        return None
    return {"day": str(date.fromisoformat(anchor) + timedelta(days=1)), "source": "assembly_resolution",
            "boundary": "onDay", "clause": path, "wording": only(words, path), "anchor_day": anchor,
            "offset": 1, "assembly": evidence}


def packaging_date(root, words, made, authority):
    # The earlier commencement of chapter 2 of Part 5 and Schedule 7
    # does not reach either regulation 139 or the list in Schedule 17.
    if not made or authority.get("governing_clause") != "regulation/139/1":
        return None
    path = "regulation/1/2"
    opening = only(words, path)
    if opening != ("These Regulations come into force on the 21st day after the day on which they are made, "
                   "except as provided in paragraph (3)."):
        return None
    early = {p: v for p, v in words.items() if p == "regulation/1/3" or p.startswith("regulation/1/3/")}
    if early != {"regulation/1/3": ("The following provisions come into force on the day after the day on which these Regulations are made—",),
                 "regulation/1/3/a": ("this regulation;",),
                 "regulation/1/3/b": ("regulations 2(1), 3, 7(1) to (4) and 57(1), for the purposes of interpretation of the provisions listed in sub-paragraphs (c), (d) and (e);",),
                 "regulation/1/3/c": ("Chapter 2 of Part 5;",), "regulation/1/3/d": ("regulation 127;",),
                 "regulation/1/3/e": ("Schedule 7.",)}:
        return None
    parts = [p.get("id") for p in root.iter(LEG + "Part") if p.find(".//*[@id='regulation-139']") is not None]
    if parts == ["part-11"] and authority["clause"].startswith("schedule/17/paragraph/1/"):
        return {**relative_start(path, opening, made, 21, only(words, "regulation/1/1")),
                "earlier_provisions": early, "governing_part": 11, "excludes": [1, 2, 3, 7, 57, 127], "includes": []}
    return None


def other_table(root, words, target, title):
    clause = only(words, "section/5/2")
    if clause != "The Acts of Sederunt specified in schedule 2 (revocations) are revoked.":
        return None
    matches = []
    for schedule in root.iter(LEG + "Schedule"):
        if schedule.get("id") != "schedule-2":
            continue
        for row in schedule.iter(XHTML + "tr"):
            cells = [plain(" ".join(c.itertext())) for c in row.findall(XHTML + "td")]
            if len(cells) == 2 and title_key(cells[0]) == title and "ssi/" + cells[1] == target:
                matches.append({"shape": "named_in_revocation_table", "clause": "schedule/2",
                                "wording": cells[0], "citation": cells[1],
                                "governing_clause": "section/5/2", "governing_wording": clause})
    return matches[0] if len(matches) == 1 else None


def footnote_target(root, path, subject):
    nodes = root.findall(f".//*[@id='{path.replace('/', '-')}']")
    if len(nodes) != 1:
        return None
    refs = list(nodes[0].iter(LEG + "FootnoteRef"))
    if len(refs) != 1:
        return None
    notes = [n for n in root.iter(LEG + "Footnote") if n.get("id") == refs[0].get("Ref")]
    if len(notes) != 1:
        return None
    citations = list(notes[0].iter(LEG + "Citation"))
    if len(citations) == 1 and identifier(citations[0].get("URI", "")) == subject:
        return plain("".join(notes[0].itertext()))
    return None
