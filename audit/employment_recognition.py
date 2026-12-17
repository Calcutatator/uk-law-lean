"""Capture the October trade-union transition and its earlier appointments."""

import argparse
import json
import re
from datetime import date, timedelta
from pathlib import Path

from .appointment_amendments import full_clause, made_day, matching_effects, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .clml import read_document
from .collect_effects import collect_feed
from .commencement_catalogue import EMPLOYMENT_RECOGNITION, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import lean_string, provisions, require
from .sources import CACHE, OfficialSources

ACT = "ukpga/2025/36"
OLD_ACT = "ukpga/1992/52"
JANUARY = "uksi/2026/3"
APRIL = "uksi/2026/323"
ORDER = "uksi/2026/1065"
REVIEWED = "b499ec12ab447a2d59592e9ede3bd36ec5f9faf64179c9d97baa5f9ecc7c1b71"
LEAN = Path("UKLaw/Legislation/EmploymentRecognitionSources.lean")
PARAGRAPH = r"\d+(?:\([0-9a-z]+\))*"
TRANSITION = re.compile(
    r"Paragraphs? (?P<targets>.+?) of Schedule 6 to the 2025 Act"
    r"(?P<remainder>, in so far as not already in force before 30th October 2026,)?"
    r" (?:do|does) not apply in cases where an application under paragraphs? (?P<applications>[\d, or]+)"
    r" of Schedule A1 to the 1992 Act(?: \([^()]*\))? was received by the Central Arbitration Committee before 30th October 2026\."
)


def reference_list(wording: str, separator: str, prefix: str, indexed: set[str]) -> list[str]:
    references = re.split(separator, wording)
    require(len(set(references)) == len(references) and all(re.fullmatch(PARAGRAPH, token) for token in references),
            f"Unsupported paragraph list {wording!r}")
    paths = [prefix + ref.replace("(", "/").replace(")", "") for ref in references]
    require(all(path in indexed for path in paths), f"Missing target in {paths!r}")
    return paths


def build(sources: OfficialSources) -> tuple[dict, str]:
    order = sources.document(ORDER, "made")
    require(order.digest == REVIEWED, "The October transitions require review")
    changes = collect_feed(sources, f"/changes/affected/{ORDER}/data.feed")
    require(changes["complete"] and changes["unique_entries"] == 0, "Changes to the October order need reconciliation")
    parent = sources.document(ACT, "enacted")
    parent_paths = set(provisions(parent).paths)
    day, = printed_date(text_at(order, "regulation/3"))
    preceding_day = (date.fromisoformat(day) - timedelta(days=1)).isoformat()
    earlier = sources.document(f"{OLD_ACT}/schedule/A1", preceding_day)
    revised = sources.document(f"{OLD_ACT}/schedule/A1", AS_OF.isoformat())
    earlier_paths = {path.removeprefix(OLD_ACT + "/") for path in read_document(earlier, preceding_day).targets}
    revised_paths = {path.removeprefix(OLD_ACT + "/") for path in read_document(revised, AS_OF.isoformat()).targets}
    transitions = []
    for number in range(1, 13):
        path = f"regulation/4/{number}"
        wording = text_at(order, path)
        row = TRANSITION.fullmatch(wording)
        require(row is not None, f"The scope of {path} differs")
        targets = reference_list(row["targets"], r", | and ", "schedule/6/paragraph/", parent_paths)
        applications = reference_list(row["applications"], r", | or ", "schedule/A1/paragraph/", earlier_paths)
        transitions.append({"number": number, "wording": wording, "targets": targets, "remainder_only": row["remainder"] is not None,
                            "applications": [int(path.rsplit("/", 1)[-1]) for path in applications]})

    january_original = sources.document(JANUARY, "made")
    january_current = sources.document(JANUARY, AS_OF.isoformat())
    january_scope = full_clause(january_original, "regulation/2/37")
    code_date = (date.fromisoformat(made_day(sources, january_original, JANUARY)) + timedelta(days=1)).isoformat()
    code_clauses = ("regulation/2/37", "regulation/2/37/a", "regulation/2/37/b", "regulation/2/37/b/i", "regulation/2/37/b/ii")
    original_words, current_words = (source_words(capture, JANUARY) for capture in (january_original, january_current))
    require(all(original_words[path] == current_words[path] for path in code_clauses), "The earlier code-making scope has changed")
    early_code_list = re.search(r"paragraphs ([\d, and]+), for the purposes of issuing a Code of Practice", january_scope)
    require(early_code_list is not None and "section 199" in january_scope and "section 203" in january_scope,
            "The earlier code-making purposes differ")
    code_targets = reference_list(early_code_list[1], r", | and ", "schedule/6/paragraph/", parent_paths)
    april_original = sources.document(APRIL, "made")
    april_current = sources.document(APRIL, AS_OF.isoformat())
    april_scope = full_clause(april_current, "regulation/3/27")
    require(april_scope == full_clause(april_original, "regulation/3/27"), "The earlier April appointments have changed")
    april_day, = printed_date(text_at(april_current, "regulation/3/1"))
    require(code_date < april_day < day <= AS_OF.isoformat(), "The order of recognition stages differs")

    april_full = []
    for letter, paragraph in (("b", 5), ("c", 19), ("d", 20), ("f", 27)):
        prefix = f"regulation/3/27/{letter}"
        require(text_at(april_current, prefix).startswith(f"in paragraph {paragraph}"), f"Different parent paragraph in {prefix}")
        match = re.fullmatch(r"sub-paragraphs? (\([\d(), and]+\))[;.]?", text_at(april_current, prefix + "/ii"))
        require(match is not None, f"Unsupported April subparagraph list in {prefix}")
        april_full.extend(f"schedule/6/paragraph/{paragraph}/{child}" for child in re.findall(r"\((\d+)\)", match[1]))
    for letter, wording, complete in (("h", "paragraph 34;", [34]), ("i", "paragraphs 42 to 44;", [42, 43, 44]), ("j", "paragraph 65.", [65])):
        require(text_at(april_current, f"regulation/3/27/{letter}").removesuffix(" and") == wording,
                f"The April provision group {letter} differs")
        april_full.extend(f"schedule/6/paragraph/{paragraph}" for paragraph in complete)
    require(all(path in parent_paths for path in april_full), "The April schedule targets are incomplete")

    flags = []
    old_declarations = ("119D/4", "119H/5", "27D/3")
    new_declarations = ("116E/5", "116K/5", "19P/4")
    require(all(f"schedule/A1/paragraph/{path}" in earlier_paths for path in old_declarations)
            and all(f"schedule/A1/paragraph/{path}" in revised_paths for path in new_declarations),
            "The predecessor or replacement declaration is absent from the expected edition")
    declaration_transitions = {"regulation/5/2": text_at(order, "regulation/5/2"),
                               "regulation/6/2": text_at(order, "regulation/6/2"),
                               "regulation/6/3": text_at(order, "regulation/6/3")}
    require("references to paragraphs 116E(5) and 116K(5) of Schedule A1 included references to paragraphs 119D(4) and 119H(5)"
            in declaration_transitions["regulation/5/2"] and "before 30th October 2026" in declaration_transitions["regulation/5/2"],
            "The earlier declaration saving has a different scope")
    for para, amended, path in ((33, "49/1", "regulation/5/2"), (56, "122/1/a", "regulation/6/2"), (57, "123/1/a", "regulation/6/3")):
        replacement = full_clause(parent, f"schedule/6/paragraph/{para}")
        after = text_at(revised, f"schedule/A1/paragraph/{amended}")
        keywords = ("119D(4)", "119H(5)", "116E(5)", "116K(5)") if para == 33 else ("19P(4)", "27D(3)")
        require(all(keyword in replacement for keyword in keywords)
                and all(keyword in after for keyword in (("116E(5)", "116K(5)") if para == 33 else ("19P(4)",))),
                "A declaration reference differs from the checked substitution")
        if para != 33:
            clause = declaration_transitions[path]
            require(clause.startswith(f"Where paragraph {para} applies in relation to an application for derecognition made on or after 30th October 2026")
                    and f"then paragraph {amended.partition('/')[0]}" in clause and "19P(4)" in clause and clause.count("27D(3)") == 2,
                    "The old declaration saving refers to a different derecognition route")
    for clause, pattern in (("regulation/5/1", "paragraph 33"), ("regulation/6/1", "paragraphs 56 and 57")):
        wording = text_at(order, clause)
        require(wording == f"This regulation applies after {pattern} of Schedule 6 to the 2025 Act come{'s' if clause == 'regulation/5/1' else ''} into force.",
                "A saving has a different legal trigger")
        flags.append({"clause": clause, "wording": wording})
    effects = matching_effects(sources, ACT, ORDER,
                               {(f"Sch. 6 para. {n}", "coming into force") for n in (33, 56, 57)},
                               affecting_clause="reg. 3(f)", restrict_to_expected_targets=True)
    require(all(row["day"] == day for row in effects["effects"]), "A savings trigger has another appointment date")

    rights = {n: sources.document(f"{OLD_ACT}/section/{n}", AS_OF.isoformat()) for n in ("168", "168A", "168B")}
    failure = text_at(order, "regulation/7")
    training = full_clause(order, "regulation/8")
    require("168(4)(a) or section 168A(9)(a)" in failure and "failure occurs before 30th October 2026" in failure
            and "continuous period of six months or more" in training and "appointed or elected, in accordance with the rules" in training,
            "The time-off or equality representative transition differs")
    for number, suffix in (("168", "4/a"), ("168A", "9/a"), ("168B", "3")):
        require(f"{OLD_ACT}/section/{number}/{suffix}" in read_document(rights[number], AS_OF.isoformat()).targets,
                "The underlying 1992 Act provision is missing")

    data = {"as_of": AS_OF.isoformat(), "order": receipt(order), "parent": receipt(parent), "changes_to_order": changes,
            "day": day, "old_schedule": receipt(earlier), "revised_schedule": receipt(revised),
            "transitional_groups": transitions, "reviewed_transitional_clauses": flags, "regulations_5_and_6": declaration_transitions,
            "trigger_effects": effects, "time_off_and_equality_clauses": [failure, training],
            "time_off_and_equality_sources": {n: receipt(cap) for n, cap in rights.items()},
            "january": {"original": receipt(january_original), "current": receipt(january_current), "day": code_date, "scope": january_scope},
            "april": {"original": receipt(april_original), "current": receipt(april_current), "day": april_day, "scope": april_scope}}
    def lean_list(items):
        return "[" + ", ".join(lean_string(i) if isinstance(i, str) else str(i) for i in items) + "]"

    entries = ",\n".join(f"  ⟨{r['number']}, {lean_list(r['targets'])}, {lean_list(r['applications'])}, {str(r['remainder_only']).lower()}⟩"
                           for r in transitions)
    lean = f"""-- Generated by python -m audit.employment_recognition --write.
import UKLaw.Core

namespace UKLaw.EmploymentRecognitionSources

open Std.Time

def recognitionCodeDay : PlainDate := {day_term(code_date)}
def recognitionAprilDay : PlainDate := {day_term(april_day)}
def recognitionOctoberDay : PlainDate := {day_term(day)}

def codeTargets : List String := {lean_list(code_targets)}
def aprilEntireTargets : List String := {lean_list(april_full)}

structure OctoberTransition where
  regulationParagraph : Nat
  targets : List String
  applications : List Nat
  remainderOnly : Bool

def octoberTransitions : List OctoberTransition := [
{entries}
]

end UKLaw.EmploymentRecognitionSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean recognition facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EMPLOYMENT_RECOGNITION, data)
    else:
        require(json.loads(EMPLOYMENT_RECOGNITION.read_bytes()) == json.loads(json.dumps(data)), "The October recognition evidence has changed")
    print("Verified twelve application-transition groups and the binding references and triggers for the October savings.")


if __name__ == "__main__":
    main()
