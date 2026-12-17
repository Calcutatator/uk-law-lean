"""Verify the amended Welsh electoral registration commencement and its trigger."""

import argparse
import json
import re
from datetime import date, timedelta
from pathlib import Path

from .appointment_amendments import made_day, matching_effects, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import OUTPUT, normalize, parent_title
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import citation_and_qualifier, lean_string, provisions, require, text
from .sources import CACHE, LEG, OfficialSources

ORDER = "wsi/2026/80"
AMENDMENT = "wsi/2026/117"
TRIGGER = "wsi/2026/132"
PARENT = "asc/2024/5"
EVIDENCE = OUTPUT / "welsh-registration.json"
LEAN = Path("UKLaw/Legislation/WelshRegistrationSources.lean")


def build(sources: OfficialSources) -> tuple[dict, str]:
    audit_day = AS_OF.isoformat()
    original = sources.document(ORDER, "made")
    revised = sources.document(ORDER, audit_day)
    amendment = sources.document(AMENDMENT, "made")
    trigger = sources.document(TRIGGER, "made")
    parent = sources.document(PARENT, "enacted")
    index = provisions(parent)
    old_words = text_at(original, "article/2")
    new_words = text_at(revised, "article/2")
    edit_words = text_at(amendment, "article/2/b")
    declared = re.fullmatch(r"in article 2 for “([^”]+)” substitute “([^”]+)”\.", edit_words)
    require(declared is not None, "The operative Welsh substitution changed")
    old_phrase, condition = declared.groups()
    require(old_words.count(old_phrase) == 1 and normalize(old_words.replace(old_phrase, condition)) == normalize(new_words),
            "The appointment text does not match the specified substitution")
    require(normalize(condition) == normalize(f"the day on which the {parent_title(trigger)} come into force"),
            "The amended trigger names a different instrument")
    old_day, = printed_date(old_phrase)
    body = matching_effects(sources, ORDER, AMENDMENT, {("art. 2", "words substituted")}, affecting_clause="art. 2(b)")
    heading = matching_effects(sources, ORDER, AMENDMENT, {("art. 2 heading", "words omitted")}, affecting_clause="art. 2(a)")
    amendment_day = made_day(sources, amendment, AMENDMENT)
    require({body["effects"][0]["day"], heading["effects"][0]["day"]} == {amendment_day},
            "The amendment dates differ from the official making date")
    trigger_clause = text_at(trigger, "regulation/1/2")
    require(trigger_clause == "These Regulations come into force on the day after the day on which these Regulations are made.",
            "The associated instrument's commencement expression differs")
    trigger_made = made_day(sources, trigger, TRIGGER)
    new_day = (date.fromisoformat(trigger_made) + timedelta(days=1)).isoformat()
    require(amendment_day < old_day < new_day <= audit_day, "The order of the four dates needs review")
    targets = []
    dated = []
    date_text = f"{date.fromisoformat(new_day).day}.{date.fromisoformat(new_day).month}.{date.fromisoformat(new_day).year}"
    for leaf in ("a", "b"):
        path = f"article/2/{leaf}"
        words = text_at(revised, path)
        require(words == text_at(original, path), f"The appointment's target changed at {path}")
        citation, extra = citation_and_qualifier(words)
        require(not extra, f"Unresolved conditions at {path}")
        target, = index.resolve(citation)
        targets.append(target)
        current = sources.document(f"{PARENT}/{target}", audit_day)
        notes = [text(x) for x in current.root.iter(LEG + "Commentary") if x.get("Type") == "I"]
        require(any(f"in force at {date_text} by W.S.I. 2026/80" in note and f"art. 2({leaf})" in note for note in notes),
                f"The dated Act does not show the checked commencement for {target}")
        dated.append({**receipt(current), "path": target, "notes": notes})
    note = " ".join(text(x) for x in trigger.root.iter(LEG + "ExplanatoryNotes"))
    stale = "will be brought into force on 1 October 2026 by the Elections and Elected Bodies (Wales) Act 2024"
    require(stale in note and "Chapter 2 of Part 1 of the 2024 Act" in note,
            "The previously reviewed explanatory date has changed")
    result = {"as_of": audit_day, "order": receipt(original), "revised": receipt(revised), "amendment": receipt(amendment),
              "trigger_instrument": receipt(trigger), "parent": receipt(parent), "original_day": old_day,
              "amendment_day": amendment_day, "trigger_made": trigger_made, "trigger_clause": trigger_clause,
              "revised_day": new_day, "amendment_wording": edit_words, "amendment_effects": body["effects"] + heading["effects"],
              "targets": targets, "dated_target_captures": dated, "stale_explanatory_date": old_day,
              "stale_explanatory_wording": stale}
    dates = {"originalDay": old_day, "amendmentDay": amendment_day, "triggerMade": trigger_made,
             "revisedDay": new_day, "auditDay": audit_day}
    declarations = "\n".join(f"def {name} : PlainDate := {day_term(day)}" for name, day in dates.items())
    scope = ", ".join(lean_string(p) for p in targets)
    return result, f"""-- Generated by python -m audit.welsh_registration_appointment --write.
import UKLaw.Core

namespace UKLaw.WelshRegistrationSources

open Std.Time

{declarations}
def targets : List String := [{scope}]

end UKLaw.WelshRegistrationSources
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the Welsh trigger evidence and Lean facts")
    args = parser.parse_args()
    result, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "Welsh trigger facts differ from their checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EVIDENCE, result)
    else:
        require(json.loads(EVIDENCE.read_bytes()) == result, "Welsh trigger evidence differs from its capture")
    print("Verified the two amended Welsh appointments, their dependent starting day and the stale explanatory date.")


if __name__ == "__main__":
    main()
