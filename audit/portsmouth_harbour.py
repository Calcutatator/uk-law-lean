"""Reconcile the Portsmouth harbour repeal schedule and its commencement sources."""

import argparse
import json
import re
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import lean_list, lean_string, require
from .sources import ATOM, CACHE, META, OfficialSources, identifier

ORDER = "uksi/2025/1223"
OLD_ACT = "ukla/1978/7"
OUTPUT = Path("results/2026-12-11/published-inventory/expanded/portsmouth-harbour.json")
LEAN = Path("UKLaw/Legislation/PortsmouthHarbourSources.lean")
MODEL = Path("UKLaw/Legislation/PortsmouthHarbour.lean")

# Identities in the order of the printed schedule. The cited chapter numbers
# and formal effect identifiers were reconciled against the official feed.
ROWS = (
    "ukla/Vict/2-3/72", "ukla/1859/60", "ukla/1868/128", "ukla/Vict/46-47/165",
    "ukla/Vict/61-62/201", "ukla/Geo5/1-2/158", "ukla/Eliz2/7-8/45",
    "uksi/1966/982", "uksi/1973/2135", OLD_ACT, "uksi/1981/1632", "uksi/1988/1519",
    "uksi/1990/1452", "uksi/1990/1659", "uksi/1991/993", "uksi/1992/1623",
    "uksi/1993/2733", "uksi/1994/2733", "uksi/1995/1063", "uksi/1999/2513", "uksi/2011/3032",
)


def paths(words: str, unit: str) -> list[str]:
    result = []
    for token in re.split(r",\s*(?:and\s*)?|\s+and\s+", words):
        match = re.fullmatch(r"(\d+)(?:\((\d+)\)| to (\d+))?", token)
        require(match is not None, f"Unrecognized structural reference {token}")
        first, sub, last = match.groups()
        if last:
            require(int(first) < int(last), f"Invalid range {token}")
            result.extend(f"{unit}/{n}" for n in range(int(first), int(last) + 1))
        else:
            result.append(f"{unit}/{first}" + (f"/{sub}" if sub else ""))
    return result


def scope(law: str, wording: str) -> tuple[list[str], list[str], list[str], str]:
    if wording in ("Whole Act.", "Whole Order."):
        return [law], [], ["Act" if wording == "Whole Act." else "Order"], "whole"
    if match := re.fullmatch(r"Whole Order apart from articles (.+)\.", wording):
        return [law], [f"{law}/{p}" for p in paths(match[1], "article")], ["Order"], "partial"
    if match := re.fullmatch(r"Sections (\d+) to (\d+) and (\d+) to (\d+)\.", wording):
        included = [f"{law}/{p}" for p in paths(wording.removeprefix("Sections ").rstrip("."), "section")]
        return included, [], [f"s. {match[1]}-{match[2]}", f"s. {match[3]}-{match[4]}"], "sections"
    if match := re.fullmatch(r"Whole of the (Portsmouth .+? Order \d{4})(?: apart from articles (.+))?\.", wording):
        order = f"{law}/order/{match[1]}"
        kept = [f"{order}/{p}" for p in paths(match[2], "article")] if match[2] else []
        return [order], kept, ["Sch. Order"], "embedded_partial" if kept else "embedded_whole"
    raise ValueError(f"Unrecognized extent of repeal {wording!r}")


def effects(sources: OfficialSources, path: str) -> tuple[dict, list[dict]]:
    feed = collect_feed(sources, path, page_size=100)
    require(feed["complete"], f"Incomplete official changes feed {path}")
    rows = []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                dates = [{"day": stage.get("Date"), "qualification": stage.get("Qualification")}
                         for stage in record.iter(META + "InForce")]
                rows.append({"target": identifier(record.get("AffectedURI", "")), "scope": record.get("AffectedProvisions"),
                             "actor": identifier(record.get("AffectingURI", "")), "clause": record.get("AffectingProvisions"),
                             "type": record.get("Type"), "dates": dates, "extent": record.get("AffectingEffectsExtent"),
                             "effect": record.get("URI"), "applied_to_publication": record.get("Applied")})
    return feed, rows


def build() -> tuple[dict, str]:
    sources = OfficialSources(CACHE / "official", offline=True)
    original = sources.document(ORDER, "made")
    require(original.digest == "c35db6f805ca5453d0c0e4214bed38ba978760ab774aa0e0cc40dfd63e9256dc",
            "The reviewed Portsmouth order differs")
    words = source_words(original, ORDER)
    day, = printed_date(words["article/1/1"][0])
    require("comes into force on " in words["article/1/1"][0] and "England and Wales" in words["article/1/2"][0],
            "The commencement or extent clause differs")
    require("to the extent specified in the third column" in words["article/69"][0],
            "The operative repeal clause differs")
    require("in force immediately before or on the date" in words["article/31"][0] and "article 69 and Schedule 2" in words["article/31"][0],
            "The saving for existing instruments differs")
    require("the direction of the King’s Harbour Master or the regulation as appropriate prevails." in words["article/27"][0],
            "The conflict clause differs")
    require("vessel sunk, stranded or abandoned before, on or after" in words["article/52/2"][0]
            and "not reimbursed" in words["article/52/2"][0], "The expense clause differs")
    affecting_feed, changes = effects(sources, f"/changes/affecting/{ORDER}/data.feed")
    later_feed, later_changes = effects(sources, f"/changes/affected/{ORDER}/data.feed")
    old_feed, old_changes = effects(sources, f"/changes/affected/{OLD_ACT}/data.feed")
    require(not later_changes, "The Order has a later effect requiring review")
    cells = words["schedule/2"]
    expected_effects = {row["effect"] for row in changes if row["clause"] == "Sch. 2"}
    require(len(cells) == 3 * len(ROWS) and len(expected_effects) == 22,
            "The schedule or effect count differs")
    records = []
    terms = []
    matched_effects = set()
    for i, law in enumerate(ROWS):
        citation, title, scope_text = cells[3*i:3*i+3]
        included, excluded, labels, kind = scope(law, scope_text)
        operation = "revoked" if law.startswith("uksi/") else "repealed"
        official_type = operation + (" in part" if kind == "partial" else " (except for arts. 1, 3)" if kind == "embedded_partial" else "")
        found = [row for row in changes if row["target"] == law and row["clause"] == "Sch. 2"]
        require(sorted(row["scope"] for row in found) == sorted(labels)
                and all(row["actor"] == ORDER and row["type"] == official_type and row["extent"] == "E+W"
                        and row["dates"] == [{"day": day, "qualification": "wholly in force"}] for row in found),
                f"The scope, date or extent differs for {law}")
        matched_effects.update(row["effect"] for row in found)
        if law == OLD_ACT:
            require(found == old_changes and found[0]["applied_to_publication"] == "false",
                    "The Mile End Gardens repeal or its editorial status differs")
        records.append({"item": law, "citation": citation, "title": title, "scope": scope_text,
                        "included": included, "excluded": excluded, "effects": found})
        included_term, excluded_term = (lean_list(map(lean_string, elements)) for elements in (included, excluded))
        lean_action = ".revocation" if operation == "revoked" else ".repeal"
        terms.append(f"  ⟨{lean_string(law)}, ⟨{included_term}, {excluded_term}⟩, {lean_action}⟩")
    require(matched_effects == expected_effects, "A Schedule 2 effect has no checked row")
    lean = f"""-- Generated by python -m audit.portsmouth_harbour --write.
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.PortsmouthHarbourSources

open Std.Time Interpretation.AppointedCommencement

inductive Operation where
  | repeal
  | revocation
deriving DecidableEq, Repr

structure Entry where
  item : String
  scope : Provisions
  operation : Operation

def starts : PlainDate := {day_term(day)}

def schedule2 : List Entry := [
{",\n".join(terms)}
]

end UKLaw.PortsmouthHarbourSources
"""
    data = {"as_of": AS_OF.isoformat(), "order": {"url": original.url, "sha256": original.digest}, "day": day,
            "schedule": records, "affecting_feed": affecting_feed, "later_changes": later_feed, "local_act_feed": old_feed,
            "model_sha256": digest(MODEL),
            "official_scrutiny": "https://publications.parliament.uk/pa/jt5901/jtselect/jtstatin/251/report.html#Statutory-Instrument-4"}
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the evidence and Lean input table")
    args = parser.parse_args()
    data, lean = build()
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean repeal scopes differ from the official table")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(OUTPUT, data)
    else:
        require(json.loads(OUTPUT.read_bytes()) == json.loads(json.dumps(data)), "The Portsmouth evidence has changed")
    print("Verified 21 Schedule 2 rows and 22 official repeal or revocation effects.")


if __name__ == "__main__":
    main()
