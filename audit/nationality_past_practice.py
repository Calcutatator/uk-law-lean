"""Verify the remedial periods and the UK birth route against official sources."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from xml.etree import ElementTree as ET

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ACT, BNA = "ukpga/2023/27", "ukpga/1981/61"
ORDER = "uksi/1982/933"
COURT = "https://caselaw.nationalarchives.gov.uk/ewca/civ/2024/240/data.xml"
AKN = "{http://docs.oasis-open.org/legaldocml/ns/akn/3.0}"
OUTPUT = Path("results/2026-12-11/primary-2023")
ROOT = WORK / "2023"
MODEL = Path("UKLaw/Legislation/NationalityPastPractice.lean")
PLACES = {
    "greatBritainOrNorthernIreland": "Great Britain and Northern Ireland",
    "guernsey": "the Bailiwick of Guernsey",
    "jersey": "the Bailiwick of Jersey",
    "isleOfMan": "the Isle of Man",
}


def roehrig(path):
    root = ET.parse(path).getroot()
    neutral = text(next(root.iter(AKN + "neutralCitation")))
    decision_dates = {n.get("date") for n in root.iter(AKN + "FRBRdate") if n.get("name") == "judgment"}
    require(neutral == "[2024] EWCA Civ 240" and decision_dates == {"2024-03-12"},
            "The Roehrig Court of Appeal identifier or date differs")
    paragraphs = [text(n) for n in root.iter(AKN + "p")]
    findings, = (value for value in paragraphs if value.startswith("The facts are uncontroversial."))
    birth = re.search(r"appellant was born in the United Kingdom .*?on (\d{1,2} \w+ \d{4})", findings)
    require(birth is not None and "French national" in findings and "worker" in findings
            and any("I would dismiss this appeal" in p for p in paragraphs), "The recorded appeal facts or disposition differ")
    birthday, = printed_date(birth[1])
    return {"url": COURT, "sha256": digest(path), "citation": neutral, "decided": "2024-03-12", "birth_in_uk": birthday,
            "facts": findings, "disposition": "appeal dismissed"}


def verify(output, manifest, directory):
    sources = OfficialSources(CACHE / "official", offline=True)
    original = sources.document(ACT, "enacted")
    current = sources.document(ACT, str(AS_OF))
    minimum_terms = {
        "section/1/1": ("In the British Nationality Act 1981, after section 50A insert",),
        "section/1/2": ("treated as always having had effect",),
        "section/2/1": ("England and Wales, Scotland, Northern Ireland, the Channel Islands, the Isle of Man",),
        "section/2/2": ("British Nationality (Regularisation of Past Practice) Act 2023",),
    }
    terms = checked(original, ACT, minimum_terms)
    require(terms == checked(current, ACT, minimum_terms)
            and source_words(original, ACT).keys() == terms.keys(), "The 2023 Act's operative text changed")
    assent = read_assent(original)["day"]
    effects = complete_changes(sources, manifest["acts"][ACT]["effects"])
    require(len(effects) == 2 and {r["affected_label"] for r in effects} == {"s. 1", "s. 2"}
            and all(r["type"] == "coming into force" and [stage["day"] for stage in r["stages"]] == [assent]
                    for r in effects), "The Act no longer shows the default assent day for both sections")

    enacted_insertion, = (text(n) for n in original.root.iter(LEG + "BlockAmendment"))
    dated_insertion, = (text(n) for n in current.root.iter(LEG + "BlockAmendment"))
    require(dated_insertion == enacted_insertion, "The 2023 source editions differ in the inserted text")
    insertion = sources.document(f"{BNA}/section/50B", str(AS_OF))
    words = checked(insertion, BNA, {
        "section/50B/1": ("exercising a freedom of movement right", "for the purposes of this Act",
                          "restriction on the period for which they may remain in the United Kingdom"),
        "section/50B/2": ("section 2(1) or (2) of the European Communities Act 1972",
                          "a purpose mentioned in section 2(2)(a) or (b)",
                          "a right to reside in any of the Islands", "corresponds to or is similar to"),
    })
    require(all(line in enacted_insertion for line in words.values()), "The receiving section does not match the inserted text")
    ranges = {}
    for place, description in PLACES.items():
        bounds = re.search(rf"right to reside in {description}, the period beginning with (.+?) and ending with ([^;.]+)",
                           words["section/50B/2"])
        require(bounds is not None, f"The remedial period for {description} changed")
        first, = printed_date(bounds[1])
        last, = printed_date(bounds[2])
        ranges[place] = [first, last]

    birth = sources.document(f"{BNA}/section/1", str(AS_OF))
    birth_terms = checked(birth, BNA, {
        "section/1/1": ("born in the United Kingdom after commencement", "at the time of the birth his father or mother"),
        "section/1/1/a": ("a British citizen",),
        "section/1/1/b": ("settled in the United Kingdom or that territory",),
    })
    settlement = sources.document(f"{BNA}/section/50", str(AS_OF))
    settlement_terms = checked(settlement, BNA, {
        "section/50/2": ("Subject to subsection (3)", "ordinarily resident", "without being subject under the immigration laws"),
        "section/50/3": ("Subject to subsection (4)",),
        "section/50/3/a": ("as having been settled in the United Kingdom", "exemption under section 8(3) or (4)(b) or (c)"),
        "section/50/4": ("purposes of section 1(1)", "immunity from jurisdiction"),
        "section/50/4/a": ("exemption under section 8(3)",),
        "section/50/4/b": ("immediately before he became entitled to that exemption he was settled",),
        "section/50/4/c": ("ordinarily resident in the United Kingdom", "to the time of the birth"),
    })
    order = sources.document(ORDER, "made")
    order_terms = checked(order, ORDER, {"article/2": ("except sections 49 and 53", "come into force on 1st January 1983")})
    birth_start, = printed_date(order_terms["article/2"])
    judgment = roehrig(directory / "roehrig-2024.xml")
    output.mkdir(parents=True, exist_ok=True)
    proof = output / "Nationality.lean"
    d = day_term
    bounds = " ∧\n    ".join(f"remedialPeriod .{p} = ({d(first)}, {d(last)})" for p, (first, last) in ranges.items())
    proof.write_text(f"""import UKLaw.Legislation.NationalityPastPractice
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw UKLaw.NationalityPastPractice UKLaw.Interpretation.PrimaryCommencement

example : nationalityActStart = {d(birth_start)} ∧
    regularisationAssent = {d(assent)} ∧
    readTiming .parliamentAct {d(assent)} .commencement .statutoryDefault = .dated .commencement regularisationAssent ∧
    {bounds} := by decide +kernel

example : compare (remedialPeriod .greatBritainOrNorthernIreland).2 {d(judgment['birth_in_uk'])} = .lt ∧
    disregardsRestriction {d(judgment['decided'])} {d(judgment['birth_in_uk'])}
      ⟨.greatBritainOrNorthernIreland, .enactmentOperatingForEuropeanCommunitiesActPurpose, .established⟩ =
        .ruledOut := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"as_of": str(AS_OF), "act": {"original": reference(original), "dated": reference(current), "assent": assent,
                                      "terms": terms, "commencement_effects": effects},
            "inserted_section": {"source": reference(insertion), "terms": words, "periods": ranges},
            "birth_route": {"source": reference(birth), "terms": birth_terms, "start": birth_start, "order": reference(order)},
            "settlement": {"source": reference(settlement), "terms": settlement_terms}, "roehrig": judgment,
            "model_sha256": digest(MODEL), "proof_sha256": digest(proof), "parser_sha256": digest(Path(__file__))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=ROOT / "sources.json")
    parser.add_argument("--sources", type=Path, default=ROOT / "nationality")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(args.output, json.loads(args.capture.read_bytes()), args.sources)
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The nationality source replay differs")
    json_file(args.output / "nationality-sources.json", receipt)


if __name__ == "__main__":
    main()
