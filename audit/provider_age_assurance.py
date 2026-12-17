"""Verify the preparatory, repeal and provider age assurance stages."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OLD, NEW, MEDIA = "ukpga/2017/30", "ukpga/2023/50", "ukpga/2024/15"
PREPARATION, DUTY_ORDER, MEDIA_ORDER = "uksi/2017/765", "uksi/2024/1333", "uksi/2024/858"
OUTPUT = Path("results/2026-12-11/primary-2017")
MODEL = Path("UKLaw/Legislation/ProviderAgeAssurance.lean")


def verify(sources, feed):
    old = sources.document(OLD, "enacted")
    old_revised = sources.document(OLD, str(AS_OF))
    old_clauses = checked(old, OLD, {
        "section/14/1": ("on a commercial basis", "not normally accessible by persons under the age of 18"),
        "section/14/2": ("Secretary of State may make regulations", "regarded as made available on a commercial basis"),
        "section/118/6": ("Secretary of State appoints by regulations made by statutory instrument",),
        "section/118/7": ("Different days may be appointed for different purposes",),
    })
    preparation = sources.document(PREPARATION, "made")
    require(OLD in enabling_sources(preparation)[1], "The preparatory order cites a different enabling Act")
    prep_clauses = checked(preparation, PREPARATION, {
        "regulation/2": ("come into force on 31st July 2017",),
        "regulation/2/d": ("section 14", "only for the purpose of making regulations under subsection (2)"),
    })
    prep_date, = printed_date(prep_clauses["regulation/2"])
    new = sources.document(NEW, str(AS_OF))
    new_clauses = checked(new, NEW, {
        "section/79/2": ("published or displayed on the service by the provider", "person acting on behalf"),
        "section/79/2/a": ("software or an automated tool or algorithm applied by the provider",),
        "section/79/2/b": ("automated tool or algorithm made available on the service",),
        "section/79/3": ("other than content within subsection (4) or (5)",),
        "section/79/4/a": ("only of text",),
        "section/79/4/b/i": ("a GIF which is not itself pornographic content",),
        "section/79/4/b/ii": ("an emoji or other symbol",),
        "section/79/5": ("a paid-for advertisement",),
        "section/80/2/a": ("regulated provider pornographic content is published or displayed",),
        "section/80/2/b": ("service is not exempt",),
        "section/80/2/c": ("links with the United Kingdom",),
        "section/80/3/a": ("a user-to-user service or a search service", "Schedule 1"),
        "section/80/3/b": ("an internet service of a kind described in Schedule 9",),
        "section/80/4/a": ("significant number of United Kingdom users",),
        "section/80/4/b": ("United Kingdom users form one of the target markets",),
        "section/80/6": ("part of a regulated service", "on-demand programme service",
                         "non-UK on-demand programme service that is a Tier 1 service"),
        "section/80/8": ("only to the design, operation and use", "in the United Kingdom"),
        "section/81/2": ("age verification or age estimation", "children are not normally able to encounter"),
        "section/81/3": ("used in such a way", "highly effective at correctly determining"),
        "section/81/4": ("make and keep a written record", "easily understandable"),
        "section/81/4/a": ("kinds of age verification or age estimation used", "how they are used"),
        "section/81/4/b": ("has had regard to the importance of protecting United Kingdom users", "concerning privacy"),
        "section/81/5": ("summarise the written record in a publicly available statement",),
        "section/212/2/a": ("Part 3",),
        "section/240/4": ("come into force on the day on which this Act is passed",),
        "section/240/4/z1": ("section 212",),
    })
    repeal_day = read_assent(new)["day"]
    effects = complete_changes(sources, feed)
    starts = [r for r in effects if r["type"] == "coming into force" and
              (r["affected_label"] in {"s. 14", "Pt. 3", "Act"} or r["affected_label"].startswith(("s. 14(", "s. 14-")))]
    require(len(starts) == 1 and starts[0]["affecting_act"] == PREPARATION and starts[0]["affecting_label"] == "reg. 2(d)"
            and [(r["day"], r["qualification"]) for r in starts[0]["stages"]] == [(prep_date, "qualified")],
            "Review the commencement entries for section 14")
    repeal, = (r for r in effects if r["affected_label"] == "Pt. 3" and r["affecting_act"] == NEW)
    require(repeal["affecting_label"] == "s. 212(2)(a)" and repeal["type"] == "omitted"
            and any(s["day"] == repeal_day for s in repeal["stages"]), "The Part 3 repeal evidence differs")
    require("section/14/1" not in source_words(old_revised, OLD), "Review the retained wording of former section 14")
    media = sources.document(MEDIA, "enacted")
    media_clause = checked(media, MEDIA, {
        "schedule/7/paragraph/5/2/a/i": ("or a non-UK on-demand programme service that is a Tier 1 service",),
    })
    media_order = sources.document(MEDIA_ORDER, "made")
    media_date_clause = checked(media_order, MEDIA_ORDER, {
        "regulation/2/1": ("23rd August 2024",),
        "regulation/2/1/z1": ("Schedule 7",),
    })
    appointed = sources.document(DUTY_ORDER, "made")
    duty_clauses = checked(appointed, DUTY_ORDER, {
        "regulation/2/1": ("17th January 2025",),
        "regulation/2/1/a": ("section 81",),
    })
    require(NEW in enabling_sources(appointed)[1] and MEDIA in enabling_sources(media_order)[1],
            "The successor orders cite different enabling Acts")
    return {"former_original": {**reference(old), "clauses": old_clauses}, "former_dated": reference(old_revised),
            "preparation": {**reference(preparation), "clauses": prep_clauses, "day": prep_date, "effect": starts[0]},
            "repeal": {"day": repeal_day, "effect": repeal}, "successor": {**reference(new), "clauses": new_clauses},
            "media_amendment": {**reference(media), "clauses": media_clause},
            "media_appointment": {**reference(media_order), "clauses": media_date_clause},
            "duty": {**reference(appointed), "clauses": duty_clauses, "day": printed_date(duty_clauses["regulation/2/1"])[0]},
            "former_effects_feed": feed}


def proof_source(result):
    return f"""import UKLaw.Legislation.ProviderAgeAssurance

open Std.Time UKLaw UKLaw.ProviderAgeAssurance

example : regulationPowerStart = {day_term(result['preparation']['day'])} ∧
    digitalEconomyPart3Repeal = {day_term(result['repeal']['day'])} ∧
    formerRegulationPowerInForce {day_term('2023-10-25')} = true ∧
    formerRegulationPowerInForce digitalEconomyPart3Repeal = false ∧ formerDutyStart = none :=
  by decide +kernel

private def covered : CoveredServiceFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut, .established⟩

example : onlineSafetySection81Start = {day_term(result['duty']['day'])} ∧
    dutyApplies {day_term('2025-01-16')} covered = .ruledOut ∧
    dutyApplies onlineSafetySection81Start covered = .established ∧
    dutyApplies onlineSafetySection81Start {{covered with servicePartExcludedUnderSection80_6 := .established}} = .ruledOut ∧
    dutyApplies onlineSafetySection81Start {{covered with targetsUKUsers := .unverified}} = .unverified :=
  by decide +kernel

example : requirementsMet ⟨.established, .established, .established, .established, .established, .established⟩ =
      .established ∧
    requirementsMet ⟨.established, .established, .established, .established, .established, .ruledOut⟩ = .ruledOut ∧
    requirementsMet ⟨.established, .established, .unverified, .established, .established, .established⟩ = .unverified :=
  by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--feed", type=Path, default=OUTPUT / "digital-economy-effects.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=True), json.loads(args.feed.read_bytes()))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "ProviderAgeAssuranceCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": str(AS_OF), **result, "feed_sha256": digest(args.feed), "model_sha256": digest(MODEL),
               "script_sha256": digest(Path(__file__)), "proof": {"file": proof.name, "sha256": digest(proof)}}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The age assurance receipt differs")
    json_file(args.output / "provider-age-assurance-sources.json", receipt)
    print("Checked the distinct preparatory, repeal and provider age assurance stages")


if __name__ == "__main__":
    main()
