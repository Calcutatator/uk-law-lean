"""Verify replacement commencement orders for Scottish renting and sentencing."""

import argparse
import json
import re
from pathlib import Path

from .appointment_amendments import made_day, matching_effects, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import OUTPUT, normalize, parent_title, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import citation_and_qualifier, lean_string, provisions, require
from .sources import CACHE, LEG, OfficialSources

LEAN = Path("UKLaw/Legislation/ReplacementCommencementSources.lean")
EVIDENCE = OUTPUT / "replacement-orders.json"


def build(sources: OfficialSources) -> tuple[dict, str]:
    audit_day = AS_OF.isoformat()

    def replacement(old_id: str, new_id: str, clause: str, printed_clause: str):
        old = sources.document(old_id, "made")
        new = sources.document(new_id, "made")
        revised = sources.document(old_id, audit_day)
        words = text_at(new, clause)
        require(normalize(words) == normalize(parent_title(old) + " are revoked."),
                f"Revocation at {new_id}/{clause} names a different instrument")
        edits = matching_effects(sources, old_id, new_id, {("Regulations", "revoked")}, affecting_clause=printed_clause)
        published = [block for words in source_words(revised, old_id).values() for block in words]
        require(all(re.fullmatch(r"[.\s…]+", block) for block in published),
                f"The official dated edition still has substantive text for {old_id}")
        effective = edits["effects"][0]["day"]
        return old, new, {"old_item": old_id, "replacement_item": new_id,
                          "old": receipt(old), "new": receipt(new), "revised_old": receipt(revised),
                          "revocation_wording": words, "revocation_day": effective, "effects": edits}

    old, new, housing = replacement("ssi/2026/113", "ssi/2026/125", "regulation/4", "reg. 4")
    first, = printed_date(text_at(old, "regulation/1/2"))
    new_start, = printed_date(text_at(new, "regulation/1/2"))
    start, = printed_date(text_at(new, "regulation/2"))
    require(first == start and new_start == housing["revocation_day"] and new_start < first,
            "The Scottish revocation and replacement chronology changed")
    parent = sources.document("ukpga/2025/26", "enacted")
    housing_index = provisions(parent)
    appointed = []
    for leaf in "abcdef":
        path = f"regulation/2/{leaf}"
        words = text_at(new, path)
        require(words == text_at(old, path), f"Replacement differs in appointing {path}")
        citation, scope = citation_and_qualifier(words)
        require(not scope, f"Unverified scope at {path}")
        appointed.extend(housing_index.resolve(citation))
    require(appointed == [f"section/{n}" for n in range(50, 56)], "Scottish replacement covers different sections")
    transition, continuous = (text_at(new, f"regulation/3/{n}") for n in (1, 2))
    require("apply only in relation to conduct occurring on or after" in transition and printed_date(transition) == (start,)
            and "continues on or after" in continuous and "is taken to have occurred on" in continuous
            and printed_date(continuous) == (start,), "Scottish conduct transition needs review")
    housing.update(parent=receipt(parent), original_statutory_start=first, successor_self_start=new_start,
                   successor_statutory_start=start, appointed=appointed,
                   conduct_clause=transition, continuing_conduct_clause=continuous)

    old, new, sentencing = replacement("uksi/2026/609", "uksi/2026/953", "regulation/7", "reg. 7")
    old_start, = printed_date(text_at(old, "regulation/2"))
    new_start, = printed_date(text_at(new, "regulation/2"))
    require(made_day(sources, new, sentencing["replacement_item"]) == sentencing["revocation_day"] < old_start < new_start,
            "Sentencing replacement chronology changed")
    parent = sources.document("ukpga/2026/2", "enacted")
    sentencing_index = provisions(parent)
    source_words_new = source_words(new, sentencing["replacement_item"])
    patterns = [
        ("regulation/1/2", "These Regulations extend to England and Wales."),
        ("regulation/3/1", "who, immediately before that date, is in custody or detention pursuant to the sentence"),
        ("regulation/3/3/a", "the longest of those sentences at that time"),
        ("regulation/3/4/b", "the aggregate length of those sentences"),
        ("regulation/4", "on licence subject to a curfew condition"),
        ("regulation/5", "do not come into force in relation to a sentence for an offence listed in the Schedule"),
        ("regulation/6", "Section 23(10) of the Act (release) does not come into force in relation to a sentence under section 91"),
    ]
    model_words = {}
    for path, phrase in patterns:
        words = " ".join(source_words_new[path])
        require(phrase in words, f"The release commencement condition differs at {path}")
        model_words[path] = words
    require("or section 250 of the Sentencing Code" in model_words["regulation/6"], "The earlier sentencing order scope changed")
    curfew_day, = printed_date(model_words["regulation/4"].rsplit("come into force on", 1)[1])
    fixed, phased = [], []
    for leaf in "abc":
        raw = " ".join(source_words_new[f"regulation/2/{leaf}"])
        if leaf == "b":
            prefix = "save as set out in regulations 3 to 6, "
            require(raw.startswith(prefix), "The phased appointment's qualifications changed")
            raw = raw.removeprefix(prefix)
        citation, scope = citation_and_qualifier(raw)
        require(not scope, "Additional scope remains unresolved in the sentencing appointment")
        (phased if leaf == "b" else fixed).extend(sentencing_index.resolve(citation))
    phases = []
    for leaf in "abcdefghij":
        path = f"regulation/3/2/{leaf}"
        words = " ".join(source_words_new[path])
        day, = printed_date(words)
        lower = re.search(r"\bgreater than (\d+) days", words)
        upper = re.search(r"\bless than (\d+) days", words)
        require(lower is not None or upper is not None, f"Unsupported sentence band at {path}")
        start_inclusive = int(lower[1]) + 1 if lower else 0
        end_exclusive = int(upper[1]) if upper else None
        require(start_inclusive == (phases[-1]["upper_exclusive"] if phases else 0)
                and (end_exclusive is None or start_inclusive < end_exclusive), "Non-contiguous sentence ranges")
        phases.append({"clause": path, "lower_inclusive": start_inclusive, "upper_exclusive": end_exclusive,
                       "day": day, "wording": words})
    require(phases[-1]["upper_exclusive"] is None and all(phases[i]["day"] < phases[i + 1]["day"] for i in range(len(phases) - 1)),
            "The release appointment schedule does not cover increasing sentence lengths")
    old_bands = [printed_date(text_at(old, f"regulation/3/2/{letter}")) for letter in "abcdefghij"]
    require(old_bands == [(old_start,), *((r["day"],) for r in phases[1:])],
            "The revoked instrument's alternative custodial dates differ")
    require(printed_date(text_at(old, "regulation/4").rsplit("come into force on", 1)[1]) == (curfew_day,),
            "The revoked instrument's alternative curfew date differs")
    sentencing.update(parent=receipt(parent), first_old_appointment=old_start, first_new_appointment=new_start,
                      curfew_day=curfew_day, fixed_provisions=fixed, phased_provisions=phased,
                      phases=phases, model_clauses=model_words)
    recorded_dates = {"housingOld": first, "housingRevoked": housing["revocation_day"], "housingNew": start,
                      "releaseOld": old_start, "releaseRevoked": sentencing["revocation_day"],
                      "releaseStart": new_start, "releaseOnCurfew": curfew_day, "auditDay": audit_day}
    definitions = "\n".join(f"def {name} : PlainDate := {day_term(day)}" for name, day in recorded_dates.items())
    scopes = "\n".join(f"def {name} : List String := [{', '.join(lean_string(p) for p in targets)}]"
                       for name, targets in [("housingSections", appointed), ("fixedReleaseSections", fixed), ("phasedReleaseSections", phased)])
    bands = []
    for r in phases:
        upper = "none" if r["upper_exclusive"] is None else f"some {r['upper_exclusive']}"
        bands.append(f"  ⟨{r['lower_inclusive']}, {upper}, {day_term(r['day'])}⟩,")
    lean = f"""-- Generated by python -m audit.replacement_orders --write.
import UKLaw.Core

namespace UKLaw.ReplacementCommencementSources

open Std.Time

{definitions}

{scopes}

structure SentenceBand where
  lowerInclusive : Nat
  upperExclusive : Option Nat
  day : PlainDate
deriving DecidableEq, Repr

def sentenceBands : List SentenceBand := [
{chr(10).join(bands)}
]

end UKLaw.ReplacementCommencementSources
"""
    return {"as_of": audit_day, "scottish_renting": housing, "sentencing": sentencing}, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the replacement order evidence and Lean facts")
    args = parser.parse_args()
    evidence, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "Replacement order facts differ from their checked passages")
    evidence["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EVIDENCE, evidence)
    else:
        require(json.loads(EVIDENCE.read_bytes()) == evidence, "Replacement order evidence differs from its capture")
    print("Verified two whole revocations, six Scottish appointments and ten replacement sentencing bands.")


if __name__ == "__main__":
    main()
