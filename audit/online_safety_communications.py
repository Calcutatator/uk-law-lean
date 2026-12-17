"""Replay the source and Lean checks for Online Safety Act communications offences."""

import argparse
import json
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import overlapping, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources

ACT = "ukpga/2023/50"
ORDER = "uksi/2024/31"
OUTPUT = Path("results/2026-12-11/primary-2023")
MODEL = Path("UKLaw/Legislation/OnlineSafetyCommunications.lean")
COMMUNICATIONS = (179, 180, 181, 182, 185, 186)
ROOTS = tuple(f"section/{n}" for n in (56, *COMMUNICATIONS))
EXCLUDED = tuple(f"section/{n}/{i}" for n, items in ((179, (5, 6)), (181, (5,)), (185, (3, 4, 6, 7, 8)), (186, (3, 4))) for i in items)
EXTENT = ("section/239/1", "section/239/2", "section/239/2/a")
ENABLING = ("section/240/1", "section/240/2", "section/240/4/h")


def substantive_passages(capture):
    words = source_words(capture, ACT)
    return {path: " ".join(blocks) for path, blocks in words.items()
            if (path in (*EXTENT, *ENABLING) or any(overlapping(root, path) for root in ROOTS))
            and not any(overlapping(excluded, path) for excluded in EXCLUDED)}


def witness(day, output):
    start = date.fromisoformat(day)
    before = day_term((start - timedelta(days=1)).isoformat())
    path = output / "OnlineSafetyCommunications.lean"
    path.write_text(f"""import UKLaw.Legislation.OnlineSafetyCommunications

open Std.Time UKLaw UKLaw.OnlineSafetyCommunications

private def publisher : IndependentPublisher :=
  ⟨.established, .established, .established, .established, .established, .established,
   .established, .established, .established, .ruledOut, .ruledOut⟩

private def ordinaryExemptions : Exemption :=
  ⟨.other {{ publisher with principallyPublishesNews := .ruledOut }}, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩

private def facts : FalseInformation :=
  ⟨.established, likelyAudience true .ruledOut .established, .established, .ruledOut, ordinaryExemptions⟩

private def message : Message :=
  ⟨.online (some {day_term(day)}), .inEnglandWalesOrNorthernIreland,
   .electronic .ruledOut, .directlyAccessedByHyperlink⟩

example : part10Start = {day_term(day)} ∧ section179 message facts = .established ∧
    section179 {{ message with sending := .online (some {before}) }} facts = .ruledOut ∧
    section179 {{ message with sending := .online none }} facts = .unverified := by decide +kernel

example : section179 {{ message with location := .inScotland }} facts = .ruledOut ∧
    section179 {{ message with location := .outsideUK .established }} facts = .established ∧
    section179 {{ message with location := .outsideUK .unverified }} facts = .unverified ∧
    overseasOffenceVenue .northernIreland = true ∧ overseasOffenceVenue .scotland = false := by decide +kernel

example : recognisedNewsPublisher (.other publisher) = .established ∧
    recognisedNewsPublisher (.other {{ publisher with designatedUnderSanctionsRegulations := .established }}) = .ruledOut ∧
    section179 message {{ facts with exemption := {{ ordinaryExemptions with publisher := .bbc }} }} = .ruledOut ∧
    section179 message {{ facts with reasonableExcuse := .established }} = .ruledOut := by decide +kernel

example : section179 {{ message with dispatch := .electronic .established }} facts = .ruledOut ∧
    section179 {{ message with dispatch := .physical }} facts = .ruledOut ∧
    likelyAudience false .ruledOut .established = .ruledOut := by decide +kernel

example : reasonableDemandDefence .established .ruledOut = .ruledOut ∧
    section181 message ⟨.seriousFinancialLoss, .ruledOut, .established⟩ (.issueRaised false) = .ruledOut ∧
    section181 message ⟨.seriousFinancialLoss, .ruledOut, .established⟩ (.issueRaised true) = .established ∧
    corporateOfficerOffence .established .established .ruledOut .ruledOut .established = .established := by decide +kernel

private def learned : PlainDate := ⟨2024, 8, 31, by decide +kernel⟩

example : sufficientEvidenceDate (some learned) false none = some learned ∧
    sufficientEvidenceDate (some learned) true none = none ∧
    section179SpecialPeriod part10Start ⟨2025, 2, 28, by decide +kernel⟩ (some learned) .unverified = .established ∧
    section179SpecialPeriod part10Start ⟨2025, 3, 1, by decide +kernel⟩ (some learned) .unverified = .ruledOut := by decide +kernel

example : section179SpecialPeriod part10Start ⟨2027, 2, 1, by decide +kernel⟩
      (some ⟨2026, 12, 31, by decide +kernel⟩) .unverified = .ruledOut ∧
    section179SpecialPeriod part10Start ⟨2027, 1, 31, by decide +kernel⟩
      (some ⟨2026, 12, 31, by decide +kernel⟩) .unverified = .unverified := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return digest(path)


def verify(capture, order_changes, output):
    sources = OfficialSources(CACHE / "official", offline=True)
    inventory = json.loads(capture.read_bytes())
    controls = json.loads(order_changes.read_bytes())
    require(inventory["audit_date"] == controls["as_of"] == str(AS_OF), "The review dates differ")
    act = inventory["acts"][ACT]
    original, revised = (pinned(sources, act[version]) for version in ("original", "dated"))
    passages = substantive_passages(original)
    require(passages == substantive_passages(revised), "The reviewed communications rules have changed")
    require(all(any(path.startswith(root + "/") for path in passages) for root in ROOTS), "Missing statutory text")
    require(passages["section/239/2/a"] == "sections 179 to 183;"
            and "England and Wales and Northern Ireland" in passages["section/239/2"], "The domestic extent differs")
    index = provisions(original)
    require("section/56" in index.chapters["part/3/chapter/7"] and passages["section/240/4/h"].startswith("Chapter 7 of Part 3 "),
            "The recognised news publisher definition needs its own appointment")

    order_reference = inventory["orders"][ORDER]
    order = pinned(sources, order_reference)
    power, parents = enabling_sources(order)
    require(ACT in parents and "section 240(1)" in power, "The communications commencement is unsupported")
    appointment = checked(order, ORDER, {"regulation/2": ("Part 10 of the Online Safety Act 2023 comes into force on",)})
    day, = printed_date(appointment["regulation/2"])
    order_control = controls["orders"][ORDER]
    require(all(row["type"] == "coming into force" and row["affecting_act"] == ORDER
                for row in complete_changes(sources, order_control)), "The communications appointment has later changes")

    records = complete_changes(sources, act["effects"])
    starts = {f"s. {n}" for n in COMMUNICATIONS}
    witnessed = {row["affected_label"] for row in records if row["type"] == "coming into force"
                 and row["affecting_act"] == ORDER and row["affecting_label"] == "reg. 2"
                 and [item["day"] for item in row["stages"] if not item["prospective"]] == [day]}
    require(starts <= witnessed, "The Act's changes feed records a different appointment")
    assent = read_assent(original)["day"]
    require(any(row["type"] == "coming into force" and row["affected_label"] == "s. 56"
                and row["affecting_act"] == ACT and row["affecting_label"] == "s. 240(4)(h)"
                and [item["day"] for item in row["stages"]] == [assent] for row in records),
            "The Act's changes feed gives a different date for section 56")

    output.mkdir(parents=True, exist_ok=True)
    proof_hash = witness(day, output)
    result = {"as_of": str(AS_OF), "act": {"original": act["original"], "dated": act["dated"], "effects": act["effects"]},
              "appointing_order": order_reference, "order_effects": order_control, "appointment": appointment,
              "publisher_definition_from": assent, "offences_from": day, "passages": passages,
              "model_sha256": digest(MODEL), "proof_sha256": proof_hash}
    json_file(output / "online-safety-sources.json", result)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--order-changes", type=Path, default=OUTPUT / "order-changes.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(args.capture, args.order_changes, args.output)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The communications proof replay differs")
    print(f"Checked {len(result['passages'])} statutory passages and the commencement on {result['offences_from']}")


if __name__ == "__main__":
    main()
