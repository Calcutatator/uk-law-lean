"""Reconcile two Northern Ireland assent metadata fields with the Assembly record."""

import argparse
import json
import re
import subprocess
from datetime import date, datetime, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .judgment_sources import VisibleHTML
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

OUTPUT = Path("results/2026-12-11/primary-2022")
FILES = WORK / "2022/assent"
ASSEMBLY_URL = "https://www.niassembly.gov.uk/assembly-business/legislation/2017-2022-mandate/2017---2022-mandate-acts/"
ASSEMBLY_HTML = "assembly-mandate-acts.html"
PRINT_PAGE = 5
BILLS = {
    "nia/2022/28": ("Support for Mortgage Interest etc (Security for Loans) Bill",
                    "This Act comes into force on the day after the day on which it receives Royal Assent."),
    "nia/2022/29": ("General Teaching Council (Directions) Bill",
                    "This Act comes into operation on the day after receiving Royal Assent."),
}


def published_dates(capture):
    declared = capture.root.find(f"{META}Metadata/{META}PrimaryMetadata/{META}EnactmentDate")
    prelims = capture.root.find(f"{LEG}Primary/{LEG}PrimaryPrelims/{LEG}DateOfEnactment")
    require(declared is not None and prelims is not None, f"Missing published date fields at {capture.url}")
    day, = printed_date(text(prelims))
    return date.fromisoformat(declared.attrib["Date"]).isoformat(), day


def assembly_dates(html):
    rows = {}
    for row in re.findall(r"<tr\b[^>]*>.*?</tr>", html, re.IGNORECASE | re.DOTALL):
        parser = VisibleHTML()
        parser.feed(row)
        contents = plain(" ".join(parser.content))
        for item, (bill, _) in BILLS.items():
            if bill not in contents:
                continue
            links = {"/".join(identifier(value).split("/")[:3]) for value in re.findall(r'href="([^"]+)"', row)
                     if value.startswith(TNA + "/")}
            require(item not in rows and item in links and "royal assent received" in contents.casefold(),
                    f"The Assembly's assent record differs for {item}")
            stated = re.search(r"\bCompleted (\d{1,2} [A-Za-z]+ \d{4})\b", contents)
            require(stated is not None, f"The Assembly's assent date is missing for {item}")
            day = datetime.strptime(stated[1], "%d %B %Y").date().isoformat()
            rows[item] = {"day": day, "row": contents}
    require(rows.keys() == BILLS.keys(), "Missing Acts in the Assembly's assent record")
    return rows


def independent_assent_evidence(directory):
    html = directory / ASSEMBLY_HTML
    official = assembly_dates(html.read_text(encoding="utf-8"))
    originals = {}
    for item in BILLS:
        pdf_name = f"nia_2022{int(item.rsplit('/', 1)[-1]):04d}_en.pdf"
        pdf = directory / pdf_name
        content = subprocess.check_output(["pdftotext", "-layout", "-f", str(PRINT_PAGE), "-l", str(PRINT_PAGE), str(pdf), "-"],
                                          text=True, stderr=subprocess.PIPE)
        day, = {value for bracket in re.findall(r"\[[^\]\n]+\]", content) for value in printed_date(bracket)}
        originals[item] = {"day": day, "url": f"{TNA}/{item}/pdfs/{pdf_name}",
                           "file": pdf_name, "page": PRINT_PAGE, "sha256": digest(pdf)}
    return {"url": ASSEMBLY_URL, "file": ASSEMBLY_HTML, "sha256": digest(html)}, official, originals


def validate_assent_sources(receipt, directory=FILES):
    assembly, official, originals = independent_assent_evidence(directory)
    require(receipt["assembly"] == assembly and receipt["assents"].keys() == BILLS.keys(),
            "The reviewed Assembly capture or its Acts differ")
    for item, assessment in receipt["assents"].items():
        require(assessment["assembly_assent"] == official[item] and assessment["print_assent"] == originals[item],
                f"The independent assent evidence changed for {item}")


def reconciled_assent(owner, original, dated, assessment):
    """Use a reviewed assent date only with the same independent and published evidence."""
    require(owner in BILLS and dated is not None, f"The assent review does not cover {owner}")
    require(assessment["original"] == reference(original) and assessment["dated"] == reference(dated),
            f"The Northern Ireland assent review has different source editions for {owner}")
    official = assessment["assembly_assent"]["day"]
    require(published_dates(original) == published_dates(dated) == (assessment["metadata_day"], official)
            and assessment["print_assent"]["day"] == official and assessment["metadata_day"] != official,
            f"The Assembly and printed evidence no longer reconcile {owner}")
    return {"day": official, "printed_dates": (official,), "metadata_day": assessment["metadata_day"],
            "basis": "assemblyAssentRecordAndOriginalPrint"}


def review(capture, directory, output):
    manifest = json.loads(capture.read_bytes())
    require(manifest["audit_date"] == str(AS_OF), "The assent review uses a different audit day")
    sources = OfficialSources(CACHE / "official", offline=True)
    assembly, official, originals = independent_assent_evidence(directory)
    findings = {}
    examples = []
    for item, (_, commencement) in BILLS.items():
        act = manifest["acts"][item]
        original, dated = (pinned(sources, act[version]) for version in ("original", "dated"))
        wrong, printed = published_dates(original)
        require(wrong == "2022-06-22" and printed == originals[item]["day"] == "2022-06-06", f"Unexpected published dates for {item}")
        wording = checked(original, item, {"section/2/1": (commencement,)})
        require(wording == checked(dated, item, {"section/2/1": (commencement,)}), f"The commencement wording differs at {item}")
        result = {"original": act["original"], "dated": act["dated"], "metadata_day": wrong,
                  "assembly_assent": official[item], "print_assent": originals[item],
                  "commencement_clause": wording, "effects": act["effects"]}
        assent = reconciled_assent(item, original, dated, result)["day"]
        operative = (date.fromisoformat(assent) + timedelta(days=1)).isoformat()
        data_based_day = (date.fromisoformat(wrong) + timedelta(days=1)).isoformat()
        changes = complete_changes(sources, act["effects"])
        require(len(changes) == 2 and {row["affected_label"] for row in changes} == {"s. 1", "s. 2"}
                and all(row["type"] == "coming into force" and row["affecting_label"] == "s. 2(1)"
                        and row["affecting_act"] == item and [stage["day"] for stage in row["stages"]] == [operative]
                        for row in changes), f"The Act's recorded commencement differs at {item}")
        result.update(commencement_day=operative, day_if_metadata_used=data_based_day)
        findings[item] = result
        examples += [f"-- {item}/section/2/1", f"example : readTiming .northernIrelandAct {day_term(assent)} .commencement (.daysFromAssent 1) =",
                     f"      .dated .commencement {day_term(operative)} ∧",
                     f"    readTiming .northernIrelandAct {day_term(wrong)} .commencement (.daysFromAssent 1) =",
                     f"      .dated .commencement {day_term(data_based_day)} := by decide +kernel", ""]
    output.mkdir(parents=True, exist_ok=True)
    proof = output / "NorthernIrelandAssent.lean"
    proof.write_text("\n".join(["import UKLaw.Interpretation.PrimaryCommencement", "",
                                 "open UKLaw.Interpretation.PrimaryCommencement", "", *examples]), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"as_of": str(AS_OF), "assents": findings, "assembly": assembly, "proof_sha256": digest(proof)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "primary-sources.json")
    parser.add_argument("--inputs", type=Path, default=FILES)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = review(args.capture, args.inputs, args.output)
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The reviewed assent evidence differs")
    json_file(args.output / "assent-sources.json", receipt)
    print(f"Verified Royal Assent and commencement for {len(receipt['assents'])} Acts with conflicting metadata", flush=True)


if __name__ == "__main__":
    main()
