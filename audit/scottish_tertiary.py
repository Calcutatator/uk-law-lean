"""Pin the two October insertion exceptions in the Scottish tertiary reforms."""

import argparse
import json
from datetime import date
from pathlib import Path

from .appointment_amendments import made_day, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .clml import PROVISIONS, read_document
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import SCOTTISH_TERTIARY, enabling_sources, parent_title, read_appointments, source_words
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, lean_string, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

ACT = "asp/2026/5"
ORDER = "ssi/2026/261"
OLDER = "asp/2005/6"
LEAN = Path("UKLaw/Legislation/ScottishTertiarySources.lean")
INSERTIONS = {
    12: ("section/12/3", "12J(5)", "section/12J/5", ("12J", "5"), "The Council must impose conditions on a payment"),
    20: ("section/20/2", "19B(1)(b)", "section/19B/1/b", ("19B", "1", "b"), "the performance of any persons involved in providing"),
}


def inserted_clause(capture, parent: str, numbers: tuple[str, ...]) -> str:
    nodes = [node for node in capture.root.iter() if node.tag in PROVISIONS and identifier(node.get("IdURI", "")) == f"{ACT}/{parent}"]
    require(len(nodes) == 1, f"Unable to identify the insertion at {parent}")
    node, = nodes
    blocks = list(node.iter(LEG + "BlockAmendment"))
    require(len(blocks) == 1, f"Ambiguous amendment block in {parent}")
    for level, number in enumerate(numbers, 1):
        root = blocks[0] if level == 1 else node
        choices = [p for p in root.iter(LEG + f"P{level}") if p.findtext(LEG + "Pnumber") == number]
        require(len(choices) == 1, f"Cannot identify inserted paragraph {number} in {parent}")
        node, = choices
    return text(node)


def build(sources: OfficialSources) -> tuple[dict, str]:
    snapshot = AS_OF.isoformat()
    parent = sources.document(ACT, "enacted")
    original = sources.document(ORDER, "made")
    changes = collect_feed(sources, f"/changes/affected/{ORDER}/data.feed")
    require(changes["complete"] and changes["unique_entries"] == 0, "The October appointment has later changes to reconcile")
    preamble, enabling = enabling_sources(original)
    require(enabling == [ACT], "The tertiary education order cites a different enabling Act")
    order = Order(ORDER, original, parent, provisions(parent), preamble,
                  date.fromisoformat(made_day(sources, original, ORDER)), source_words(original, ORDER))
    stages, flags = read_appointments(order, parent_title(parent))
    require(len(stages) == 19 and not flags, "The October or January table has unread appointment clauses")
    october, = {s["day"] for s in stages if s["clause"].startswith("schedule/part/1/")}
    january, = {s["day"] for s in stages if s["clause"].startswith("schedule/part/2/")}
    require({p for s in stages if s["day"] == january for p in s["included"]} == {"section/27", "section/29"}
            and october <= snapshot < january, "The second commencement date has changed scope")

    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The 2026 Act effects feed is incomplete")
    effects = {}
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                actor = identifier(record.get("AffectingURI", ""))
                label = record.get("AffectedProvisions", "")
                if label not in {"s. 12", "s. 20"} or actor == ACT:
                    continue
                require(label not in effects and actor == ORDER and record.get("Type") == "coming into force",
                        f"A subsequent effect for {label} needs review")
                stage, = record.iter(META + "InForce")
                require(stage.get("Date") == october and stage.get("Qualification") == "for specified purposes",
                        f"The commencement record for {label} differs")
                effects[label] = {"url": record.get("URI"), "scope": record.get("Comments"),
                                  "page": page["url"], "sha256": page["sha256"]}
    slices = []
    for section, (amendment, label, query, numbers, phrase) in INSERTIONS.items():
        stage, = [s for s in stages if s["included"] == [f"section/{section}"]]
        require(stage["requirements"] == [{"fact": f"inserting section {label} into the 2005 Act", "holds": False,
                                          "clauses": ("regulation/2/3",)}], "The October exception no longer matches the table")
        effect = effects[f"s. {section}"]
        require(effect["scope"] == f"except the insertion of section {label} into the 2005 Act", "The effects feed states a different exception")
        source_text = inserted_clause(parent, amendment, numbers)
        require(phrase in source_text, f"The insertion in section {section} has changed")
        base = f"section/{numbers[0]}"
        target = sources.document(f"{OLDER}/{base}", snapshot)
        require(f"{OLDER}/{query}" in read_document(target, snapshot).targets and phrase in text_at(target, query),
                "The included text in the revised 2005 Act has changed")
        notes = [text(n) for n in target.root.iter(LEG + "Commentary") if n.get("Type") == "F" and "2026/261" in text(n)]
        require(len(notes) == 1 and f"except for the insertion of s. {label}" in notes[0], "The 2005 Act's annotation uses a different exception")
        slices.append({"amending_clause": amendment, "excluded": query, "inserted": base, "effect": effect,
                       "dated_old_act": receipt(target), "annotation": notes[0], "wording": source_text})

    inserted = ", ".join(lean_string(row["inserted"]) for row in slices)
    reserved = ", ".join(lean_string(row["excluded"]) for row in slices)
    data = {"as_of": snapshot, "order": receipt(original), "parent": receipt(parent), "changes_to_order": changes, "effects_feed": feed,
            "reviewed_transitional_clauses": [], "october_day": october, "january_day": january,
            "slices": slices, "stages": stages}
    lean = f"""-- Generated by python -m audit.scottish_tertiary --write.
import UKLaw.Core

namespace UKLaw.ScottishTertiarySources

def octoberStart : Std.Time.PlainDate := {day_term(october)}
def januaryStart : Std.Time.PlainDate := {day_term(january)}
def insertedSections : List String := [{inserted}]
def reservedInsertions : List String := [{reserved}]

end UKLaw.ScottishTertiarySources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean tertiary education sources differ from the checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(SCOTTISH_TERTIARY, data)
    else:
        require(json.loads(SCOTTISH_TERTIARY.read_bytes()) == json.loads(json.dumps(data)), "The Scottish tertiary evidence has changed")
    print("Verified the October exclusions and the separate January membership appointments.")


if __name__ == "__main__":
    main()
