"""Verify the Environment Act's direct, Northern Irish and Welsh commencement rules."""

import argparse
import json
import re
import subprocess
from dataclasses import asdict
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .judgment_sources import VisibleHTML, plain
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, Rule, expected_day
from .primary_lifecycle import SourceRule, read_assent, resolved_subject
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, OfficialSources

ACT, NI_ORDER, ENGLISH_ORDER = "ukpga/2021/30", "nisr/2022/54", "uksi/2022/48"
WALES_ACT, WALES_OLD, WALES_NEW = "asc/2024/2", "wsi/2025/491", "wsi/2025/937"
OUTPUT = Path("results/2026-12-11/primary-2021")
WORKING = WORK / "2021"
SECTION = "section/147"
NI = ("northernIreland",)
EW = ("england", "wales")
GB = (*EW, "scotland")
DIRECT_TERRITORIES = {**{x: GB for x in "abc"}, **{x: EW for x in "def"}}
WALES_POWER = f"{SECTION}/4/f"
WATER_LIMIT = ("so far as relating to legislation within section 89(2)(d) to (f) and any regulations "
               "modifying that legislation made under or by virtue of the European Union (Withdrawal) Act 2018")
REACH_LIMIT = "so far as relating to powers of a Northern Ireland department to make regulations under paragraph 2 of that Schedule"
APPROVAL_URL = "https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/session-20212022/tuesday-22-february-2022/"


def html_capture(filename, url):
    file = WORKING / filename
    parser = VisibleHTML()
    parser.feed(file.read_text(encoding="utf-8"))
    parser.close()
    return plain("".join(parser.content)), {"url": url, "file": filename, "sha256": digest(file)}


def source_rule(clause, day, roots, source, territories=None, exclusions=(), quality="whole", basis="expressListMember"):
    return SourceRule(Authority(clause, day, tuple(f"{ACT}/{path}" for path in roots),
                                tuple(f"{ACT}/{path}" for path in exclusions), territories, quality), basis, source.url)


def provision_list(subject, clause, index):
    structural = re.sub(r"\s+\((?=[A-Za-z][A-Za-z' -])[^()]+\)", "", subject)
    return resolved_subject(structural, clause, index)


def direct_rules(original, revised, index):
    before, after = (source_words(capture, ACT) for capture in (original, revised))
    relevant = {p for p in before.keys() | after.keys() if p.startswith(SECTION + "/")}
    differs = {p for p in relevant if comparable_wording(before.get(p, ())) != comparable_wording(after.get(p, ()))}
    require(differs == {WALES_POWER}, "Review changes to the Environment Act's commencement provision")
    assent = read_assent(original)["day"]
    require(assent == "2021-11-09", "Royal Assent evidence differs")
    clauses = checked(original, ACT, {
        f"{SECTION}/1": ("come into force on the day on which this Act is passed",),
        f"{SECTION}/1/a": ("section 63",), f"{SECTION}/1/b": ("this Part of this Act", REACH_LIMIT),
        f"{SECTION}/2": ("period of 2 months beginning with the day on which this Act is passed",),
        f"{SECTION}/2/l": ("section 89", "except " + WATER_LIMIT),
        f"{SECTION}/6/n": ("section 89", WATER_LIMIT), f"{SECTION}/6/p": ("section 140 and Schedule 21", REACH_LIMIT),
    })
    day = expected_day("parliamentAct", assent, Rule("commencement", "monthsFromAssent", 2))
    require(day[:2] == ("dated", "commencement"), "The direct two-month clock is unresolved")
    part = resolved_subject("this Part", f"{SECTION}/1/b", index)
    require(part == ("part/8", *(f"section/{n}" for n in range(140, 150))), "The terminal Part's addresses differ")
    rules = [source_rule(f"{ACT}/{SECTION}/1/a", assent, ("section/63",), original),
             source_rule(f"{ACT}/{SECTION}/1/b", assent, part[2:], original)]
    for leaf in "abcdefghijkmn":
        clause = f"{SECTION}/2/{leaf}"
        wording = comparable_wording(before[clause]).rstrip(";.")
        spoken_territory = ("England and Wales and Scotland" if leaf in "abc" else "England and Wales")
        if leaf in DIRECT_TERRITORIES:
            target, separator, area = wording.partition(" so far as relating to ")
            require(separator and area == spoken_territory, f"The geographic limitation differs at {clause}")
        else:
            target = wording
        roots = provision_list(target, clause, index)
        require(roots, f"Unresolved structural subjects at {clause}")
        rules.append(source_rule(f"{ACT}/{clause}", day[2], roots, original, DIRECT_TERRITORIES.get(leaf)))
        clauses[clause] = wording
    return tuple(rules), clauses, day[2]


def northern_ireland_rules(sources, original, ni, control, index):
    require(not complete_changes(sources, control), "Review later effects on the Northern Ireland order")
    preamble, acts = enabling_sources(ni)
    require(acts == [ACT] and "with the consent of the Secretary of State as required by section 147(7)" in preamble
            and "sections 147(6) and 148(4) and (7)" in preamble, "The Northern Ireland preamble differs")
    record, approval = html_capture("NorthernIrelandEnvironmentOrderApproval.html", APPROVAL_URL)
    title = "the draft environment (2021 act) (commencement and saving provision) order (northern ireland) 2022 be approved"
    require(title in record and "the question being put, the motion was carried" in record.split(title, 1)[1][:250],
            "The Assembly record does not show approval of this draft")
    parent, words = (source_words(capture, owner) for capture, owner in ((original, ACT), (ni, NI_ORDER)))
    def text_at(path):
        return comparable_wording(words[path])

    first, = printed_date(text_at("article/2"))
    second, = printed_date(text_at("article/2/2"))
    require(first == "2022-02-28" and second == "2022-07-25" and
            text_at("article/2/1") == "The day appointed for coming into force of —" and
            "except for paragraph 8" in text_at("article/2/2") and
            "the final policy statement is laid before the Northern Ireland Assembly" in text_at("article/2/3"),
            "The Northern Ireland day divisions differ")
    clauses, rules = {}, []
    for leaf in "abcdefghijklmnop":
        statutory = comparable_wording(parent[f"{SECTION}/6/{leaf}"]).rstrip(".;")
        address = f"article/2/1/{leaf}"
        wording = text_at(address).rstrip(";.").removesuffix("; and")
        clauses[address] = wording
        if leaf in "np":
            limit = WATER_LIMIT if leaf == "n" else "so far as relating to powers to make regulations under paragraph 2 of that Schedule"
            require(limit in wording, f"The Northern Ireland qualification differs at {address}")
            continue
        expected = statutory.partition(", so far as relating to Northern Ireland")[0].removesuffix(" so far as relating to Northern Ireland")
        roots = provision_list(wording, address, index)
        if leaf == "a":
            require(roots == ("section/49", "schedule/3"), "The OEP scope differs")
        else:
            require(roots and roots == provision_list(expected, f"{SECTION}/6/{leaf}", index),
                    f"The statutory and appointed subjects differ at {address}")
        # Schedule 3 includes provisions and amendments whose extent is not
        # restricted to Northern Ireland by section 146(2).
        rules.append(source_rule(f"{NI_ORDER}/{address}", first, roots, ni,
                                 territories=None if leaf == "a" else NI, basis="appointedWithScopeInEnablingAct"))
    paragraph, part = "schedule/2/paragraph/8", "schedule/2/part/2"
    require(paragraph in index.parts.get(part, ()), "The excluded paragraph's Part differs")
    # CLML paragraph addresses omit the Part, so list both overlapping scopes.
    rules.append(source_rule(f"{NI_ORDER}/article/2/2", second, ("section/48", "schedule/2"), ni, NI,
                             exclusions=(paragraph, part), basis="appointmentWithStatutoryEventException"))
    clauses.update({p: text_at(p) for p in ("article/2", "article/2/1", "article/2/2", "article/2/3", "article/3")})
    return tuple(rules), {"original": reference(ni), "changes": control, "assembly_approval": approval, "clauses": clauses}


def check_effects(sources, feed, day):
    rows = complete_changes(sources, feed)
    two_months = [row for row in rows if row["type"] == "coming into force" and row["affecting_act"] == ACT
                  and row["affecting_label"].startswith("s. 147(2)")]
    require(len(two_months) == 84 and all({stage["day"] for stage in row["stages"]} == {day} for row in two_months),
            "Review the two-month records in the official changes feed")
    provision, = (row for row in two_months if row["affected_label"] == "s. 53")
    scope, = provision["stages"]
    require(provision["attributes"]["AffectedExtent"] == "E+W+S+N.I." and scope["qualification"] == "whole"
            and not any(k.endswith("TerritorialApplication") for k in (*provision["attributes"], *scope["attributes"]))
            and not scope["additional_scope"] and provision["affecting_label"] == "s. 147(2)(c)",
            "Review the scope claimed for section 53 in the changes feed")
    ni, = (row for row in rows if row["affected_label"] == "s. 53" and row["affecting_act"] == NI_ORDER)
    require(ni["affecting_label"] == "art. 2(1)(e)" and {s["day"] for s in ni["stages"]} == {"2022-02-28"},
            "Review the Northern Ireland appointment for section 53")
    event, = (row for row in rows if row["affected_label"] == "Sch. 2 para. 8" and row["affecting_act"] == NI_ORDER)
    record, = event["stages"]
    require(record["day"] == "2022-07-25" and record["attributes"].get("OtherQualification") == "art. 2(3)",
            "The published Northern Ireland commencement date changed")
    replacements = {(row["affected_label"], row["type"], row["affecting_label"], stage["day"])
                    for row in rows if row["affecting_act"] == WALES_ACT for stage in row["stages"] if stage["day"]}
    require({("s. 147(4)(f)", "omitted", "Sch. 1 para. 23(a)", "2025-07-31"),
             ("Sch. 12 Pt. 2", "repealed", "Sch. 1 para. 23(b)", "2025-07-31")} <= replacements,
            "The Welsh repeal effects differ")
    return {"two_month_records": len(two_months), "editorial_section_53_whole_start": provision,
            "northern_ireland_section_53_start": ni, "editorial_due_regard_start": record["day"],
            "editorial_due_regard_effect_uri": event["attributes"]["URI"]}


def statement_evidence(revised):
    statements = {
        "EnvironmentActPostLegislativeReview.html": (
            "https://www.gov.uk/government/publications/environment-act-2021-post-legislative-scrutiny-memorandum/environment-act-2021-post-legislative-scrutiny-memorandum",
            "duty on departments to have due regard to the statement came into force on 2 september 2026",
        ),
        "NorthernIrelandEnvironmentalPrinciplesStart.html": (
            "https://www.daera-ni.gov.uk/news/northern-ireland-environmental-principles-policy-statement-comes-effect",
            "completed assembly scrutiny on 2 march 2026, and came into effect on 2 september 2026",
        ),
    }
    receipts = {}
    for filename, (url, phrase) in statements.items():
        wording, receipts[filename] = html_capture(filename, url)
        require(phrase in wording, f"Review the department's statement in {filename}")
    final = WORKING / "NorthernIrelandEnvironmentalPrinciples.pdf"
    cover = subprocess.run(["pdftotext", "-f", "1", "-l", "1", str(final), "-"], capture_output=True, check=True).stdout.decode()
    require("environmental principles policy statement for northern ireland" in plain(cover)
            and "2 march 2026" in plain(cover), "The final statement's cover changed")
    annotation = [text(node) for node in revised.root.iter(LEG + "Commentary")
                  if node.get("Type") == "I" and "Sch. 2 para. 8 in force at" in text(node)]
    require(len(annotation) == 1 and "25.7.2022" in annotation[0] and "art. 2(3)" in annotation[0],
            "The date-specific annotation changed")
    return {"departmental_sources": receipts,
            "final_statement": {"file": final.name, "sha256": digest(final), "printed_day": "2026-03-02",
                                "url": "https://www.daera-ni.gov.uk/sites/default/files/2026-03/Northern%20Ireland%20Environmental%20Principles%20Policy%20Statement%20-%202%203%2026.PDF"},
            "draft_laid": "2025-11-20", "assembly_scrutiny_end_reported": "2026-03-02",
            "original_final_laying_record": None, "departmental_duty_start": "2026-09-02", "dated_annotation": annotation[0],
            "statutory_clauses": checked(revised, ACT, {
                "schedule/2/paragraph/7/5": ("prepare and lay before the Northern Ireland Assembly the final statement",),
                "schedule/2/paragraph/7/6": ("has effect when it is laid",),
                "schedule/2/paragraph/7/8": ("21 sitting days beginning with the first sitting day after",),
                "schedule/2/paragraph/8/1": ("must, when making policy",),
                "schedule/2/paragraph/8/2": ("so far as relating to Northern Ireland",),
            })}


def reviewed_environment(sources, original, revised, feed, order_sources, controls, index):
    direct, clauses, day = direct_rules(original, revised, index)
    ni = pinned(sources, order_sources[NI_ORDER])
    appointments, ni_receipt = northern_ireland_rules(sources, original, ni, controls[NI_ORDER], index)
    result = {"original": reference(original), "dated": reference(revised), "effects": feed,
              "statutory_day": day, "statutory_clauses": clauses, "northern_ireland": ni_receipt,
              "feed_checks": check_effects(sources, feed, day), "due_regard": statement_evidence(revised),
              "direct_rules": [asdict(r) for r in direct], "appointed_rules": [asdict(r) for r in appointments]}
    return direct, appointments, result


def proof_source(result):
    day = day_term(result["statutory_day"])
    lines = ["import UKLaw.Legislation.EnvironmentActCommencement", "",
             "open Std.Time UKLaw.EnvironmentActCommencement", "",
             f"example : generalTwoMonthStart = {day} := by decide +kernel"]
    for rule in result["direct_rules"]:
        item = rule["authority"]
        for root in item["included"]:
            if "/part/" in root:
                continue
            kind, number = root.removeprefix(ACT + "/").split("/")
            jurisdictions = item["territories"] or ["england", "wales", "scotland", "northernIreland"]
            for territory in jurisdictions:
                lines.append(f"example : statutoryStart (.{kind} {number}) .{territory} = "
                             f"some {day_term(item['day'])} := by decide +kernel")
    return "\n".join(lines) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    captures = json.loads((OUTPUT / "source-capture.json").read_bytes())
    controls = json.loads((OUTPUT / "order-changes.json").read_bytes())["orders"]
    entry = captures["acts"][ACT]
    sources = OfficialSources(CACHE / "official", offline=True)
    original, revised = (pinned(sources, entry[k]) for k in ("original", "dated"))
    _, _, result = reviewed_environment(sources, original, revised, entry["effects"], captures["orders"], controls, provisions(original))
    args.output.mkdir(parents=True, exist_ok=True)
    path = args.output / "EnvironmentActStatutoryStarts.lean"
    proof_text = proof_source(result)
    path.write_text(proof_text, encoding="utf-8")
    proof = OUTPUT / "EnvironmentActCases.lean"
    for p in (path, proof):
        subprocess.run(["lake", "env", "lean", str(p)], check=True)
    result = {"as_of": str(AS_OF), "environment_2021": result, "proofs": {p.name: digest(p) for p in (path, proof)},
              "models": {name: digest(Path("UKLaw/Legislation") / name) for name in (
                  "EnvironmentActCommencement.lean", "NorthernIrelandEnvironmentalPrinciples.lean")}}
    result = json.loads(json.dumps(result))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The Environment Act proof receipt differs")
    json_file(args.output / "environment-act-sources.json", result)
    print(f"Verified {result['environment_2021']['feed_checks']['two_month_records']} two-month feed records and the Northern Ireland sources")


if __name__ == "__main__":
    main()
