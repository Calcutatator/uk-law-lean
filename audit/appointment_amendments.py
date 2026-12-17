"""Reconcile two amendments to commencement orders with their dated editions."""

import argparse
import json
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML, PROVISIONS
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import OUTPUT, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import citation_and_qualifier, lean_string, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, Capture, OfficialSources, identifier

ACT = "ukpga/2026/20"
OCTOBER = "uksi/2026/960"
OMISSIONS = "uksi/2026/1111"
NOVEMBER = "uksi/2026/1158"
SUBSTITUTION = "uksi/2026/1230"
RECEIPT = OUTPUT / "amendments.json"
LEAN = Path("UKLaw/Legislation/CrimePolicingCommencementSources.lean")


def receipt(capture: Capture) -> dict:
    return {"url": capture.url, "sha256": capture.digest}


def matching_effects(src, affected, affecting, expected, *, affecting_clause="reg. 2(2)", restrict_to_expected_targets=False) -> dict:
    feed = collect_feed(src, f"/changes/affected/{affected}/data.feed")
    require(feed["complete"], f"Effect feed incomplete for {affected}")
    expected_targets = {target for target, _ in expected}
    effects = []
    for metadata in feed["pages"]:
        capture = src.read(metadata["url"])
        for entry in capture.root.findall(ATOM + "entry"):
            for row in effects_in_entry(entry):
                if (identifier(row.get("AffectingURI", "")) != affecting or
                        identifier(row.get("AffectedURI", "")) != affected or row.get("AffectingProvisions") != affecting_clause):
                    continue
                target = row.get("AffectedProvisions")
                if restrict_to_expected_targets and target not in expected_targets:
                    continue
                stages = [x.get("Date") for x in row.iter(META + "InForce")
                          if x.get("Qualification") == "wholly in force"]
                require(len(stages) == 1 and stages[0], f"Effect has no single supported day at {metadata['url']}")
                effects.append({"target": target, "type": row.get("Type"), "day": stages[0],
                                "effect_id": row.get("EffectId"), "url": metadata["url"], "sha256": capture.digest})
    require({(e["target"], e["type"]) for e in effects} == expected and len(effects) == len(expected),
            f"Recorded edits at {affected} differ from the operative amendment")
    return {"feed": feed, "effects": sorted(effects, key=lambda e: e["target"])}


def made_day(src, capture, item):
    _, anchors = official_evidence(src, {capture.url: capture.digest}, AS_OF)
    made, reason = verified_making_day(anchors[item], AS_OF)
    require(made is not None, f"Making day for {item}: {reason}")
    return made.isoformat()


def text_at(capture, path):
    item = identifier(capture.root.get("IdURI", ""))
    return " ".join(source_words(capture, item)[path])


def full_clause(capture: Capture, path: str) -> str:
    """Read an identified clause with its quoted and inserted text."""
    item = identifier(capture.root.get("IdURI", ""))
    nodes = [node for node in capture.root.iter() if node.tag in PROVISIONS
             and identifier(node.get("IdURI", "")) == f"{item}/{path}"]
    require(len(nodes) == 1, f"Could not identify the clause at {item}/{path}")
    return text(nodes[0])


def note_rows(capture: Capture) -> list[list[str]]:
    return [[text(cell) for cell in row.findall(HTML + "td")]
            for note in capture.root.iter(LEG + "EarlierOrders") for row in note.iter(HTML + "tr")
            if row.findall(HTML + "td")]


def build(src: OfficialSources) -> tuple[dict, str]:
    as_of = AS_OF.isoformat()
    enacted = src.document(ACT, "enacted")
    index = provisions(enacted)
    old = src.document(OCTOBER, "made")
    before = src.document(OCTOBER, "2026-09-02")
    current = src.document(OCTOBER, as_of)
    omission = src.document(OMISSIONS, "made")
    repeal_words = text_at(omission, "regulation/2/2")
    require(repeal_words == "In regulation 4, omit sub-paragraphs (f) and (i).", "The October amendment addresses a different set of clauses")
    removals = matching_effects(src, OCTOBER, OMISSIONS, {("reg. 4(f)", "omitted"), ("reg. 4(i)", "omitted")})
    removal_day = made_day(src, omission, OMISSIONS)
    require({r["day"] for r in removals["effects"]} == {removal_day}, "Removal effect days differ from the checked making day")
    old_words = source_words(old, OCTOBER)
    before_words = source_words(before, OCTOBER)
    current_words = source_words(current, OCTOBER)
    first_date, = printed_date(text_at(old, "regulation/4"))
    retained = set(current_words) & {p for p in old_words if p.startswith("regulation/4/")}
    require({p for p in old_words if p.startswith("regulation/4/")} - retained == {"regulation/4/f", "regulation/4/i"},
            "The revised order has a different set of remaining October appointments")
    require(all(old_words[p] == current_words[p] for p in retained), "A retained October appointment changed")
    revised_nov = src.document(NOVEMBER, as_of)
    nov = src.document(NOVEMBER, "made")
    note_made = made_day(src, nov, NOVEMBER)
    omitted = []
    for path in ("regulation/4/f", "regulation/4/i"):
        words = text_at(old, path)
        require(before_words[path] == old_words[path], f"The previous dated edition differs at {path}")
        citation, scope = citation_and_qualifier(words)
        require(not scope, f"Unresolved scope in the omitted appointment at {path}")
        target, = index.resolve(citation)
        claim, = [r for r in note_rows(nov) if len(r) == 3 and r[0].lower() == citation.lower() and r[2] == "2026/960"]
        require(claim in note_rows(revised_nov) and printed_date(claim[1]) == (first_date,),
                f"The same withdrawn appointment is not stated in both editions of the explanatory table at {path}")
        target_capture = src.document(f"{ACT}/{target}", as_of)
        notes = [text(x) for x in target_capture.root.iter(LEG + "Commentary") if x.get("Type") == "I"]
        require(notes and all("not in force at Royal Assent" in n for n in notes),
                f"A subsequent commencement note now exists for {target}")
        omitted.append({"clause": path, "target": target, "stated_day": first_date, "operative_omission_day": removal_day,
                        "wording": words, "earlier_orders_row": claim, "dated_target": receipt(target_capture),
                        "dated_target_commencement_notes": notes})

    app_clause = "regulation/3/2"
    amendment = src.document(SUBSTITUTION, "made")
    require(text_at(amendment, "regulation/2/2").startswith("For regulation 3(2)(a) and (b)"),
            "The November amendment addresses a different commencement clause")
    change = matching_effects(src, NOVEMBER, SUBSTITUTION, {("reg. 3(2)(a)-(c)", "substituted for reg. 3(2)(a)(b)")})
    changed_on = made_day(src, amendment, SUBSTITUTION)
    require(change["effects"][0]["day"] == changed_on, "Substitution effect day differs from the checked making day")
    before_rows = source_words(nov, NOVEMBER)
    after_rows = source_words(revised_nov, NOVEMBER)
    when, = printed_date(" ".join(before_rows[app_clause]))
    require(before_rows[app_clause] == after_rows[app_clause] and when == "2026-11-25" and
            "except for the purpose of" in " ".join(before_rows[app_clause]), "The November date or basic scope changed")
    child_labels = lambda data: sorted(p for p in data if p.startswith(app_clause + "/"))
    old_labels, new_labels = child_labels(before_rows), child_labels(after_rows)
    require(old_labels == [app_clause + "/a", app_clause + "/b"] and
            new_labels == [app_clause + "/a", app_clause + "/b", app_clause + "/c"], "The exclusion list sizes differ")
    old_list = [" ".join(before_rows[p]) for p in old_labels]
    new_list = [" ".join(after_rows[p]) for p in new_labels]
    amendments = list(amendment.root.iter(LEG + "BlockAmendment"))
    amendment_rows = [(x.findtext(LEG + "Pnumber"), " ".join(text(t) for t in x.iter(LEG + "Text")))
                      for b in amendments for x in b.findall(LEG + "P3")]
    require(amendment_rows == [(p[-1], words) for p, words in zip(new_labels, new_list, strict=True)],
            "The written substitutions differ from the revised exclusions")
    require("section 31(7)" in new_list[0] and "in the family court under Part 3" in new_list[1] and
            "section 31(2)" in new_list[2], "Revised exceptions do not match the reviewed proceedings categories")
    dapa = src.document(f"{ACT}/section/142", as_of)
    dapa_notes = [text(x) for x in dapa.root.iter(LEG + "Commentary") if x.get("Type") == "I"]
    require(any("S. 142(2) in force at 25.11.2026 for specified purposes" in n and "2026/1230" in n for n in dapa_notes),
            "The dated primary annotation no longer identifies the amended appointment")
    source_31 = src.document("ukpga/2021/17/section/31", as_of)
    civil = text_at(source_31, "section/31/7")
    family = text_at(source_31, "section/31/2")
    require("The county court" in civil and "family proceedings" in family, "The cross-referenced proceedings changed")
    require(first_date > removal_day and note_made > first_date and when > changed_on,
            "The chronology of the amendment and appointment needs review")
    result = {"as_of": as_of, "parent": receipt(enacted), "withdrawn": {"original": receipt(old), "before": receipt(before),
               "revised": receipt(current), "amendment": receipt(omission), "amendment_clause": repeal_words, "effects": removals,
               "retained_clauses": sorted(retained), "omitted_appointments": omitted, "later_explanatory_table": receipt(nov),
               "revised_explanatory_table": receipt(revised_nov), "table_order_made": note_made},
              "substituted": {"original": receipt(nov), "revised": receipt(revised_nov), "amendment": receipt(amendment),
               "effects": change, "target": "section/142/2", "clause": app_clause, "appointment_day": when,
               "replacement_day": changed_on, "old_list": old_list, "new_list": new_list,
               "defined_proceedings": {**receipt(source_31), "civil": civil, "family": family},
               "dated_primary": {**receipt(dapa), "commencement_notes": dapa_notes}}}
    data = f"""-- Generated by python -m audit.appointment_amendments --write.
import UKLaw.Interpretation.AppointmentAmendment

namespace UKLaw.CrimePolicingCommencementSources

open Std.Time

def octoberAppointment : PlainDate := {day_term(first_date)}
def octoberOmission : PlainDate := {day_term(removal_day)}
def explanatoryTableMade : PlainDate := {day_term(note_made)}
def novemberAppointment : PlainDate := {day_term(when)}
def novemberSubstitution : PlainDate := {day_term(changed_on)}
def auditDay : PlainDate := {day_term(as_of)}

def withdrawnEntries : List (String × String) := [
{chr(10).join('  (' + lean_string(r['clause']) + ', ' + lean_string(r['target']) + '),' for r in omitted)}
]

def originalProceedings : List String := [
{chr(10).join('  ' + lean_string(r) + ',' for r in old_list)}
]

def revisedProceedings : List String := [
{chr(10).join('  ' + lean_string(r) + ',' for r in new_list)}
]

end UKLaw.CrimePolicingCommencementSources
"""
    return result, data


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the amendment evidence and Lean facts")
    args = parser.parse_args()
    result, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        OUTPUT.mkdir(parents=True, exist_ok=True)
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "Amendment facts differ from their checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(RECEIPT, result)
    else:
        require(json.loads(RECEIPT.read_bytes()) == result, "Appointment amendment evidence differs from its capture")
    print("Verified two omitted appointments, two stale explanatory rows and three substituted scope exceptions.")


if __name__ == "__main__":
    main()
