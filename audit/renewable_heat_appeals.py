"""Verify the Northern Ireland renewable heat appeals and permission decision."""

import argparse
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path
from urllib.parse import quote

from .bulk_inputs import digest
from .judgment_sources import plain
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require
from .renewable_heat_closure import OUTPUT, WORK, visible_text

CASE = OUTPUT / "case-law"
MODEL = Path("UKLaw/Judgments/RenewableHeatAppeals.lean")
JUDGMENT = "https://www.judiciaryni.uk/files/judiciaryni/decisions/" + quote(
    "The Renewable Heat Association and Another Application for Judicial Review.pdf")
PERMISSION = "https://supremecourt.uk/news/permission-to-appeal-june-2023"


def judgment():
    path = WORK / "nica-2023-13.pdf"
    text = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True)
    heading = re.search(r"Neutral Citation No: \[2023\] NICA 13.*?Delivered:\s*(\d{2}/\d{2}/2023)", text, re.S)
    require(heading is not None, "Missing citation or delivery day in the original judgment")
    paragraphs = re.split(r"(?m)^\s*\[(\d{1,3})\]\s+", text)
    content = {int(n): plain(words).casefold() for n, words in zip(paragraphs[1::2], paragraphs[2::2], strict=True)}
    anchors = {125: "enjoy a possession", 143: "was not arbitrary", 152: "material to the assessment",
               157: "a fair balance was struck", 164: "comes into fair balance", 176: "is dismissed",
               177: "may fall to be reconsidered", 178: "we dismiss the appeals"}
    require(all(anchor in content.get(para, "") for para, anchor in anchors.items()),
            "The verified sections of the judgment differ")
    require("the public interest" in content[143] and "lawfulness" in content[143], "The threshold factors differ")
    require("not an absolute" in content[152] and "cannot be said" in content[164], "The fair balance reading differs")
    return {"url": JUDGMENT, "sha256": digest(path), "citation": "[2023] NICA 13", "paragraphs": sorted(anchors),
            "day": datetime.strptime(heading[1], "%d/%m/%Y").date().isoformat()}


def permission():
    path = WORK / "uksc-permission-2023.html"
    content = visible_text(path)
    entry = re.search(r"uksc 2023/0041 and .+?uksc 2023/0042 neutral citation no\. \[2023\] nica 13 .+?"
                      r"refused (\d{1,2} july 2023) the application is refused", content)
    require(entry is not None, "The permission decision could not be tied to both appeals")
    return {"url": PERMISSION, "sha256": digest(path), "appeals": ["2023/0041", "2023/0042"],
            "day": datetime.strptime(entry[1], "%d %B %Y").date().isoformat(), "outcome": "permission_refused"}


def proof_source(result):
    return f"""import UKLaw.Judgments.RenewableHeatAppeals

open Std.Time UKLaw UKLaw.Judgments UKLaw.Judgments.RenewableHeatAppeals

private def fairBalanceHolding : Decision := ⟨.niAppeal, {day_term(result['judgment']['day'])}, .ratio⟩
private def permissionRefusal : Decision :=
  ⟨.supremeCourt (.ordinaryAppeal .northernIreland), {day_term(result['permission']['day'])}, .dispositionOnly⟩

private def samePropertyPoint : Context :=
  {{ decidingCourt := .niHighCourt, onDay := {day_term(str(AS_OF))},
    relevance := .established, displacedOnPoint := .ruledOut }}

theorem authorityOfHoldingAndPermission :
    authorityAt fairBalanceHolding samePropertyPoint = .binding ∧
    authorityAt permissionRefusal samePropertyPoint = .nonPrecedential ∧
    authorityAt fairBalanceHolding {{ samePropertyPoint with relevance := .unverified }} =
      .needsEvidence .relevantPoint := by decide +kernel

theorem fairBalanceNeedsSeparateEvidence :
    reviewPropertyInterference ⟨.established, .established, .established, .established, .established, .unverified⟩ =
      .needsFairBalanceFinding ∧
    reviewPropertyInterference ⟨.established, .established, .established, .established, .ruledOut, .established⟩ =
      .failsThreshold ∧
    reviewPropertyInterference ⟨.established, .established, .established, .established, .established, .ruledOut⟩ =
      .imposesExcessiveBurden := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=CASE)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = {"audit_day": str(AS_OF), "judgment": judgment(), "permission": permission(), "model_sha256": digest(MODEL)}
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Judgments.RenewableHeatAppeals"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The court source replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Verified the Northern Ireland Court of Appeal's fair-balance reasoning and both permission refusals.")


if __name__ == "__main__":
    main()
