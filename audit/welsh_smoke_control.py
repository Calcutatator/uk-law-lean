"""Check the Welsh smoke-control transitions and the three printed repetitions."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .environment_act_2021 import ACT, OUTPUT, WALES_ACT, WALES_NEW, WALES_OLD, WORKING
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_commencement import AS_OF
from .provision_assessment import pinned
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

CLEAN_AIR = "ukpga/1993/11"
PARAGRAPH = "schedule/1A/paragraph/4"
TARGETS = (f"{PARAGRAPH}/4", f"{PARAGRAPH}/5")
ORIGINAL_PRINT = "https://www.legislation.gov.uk/asc/2024/2/pdfs/asc_20240002_en.pdf"


def transitions(sources, evidence):
    read = {}
    controls = ((WALES_OLD, ACT, "section 147(4)(f)", {
        "regulation/2": ("16 April 2025",),
        "regulation/2/a": ("section 73(d)", "so far as it relates to Wales"),
        "regulation/2/b": ("Part 2 of Schedule 12",),
    }), (WALES_NEW, WALES_ACT, "section 30(3)", {
        "article/2": ("31 July 2025",),
        "article/2/d": ("section 19",), "article/2/e": ("section 20",),
        "article/2/f": ("section 21",), "article/2/g": ("Schedule 1",),
    }))
    for instrument, parent, power, clauses in controls:
        source = pinned(sources, evidence[instrument]["original"])
        preamble, acts = enabling_sources(source)
        require(acts == [parent] and power in preamble, f"The appointment's enabling power differs at {instrument}")
        require(not complete_changes(sources, evidence[instrument]["changes"]), f"Review later changes at {instrument}")
        read[instrument] = checked(source, instrument, clauses)
    wales = pinned(sources, evidence[WALES_ACT]["original"])
    read[WALES_ACT] = checked(wales, WALES_ACT, {
        "section/30/3": ("come into force on a day appointed by the Welsh Ministers",),
        "schedule/1/paragraph/23/a": ("omit paragraph (f)",),
        "schedule/1/paragraph/23/b": ("Part 2 of Schedule 12", "is repealed"),
    })
    return read


def clean_air(sources, sources_by_edition):
    views = {name: pinned(sources, sources_by_edition[name]) for name in (
        "beforeEnvironmentalAppointment", "priorRegime", "current",
    )}
    first, middle, last = (source_words(view, CLEAN_AIR) for view in views.values())
    interim = ("section/20/5D", "section/21/4A")
    require(all(p not in first and p in middle and p not in last for p in interim)
            and all("section/19E" not in earlier for earlier in (first, middle)), "The Welsh regime editions differ")
    require("list of authorised fuels kept by the Welsh Ministers" in comparable_wording(middle[interim[0]])
            and "Welsh Ministers may exempt any class of fireplace" in comparable_wording(middle[interim[1]]),
            "Review the interim authorisation and fireplace rules")
    paragraphs = checked(views["current"], CLEAN_AIR, {
        "section/18/2A": ("if the operation of Schedule 1A is not excluded",),
        "section/19E": ("financial penalties", "smoke control areas in Wales"),
        "section/19F/1/a": ("acquires any solid fuel for use in a building",),
        "section/19F/1/d": ("sells by retail any solid fuel in Wales for delivery",),
        "section/19F/3": ("at the time of the acquisition",),
        "section/19F/5/b/i": ("at the time of the delivery",),
        "section/19G/3": ("list of authorised fuels published by the Welsh Ministers",),
        "section/19H/2": ("on account of urgency such consultation is impracticable",),
        "schedule/1A/paragraph/1": ("the occupier of the building", "person having possession of the boiler or plant",
                                   "in relation to a smoke control order in Wales, the Welsh Ministers"),
        "schedule/1A/paragraph/2/1": ("on the balance of probabilities", "area declared by that authority"),
        "schedule/1A/paragraph/3/1": ("£175",), "schedule/1A/paragraph/3/2": ("£300",),
        f"{PARAGRAPH}/1": ("28 days beginning with the day after",),
        f"{PARAGRAPH}/3": ("name and address", "if known"),
        f"{PARAGRAPH}/6": ("approved by resolution of, each House of Parliament",),
        f"{PARAGRAPH}/7": ("approved by resolution of, Senedd Cymru",),
        "schedule/1A/paragraph/5/1/a": ("56 days beginning with the day on which an objection is made",),
        "schedule/1A/paragraph/5/1/b": ("56 days beginning with the day after", "period mentioned in paragraph 4(1) ended"),
        "schedule/1A/paragraph/6/4": ("28 days beginning with the day after",),
        "schedule/1A/paragraph/8/1": ("28 days beginning with the day after", "First-tier Tribunal"),
        "schedule/1A/paragraph/8/3": ("suspended until the appeal is finally determined or withdrawn",),
        "schedule/1A/paragraph/11/2/d": ("with the person’s consent", "sending it to them electronically"),
        "schedule/1A/paragraph/12/1": ("smoke control area in England",),
    })
    rows = complete_changes(sources, sources_by_edition["effects"])
    relevant = [row for row in rows if re.match(r"(?i)^(?:s\. 19[e-h]\b|sch\. 1a\b)", row["affected_label"])]
    require(all(row["affecting_act"] in (WALES_ACT, ACT) for row in relevant),
            "Review additional effects on the Welsh smoke-control rules")
    defects = []
    for index, (address, count) in enumerate(zip(TARGETS, (1, 2), strict=True)):
        before, after = (comparable_wording(view[address]) for view in (middle, last))
        require(before.count("Secretary of State") == count and
                before.replace("Secretary of State", "the relevant national authority") == after and
                len(re.findall(r"\bthe the relevant national authority\b", after, re.IGNORECASE)) == count,
                f"The exact replacement differed at {address}")
        label = f"Sch. 1A para. 4({index + 4})"
        source = f"Sch. 1 para. 5({'ab'[index]})"
        effect, = (row for row in relevant if row["type"] == "words substituted" and row["affected_label"] == label)
        require(effect["affecting_act"] == WALES_ACT and effect["affecting_label"] == source and
                {stage["day"] for stage in effect["stages"] if stage["day"]} == {"2025-07-31"},
                f"The substitution's effect differs at {address}")
        defects.append({"address": address, "before": before, "after": after, "repeated_words": count,
                        "commencement": "2025-07-31", "effect_uri": effect["attributes"]["URI"]})
    return {"current_clauses": paragraphs, "reviewed_later_effect_rows": len(relevant), "literal_substitutions": defects}


def amending_text(sources, evidence):
    clause = "schedule/1/paragraph/5"
    amending = {f"{clause}/a": ("for “Secretary of State” substitute “the relevant national authority”",),
                f"{clause}/b": ("at both places it occurs", "for “Secretary of State” substitute “the relevant national authority”")}
    original = checked(pinned(sources, evidence[WALES_ACT]["original"]), WALES_ACT, amending)
    require(original == checked(pinned(sources, evidence[WALES_ACT]["dated"]), WALES_ACT, amending),
            "The 2024 amending words have changed")
    welsh = checked(pinned(sources, evidence[WALES_ACT]["welsh_original"]), WALES_ACT, {
        f"{clause}/a": ("yn lle “Secretary of State” rhodder “the relevant national authority”",),
        f"{clause}/b": ("yn y ddau le", "yn lle “Secretary of State” rhodder “the relevant national authority”"),
    })
    path = WORKING / "WelshAirQualityAct2024.pdf"
    printed = subprocess.run(["pdftotext", "-f", "23", "-l", "23", str(path), "-"],
                             capture_output=True, check=True).stdout.decode("utf-8")
    text = " ".join(printed.split())
    replacement = "for “Secretary of State” substitute “the relevant national authority”"
    require(text.count(replacement) == 2 and f"at both places it occurs, {replacement}" in text,
            "The original King's Printer page has different instructions")
    return {"english_amendment": original, "welsh_amendment": welsh,
            "original_print": {"file": path.name, "sha256": digest(path), "page": 23, "url": ORIGINAL_PRINT}}


def witness_source(observations):
    lines = ["import Std", "", "namespace WelshSmokeRepeats", "", "def substitute : List String → List String",
             '  | "Secretary" :: "of" :: "State" :: rest => ["the", "relevant", "national", "authority"] ++ substitute rest',
             "  | word :: rest => word :: substitute rest", "  | [] => []", "",
             "def repeatedArticles : List String → Nat", "  | first :: second :: rest =>",
             '    (if (first == "The" || first == "the") && second == "the" then 1 else 0) + repeatedArticles (second :: rest)',
             "  | _ => 0", ""]
    for n, obs in enumerate(observations, 4):
        before, after = (json.dumps(obs[key].split(), ensure_ascii=False) for key in ("before", "after"))
        lines += [f"def before{n} : List String := {before}", f"def after{n} : List String := {after}",
                  f"example : substitute before{n} = after{n} ∧ repeatedArticles after{n} = {obs['repeated_words']} := by",
                  "  decide +kernel", ""]
    return "\n".join(lines) + "end WelshSmokeRepeats\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    expected = json.loads(args.expect.read_bytes()) if args.expect else None
    sources = OfficialSources(CACHE / "official", offline=True)
    if expected:
        receipts = expected["legislative_sources"]
    else:
        receipts = json.loads((WORKING / "environment-act-controls.json").read_bytes())
        receipts.update(json.loads((WORKING / "clean-air-controls.json").read_bytes()))
        for key, version in (("dated", AS_OF.isoformat()), ("welsh_original", "enacted/welsh")):
            receipts[WALES_ACT][key] = reference(sources.document(WALES_ACT, version))
    audited = clean_air(sources, receipts[CLEAN_AIR])
    args.output.mkdir(parents=True, exist_ok=True)
    literal = args.output / "WelshSmokeRepeats.lean"
    literal.write_text(witness_source(audited["literal_substitutions"]), encoding="utf-8")
    cases = OUTPUT / "WelshSmokeControlCases.lean"
    for file in (literal, cases):
        subprocess.run(["lake", "env", "lean", str(file)], check=True)
    result = {"as_of": str(AS_OF), "legislative_sources": receipts, "appointments": transitions(sources, receipts),
              "amendment": amending_text(sources, receipts), **audited,
              "proofs": {p.name: digest(p) for p in (literal, cases)},
              "model_sha256": digest(Path("UKLaw/Legislation/WelshSmokeControl.lean"))}
    result = json.loads(json.dumps(result))
    require(expected is None or expected == result, "The Welsh smoke-control receipt differs")
    json_file(args.output / "welsh-smoke-control-sources.json", result)
    print("Verified three repeated articles in the two commenced Clean Air Act provisions")


if __name__ == "__main__":
    main()
