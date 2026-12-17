"""Reconcile purpose-specific Scottish legal-services commencement against the official sources."""

import argparse
import json
import re
from datetime import date
from pathlib import Path

from .appointment_amendments import made_day, receipt
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import SCOTTISH_LEGAL_SERVICES, enabling_sources, parent_title, read_appointments, source_words
from .instrument_dates import DAY
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

PARENT = "asp/2025/8"
FIRST = "ssi/2026/96"
SECOND = "ssi/2026/357"
LEAN = Path("UKLaw/Legislation/ScottishLegalServicesSources.lean")
FOCUS = {"section/5", "section/6", "section/16"}
RULES = (
    ("lordPresident", FIRST, "schedule/1/table/row/2", "reg. 2(1)(2) sch. 1", FOCUS,
     "For the purpose of the Lord President making rules under section 95"),
    ("lawSociety", FIRST, "schedule/2/table/row/2", "reg. 2(3)(4) sch. 2", {"section/5"},
     "For the purpose of the Law Society of Scotland preparing its rules for authorising and regulating legal businesses in accordance with section 48"),
    ("remainingDefinitions", SECOND, "schedule/part/1/table/row/3", "reg. 2(1) sch. Pt. 1",
     {"section/5", "section/6"}, "For all remaining purposes"),
    ("remainingRegister", SECOND, "schedule/part/2/table/row/6", "reg. 2(2) sch. Pt. 2",
     {"section/16"}, "For all remaining purposes"),
)
BODIES = ("The Association of Construction Attorneys", "The Faculty of Advocates",
          "The Law Society of Scotland", "The Tribunal")


def build(sources: OfficialSources) -> tuple[dict, str]:
    parent = sources.document(PARENT, "enacted")
    index = provisions(parent)
    parent_words = source_words(parent, PARENT)
    authority = {path: parent_words[path] for path in ("section/103/3", "section/103/4/b")}
    require(authority == {
        "section/103/3": ("The other provisions of this Act come into force on such day as the Scottish Ministers may by regulations appoint.",),
        "section/103/4/b": ("make different provision for different purposes.",),
    }, "The enacted power to make purpose-specific appointments has changed")
    orders, captures, feeds = {}, {}, {}
    for item in (FIRST, SECOND):
        capture = sources.document(item, "made")
        preamble, references = enabling_sources(capture)
        require(references == [PARENT] and "section 103(3) and (4)" in preamble,
                f"Unexpected appointment authority in {item}")
        order = Order(item, capture, parent, index, preamble, date.fromisoformat(made_day(sources, capture, item)),
                      source_words(capture, item))
        rows, unresolved = read_appointments(order, parent_title(parent))
        require(not unresolved, f"Unresolved table readings in {item}")
        require({row["clause"] for row in rows if FOCUS.intersection(row["included"])} ==
                {clause for _, authority_order, clause, _, _, _ in RULES if authority_order == item},
                f"Unexpected appointment of a selected provision in {item}")
        feed = collect_feed(sources, f"/changes/affected/{item}/data.feed")
        require(feed["complete"] and feed["unique_entries"] == 0, f"Changes to {item} require reconciliation")
        feeds[item] = feed
        orders[item] = order, {row["clause"]: row for row in rows}
        captures[item] = receipt(capture)

    stages, expected_effects = {}, set()
    for name, item, clause, effect_clause, scope, purpose in RULES:
        reading = orders[item][1][clause]
        remaining = purpose == "For all remaining purposes"
        require(FOCUS.intersection(reading["included"]) == scope and reading["expression"] == "namedDay"
                and reading["table_cells"][2].rstrip(".") == purpose and reading["remainder"] == remaining,
                f"Unexpected scope or timing in {item}/{clause}")
        require([r["fact"] for r in reading["requirements"]] == ([] if remaining else [purpose]),
                f"Unexpected purpose condition in {item}/{clause}")
        stages[name] = {"item": item, "reviewed_scope": sorted(scope), **reading}
        expected_effects.update((target, item, effect_clause, reading["day"]) for target in scope)

    feed = collect_feed(sources, f"/changes/affected/{PARENT}/data.feed")
    require(feed["complete"], "The parent Act's effects feed is incomplete")
    matched, official = set(), []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for effect in effects_in_entry(entry):
                match = re.fullmatch(r"s\. (\d+)", effect.get("AffectedProvisions", ""))
                if not match or (target := "section/" + match[1]) not in FOCUS:
                    continue
                item = identifier(effect.get("AffectingURI", ""))
                clause = effect.get("AffectingProvisions", "")
                dates = [node.get("Date") for node in effect.iter(META + "InForce")]
                require(effect.get("Type") == "coming into force" and len(dates) == 1,
                        f"Unexpected effect for {target}")
                if (item, clause, dates[0]) != (PARENT, "s. 103(3)", None):
                    matched.add((target, item, clause, dates[0]))
                official.append({"provision": target, "instrument": item, "clause": clause,
                                 "day": dates[0], "effect_url": effect.get("URI")})
    require(matched == expected_effects, "The focused appointments differ from the official effects")
    feeds[PARENT] = feed

    dated = {}
    for target in sorted(FOCUS):
        current = sources.document(f"{PARENT}/{target}", AS_OF.isoformat())
        notes = [text(x) for x in current.root.iter(LEG + "Commentary") if x.get("Type") == "I"]
        for path, item, _, day in sorted(matched):
            if target == path and date.fromisoformat(day) <= AS_OF:
                date_label = ".".join(str(int(part)) for part in reversed(day.split("-")))
                require(item == FIRST and any(f"in force at {date_label} for specified purposes by S.S.I. 2026/96" in note
                                              for note in notes), f"Missing dated commencement note for {target}")
        dated[target] = {**receipt(current), "notes": notes}

    transition_order = orders[SECOND][0]
    provision_text = transition_order.at("regulation/3/1")
    transition_start = (
        "The requirement in section 16(2)(a)(iv) and (2)(b)(iv) of the Act for the register to contain details of "
        "any sanction resulting from disciplinary action taken against an individual or, as the case may be, a body "
    )
    transition_end = (
        "applies only in relation to any sanction imposed by a relevant disciplinary body in connection with a "
        rf"complaint received on or after ({DAY})\."
    )
    match = re.fullmatch(re.escape(transition_start) + transition_end, provision_text)
    require(match is not None, "The sanction transition requires review")
    cutoff, = printed_date(match[1])
    require(cutoff == stages["remainingRegister"]["day"], "The transition cutoff differs from the general register appointment")
    listed_bodies = transition_order.words["regulation/3/2"]
    require(listed_bodies[0] == "For the purposes of this regulation, a “relevant disciplinary body” means—"
            and tuple(b.rstrip(",.") for b in listed_bodies[1:]) == BODIES,
            "The definition of a relevant disciplinary body requires review")
    sanctions = index.resolve("section 16(2)(a)(iv) and (2)(b)(iv)")
    result = {"as_of": AS_OF.isoformat(), "parent": receipt(parent), "appointment_power": authority,
              "instruments": captures, "stages": stages, "effects": official, "effects_feeds": feeds,
              "dated_provisions": dated, "transition": {"clause": "regulation/3", "wording": provision_text,
              "sanction_fields": sanctions, "bodies": BODIES, "complaint_cutoff": cutoff}}
    days = {"auditDay": AS_OF.isoformat(), **{name + "Day": stage["day"] for name, stage in stages.items()},
            "complaintCutoff": cutoff}
    definitions = "\n".join(f"def {name} : PlainDate := {day_term(day)}" for name, day in days.items())
    return result, f"""-- Generated by python -m audit.scottish_legal_services --write.
import UKLaw.Core

namespace UKLaw.ScottishLegalServicesSources

open Std.Time

{definitions}

end UKLaw.ScottishLegalServicesSources
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    result, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean facts differ from their checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(SCOTTISH_LEGAL_SERVICES, result)
    else:
        require(json.loads(SCOTTISH_LEGAL_SERVICES.read_bytes()) == json.loads(json.dumps(result)), "The legal-services evidence has changed")
    print("Verified the Scottish legal-services appointments and register sanction transition.")


if __name__ == "__main__":
    main()
