"""Reproduce the controls and verified publication discrepancies in Lean."""

import argparse
import json
from pathlib import Path
import re

from .clml import plain, read_document
from .references import Titles
from .scan import extract_citations
from .sources import CACHE, LEG, SNAPSHOT, OfficialSources


def lean_value(value):
    if isinstance(value, list):
        return "[" + ", ".join(lean_value(item) for item in value) + "]"
    return json.dumps(value, ensure_ascii=False)


def capture_refs(sources, item, version, date, sources_of_interest):
    doc = read_document(sources.document(item, version), date)
    citations = extract_citations(item, doc.passages, Titles([]), doc)
    return sorted({c.target for c in citations if c.source in sources_of_interest and c.target}), doc.targets


def occurrence(capture, pattern: str) -> str:
    matches = {
        part
        for node in capture.root.iter(f"{LEG}Text")
        for part in re.findall(pattern, plain("".join(node.itertext())))
    }
    if len(matches) != 1:
        raise ValueError(f"{capture.url}: expected one value for {pattern}, got {matches!r}")
    return next(iter(matches))


def proof(name, statement, definitions):
    bindings = []
    for key, value in definitions.items():
        lean_type = "List String" if isinstance(value, list) else "String"
        bindings.append(f"def {key} : {lean_type} := {lean_value(value)}")
    bindings.append(f"theorem {name} : {statement} := by decide")
    bindings.append(f"#print axioms {name}")
    return "\n".join(bindings)


def controls(sources):
    proofs = []
    distance = "uksi/2021/770"
    cited, inventory = capture_refs(sources, distance, "made", "2021-06-30", {f"{distance}/regulation/7"})
    proofs.append(proof(
        "distanceSellingMissingRegulation9",
        f'missingTargets distanceInventory distanceCitations = ["{distance}/regulation/9"]',
        {"distanceInventory": sorted(key for key in inventory if key.count("/") == 4),
         "distanceCitations": cited},
    ))

    dryers = "uksi/2026/318"
    source_ids = {f"{dryers}/regulation/2/2/b", f"{dryers}/regulation/2/3/b"}
    cited, inventory = capture_refs(sources, dryers, "made", "2026-03-31", source_ids)
    fixed, _ = capture_refs(sources, dryers, "2026-07-27", "2026-07-27", source_ids)
    parent = f"{dryers}/regulation/16/4"
    proofs.append(proof(
        "tumbleDryerMissingSubparagraphs",
        f'missingTargets dryerInventory dryerCitations = ["{parent}/a", "{parent}/c"]',
        {"dryerInventory": sorted(key for key in inventory if key.startswith(parent)),
         "dryerCitations": [key for key in cited if key.startswith(parent + "/")]},
    ))
    proofs.append(proof(
        "tumbleDryerReplacementTargets",
        f'dryerCorrected = ["{dryers}/regulation/12", "{dryers}/regulation/13", "{dryers}/regulation/14"]',
        {"dryerCorrected": fixed},
    ))

    retaining = sources.document("uksi/1948/1/regulation/1", str(SNAPSHOT))
    redirect = sources.document("ukpga/1978/30/section/25", str(SNAPSHOT))
    retained_name = occurrence(retaining, r"(Interpretation Act, 1889)\b")
    redirected_name = occurrence(redirect, r"(Interpretation Act 1889)\b.*?shall be construed as referring to this Act")
    proofs.append(proof(
        "interpretationActRedirect",
        'readThrough retainedCitations repealedAct "Interpretation Act 1978" = ["Interpretation Act 1978"]',
        {"retainedCitations": [retained_name.replace(",", "")], "repealedAct": redirected_name},
    ))
    return proofs


def corrections(sources):
    proofs = []
    examples = [
        ("Energy", "ukpga/2023/52/section/232",
         r"communal heat network. has the meaning given by section (\d+\(2\))", "217(2)", "216(2)"),
        ("LevellingUp", "ukpga/2023/55/section/188",
         r"section 188 of the (Levelling-up and Regeneration (?:Bill|Act 2023)) comes into force",
         "Levelling-up and Regeneration Bill", "Levelling-up and Regeneration Act 2023"),
    ]
    for name, item, pattern, old, new in examples:
        revised = occurrence(sources.document(item, str(SNAPSHOT)), pattern)
        corrected = occurrence(sources.document(item, "enacted"), pattern)
        proofs.append(proof(
            name + "RevisedTextDiffersFromCorrectedEnactment",
            f"{name}Revised = {lean_value(old)} ∧ {name}Corrected = {lean_value(new)}"
            f" ∧ differs {name}Revised {name}Corrected = true",
            {name + "Revised": revised, name + "Corrected": corrected},
        ))

    def paragraph_labels(version):
        capture = sources.document("ukpga/2023/52/section/248", version)
        end_of = occurrence(capture, r"omit the .or. at the end of paragraph \(([a-z])\)")
        insert_after = occurrence(capture, r"after paragraph \(([a-z])\) insert")
        inserted = capture.root.findtext(f".//*[@id='section-248-7-b']//{LEG}BlockAmendment//{LEG}Pnumber")
        if not inserted:
            raise ValueError(f"{capture.url}: missing the inserted paragraph number")
        return [end_of, insert_after, inserted]

    proofs.append(proof(
        "EnergyParagraphRenumberingNotAppliedInRevisedText",
        'energyRevisedLabels = ["i", "j", "k"] ∧ energyCorrectedLabels = ["j", "k", "l"]',
        {"energyRevisedLabels": paragraph_labels(str(SNAPSHOT)), "energyCorrectedLabels": paragraph_labels("enacted")},
    ))

    target = "ukpga/2003/1/section/41V"
    recipient = sources.document("ukpga/2003/1/section/41X", str(SNAPSHOT))
    correct = sources.document("ukpga/2025/8/section/38", "enacted")
    actual_id = occurrence(recipient, r"section (41[WV])\(7\)")
    corrected_id = occurrence(correct, r"section (41W)\(7\)")
    inventory = sorted(read_document(sources.document(target, str(SNAPSHOT)), str(SNAPSHOT)).targets)
    proofs.append(proof(
        "itepaConsolidationCitesMissingSubsection",
        f'missingTargets itepaInventory itepaReferences = ["{target}/7"] ∧ itepaCorrected = "41W"',
        {"itepaInventory": inventory,
         "itepaReferences": [f"ukpga/2003/1/section/{actual_id}/7"],
         "itepaCorrected": corrected_id},
    ))
    return proofs


def sentencing_reference_evidence(sources):
    act = "ukpga/2020/17"
    capture = sources.document(act, str(SNAPSHOT))
    doc = read_document(capture, str(SNAPSHOT))
    references = sorted({
        citation.target
        for citation in extract_citations(act, doc.passages, Titles([]), doc)
        if citation.source == f"{act}/section/317/4" and citation.target
    })
    omissions = sorted(
        path for path, versions in doc.targets.items()
        if path.startswith((f"{act}/section/313/", f"{act}/section/314/"))
        and {version.status for version in versions} == {"omitted"}
    )
    expected = [f"{act}/section/313/3/b"]
    alternatives = [f"{act}/section/{section}/3A/a" for section in (313, 314)]
    return proof(
        "sentencingDefinitionRetainsOmittedAlternative",
        f"omittedTargets sentencingOmissions sentencingReferences = {lean_value(expected)} ∧ "
        f"missingTargets sentencingReferences {lean_value(alternatives)} = []",
        {"sentencingOmissions": omissions, "sentencingReferences": references},
    )


def finance_reference_evidence(sources):
    act = "ukpga/2023/30"
    capture = sources.document(act, str(SNAPSHOT))
    doc = read_document(capture, str(SNAPSHOT))
    omitted_section = f"{act}/section/220/2"
    omitted_ratio = f"{act}/section/201/4"
    checks = [
        ("financeElectionReferences", f"{act}/section/214/4/b", omitted_section),
        ("financeCalculationReferences", f"{act}/section/220/1", omitted_section),
        ("financeRatioReferences", f"{act}/section/225/3/b", omitted_ratio),
    ]
    citations = list(extract_citations(act, doc.passages, Titles([]), doc))
    definitions = {"financeOmissions": [
        path for path in (omitted_section, omitted_ratio)
        if {p.status for p in doc.targets.get(path, ())} == {"omitted"}
    ]}
    statements = []
    for name, source, expected in checks:
        definitions[name] = sorted({c.target for c in citations if c.source == source and c.target})
        statements.append(f"omittedTargets financeOmissions {name} = {lean_value([expected])}")
    return proof(
        "financeProvisionsCiteOmittedSubsections",
        " ∧ ".join(statements),
        definitions,
    )


def other_omissions(sources):
    examples = [
        ("energyAviationDefinitionCitesOmittedProvision", "ukpga/2023/52/section/158",
         "ukpga/2023/52/section/158/6", "present",
         "uksi/2007/3072", "Renewable Transport Fuel Obligations Order 2007",
         ["uksi/2007/3072/article/3/1B"], ["uksi/2007/3072/article/3/1B"]),
        ("prospectiveWelshEducationCitationsPointBelowOmissions", "ukpga/2025/10/schedule/1",
         "ukpga/2025/10/schedule/1/paragraph/15/1/f", "prospective", "ukpga/2000/21", "Learning and Skills Act 2000",
         [f"ukpga/2000/21/section/{section}" for section in (31, 32)],
         [f"ukpga/2000/21/section/{section}/1/{paragraph}" for section in (31, 32) for paragraph in ("a", "b")]),
    ]
    proofs = []
    for name, source, provision, status, target_act, title, parents, expected in examples:
        source_doc = read_document(sources.document(source, str(SNAPSHOT)), str(SNAPSHOT), include_prospective=True)
        target_doc = read_document(sources.document(target_act, str(SNAPSHOT)), str(SNAPSHOT))
        titles = Titles([(target_act, title)])
        references = sorted({
            citation.target
            for citation in extract_citations(source_doc.act, source_doc.passages, titles, source_doc)
            if citation.source == provision and citation.target
        })
        omissions = [
            parent for parent in parents
            if {version.status for version in target_doc.targets.get(parent, ())} == {"omitted"}
        ]
        statuses = sorted({version.status for version in source_doc.targets[provision]})
        proofs.append(proof(
            name,
            f"citationsUnderOmissions {name}Omissions {name}References = {lean_value(expected)} ∧ "
            f"{name}SourceStatus = {lean_value([status])}",
            {name + "Omissions": omissions, name + "References": references, name + "SourceStatus": statuses},
        ))
    return proofs


def generate(sources):
    proofs = controls(sources) + corrections(sources) + [
        sentencing_reference_evidence(sources), finance_reference_evidence(sources),
    ] + other_omissions(sources)
    rules = Path(__file__).with_name("Rules.lean").read_text(encoding="utf-8")
    provenance = "\n".join(f"-- {url}\n-- SHA-256 {digest}" for url, digest in sorted(sources.used.items()))
    attribution = "-- Contains public sector information licensed under the Open Government Licence v3.0."
    return "\n\n".join([attribution, provenance, rules.rstrip(), *proofs]) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--offline", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(args.cache / "official", offline=args.offline)
    print(generate(sources), end="")


if __name__ == "__main__":
    main()
