"""Translate the principal-offence entries in Modern Slavery Act Schedule 4."""

import json
import re
from pathlib import Path

from .recovered_appointments import require
from .sources import LEG


MODEL = Path("UKLaw/Legislation/TraffickingOffenceSchedule.lean")
COMMON_LAW = ("False imprisonment", "Kidnapping", "Manslaughter", "Murder",
              "Perverting the course of justice", "Piracy")
NUMBER = r"[0-9]+[A-Z]*(?:\([0-9a-z]+\))*"
SECTION = re.compile(rf"section ({NUMBER}) \(.+")
PARAGRAPH = re.compile(rf"paragraph ({NUMBER}) \(.+")
GROUP = re.compile(r"An offence under any of the following provisions of (.+?)—")
SINGLE = re.compile(rf"An offence under section ({NUMBER}) of the (.+? Act \d{{4}}) \(")
PART = re.compile(r"An offence under Part 2 of the (Channel Tunnel \(Security\) Order 1994) ")
ID = re.compile(r"schedule-4-paragraph-([0-9]+[A-Z]*)")


def words(node):
    return " ".join(" ".join(node.itertext()).split())


def address(prefix, number):
    return prefix + "/" + "/".join(re.findall(r"[0-9]+[A-Z]*|(?<=\()[a-z]", number))


def rules(paragraph, texts):
    first, *rest = texts
    expected_act = "Criminal Damage Act 1971"
    if paragraph == "15":
        require(expected_act in first and rest == [
            "an offence of arson under section 1",
            "an offence under section 1(2) (destroying or damaging property) other than an offence of arson.",
        ], "Review Schedule 4 paragraph 15")
        return [(expected_act, "section/1", "arson"), (expected_act, "section/1/2", "otherThanArson")]
    if paragraph == "17":
        require(not rest and SINGLE.match(first).groups() == ("170", "Customs and Excise Management Act 1979")
                and "goods prohibited to be imported under section 42 of the Customs Consolidation Act 1876" in first,
                "Review Schedule 4 paragraph 17")
        return [("Customs and Excise Management Act 1979", "section/170", "goodsProhibitedByCustomsSection42")]
    if paragraph == "28":
        require(GROUP.fullmatch(first)[1].strip() == "the Crime and Disorder Act 1998"
                and len(rest) == 2 and rest[0].startswith("section 29 (")
                and rest[1].startswith("section 31(1)(a) or (b) ("), "Review Schedule 4 paragraph 28")
        return [("Crime and Disorder Act 1998", p, "any")
                for p in ("section/29", "section/31/1/a", "section/31/1/b")]
    if match := GROUP.fullmatch(first):
        source = match[1].strip()
        if source == "Schedule 4 to the Space Industry Act 2018":
            act, prefix, expression = "Space Industry Act 2018", "schedule/4/paragraph", PARAGRAPH
        else:
            require(source.startswith("the ") and rest, f"Review Schedule 4 paragraph {paragraph}")
            act, prefix, expression = source.removeprefix("the "), "section", SECTION
        matches = [expression.fullmatch(text) for text in rest]
        require(rest and all(matches), f"Review the list in Schedule 4 paragraph {paragraph}: {rest}")
        return [(act, address(prefix, item[1]), "any") for item in matches]
    require(not rest, f"Unexpected text in Schedule 4 paragraph {paragraph}: {rest}")
    if match := SINGLE.match(first):
        return [(match[2], address("section", match[1]), "any")]
    if match := PART.match(first):
        return [(match[1], "part/2", "any")]
    require(first.removesuffix(".") in COMMON_LAW, f"Unclassified Schedule 4 wording in {paragraph}: {first}")
    return [(None, first.removesuffix(".").lower(), "any")]


def extract(capture):
    entries, paragraphs = [], {}
    for node in capture.root.iter(LEG + "P1"):
        if not (match := ID.fullmatch(node.get("id", ""))):
            continue
        number = match[1]
        texts = [words(text) for text in node.iter(LEG + "Text")]
        require(texts and number not in paragraphs, f"Ambiguous Schedule 4 paragraph {number}")
        paragraphs[number] = texts
        if number == "37":
            require(len(texts) == 3 and texts[0].startswith("An offence of attempting or conspiring")
                    and texts[1].startswith("An offence committed by aiding, abetting, counselling or procuring")
                    and "intends or believes would be committed" in texts[2], "Review the ancillary-offence rule")
        else:
            entries.extend({"paragraph": number, "instrument": act, "address": key, "qualification": scope}
                           for act, key, scope in rules(number, texts))
    require(set(map(str, range(1, 38))) <= paragraphs.keys(), "Schedule 4 is incomplete")
    require(len(entries) == len({tuple(row.values()) for row in entries}), "Schedule 4 has duplicate entries")
    return {"url": capture.url, "sha256": capture.digest, "paragraphs": paragraphs, "entries": entries}


def lean_source(editions):
    def quoted(value):
        return json.dumps(value, ensure_ascii=False)

    definitions = []
    for name, edition in editions.items():
        rows = []
        for entry in edition["entries"]:
            key = quoted(entry["address"])
            act = entry["instrument"]
            offence = f".statutory {quoted(act)} {key}" if act else f".commonLaw {key}"
            rows.append(f"  ⟨{quoted(entry['paragraph'])}, {offence}, .{entry['qualification']}⟩")
        body = ",\n".join(rows)
        definitions.append(f"/-- {edition['url']} -/\ndef {name} : List ScheduleFourEntry := [\n{body}\n]")
    return ("import UKLaw.Legislation.TraffickingDefences\n\n"
            "namespace UKLaw.Legislation.TraffickingDefences\n\n"
            + "\n\n".join(definitions)
            + "\n\nend UKLaw.Legislation.TraffickingDefences\n")
