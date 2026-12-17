"""Check selected date and territorial discrepancies in the 2025 editions."""

import argparse
import json
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .primary_cohort_events import OUTPUT, checked, reference
from .primary_commencement import AS_OF, effect_evidence, read_assent
from .primary_scope import printed_date
from .provision_assessment import ancestors, publication, raw_effects
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, OfficialSources

RENTING = "ukpga/2025/26"
SCOTLAND_CHAPTER = "part/1/chapter/5"
VISITOR = "asc/2025/5"
VISITOR_ORDER = "wsi/2025/1305"
CHILD_SUPPORT = "nia/2025/3"


def legal_material(owner, original, revised, index, material):
    # An empty intersection of conflicting publication tags supplies no extent.
    # Preserve the observed edition in the comparison ledger and use established
    # territorial authority for the separate legal start assessment.
    indexed_original, indexed_revised = material
    corrected = {path: [dict(v, extent=None) if v["extent"] == () else v for v in rows]
                 for path, rows in indexed_revised.items()}
    if owner != RENTING or not revised:
        return (indexed_original, corrected), None
    expected = "Part 1, Chapter 5 extends to Scotland only."
    legal = checked(original, owner, {"section/144/2": (expected,)})
    require(legal == checked(revised, owner, {"section/144/2": (expected,)}), "The Scottish extent clause changed")
    members = index.chapters[SCOTLAND_CHAPTER]
    require(members == tuple(f"section/{n}" for n in range(50, 56)), "The Scottish chapter's provision addresses changed")
    roots = {f"{owner}/{p}" for p in (SCOTLAND_CHAPTER, *members)}
    affected = 0
    for path, rows in corrected.items():
        if any(root in roots for root in ancestors(path, owner)):
            corrected[path] = [dict(v, extent=("scotland",)) for v in rows]
            affected += 1
    return (indexed_original, corrected), {"source": reference(revised), "clause": f"{owner}/section/144/2",
                                          "included": sorted(roots), "territories": ["scotland"], "addresses": affected}


def selected_variants(capture, owner, paths):
    indexed = publication(capture, owner, dated=True)
    return {path: indexed[f"{owner}/{path}"] for path in paths}


def check_publications(sources, manifest, controls):
    order = sources.document(VISITOR_ORDER, "made")
    require(VISITOR in enabling_sources(order)[1], "The visitor levy instrument cites a different enabling Act")
    control = controls[VISITOR_ORDER]
    require(not list(raw_effects(sources, control)), "The visitor levy appointment has recorded later effects")
    articles = {"article/3/a": "section 6(5)", "article/3/d": "section 11(4)", "article/3/g": "section 16(4)",
                "article/3/o": "section 25(c)"}
    clauses = checked(order, VISITOR_ORDER, {"article/3": ("come into force on",), **{p: (t,) for p, t in articles.items()}})
    visitor_day, = printed_date(clauses["article/3"])
    edited = sources.document(VISITOR, str(AS_OF))
    observations = selected_variants(edited, VISITOR, ("section/6/5", "section/11/4", "section/16/4", "section/25/c"))
    require(visitor_day > str(AS_OF) and all(len(rows) == 1 and rows[0]["readings"][1] == "displayedWording"
                                            for rows in observations.values()), "The visitor levy edition has changed")
    comments = [text(c) for c in edited.root.iter(LEG + "Commentary") if c.get("Type") == "I"]
    future_mentions = [s for s in comments if "1.4.2027" in s and any(
        label.removeprefix("section ") in s for label in articles.values())]
    require(not future_mentions, "The visitor levy edition now flags a future appointment")
    visitor_feed = manifest["acts"][VISITOR]["effects"]
    require(visitor_feed["complete"], "A complete visitor levy effects feed is required")
    listed = [e for e in effect_evidence(sources, visitor_feed)
              if e["affecting_act"] == VISITOR_ORDER and e["affecting_label"] in {"art. 3(a)", "art. 3(d)", "art. 3(g)", "art. 3(o)"}]
    require(len(listed) == 4 and all(any(s["day"] == visitor_day for s in r["stages"]) for r in listed),
            "The visitor levy publication records changed")
    original = sources.document(CHILD_SUPPORT, "enacted")
    ni = sources.document(CHILD_SUPPORT, str(AS_OF))
    child_clauses = {"section/2/1/a": ("section 1(2) and this section", "day after", "Royal Assent")}
    require(checked(ni, CHILD_SUPPORT, child_clauses) == checked(original, CHILD_SUPPORT, child_clauses),
            "Northern Ireland's commencement wording changed")
    child_day = (date.fromisoformat(read_assent(original)["day"]) + timedelta(days=1)).isoformat()
    child_variant, = selected_variants(ni, CHILD_SUPPORT, ("section/1/2",))["section/1/2"]
    note, = (text(c) for c in ni.root.iter(LEG + "Commentary") if c.get("Type") == "I" and text(c).startswith("S. 1(2) in operation"))
    require(child_variant["readings"][3] == "prospective" and "24.6.2025" in note, "The Northern Ireland edition's status markings changed")
    renting = sources.document(RENTING, str(AS_OF))
    renting_variants = selected_variants(renting, RENTING, tuple(f"section/{n}" for n in range(50, 56)))
    require(all(len(rows) == 1 and rows[0]["extent"] == () for rows in renting_variants.values()),
            "The Scottish chapter's inherited extent markings changed")
    original_renting = sources.document(RENTING, "enacted")
    _, scope = legal_material(RENTING, original_renting, renting, provisions(original_renting), ({}, publication(renting, RENTING, True)))
    return {"as_of": str(AS_OF),
            "visitor_levy": {"dated": reference(edited), "order": reference(order), "appointment_day": visitor_day,
                             "appointment_clauses": clauses, "edition_observations": observations, "effects": listed},
            "child_support": {"original": reference(original), "dated": reference(ni), "commencement_day": child_day,
                              "annotation": note, "edition_observation": child_variant},
            "scottish_renting": {"dated": reference(renting), "editorial_extent": renting_variants, "extent_authority": scope}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--order-changes", type=Path, default=OUTPUT / "order-changes.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    manifest = json.loads(args.capture.read_bytes())
    controls = json.loads(args.order_changes.read_bytes())["orders"]
    result = check_publications(OfficialSources(CACHE / "official", offline=True), manifest, controls)
    visitor_day = day_term(result["visitor_levy"]["appointment_day"])
    child_day = day_term(result["child_support"]["commencement_day"])
    review = day_term(str(AS_OF))
    args.output.mkdir(exist_ok=True, parents=True)
    proof = args.output / "EditionReview.lean"
    proof.write_text(f"""import UKLaw.Interpretation.ProvisionAssessment
import UKLaw.Legislation.ReplacementCommencement

open UKLaw.Interpretation.ProvisionAssessment

example : compareWithEdition {review} [{visitor_day}] .displayed false = .dateAndWordingDiffer ∧
    compareWithEdition {review} [{child_day}] .prospective false = .dateAndWordingDiffer := by decide +kernel

example : UKLaw.ReplacementCommencementSources.housingSections =
    ["section/50", "section/51", "section/52", "section/53", "section/54", "section/55"] := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result = json.loads(json.dumps({**result, "lean_proof_sha256": digest(proof)}))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The edition review replay differs")
    json_file(args.output / "edition-review.json", result)


if __name__ == "__main__":
    main()
