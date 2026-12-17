"""Verify two original 2016 XML assent dates against independent records."""

import argparse
import json
import re
import subprocess
from datetime import date, datetime
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .judgment_sources import VisibleHTML
from .northern_ireland_2022_assent import published_dates
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, clause_rules, read_assent
from .primary_lifecycle import legal_defaults
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

OUTPUT = Path("results/2026-12-11/primary-2016")
INPUTS = CACHE / "primary-cohorts" / "2016" / "assent"
ORIGINALS = OUTPUT / "primary-sources.json"
MODEL = Path("UKLaw/Interpretation/PrimaryCommencement.lean")
PROOF = "NorthernIrelandAssent.lean"
DEPARTMENTS, BUDGET, APPOINTMENT, REPEAL = "nia/2016/5", "nia/2016/30", "nisr/2016/89", "nia/2020/6"
ASSEMBLY = "https://www.niassembly.gov.uk/assembly-business/legislation/"
RECORDS = {
    DEPARTMENTS: ("departments.html", ASSEMBLY + "2011-2016-mandate/primary-legislation-current-bills/departments-bill/"),
    BUDGET: ("budget.html", ASSEMBLY + "2016-2017-mandate/primary-legislation---current-bills/budget-no.-2-bill/"),
}
PRINT_PAGE = 5


def independent_assent(item, directory):
    filename, url = RECORDS[item]
    html = (directory / filename).read_text(encoding="utf-8")
    evidence = []
    for row in re.findall(r"<tr\b[^>]*>.*?</tr>", html, re.IGNORECASE | re.DOTALL):
        links = {identifier(link) for link in re.findall(r'href="(https?://www\.legislation\.gov\.uk/[^"]+)"', row)}
        if not any(link == item or link.startswith(item + "/") for link in links):
            continue
        parser = VisibleHTML()
        parser.feed(row)
        words = plain(" ".join(parser.content))
        if "Royal Assent" in words:
            evidence.append(words)
    row, = evidence
    stated = re.match(r"Royal Assent (\d{1,2} [A-Za-z]+ \d{4})\b", row)
    require(stated is not None, f"The Assembly's assent date is missing for {item}")
    assembly_day = datetime.strptime(stated[1], "%d %B %Y").date().isoformat()
    print_name = f"nia_2016{int(item.rsplit('/', 1)[-1]):04d}_en.pdf"
    pdf = directory / print_name
    page = subprocess.check_output(["pdftotext", "-layout", "-f", str(PRINT_PAGE), "-l", str(PRINT_PAGE),
                                    str(pdf), "-"], text=True, stderr=subprocess.PIPE)
    print_day, = {day for bracket in re.findall(r"\[[^\]\n]+\]", page) for day in printed_date(bracket)}
    require(assembly_day == print_day, f"The Assembly and printed assent dates differ for {item}")
    return {"url": url, "file": filename, "sha256": digest(directory / filename), "day": assembly_day, "row": row}, {
        "url": f"{TNA}/{item}/pdfs/{print_name}", "file": print_name, "sha256": digest(pdf),
        "page": PRINT_PAGE, "day": print_day,
    }


def check_assent(sources, item, capture, directory):
    original = pinned(sources, capture)
    dated = sources.document(item, str(AS_OF))
    metadata, printed = published_dates(original)
    assembly, print_record = independent_assent(item, directory)
    require(printed == assembly["day"] and metadata != printed, f"The original XML discrepancy differs at {item}")
    dated_metadata = dated.root.find(f"{META}Metadata/{META}PrimaryMetadata/{META}EnactmentDate")
    require(dated_metadata is not None and dated_metadata.attrib.get("Date") == printed,
            f"The dated XML assent field changed at {item}")
    return {"original": capture, "dated": reference(dated), "metadata_day": metadata, "dated_metadata_day": printed,
            "assembly_assent": assembly, "print_assent": print_record}, original, dated


def verify(capture, directory):
    manifest = json.loads(capture.read_bytes())
    require(manifest["year"] == 2016 and manifest["audit_date"] == str(AS_OF), "Expected the reviewed 2016 snapshot")
    sources = OfficialSources(CACHE / "official", offline=True)
    default_clause, default_url = legal_defaults(sources)["northernIrelandAct"]
    results = {item: check_assent(sources, item, manifest["acts"][item]["original"], directory)
               for item in (DEPARTMENTS, BUDGET)}
    department, department_original, department_dated = results[DEPARTMENTS]
    budget, budget_original, budget_dated = results[BUDGET]
    department_words = checked(department_original, DEPARTMENTS, {
        "section/3/2": ("Sections 1 and 2 and Schedules 1 and 2", "acting jointly, may by order appoint"),
    })
    require(department_words == checked(department_dated, DEPARTMENTS, {
        "section/3/2": ("Sections 1 and 2 and Schedules 1 and 2",),
    }), "The departments appointment clause changed")
    order = sources.document(APPOINTMENT, "made")
    preamble, acts = enabling_sources(order)
    require(acts == [DEPARTMENTS] and "section 3(2)" in preamble and "acting jointly" in preamble,
            "The departments appointment authority differs")
    appointment = checked(order, APPOINTMENT, {
        "article/2": ("sections 1 and 2", "Schedules 1 and 2"),
    })
    appointed, = printed_date(appointment["article/2"])
    department.update(appointment={**reference(order), "clauses": appointment, "day": appointed},
                      commencement_clause=department_words)
    repealing = sources.document(REPEAL, "enacted")
    repeal_wording = checked(repealing, REPEAL, {
        "section/7": ("Schedule 5 are repealed to the extent specified",),
        "schedule/5": ("The Budget (No. 2) Act (Northern Ireland) 2016 (c. 30) The whole Act.",),
    })
    for act, item in ((budget_original, BUDGET), (repealing, REPEAL)):
        require(not any(rule.role == "commencement" for parts in source_words(act, item).values()
                        for rule in clause_rules(" ".join(parts), "")), f"Review the default start of {item}")
    repeal_day = read_assent(repealing)["day"]
    end = date.fromisoformat(repeal_day)
    require(any(f"Act repealed ({end.day}.{end.month}.{end.year})" in text(c)
                and any(identifier(k.attrib.get("URI", "")) == REPEAL for k in c.iter(LEG + "Citation"))
                for c in budget_dated.root.iter(LEG + "Commentary")), "The dated budget repeal note differs")
    budget["repeal"] = {**reference(repealing), "clauses": repeal_wording, "day": repeal_day}
    return {"as_of": str(AS_OF), "original_capture_sha256": digest(capture),
            "assents": {DEPARTMENTS: department, BUDGET: budget},
            "default": {"clause": default_clause, "url": default_url}, "official_source_hashes": sources.used}


def proof_receipt(result, proof):
    return {**result, "model_sha256": digest(MODEL), "script_sha256": digest(Path(__file__)),
            "proof": {"file": proof.name, "sha256": digest(proof)}}


def validate_assent_sources(receipt):
    result = verify(ORIGINALS, INPUTS)
    observed = proof_receipt(result, OUTPUT / PROOF)
    require(json.loads(json.dumps(observed)) == receipt, "The reviewed 2016 assent evidence changed")


def reconciled_assent(owner, original, dated, assessment):
    require(owner in RECORDS and reference(original) == assessment["original"],
            f"The reviewed original assent source differs for {owner}")
    if dated is not None:
        require(reference(dated) == assessment["dated"], f"The reviewed dated assent source differs for {owner}")
    official = assessment["assembly_assent"]["day"]
    require(published_dates(original) == (assessment["metadata_day"], official)
            and assessment["metadata_day"] != official and assessment["dated_metadata_day"] == official
            and assessment["print_assent"]["day"] == official, f"The assent evidence does not reconcile {owner}")
    return {"day": official, "printed_dates": (official,), "metadata_day": assessment["metadata_day"],
            "basis": "assemblyAssentRecordAndOriginalPrint"}


def proof_source(result):
    departments, budget = (result["assents"][item] for item in (DEPARTMENTS, BUDGET))
    dates = [(a["assembly_assent"]["day"], a["metadata_day"]) for a in (departments, budget)]
    lines = ["import UKLaw.Interpretation.PrimaryCommencement", "", "open Std.Time",
             "open UKLaw.Interpretation.PrimaryCommencement", ""]
    for item, (assent, wrong) in zip((DEPARTMENTS, BUDGET), dates, strict=True):
        lines += [
            f"-- {item}, Interpretation Act (Northern Ireland) 1954 sections 13–14.",
            f"example : readTiming .northernIrelandAct {day_term(assent)} .commencement .statutoryDefault =",
            f"      .dated .commencement {day_term(assent)} ∧",
            f"    compare ({day_term(wrong)} : PlainDate) {day_term(assent)} = .lt := by decide +kernel", "",
        ]
    lines += [
        "-- Departments Act section 3(2) and S.R. 2016/89 article 2.",
        f"example : readTiming .northernIrelandAct {day_term(dates[0][0])} .commencement .byAppointment =",
        "      .delegatedAppointment ∧",
        f"    compare ({day_term(dates[0][0])} : PlainDate) {day_term(departments['appointment']['day'])} = .lt := by decide +kernel",
        "", "-- Budget (No. 3) Act (Northern Ireland) 2020, section 7 and Schedule 5.",
        f"example : compare ({day_term(dates[1][0])} : PlainDate) {day_term(budget['repeal']['day'])} = .lt := by decide +kernel",
        "",
    ]
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=ORIGINALS)
    parser.add_argument("--inputs", type=Path, default=INPUTS)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(args.capture, args.inputs)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / PROOF
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = json.loads(json.dumps(proof_receipt(result, proof)))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The 2016 assent review differs")
    json_file(args.output / "assent-sources.json", receipt)
    print("Verified two original assent discrepancies, the departments appointment and the budget repeal")


if __name__ == "__main__":
    main()
