"""Check the duplicate printed paragraph label in Energy Act 2023 section 334."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import overlapping, pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, TNA, OfficialSources, identifier

ACT = "ukpga/2023/52"
SECTION = f"{ACT}/section/334"
OUTPUT = Path("results/2026-12-11/primary-2023")
PRINTS = WORK / "2023/energy"
PRINTED_ACT = "ukpga_20230052_en.pdf"
CORRECTION = "ukpgacs_20230052_en_001.pdf"
PDF_PAGE = 316


def duplicate_paragraphs(capture):
    subsection, = (node for node in capture.root.iter(LEG + "P2") if node.get("id") == "section-334-3")
    entries = []
    for node in subsection.iter(LEG + "P3"):
        if node.findtext(LEG + "Pnumber") != "f":
            continue
        words, = node.iter(LEG + "Text")
        target, = node.iter(LEG + "InternalLink")
        label = text(words)
        match = re.fullmatch(r"section (160|202);", label)
        require(match is not None, f"Unexpected wording of the duplicated label at {capture.url}")
        require(identifier(target.attrib["IdURI"]) == f"{ACT}/section/{match[1]}" and node.get("shortId") == "section-334-3-f",
                f"The link or repeated address differs at {capture.url}")
        entries.append({"label": "f", "target_section": int(match[1]), "path": identifier(node.attrib["IdURI"])})
    require([entry["target_section"] for entry in entries] == [160, 202]
            and len({entry["path"] for entry in entries}) == 2, f"Expected two separately indexed (f) clauses at {capture.url}")
    return entries


def verify_print(prints):
    receipts = {}
    for name, page in ((PRINTED_ACT, PDF_PAGE), (CORRECTION, 1)):
        path = prints / name
        with path.open("rb") as file:
            require(file.read(5) == b"%PDF-", f"Expected a King's Printer PDF at {path}")
        content = subprocess.check_output(["pdftotext", "-f", str(page), "-l", str(page), "-layout", str(path), "-"], text=True)
        if name == PRINTED_ACT:
            require(re.search(r"^\s*\(f\)\s+section 160;\s*\n\s*\(f\)\s+section 202;", content, re.MULTILINE),
                    "The original print does not reproduce the two consecutive (f) paragraphs")
        else:
            require(re.findall(r"^\s*Section (\d+)\s*$", content, re.MULTILINE) == ["232", "248"],
                    "The correction slip concerns different sections")
        receipts[name] = {"url": f"{TNA}/{ACT}/pdfs/{name}", "sha256": digest(path), "page": page}
    return receipts


def verify(capture, prints, output):
    sources = OfficialSources(CACHE / "official", offline=True)
    inventory = json.loads(capture.read_bytes())
    require(inventory["audit_date"] == str(AS_OF), "The Energy Act receipt uses a different audit day")
    act = inventory["acts"][ACT]
    original, revised = (pinned(sources, act[version]) for version in ("original", "dated"))
    duplicate = duplicate_paragraphs(original)
    require(duplicate == duplicate_paragraphs(revised), "The revised edition's duplicate numbering differs")
    terms = {"section/334/2": ("come into force on the day on which this Act is passed",),
             "section/334/2/p": ("this Part.",),
             "section/334/3": ("at the end of the period of 2 months beginning with the day on which this Act is passed",)}
    timing = checked(original, ACT, terms)
    require(timing == checked(revised, ACT, terms), "The commencement wording differs in the revised edition")
    assent = read_assent(original)["day"]
    records = complete_changes(sources, act["effects"])
    require(not any(row["type"] != "coming into force" and
                    any(ref["path"] and overlapping(SECTION, ref["path"]) for ref in row["affected_refs"])
                    for row in records), "A later substantive change to section 334 needs review")
    recorded = {row["affected_label"]: (row["affecting_label"], tuple(stage["day"] for stage in row["stages"]))
                for row in records if row["type"] == "coming into force" and row["affecting_act"] == ACT
                and row["affected_label"] in {"s. 334", "s. 160", "s. 202"}}
    require(recorded == {"s. 334": ("s. 334(2)(p)", (assent,)), "s. 160": ("s. 334(3)(f)", ("2023-12-26",)),
                         "s. 202": ("s. 334(3)", ("2023-12-26",))}, "The recorded commencement dates differ")
    originals = verify_print(prints)
    output.mkdir(parents=True, exist_ok=True)
    proof = output / "EnergyCommencement.lean"
    pairs = ", ".join(f'(\"{r["label"]}\", {r["target_section"]})' for r in duplicate)
    proof.write_text(f"""import UKLaw.Interpretation.PrimaryCommencement

open UKLaw.Interpretation.PrimaryCommencement

private def printedParagraphs : List (String × Nat) := [{pairs}]

example : (printedParagraphs.filter (fun row => row.1 == "f")).map Prod.snd = [160, 202] := by decide +kernel

example : readTiming .parliamentAct {day_term(assent)} .commencement (.daysFromAssent 0) =
      .dated .commencement {day_term(recorded['s. 334'][1][0])} ∧
    readTiming .parliamentAct {day_term(assent)} .commencement (.monthsFromAssent 2) =
      .dated .commencement {day_term(recorded['s. 160'][1][0])} := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": str(AS_OF), "act": act, "print_sources": originals, "duplicate_paragraphs": duplicate,
               "timing_passages": timing, "assent": assent, "recorded_commencements": recorded, "proof_sha256": digest(proof)}
    receipt = json.loads(json.dumps(receipt))
    json_file(output / "energy-commencement-sources.json", receipt)
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--prints", type=Path, default=PRINTS)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(args.capture, args.prints, args.output)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The Energy Act evidence replay differs")
    print("Verified the duplicate (f) label in the original print and both XML editions")


if __name__ == "__main__":
    main()
