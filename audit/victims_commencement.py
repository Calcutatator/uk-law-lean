"""Reconcile the dated table and March victim-notification amendments with official XML."""

import argparse
import json
from datetime import date, timedelta
from pathlib import Path

from .appointment_amendments import full_clause, made_day, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import VICTIMS_COMMENCEMENT, enabling_sources, parent_title, read_appointments, source_words
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

ACT = "asp/2025/12"
ORDER = "ssi/2026/120"
OLDER = "asp/2003/7"
LEAN = Path("UKLaw/Legislation/ScottishVictimNotificationSources.lean")


def build(sources: OfficialSources) -> tuple[dict, str]:
    order_xml = sources.document(ORDER, "made")
    parent = sources.document(ACT, "enacted")
    index = provisions(parent)
    preamble, enabling = enabling_sources(order_xml)
    require(ACT in enabling, "The dated table cites another authority")
    made = date.fromisoformat(made_day(sources, order_xml, ORDER))
    order = Order(ORDER, order_xml, parent, index, preamble, made, source_words(order_xml, ORDER))
    stages, flags = read_appointments(order, parent_title(parent))
    require(len(stages) == 23 and not flags, "The number or scope of dated appointment rows has changed")

    expected = set()
    for stage in stages:
        sections = [path.split("/")[1:] for path in stage["included"] if path.startswith("section/")]
        require(sections and len({parts[0] for parts in sections}) == 1, "This table row needs a separate effects reading")
        label = f"s. {sections[0][0]}" + "".join(f"({part})" for number in sections for part in number[1:])
        scope = "for specified purposes" if stage["requirements"] else "wholly in force"
        require(stage["included"] == ["/".join(["section", *parts]) for parts in sections] or stage["included"] == ["section/1", "schedule/1"],
                "Unexpected non-section target in the table")
        expected.add((label, stage["day"], scope))
        if "schedule/1" in stage["included"]:
            expected.update((f"sch. 1 para. {path.rsplit('/', 1)[-1]}", stage["day"], scope)
                            for path in index.paths if path.startswith("schedule/1/paragraph/") and path.count("/") == 3)

    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The Act's appointments feed is incomplete")
    matches, section35 = [], []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                label, actor = record.get("AffectedProvisions", ""), identifier(record.get("AffectingURI", ""))
                if label.startswith("s. 35") and record.get("Type") == "coming into force" and actor != ACT:
                    section35.append((label, actor))
                if actor != ORDER:
                    continue
                require(record.get("Type") == "coming into force" and record.get("AffectingProvisions") == "reg. 2 sch.",
                        "An effects record points to another operative clause")
                stage, = record.iter(META + "InForce")
                matches.append({"target": label, "day": stage.get("Date"), "purpose": stage.get("Qualification"),
                                "effect": record.get("URI"), "page": page["url"], "sha256": page["sha256"]})
    require(len(matches) == len(expected) and {(r["target"], r["day"], r["purpose"]) for r in matches} == expected,
            "The official effect records differ from the dates or scope in the table")
    require(set(section35) == {("s. 35(1)", ORDER), ("s. 35(3)(4)", ORDER)}, "Another section 35 appointment needs review")
    changes = collect_feed(sources, f"/changes/affected/{ORDER}/data.feed")
    require(changes["complete"] and changes["unique_entries"] == 0, "The March appointment has changes to reconcile")

    gateway, = [stage for stage in stages if stage["included"] == ["section/35/1"]]
    repeals, = [stage for stage in stages if stage["included"] == ["section/35/3", "section/35/4"]]
    day = gateway["day"]
    require(day == repeals["day"] and gateway["table_cells"][3] == "For the purposes of section 35(3) and (4)"
            and not repeals["requirements"], "Section 35 has a different March appointment")
    as_of = AS_OF.isoformat()
    section = sources.document(f"{ACT}/section/35", as_of)
    notes = [text(note) for note in section.root.iter(LEG + "Commentary") if note.get("Type") == "I"]
    require(any("S. 35(1) in force at 19.3.2026 for specified purposes" in note and "2026/120" in note for note in notes)
            and any("S. 35(3)(4) in force at 19.3.2026" in note and "2026/120" in note for note in notes),
            "The dated 2025 Act does not show the partial appointment")
    preceding = (date.fromisoformat(day) - timedelta(days=1)).isoformat()
    revised_older_act = {}
    for number, old_section, subsection in ((3, "17", "12"), (4, "17ZA", "5")):
        operative = full_clause(parent, f"section/35/{number}")
        require(f"In section {old_section} " in operative and f"subsection ({subsection})(b)" in operative and "repealed" in operative,
                "The 2025 Act repeals another exclusion")
        path = f"section/{old_section}"
        before = sources.document(f"{OLDER}/{path}", preceding)
        after = sources.document(f"{OLDER}/{path}", as_of)
        old_words = source_words(before, OLDER)
        new_words = source_words(after, OLDER)
        excluded = f"{path}/{subsection}/b"
        kept = f"{path}/{subsection}/a"
        require("section 16(4)(a)" in " ".join(old_words[excluded]) and excluded not in new_words
                and "release on compassionate grounds" in " ".join(new_words[kept]), "The comparable editions show a different repeal")
        annotations = [text(note) for note in after.root.iter(LEG + "Commentary") if note.get("Type") == "F"]
        require(any(f"{old_section}({subsection})(b)" in n and f"35({number})" in n and "19.3.2026" in n and "2026/120" in n
                    for n in annotations), "A repeal note has a different authority or date")
        revised_older_act[path] = {"preceding": receipt(before), "revised": receipt(after), "repealed": excluded, "retained": kept}
    rules16 = sources.document(f"{OLDER}/section/16", as_of)
    require("for a period of 18 months or more" in text_at(rules16, "section/16/1/a") and
            "section/16/4/a" in source_words(rules16, OLDER), "The dated section 16 now includes the changes in section 35(2)")
    data = {"as_of": as_of, "order": receipt(order_xml), "parent": receipt(parent), "changes_to_order": changes,
            "rows": stages, "reviewed_transitional_clauses": [], "effects_feed": feed, "verified_effects": matches,
            "dated_section35": receipt(section), "section35_notes": notes,
            "revised_older_act": revised_older_act, "dated_section16": receipt(rules16), "repeal_day": day}
    lean = f"""-- Generated by python -m audit.victims_commencement --write.
import UKLaw.Core

namespace UKLaw.ScottishVictimNotificationSources

def repealDay : Std.Time.PlainDate := {day_term(day)}
def checkedDay : Std.Time.PlainDate := {day_term(as_of)}

end UKLaw.ScottishVictimNotificationSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean notification facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(VICTIMS_COMMENCEMENT, data)
    else:
        require(json.loads(VICTIMS_COMMENCEMENT.read_bytes()) == json.loads(json.dumps(data)), "The notification evidence has changed")
    print(f"Verified {len(data['rows'])} dated table rows, {len(data['verified_effects'])} official effect records and both March repeals.")


if __name__ == "__main__":
    main()
