"""Verify selected discrepancies in the 2024 cohort and its related publications."""

import argparse
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .judgment_sources import plain
from .primary_2024_events import (
    MODEL,
    OUTPUT,
    REMAINDER,
    ROOT,
    complete_changes,
    local_capture,
)
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, Rule, expected_day, read_assent
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources

SENEDD = "asc/2024/4"
BUDGET = "asp/2024/3"
REPORT = "hospital-report.pdf"
REPORT_URL = "https://www.health-ni.gov.uk/sites/default/files/2026-11/Report%20on%20Costs%20Arising%20from%20the%20Delayed%20Implementation%20of%20the%20Hospital%20Parking%20Charges%20Act.PDF"
ELECTED_BODIES = "asc/2024/5"
ELECTED_ORDER = "wsi/2024/1337"
CAMPAIGN_ORDER = "wsi/2025/801"
OMISSION = "schedule/1/paragraph/2"
PRINTS = {
    "welsh-elections-asc5-en.pdf": f"{TNA}/{ELECTED_BODIES}/pdfs/asc_20240005_en.pdf",
    "welsh-elections-asc5-we.pdf": f"{TNA}/{ELECTED_BODIES}/pdfs/asc_20240005_we.pdf",
    "welsh-elections-correction.pdf": f"{TNA}/{ELECTED_BODIES}/pdfs/asccs_20240005_mi_001.pdf",
}


def printed_pdf(path):
    raw = path.read_bytes()
    require(raw.startswith(b"%PDF-"), f"Expected a PDF at {path}")
    return plain(subprocess.run(["pdftotext", "-layout", "-", "-"], input=raw,
                                stdout=subprocess.PIPE, check=True).stdout.decode())


def commencement(sources, manifest, owner, maker, rule, clause, fragments, targets):
    original = sources.document(owner, "enacted")
    dated = sources.document(owner, str(AS_OF))
    wording = checked(original, owner, fragments)
    require(wording == checked(dated, owner, fragments), f"The rule changed at {dated.url}")
    assent = read_assent(original)["day"]
    _, _, statutory_day = expected_day(maker, assent, rule)
    changes = complete_changes(sources, manifest["acts"][owner]["effects"])
    verified = []
    for label, recorded_day in targets.items():
        rows = [r for r in changes if r["type"] == "coming into force" and r["affecting_act"] == owner
                and r["affecting_label"] == clause and r["affected_label"] == label]
        require(len(rows) == 1 and [s["day"] for s in rows[0]["stages"]] == [recorded_day] and recorded_day != statutory_day,
                f"The published start record differs for {owner} {label}")
        matching = [text(node) for node in dated.root.iter(LEG + "Commentary")
                    if node.get("Type") == "I" and text(node).startswith(f"{label} in force at ")]
        day = re.search(r"in force at (\d{1,2}\.\d{1,2}\.\d{4}),", matching[0]) if len(matching) == 1 else None
        require(day is not None and datetime.strptime(day[1], "%d.%m.%Y").date().isoformat() == recorded_day,
                f"The displayed date changed for {owner} {label}")
        verified.append({"target": label, "published_day": recorded_day, "annotation": matching[0],
                         "effect": rows[0]["attributes"]["URI"]})
    return {"original": reference(original), "dated": reference(dated), "assent": assent, "statutory_day": statutory_day,
            "authority": wording, "mismatches": verified}


def senedd_omissions(sources, manifest, directory):
    editions = {}
    for language, suffix, prefix in (("en", "", "In paragraph 2 of Schedule"), ("cy", "/welsh", "Ym mharagraff 2 o Atodlen")):
        original = sources.document(ELECTED_BODIES, "enacted" + suffix)
        current = sources.document(ELECTED_BODIES, str(AS_OF) + suffix)
        original_words = checked(original, ELECTED_BODIES, {OMISSION: (f"{prefix} 3",)})[OMISSION]
        revised_words = checked(current, ELECTED_BODIES, {OMISSION: (f"{prefix} 2",)})[OMISSION]
        require(original_words.replace(f"{prefix} 3", f"{prefix} 2") == revised_words,
                f"The Welsh Act's {language} editions differ in other wording")
        filename = "welsh-elections-asc5-en.pdf" if language == "en" else "welsh-elections-asc5-we.pdf"
        printed = directory / filename
        require(plain(revised_words) in printed_pdf(printed), f"The original {language} print needs review")
        editions[language] = {"original": reference(original), "dated": reference(current), "original_passage": original_words,
                              "revised_passage": revised_words, "print": {"url": PRINTS[filename], "sha256": digest(printed)}}
    filename = "welsh-elections-correction.pdf"
    correction = directory / filename
    correction_body = printed_pdf(correction)
    slip = next(n for n in original.root.iter(META + "CorrectionSlip") if n.get("Date") == "2024-11-12")
    require(slip.get("URI", "").replace("http://", "https://", 1) == PRINTS[filename]
            and re.search(r"schedule 1, paragraph 2, in both language versions.{0,30}schedule 2.{0,20}should read.{0,20}schedule 3", correction_body)
            and re.search(r"atodlen 1, paragraff 2.{0,50}atodlen 2.{0,30}ddarllen.{0,15}atolden 3", correction_body),
            "The bilingual correction slip differs")

    enacted = sources.document(SENEDD, "enacted")
    dated = sources.document(SENEDD, str(AS_OF))
    changed = ("schedule/3/paragraph/2/4", "section/10/10/h/ii")
    addresses = provisions(enacted).paths
    require(all(p in addresses for p in changed)
            and "schedule/2/paragraph/2/4" not in addresses
            and "schedule/2/paragraph/2/4" not in provisions(dated).paths,
            "The Senedd Act's referenced provisions need review")
    wording = source_words(dated, SENEDD)
    require(all(p not in wording for p in changed), "The Senedd Act now displays the omitted wording")
    changes = complete_changes(sources, manifest["acts"][SENEDD]["effects"])
    effected = [r for r in changes if r["type"] == "omitted" and r["affected_label"] in {"Sch. 3 para. 2(4)", "s. 10(10)(h)(ii)"}]
    require(len(effected) == 2, "The recorded Senedd omissions changed")
    omissions = {r["affecting_act"]: r for r in effected}
    prior = omissions[ELECTED_BODIES]
    require(prior["affecting_label"] == "Sch. 1 para. 2" and prior["affected_label"] == "Sch. 3 para. 2(4)"
            and prior["attributes"].get("Comments", "").endswith("lex error reported - Sch 3 not Sch 2")
            and "2025-01-01" in [s["day"] for s in prior["stages"]], "The reported correction of the omission target differs")
    later = omissions[CAMPAIGN_ORDER]
    require(later["affecting_label"] == "reg. 4(2)" and later["affected_label"] == "s. 10(10)(h)(ii)"
            and [s["day"] for s in later["stages"]] == ["2025-07-04"], "The campaign omission record differs")
    require(all(r["attributes"]["AffectingEffectsExtent"] == "E+W"
                and r["attributes"]["AffectingTerritorialApplication"] == "W" for r in effected),
            "The geographic qualifications of the omissions changed")
    order = sources.document(ELECTED_ORDER, "made")
    early_terms = checked(order, ELECTED_ORDER, {"article/2": ("come into force on 1 January 2025",),
                                                 "article/2/b": ("section 2 and Part 1 of Schedule 1",)})
    campaign = sources.document(CAMPAIGN_ORDER, "made")
    later_terms = checked(campaign, CAMPAIGN_ORDER, {
        "regulation/1/2": ("come into force on 4 July 2025",),
        "regulation/1/3": ("ordinary or an extraordinary general election to Senedd Cymru",
                           "poll for which is held on or before 6 April 2026"),
        "regulation/4/2": ("Omit section 10(10)(h)(ii)",),
    })
    return {"editions": editions, "correction": {"url": PRINTS[filename], "sha256": digest(correction), "date": slip.attrib["Date"]},
            "target_enacted": reference(enacted), "target_dated": reference(dated), "reported_schedule": 2, "corrected_schedule": 3,
            "omissions": effected, "part_one_appointment": {"source": reference(order), "passages": early_terms},
            "campaign_changes": {"source": reference(campaign), "passages": later_terms, "start": "2025-07-04",
                                 "last_poll_under_earlier_rule": "2026-04-06"}}


def verify(output, manifest, events, hospital_report, procurement_changes):
    sources = OfficialSources(CACHE / "official", offline=True)
    senedd = commencement(sources, manifest, SENEDD, "welshAct", Rule("commencement", "monthsFromAssent", 2),
                         "s. 25(2)(c)", {
                             "section/25/2": ("end of the period of two months beginning with the day", "receives Royal Assent"),
                             "section/25/2/c": ("section 18 and Schedule 3",),
                         }, {f"Sch. 3 para. {n}": "2024-06-25" for n in (2, 3)})
    budget = commencement(sources, manifest, BUDGET, "scottishParliamentAct", Rule("commencement", "daysFromAssent", 1),
                         "s. 10", {"section/10": ("This Act comes into force on the day after Royal Assent.",)},
                         {f"Sch. {n}": "2023-03-29" for n in (1, 2, 3)})
    omissions = senedd_omissions(sources, manifest, hospital_report.parent)
    summary = printed_pdf(hospital_report)
    require("laid before the northern ireland assembly in accordance with section 2" in summary[:1100]
            and "1.2 as the commencement date approached" in summary
            and "postponed the commencement of the 2022 act until 12 may 2026" in summary,
            "The hospital report or its historical account needs review")
    hospital = events["hospital"]
    require(hospital["days_of_initial_ban"] == 5, "The original hospital parking timeline needs review")
    terms = events["cptpp"]["procurement"]
    changes = complete_changes(sources, procurement_changes)
    require(procurement_changes["path"] == f"/changes/affected/{REMAINDER}/data.feed"
            and all(r["type"] not in {"revoked", "repealed"} for r in changes),
            "A later effect revokes the procurement instrument or part of it")
    original, print_pdf = local_capture(hospital_report.parent, "procurement-716.pdf")
    require(plain(terms["statutory_description"]) in plain(original), "The procurement print needs review")
    output.mkdir(parents=True, exist_ok=True)
    proof = output / "Publication.lean"
    proof.write_text(f"""import UKLaw.Legislation.Primary2024Events
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw.Primary2024Events UKLaw.Interpretation.PrimaryCommencement

example : readTiming .welshAct {day_term(senedd['assent'])} .commencement (.monthsFromAssent 2) =
      .dated .commencement {day_term(senedd['statutory_day'])} ∧
    ({day_term(senedd['statutory_day'])} : PlainDate) ≠ {day_term(senedd['mismatches'][0]['published_day'])} ∧
    readTiming .scottishParliamentAct {day_term(budget['assent'])} .commencement (.daysFromAssent 1) =
      .dated .commencement {day_term(budget['statutory_day'])} ∧
    compare ({day_term(budget['mismatches'][0]['published_day'])} : PlainDate) {day_term(budget['assent'])} = .lt := by decide +kernel

example : HospitalParking.originalBanDay.addDays 5 = HospitalParking.firstPostponementDay ∧
    compare HospitalParking.originalBanDay {day_term(hospital['scheduled_resumption'])} = .lt := by decide +kernel

example : ({omissions['reported_schedule']} : Nat) ≠ {omissions['corrected_schedule']} ∧
    compare ({day_term(omissions['campaign_changes']['start'])} : PlainDate)
      {day_term(omissions['campaign_changes']['last_poll_under_earlier_rule'])} = .lt := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"as_of": str(AS_OF), "senedd": senedd, "budget": budget, "senedd_omissions": omissions,
            "hospital_report": {"url": REPORT_URL, "sha256": digest(hospital_report), "paragraph": "1.2",
                                "start_stated": hospital["scheduled_resumption"], "ban_start": hospital["ban_start"],
                                "suspension": hospital["suspension"]},
            "procurement_description": {"wording": terms["statutory_description"], "print": print_pdf,
                                        "dated_order": terms["dated_no_3"], "parent_act": terms["parent_act"],
                                        "order_changes": procurement_changes},
            "proof_sha256": digest(proof), "event_model_sha256": digest(MODEL)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--events", type=Path, default=OUTPUT / "statutory-event-sources.json")
    parser.add_argument("--sources", type=Path, default=ROOT / "events")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(args.output, json.loads(args.capture.read_bytes()), json.loads(args.events.read_bytes()),
                     args.sources / REPORT, json.loads((args.sources / "procurement-no-3-changes.json").read_bytes()))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The 2024 publication source replay differs")
    json_file(args.output / "publication-findings.json", receipt)


if __name__ == "__main__":
    main()
