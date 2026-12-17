"""Verify the Northern Ireland 2021–22 aggregate budget authority and supersession."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, Rule, expected_day
from .primary_lifecycle import legal_defaults, read_assent
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ROOT = Path("results/2026-12-11")
OUTPUT = ROOT / "primary-2021"
MODEL = Path("UKLaw/Legislation/NorthernIrelandBudget2021.lean")

ACTS = {
    "budget2021": ("nia/2021/4", {"issueAndAppropriation": "section/4/1",
                                "resourcesExcludingAccruingResources": "section/6/1", "temporaryBorrowing": "section/5/1"}),
    "secondBudget2021": ("nia/2021/5", {"issueAndAppropriation": "section/1/1",
                                      "resourcesExcludingAccruingResources": "section/3/1", "temporaryBorrowing": "section/2/1"}),
    "budget2022": ("nia/2022/6", {"issueAndAppropriation": "section/1/1", "resourcesExcludingAccruingResources": "section/2/1"}),
}


def repeals(source):
    schedule, = (node for node in source.root.iter(LEG + "Schedule") if node.get("id") == "schedule-3")
    rows = [tuple(text(cell) for cell in row) for row in schedule.iter()
            if row.tag.rsplit("}", 1)[-1] == "tr"]
    require(rows[0] == ("Short Title", "Extent of Repeal"), "The repeal table headings differ")
    chapters = []
    for title, extent in rows[1:]:
        match = re.fullmatch(r"The Northern Ireland Budget(?: \(Anticipation and Adjustments\))? Act (\d{4}) \(c\. (\d+)\)", title)
        require(match is not None and extent == "The whole Act.", f"The repeal is not a reviewed whole-Act repeal at {title}")
        chapters.append(list(map(int, match.groups())))
    require(len(chapters) == 4, "Expected four whole-Act repeals")
    return chapters


def gather(sources):
    primary = {year: json.loads((ROOT / f"primary-{year}" / "primary-sources.json").read_bytes())["acts"]
               for year in (2021, 2022)}
    authorities = {}
    source_receipts = {}
    default_clause, default_url = legal_defaults(sources)["northernIrelandAct"]
    for name, (act, purposes) in ACTS.items():
        record = primary[int(act.split("/")[1])][act]
        original = pinned(sources, record["original"])
        dated = pinned(sources, record["dated"]) if record["dated"].get("sha256") else None
        term_paths = {path: () for path in purposes.values()}
        if name != "budget2022":
            borrowing = purposes["temporaryBorrowing"].removesuffix("/1") + "/2"
            term_paths[borrowing] = ("not later than 31 March 2022",)
        if name == "budget2022":
            term_paths.update({
                "section/1/3": ("supersede those made by section 4", "section 1 of the Budget (No. 2)"),
                "section/2/4": ("supersede those made by section 6", "section 3 of the Budget (No. 2)"),
                "section/3/3": ("supersede those set by section 4 of the Budget (No. 2)",),
                "section/5/1": ("on the credit of the sum specified in section 4",),
                "section/4/1": ("year ending 31 March 2023",),
            })
        if name == "secondBudget2021":
            term_paths["section/4/2"] = ("column 3 of Schedule 2",)
            term_paths["section/5"] = ("repealed to the extent specified",)
        terms = checked(original, act, term_paths)
        effects = complete_changes(sources, record["effects"])
        later = None
        historic_paths = set()
        if name == "budget2022":
            omitted = sources.document("ukpga/2023/3", "enacted")
            later = {**reference(omitted), "terms": checked(omitted, "ukpga/2023/3", {
                "section/14": ("Sections 4 to 6", "Schedules 3 and 4", "are omitted"),
            }), "day": read_assent(omitted)["day"]}
            observed = {(row["type"], row["affected_label"], row["affecting_act"], row["affecting_label"],
                         tuple(stage["day"] for stage in row["stages"])) for row in effects if row["type"] != "coming into force"}
            require(observed == {("omitted", label, "ukpga/2023/3", "s. 14", (later["day"],))
                                 for label in ("s. 4-6", "Sch. 3", "Sch. 4")}, "The 2022 budget has other later effects")
            historic_paths = {"section/4/1", "section/5/1"}
        if dated is not None:
            kept = {path: conditions for path, conditions in term_paths.items() if path not in historic_paths}
            require({path: terms[path] for path in kept} == checked(dated, act, kept)
                    and historic_paths.isdisjoint(source_words(dated, act)), f"The dated budget terms differ at {act}")
        day = read_assent(original)["day"]
        require(not any(re.search(r"\bcomes? into (?:force|operation)\b", " ".join(blocks), re.IGNORECASE)
                        for blocks in source_words(original, act).values()), f"Review express commencement at {act}")
        require(expected_day("northernIrelandAct", day, Rule("commencement", "statutoryDefault")) ==
                ("dated", "commencement", day), f"The default commencement lacks an assent day at {act}")
        amounts = {}
        for purpose, path in purposes.items():
            digits, = re.findall(r"£([0-9][0-9,]+)", terms[path])
            amounts[purpose] = (int(path.split("/")[1]), int(digits.replace(",", "")))
        authorities[name] = amounts
        source_receipts[name] = {**{k: record[k] for k in ("original", "dated", "effects")},
                                 "assent": day, "terms": terms, "recorded_effects": len(effects)}
        if later is not None:
            source_receipts[name]["later_omissions"] = later
        if name == "secondBudget2021":
            require(dated is None and not effects, "The original-only budget now has current text or later effects to review")
            source_receipts[name]["repeals"] = repeals(original)
    return {"sources": source_receipts, "authorities": authorities,
            "default": {"clause": default_clause, **reference(sources.read(default_url))}}


def check_proofs(receipt, output):
    data = receipt["sources"]
    start = {act: day_term(row["assent"]) for act, row in data.items()}
    lines = ["import UKLaw.Legislation.NorthernIrelandBudget2021", "",
             "open Std.Time UKLaw.NorthernIrelandBudget2021 UKLaw.Interpretation.PrimaryCommencement", ""]
    for name, amounts in receipt["authorities"].items():
        lines.append(
            f"example : assent .{name} = {start[name]} ∧ "
            f"readTiming .northernIrelandAct (assent .{name}) .commencement .statutoryDefault = "
            f".dated .commencement {start[name]} := by decide +kernel"
        )
        lines.extend(f"example : authority .{name} .{kind} = some ⟨.{name}, {section}, some {pounds}⟩ "
                     f":= by decide +kernel" for kind, (section, pounds) in amounts.items())
    clauses = ", ".join(f"({year}, {chapter})" for year, chapter in data["secondBudget2021"]["repeals"])
    lines.append(f"example : repealedWholeActs = [{clauses}] := by decide +kernel")
    lines.extend(["", ("example : (authoritiesForServiceYear yearEnd (assent .budget2022) .issueAndAppropriation"
                      ").map Authority.act = [.budget2022] ∧"),
                  ("    (authoritiesForServiceYear yearEnd (assent .budget2022) .accruingResourceLimits"
                   ").map Authority.act = [.budget2022] ∧"),
                  ("    (authoritiesForServiceYear yearEnd (assent .secondBudget2021) .resourcesExcludingAccruingResources"
                   ").map Authority.act = [.budget2021, .secondBudget2021] ∧"),
                  "    authoritiesForServiceYear (yearEnd.addYearsClip 1) (assent .budget2022) .issueAndAppropriation = [] ∧",
                  "    borrowingRepaymentLastDay .secondBudget2021 = some yearEnd := by decide +kernel", ""])
    path = output / "NorthernIrelandBudgetProofs.lean"
    path.write_text("\n".join(lines), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return {"file": path.name, "sha256": digest(path)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    receipt = gather(OfficialSources(CACHE / "official", offline=True))
    result = {**receipt, "as_of": str(AS_OF), "model_sha256": digest(MODEL),
              "proof": check_proofs(receipt, args.output)}
    result = json.loads(json.dumps(result))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The budget verification replay differs")
    json_file(args.output / "northern-ireland-budget-sources.json", result)
    print("Verified three budget Acts, the replacement of the 2021 permissions and four express repeals")


if __name__ == "__main__":
    main()
