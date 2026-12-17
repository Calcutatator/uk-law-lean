"""Replay the source evidence for Finance Act 2025 Schedule 4 Part 3."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from datetime import date
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .primary_scope import printed_date
from .provision_changes import FINANCE_ITEM, RESULT, digest_bytes, lean_string, load_document
from .provision_commencement import day_term
from .sources import CACHE, META, OfficialSources

AUTHORITY = "ukpga/2025/8/schedule/4/part/3"
PARAGRAPH = "ukpga/2025/8/schedule/4/paragraph/"
RECEIVING = "ukpga/2023/30/section/"


def passages(document, path: str) -> list:
    rows = [row for row in document.passages if row.source.path == path]
    if not rows:
        raise ValueError(f"No operative wording in the source at {path}")
    return rows


def wording(document, path: str) -> str:
    return " ".join(plain(passage.text) for passage in passages(document, path))


def children(document, path: str) -> list[str]:
    return sorted(p for p in document.targets
                  if p.startswith(path + "/") and "/" not in p[len(path) + 1:])


def linked_units(document, path: str) -> list[str]:
    resolved = set()
    for passage in passages(document, path):
        for link in passage.links:
            target = document.link_target(link.target)
            if target:
                resolved.add(target)
    return sorted(target for target in resolved
                  if not any(other.startswith(target + "/") for other in resolved))


def require(condition: bool, description: str) -> None:
    if not condition:
        raise ValueError(description)


def one_day(text: str) -> str:
    dates = printed_date(text)
    require(len(dates) == 1, f"Expected a single date in {text!r}")
    return dates[0]


def timing_inventory(document) -> dict[str, str]:
    sections = {str(n): PARAGRAPH + str(n) for n in range(11, 72)}
    printed = {path for path in document.targets
               if path.startswith(PARAGRAPH) and "/" not in path[len(PARAGRAPH):]}
    require(printed == set(sections.values()) | {PARAGRAPH + "72"}, "Part 3 paragraph inventory has changed")

    early = set()
    for unit in children(document, PARAGRAPH + "72/1"):
        links = linked_units(document, unit)
        require(len(links) == 1 and links[0].startswith(PARAGRAPH), f"Unexpected appointment at {unit}")
        early.add(links[0])

    span_path = PARAGRAPH + "72/3/a"
    endpoints = [int(p.removeprefix(PARAGRAPH)) for p in linked_units(document, span_path)]
    require(len(endpoints) == 2, "Paragraph 72(3)(a) must specify a numbered range")
    start, end = sorted(endpoints)
    require(f"paragraphs {start} to {end}" in wording(document, span_path),
            "Paragraph 72(3)(a) linked range and printed range differ")
    ordinary = {PARAGRAPH + str(n) for n in range(start, end + 1)}

    letter_path = PARAGRAPH + "72/3/b"
    lt = [re.fullmatch(r"(.+)/([a-z])", p) for p in linked_units(document, letter_path)]
    require(len(lt) == 2 and all(lt), "Paragraph 72(3)(b) must specify a lettered range")
    first, last = sorted(lt, key=lambda match: match[2])
    require(first[1] == last[1] and f"({first[2]}) to ({last[2]})" in wording(document, letter_path),
            "Paragraph 72(3)(b) linked range and printed range differ")
    split = first[1]
    require(split == sections["39"], "Unexpected split paragraph")
    ordinary.update(split + "/" + chr(n) for n in range(ord(first[2]), ord(last[2]) + 1))

    accrual = sections["47"]
    require(set(linked_units(document, PARAGRAPH + "72/2")) == {accrual + "/2"},
            "Paragraph 72(2) does not identify the paragraph 47 exception")
    require("amendment made by sub-paragraph (1)" in wording(document, accrual + "/2"),
            "Unexpected scope of the accrual exception")

    specification = sections["51"]
    deemed = set(linked_units(document, specification + "/4"))
    require(len(deemed) == 4 and all(path.startswith(specification + "/") for path in deemed),
            "Unexpected deemed commencement provisions")
    specification_leaves = []
    todo = [p for p in children(document, specification) if p != specification + "/4"]
    while todo:
        path = todo.pop()
        nested = children(document, path)
        if nested:
            todo.extend(nested)
        else:
            specification_leaves.append(path)
    require(deemed <= set(specification_leaves), "Deemed commencement appears above the operative leaves")

    scope = set(sections.values()) - {split, accrual, specification}
    scope.update(children(document, split))
    scope.update(path for path in children(document, accrual) if path != accrual + "/2")
    scope.update(specification_leaves)
    early.remove(specification)
    early.update(path for path in children(document, accrual) if path not in {accrual + "/1", accrual + "/2"})
    early.update(path for path in specification_leaves if path not in deemed)
    require(early | ordinary | deemed | {accrual + "/1"} <= scope, "A configured rule targets an absent clause")
    require(not (early & ordinary or early & deemed or ordinary & deemed), "Timing categories overlap")
    result = {}
    for path in sorted(scope):
        result[path] = ("firstPeriod" if path in early else "ordinaryPeriod" if path in ordinary else
                        "firstPeriodWithDeemedCommencement" if path in deemed else
                        "firstPeriodWithAccrualCutoff" if path == accrual + "/1" else "electionMayChangePeriod")
    return result


def election_evidence(document) -> dict[str, str]:
    scope = PARAGRAPH + "72/"
    required = {
        "4": "other provisions of this Part",
        "4/a": "where a retrospection election has been made",
        "4/b": "otherwise",
        "5/a/i": "by the filing member",
        "5/a/ii": "by that entity",
        "5/b": "on or before the day on which the self-assessment return or below-threshold notification",
        "5/c": "may not be revoked",
        "6": "on either or both of the relevant assumptions",
        "6/a": "a person chargeable to domestic top-up tax",
        "6/b": "a qualifying entity that has top-up amounts or additional top-up amounts",
        "7": "without the written consent of each such person",
        "8/a": "the retrospection election had been made",
        "8/b": "no election under section 271",
        "9/a": "is not a responsible member",
        "9/b": "more than one responsible member",
        "9": "without the written consent of each responsible member",
        "10/a": "filing member of a multinational group or group has made a retrospection election",
        "10/b": "at the time the election was made it was reasonable",
        "10/c": "that consent was not given",
        "10/d": "becomes aware",
        "10/e": "days beginning with the day on which the condition in paragraph (d) is first met",
        "11": "treated as having been given before the election was made",
        "12": "Part 4",
    }
    checked = {}
    for address, phrase in required.items():
        path = scope + address
        text = wording(document, path)
        require(phrase in text, f"Expected election condition was missing at {path}")
        checked[path] = digest_bytes(text)
    return checked


def source_dates(authority, receiving) -> tuple[dict, str]:
    dates = {
        "earlierActAssent": receiving.capture.root.find(f"./{META}Metadata//{META}EnactmentDate").attrib["Date"],
        "firstPeriod": one_day(wording(receiving, RECEIVING + "264")),
        "ordinaryAmendmentPeriod": one_day(wording(authority, PARAGRAPH + "72/3")),
        "amendmentAssent": authority.capture.root.find(f"./{META}Metadata//{META}EnactmentDate").attrib["Date"],
        "accrualCutoff": one_day(wording(authority, PARAGRAPH + "47/2/a")),
        "specifiedTerritoryDeemedDate": one_day(wording(authority, PARAGRAPH + "51/4")),
    }
    for path in ("72/1", "72/2", "72/4/a", "72/5/b"):
        require(one_day(wording(authority, PARAGRAPH + path)) == dates["firstPeriod"], f"Different start at {path}")
    require(one_day(wording(authority, PARAGRAPH + "72/4/b")) == dates["ordinaryAmendmentPeriod"],
            "Ordinary start dates in paragraph 72 differ")
    require(one_day(wording(authority, PARAGRAPH + "47/2/b")) == dates["accrualCutoff"],
            "Dates in paragraph 47(2) differ")
    window = re.search(r"period of (\d+) days", wording(authority, PARAGRAPH + "72/10/e"))
    require(window is not None, "No consent window in paragraph 72(10)(e)")
    return dates, window[1]


def prove(inventory: dict, dates: dict, window: str, omissions: list[dict], output: Path) -> Path:
    lines = ["import UKLaw.Legislation.Finance2025PillarTwo", "", "open UKLaw.Finance2025.PillarTwo", "",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "",
             "def checkedClauses : List (Clause × Timing) := ["]
    for path, group in sorted(inventory.items()):
        n, *subdivisions = path.removeprefix(PARAGRAPH).split("/")
        sub = ", ".join(lean_string(value) for value in subdivisions)
        lines.append(f"  (⟨{n}, [{sub}]⟩, .{group}),")
    lines.extend(["]", "", "example : checkedClauses.all",
                  "    (fun (clause, timing) => decide (timingFor clause = some timing)) = true := by",
                  "  decide +kernel", ""])
    for name, value in dates.items():
        lines.extend([f"example : {name} = {day_term(value)} := by decide +kernel", ""])
    lines.extend([f"example : consentWindowDays = {window} := by decide +kernel", ""])
    for omission in omissions:
        n, *subdivisions = omission["source"].removeprefix(PARAGRAPH).split("/")
        sub = ", ".join(lean_string(value) for value in subdivisions)
        lines.extend([f"example : omittingClause .{omission['lean_target']} = ⟨{n}, [{sub}]⟩ := by decide +kernel",
                      ""])
    path = output / "FinanceTiming.lean"
    path.write_text("\n".join(lines), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path.resolve())], check=True)
    return path


def evaluate(args: argparse.Namespace) -> dict:
    receipts = {(row["item"], row["edition"]): row for row in json.loads(args.sources.read_bytes())}
    official = OfficialSources(args.official_cache, offline=True)

    def document(item: str, edition: str):
        return load_document(receipts[item, edition], official, args.as_of)[0]

    original = document(AUTHORITY, "enacted")
    current = document(AUTHORITY, str(args.as_of))
    for edition, part in (("enacted", original), (str(args.as_of), current)):
        paragraph = document(PARAGRAPH + "72", edition)
        prefix = PARAGRAPH + "72"
        separate = Counter((p.source.path, plain(p.text)) for p in paragraph.passages)
        within_part = Counter((p.source.path, plain(p.text)) for p in part.passages
                              if p.source.path == prefix or p.source.path.startswith(prefix + "/"))
        require(separate == within_part, f"Separate paragraph 72 differs from Part 3 in {edition}")
    subject = document(RECEIVING + "264", str(args.as_of))
    original_subject = document(RECEIVING + "264", "enacted")
    require(wording(original_subject, RECEIVING + "264") == wording(subject, RECEIVING + "264"),
            "The original and revised period gates differ")
    inventory = timing_inventory(current)
    dates, window = source_dates(current, subject)
    conditions = election_evidence(current)
    require((inventory, (dates, window), conditions) ==
            (timing_inventory(original), source_dates(original, original_subject), election_evidence(original)),
            "The original and revised timing rules differ")
    with gzip.open(args.effects, "rt", encoding="utf-8") as stream:
        effects = [json.loads(row) for row in stream]
    with gzip.open(args.comparisons, "rt", encoding="utf-8") as stream:
        comparisons = [json.loads(row) for row in stream]
    latest = document(FINANCE_ITEM, str(args.as_of))
    omissions = []
    for provision, label, clause, introduction, target, refs in [
        ("201/4", "Sch. 4 para. 49(3)", "49/3", "49/1", "section201Subsection4", ["225/3/b"]),
        ("220/2", "Sch. 4 para. 66(b)", "66/b", "66", "section220Subsection2", ["214/4/b", "220/1"]),
    ]:
        path, source = RECEIVING + provision, PARAGRAPH + clause
        require(wording(current, source).casefold() == f"omit subsection ({provision[-1]})."
                and f"section {provision[:3]}" in wording(current, PARAGRAPH + introduction).casefold()
                and wording(current, source) == wording(original, source)
                and wording(current, PARAGRAPH + introduction) == wording(original, PARAGRAPH + introduction),
                f"The source does not identify the omission at {path}")
        versions = [row for row in comparisons if row["target"] == path and row["result"] == "omissionShown"]
        require({row["after_source"]["edition"] for row in versions} == {dates["amendmentAssent"], str(args.as_of)},
                f"Expected both later editions to record the omission at {path}")
        related = [row for row in effects if row["affected_path"] == path and row["affecting_act"] == "ukpga/2025/8"
                   and row["affecting_label"] == label and row["type"] == "omitted"]
        require(bool(related) and all(row["result"] == "datedQualifiedChange" and
                                     {stage["day"] for stage in row["stages"]} == {dates["amendmentAssent"]}
                                     for row in related), f"Expected a qualified official omission at {path}")
        references = []
        for ref in refs:
            origin = RECEIVING + ref
            require(path in linked_units(latest, origin), f"Missing surviving internal reference at {origin}")
            references.append({"origin": origin, "target": path, "wording_sha256": digest_bytes(wording(latest, origin))})
        omissions.append({
            "target": path, "source": source, "lean_target": target, "recorded_effect_ids": sorted({r["id"] for r in related}),
            "timing": inventory[PARAGRAPH + clause.split("/")[0]], "surviving_references": references,
        })
    args.output.mkdir(parents=True, exist_ok=True)
    proof = prove(inventory, dates, window, omissions, args.output)
    return {
        "as_of": str(args.as_of), "dates": dates, "consent_window_days": int(window),
        "timing_groups": dict(sorted(Counter(inventory.values()).items())), "inventory": inventory,
        "election_clause_wording_hashes": conditions, "omissions": omissions,
        "proof": {"file": proof.name, "sha256": digest(proof)},
        "source_hashes": {str(path): digest(path) for path in (args.sources, args.effects, args.comparisons,
                          Path("audit/finance_pillar_two.py"), Path("UKLaw/Legislation/Finance2025PillarTwo.lean"))},
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--as-of", type=date.fromisoformat, default=date(2026, 12, 11))
    parser.add_argument("--official-cache", type=Path, default=CACHE / "official")
    parser.add_argument("--sources", type=Path, default=RESULT / "edition-sources.json")
    parser.add_argument("--effects", type=Path, default=RESULT / "official-changes.jsonl.gz")
    parser.add_argument("--comparisons", type=Path, default=RESULT / "edition-comparisons.jsonl.gz")
    parser.add_argument("--output", type=Path, default=RESULT)
    args = parser.parse_args()
    evidence = evaluate(args)
    (args.output / "finance-timing.json").write_text(json.dumps(evidence, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({key: evidence[key] for key in ("dates", "timing_groups", "omissions")}, indent=2))


if __name__ == "__main__":
    main()
