"""Generate Lean checks for the scope of each ending and competing published records."""

import json
import subprocess
from collections import Counter, defaultdict
from pathlib import Path

from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .primary_scope import write_rows
from .provision_commencement import day_term
from .recovered_appointments import require

MODEL = Path("UKLaw/Interpretation/RemovalEvidence.lean")


def assessment(row):
    bound = row["source_boundary"]
    if row["evidence_class"] != "originalClause" or not bound:
        return "unverified"
    if bound["day"] == str(AS_OF):
        return {"onDay": "unverified", "endsDay": "ruledOut", "beginsDay": "established"}[bound["boundary"]]
    return "established" if bound["day"] < str(AS_OF) else "ruledOut"


def term(row):
    bound = row["source_boundary"]
    option = f"(some (.{bound['boundary']} {day_term(bound['day'])}))" if bound else "none"
    return f"⟨.{row['evidence_class']}, {option}⟩"


def string_list(words):
    return "[" + ", ".join(json.dumps(str(w)) for w in words) + "]"


def specific_proofs(row):
    bound = row["source_boundary"]
    evidence = row.get("dated_edition")
    auth = row["source_authority"]
    tests = []
    if evidence:
        end = day_term(evidence["day"])
        if evidence.get("scheduled"):
            original = day_term(evidence["scheduled"])
            tests.append(f"activation {original} (some {end}) {day_term(str(AS_OF))} = .revokedBeforeStart")
        if bound is None:
            reported = day_term(row["publisher_ending_day"])
            made = day_term(row["practice_assumption"]["making_day"])
            tests.append(f"assumedMakingDay .established .established (some {made}) = some (.onDay {end})")
            tests.append(f"assumedMakingDay .unverified .established (some {made}) = none")
            tests.append(f"compareEndingDate (some (.onDay {end})) (some {reported}) = .{row['corroborated_date_agreement']}")
    if not bound:
        return tests
    day = day_term(bound["day"])
    if "offset" in bound:
        initial = day_term(bound["anchor_day"])
        if bound["source"] == "day_after_laying":
            tests.append(f"readTrigger ⟨none, some {initial}, []⟩ (.daysAfterLaying 1) = .day {day}")
        else:
            tests.append(f"({initial} : PlainDate).addDays ({bound['offset']}) = {day}")
    if row.get("recall_bands"):
        tests.append(f"Legislation.SentencingRecall.appointment (some .england) .established .ruledOut .unverified "
                     f".unclassified .unverified = .established {day}")
        for band in row["recall_bands"]:
            for n in (band["first"], band["last"]):
                if n is not None:
                    tests.append(f"Legislation.SentencingRecall.relevantDay {n} = {day_term(band['day'])}")
    if row["subject"] == "uksi/2024/844":
        tests.append(f'ReplacementCommencement.releaseCommencement "section/23/10" (some .england) '
                     f'.ruledOut .ruledOut .ordinary = .day {day}')
        tests.append('ReplacementCommencement.releaseCommencement "section/23/10" (some .england) '
                     '.ruledOut .established .ordinary = .excludedSentenceForSection23Ten')
        earlier = day_term("2026-09-30")
        for facts, result in [
                (".established .ruledOut .ruledOut .unverified .ruledOut .unverified .unverified", "established"),
                (".established .ruledOut .established .ruledOut .ruledOut .unverified .unverified", "ruledOut"),
                (".ruledOut .established .ruledOut .unverified .established .established .established", "ruledOut"),
                (".ruledOut .established .ruledOut .unverified .established .established .unverified", "unverified")]:
            fields = ", ".join(facts.split())
            tests.append(f"Legislation.SentencingRecall.section23Application {earlier} {day} ⟨{fields}⟩ = .{result}")
    if auth.get("claims_from"):
        tests.append(f"compare ({day_term(auth['claims_from'])} : PlainDate) {day} = .lt")
        tests.append(f"commencement1978 .parliamentAct (some {day}) .noProvision = .established (.beginningOfDay {day})")
    for requirement in ("claims_from", "disposals_from", "financial_years_from"):
        if requirement in auth:
            first = day_term(auth[requirement])
            tests.append(f"appliesFrom .established {first} (some {first}) = .established")
            tests.append(f"appliesFrom .established {first} (some (({first} : PlainDate).addDays (-1))) = .ruledOut")
            tests.append(f"appliesFrom .unverified {first} (some {first}) = .unverified")
            if requirement == "financial_years_from":
                tests.append(f"appliesFrom .established {first} (some {day}) = .ruledOut")
    if "includes" in bound:
        path = auth.get("governing_clause", auth["clause"]).split("/", 1)[1]
        if bound.get("specific_paragraph"):
            scope = '(.only ["1/' + str(bound["specific_paragraph"]) + '"])'
        elif bound["includes"]:
            scope = f"(.only {string_list(bound['includes'])})"
        elif bound.get("excludes"):
            scope = f"(.except {string_list(bound['excludes'])})"
        else:
            scope = ".all"
        tests.append(f'startFor {scope} "{path}" {day} = some {day}')
        for other in bound.get("excludes", []):
            tests.append(f'startFor {scope} "{other}" {day} = none')
    if auth["shape"] == "full_table_row":
        target = "wsi/" + auth["citation"].removeprefix("W.S.I. ")
        tests.append(f'fullTableRevocation .established "{row["subject"]}" "{target}" true "{auth["extent"]}" = .established')
    review = row.get("identity_review", {})
    if "footnote" in review:
        item = review["footnote"]["item"]
        for named in review["named"]:
            tests.append(f'("{item}" : String) ≠ "{named}"')
    if review.get("original_subject"):
        tests.append(f'("{review["original_subject"]}" : String) ≠ "{row["subject"]}"')
    if row.get("address_review") == "printed_schedule_points_to_different_article":
        tests.append(f'("{auth["heading_article"]}" : String) ≠ "{auth["governing_clause"]}"')
    elif row.get("address_review"):
        tests.append(f'("{row["source_clause"]}" : String) ≠ "{auth["clause"]}"')
    return tests


def prove_evidence(rows, output):
    groups = defaultdict(list)
    for row in rows:
        groups[row["subject"]].append(row)
    modules = ["UKLaw.Interpretation.RemovalEvidence"]
    if any(row.get("recall_bands") for row in rows):
        modules.extend(["UKLaw.Legislation.SentencingRecall", "UKLaw.Interpretation.Commencement"])
    checks = [*("import " + m for m in modules), "",
              "open Std.Time UKLaw UKLaw.Interpretation",
              "open RemovalAuthority RemovalEvidence EventCommencement",
              "set_option maxHeartbeats 0", ""]
    summary = []
    for item, items in sorted(groups.items()):
        results = [assessment(r) for r in items]
        result = next(v for v in ("established", "unverified", "ruledOut") if v in results)
        summary.append({"reported_subject": item, "reviewed_clause_ending_by_audit_day": result,
                        "records": [{"effect": r["effect_uri"], "authority": r["authority"],
                                     "publisher_address": r["source_clause"],
                                     "verified_clause": (r["source_authority"] or {}).get("clause"),
                                     "governing_clause": (r["source_authority"] or {}).get("governing_clause"),
                                     "basis": r["evidence_class"],
                                     "clause_reading": outcome} for r, outcome in zip(items, results, strict=True)]})
        terms = ", ".join(map(term, items))
        checks.extend([f"-- Reported subject {item}",
                       f"example : anyEnd {day_term(str(AS_OF))} [{terms}] = .{result} := by decide +kernel"])
        for row in items:
            for test in specific_proofs(row):
                checks.append(f"example : {test} := by decide +kernel")
        checks.append("")
    require(sum(len(x["records"]) for x in summary) == len(rows), "Lost records while grouping subjects")
    proof = output / "proofs/SubjectEvidence.lean"
    ledger = output / "reported-subjects.jsonl.gz"
    write_rows(ledger, summary)
    proof.write_text("\n".join(checks), encoding="utf-8")
    subprocess.run(["lake", "build", *modules], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {proof.name: digest(proof)}, {
        "subject_ledger_sha256": digest(ledger), "subject_evidence_model_sha256": digest(MODEL),
        "subject_evidence_generator_sha256": digest(Path(__file__)),
        "reviewed_clause_ending_by_audit_day": dict(Counter(x["reviewed_clause_ending_by_audit_day"] for x in summary))}
