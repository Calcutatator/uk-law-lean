"""Verify selected Judicial Committee appeal procedures against official sources."""

import argparse
import json
import re
import subprocess
from datetime import datetime, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .financial_repeal import made_day
from .judgment_sources import VisibleHTML
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources
from .uksc_catalogue import DocketHTML, docket_capture

COURT = "https://jcpc.uk"
FORMER, CURRENT = "uksi/2009/224", "uksi/2024/997"
INPUTS = CACHE / "privy-council-procedure"
OUTPUT = Path("results/2026-12-11/privy-council-procedure")
MODEL = Path("UKLaw/Legislation/PrivyCouncilProcedure.lean")

CURRENT_TERMS = {
    "article/1": ("day after the day on which it is made, except as provided in article 2",),
    "article/2/2": ("come into force as provided in rule 1",),
    "article/3": ("revoked on the date on which", "subject to the transitional provision made in rule 63"),
    "schedule/paragraph/1": ("come into force on 2nd December 2024",),
    "schedule/paragraph/2/1": ("civil and criminal appeals", "general appellate jurisdiction"),
    "schedule/paragraph/4/2": ("legally represented by a solicitor or counsel must be a portal party",),
    "schedule/paragraph/4/3": ("not legally represented may be a portal party or a non-portal party",),
    "schedule/paragraph/6/1": ("may extend or shorten any time limit",),
    "schedule/paragraph/6": ("after the time limit has expired",),
    "schedule/paragraph/6/3": ("Registrar may extend the time limits", "determination of the application for public funding"),
    "schedule/paragraph/6/4/a": ("next day on which the Registry is open",),
    "schedule/paragraph/6/4/b": ("expires at midnight", "local time of the place where the person does the act"),
    "schedule/paragraph/7/2": ("a portal party must file all documents via the portal",),
    "schedule/paragraph/7/4": ("day it is delivered or sent electronically", "notification provided by the service to the sender"),
    "schedule/paragraph/13/1": ("within 56 days", "refusing permission to appeal (if later)"),
    "schedule/paragraph/13/8": ("Registrar shall issue the application for permission",),
    "schedule/paragraph/19/1": ("grants permission to appeal, rules 20 and 21 shall not apply",),
    "schedule/paragraph/19/1/a": ("stand as the notice of appeal",),
    "schedule/paragraph/19/1/b": ("limited to those for which permission has been granted",),
    "schedule/paragraph/19/1/c": ("within 14 days of the grant", "an intention to proceed with the appeal"),
    "schedule/paragraph/19/2": ("each respondent", "any person who was an intervener in the court below"),
    "schedule/paragraph/19/3": ("non-portal party", "file a certificate of service"),
    "schedule/paragraph/20/1": ("has exercised its discretion to grant permission", "as of right", "granted final leave"),
    "schedule/paragraph/20/2": ("within 56 days", "granting permission or final leave to appeal"),
    "schedule/paragraph/63": ("Unless the Judicial Committee or the Registrar directs otherwise",),
    "schedule/paragraph/63/a": ("appeals which were proceeding before these Rules came into effect",),
    "schedule/paragraph/63/b": ("under rules 11 and 18 of the 2009 Rules before these Rules came into effect",),
}


def docket(directory: Path, key: str, expected: dict) -> dict:
    path = "/cases/" + key
    cached = docket_capture(directory, path)
    html = cached.read_text(encoding="utf-8")
    parser = DocketHTML()
    parser.feed(html)
    parser.close()
    identities = [value for value in parser.fields["case-id"] if re.fullmatch(r"JCPC/\d{4}/\d{4}", value)]
    require(len(identities) == 1 and identities[0].lower().replace("/", "-") == key, f"Wrong case at {path}")
    for field, value in expected.items():
        require(parser.fields.get(field) == [value], f"The court's {field} changed at {path}")
    return {"url": COURT + path, "sha256": digest(cached),
            "title": parser.fields["case-title"][0], "published_fields": expected}


def read_evidence(directory: Path) -> dict:
    official = OfficialSources(CACHE / "official", offline=True)
    feeds = json.loads((directory / "effects.json").read_bytes())
    changes = {}
    for act in (FORMER, CURRENT):
        require(feeds[act]["path"] == f"/changes/affected/{act}/data.feed", f"Wrong effects feed for {act}")
        changes[act] = complete_changes(official, feeds[act])
    require(not changes[CURRENT], "The official changes feed now records an effect on the 2024 Order")
    original = official.document(CURRENT, "made")
    former = official.document(FORMER, "made")
    now = checked(original, CURRENT, CURRENT_TERMS)
    then = checked(former, FORMER, {
        "article/1": ("come into force on 21st April 2009", "article 4(2)", "1st October 2009"),
        "schedule/paragraph/11/1": ("Every application to the Judicial Committee for permission to appeal",),
        "schedule/paragraph/18/1": ("Every notice of appeal",),
    })
    order_day = made_day(original)
    new_start, = printed_date(now["schedule/paragraph/1"])
    old_start = printed_date(then["article/1"])[0]
    revoked, = [change for change in changes[FORMER] if change["affected_label"] == "Order" and
                change["type"] == "revoked" and change["affecting_act"] == CURRENT and
                change["affecting_label"] == "art. 3"]
    require(any(stage["day"] == new_start for stage in revoked["stages"]),
            "The former Order's revocation entry has a different date")

    bermuda = docket(directory, "jcpc-2024-0094", {
        "date-of-issue": "19 November 2024", "judgment-date": "19 March 2026",
        "neutral-citation-number": "[2026] UKPC 11",
    })
    sinclair = docket(directory, "jcpc-2025-0066", {
        "date-of-issue": "14 July 2025", "pta-decision-date": "10 December 2025", "pta-outcome": "Granted",
    })
    path = docket_capture(directory, "/cases/jcpc-2025-0066")
    html = VisibleHTML()
    html.feed(path.read_text(encoding="utf-8"))
    visible = " ".join("".join(html.content).split())
    lower, = re.findall(r"On (\d+ \w+ \d+), the Guernsey Court of Appeal held that", visible)
    require("Case origin PTA" in visible, "The origin of the Sinclair docket differs")
    dates = {"rule_2009_start": old_start, "made": str(order_day),
             "order_ordinary_start": str(order_day + timedelta(days=1)), "rule_2024_start": new_start,
             "bermuda_issue": day(bermuda["published_fields"]["date-of-issue"]),
             "bermuda_judgment": day(bermuda["published_fields"]["judgment-date"]),
             "sinclair_lower_decision": day(lower),
             "sinclair_issue": day(sinclair["published_fields"]["date-of-issue"]),
             "sinclair_grant": day(sinclair["published_fields"]["pta-decision-date"])}
    return {
        "as_of": str(AS_OF),
        "current_order": {**reference(original), "checked_clauses": list(now),
                          "changes": feeds[CURRENT]},
        "former_order": {**reference(former), "checked_clauses": list(then),
                         "changes": feeds[FORMER], "revocation": revoked},
        "dockets": {"bermuda_2024_0094": bermuda, "sinclair_2025_0066": sinclair},
        "dates": dates,
    }


def day(label: str) -> str:
    return datetime.strptime(label, "%d %B %Y").date().isoformat()


def proof_source(evidence: dict) -> str:
    dates = {key: day_term(value) for key, value in evidence["dates"].items()}
    return f"""import UKLaw.Legislation.PrivyCouncilProcedure

open Std.Time UKLaw UKLaw.Legislation.PrivyCouncilProcedure

set_option maxRecDepth 4096

namespace PrivyCouncilSourceChecks

theorem checkedTransition :
    oldRulesStart = {dates['rule_2009_start']} ∧
    orderStart {dates['made']} = {dates['order_ordinary_start']} ∧
    newRulesStart = {dates['rule_2024_start']} := by decide

theorem bermudaIssueAndJudgmentBracketChange :
    compare ({dates['bermuda_issue']} : PlainDate) newRulesStart = .lt ∧
    compare ({dates['bermuda_judgment']} : PlainDate) newRulesStart = .gt := by decide

theorem bermudaDocketAloneLeavesLaterDirectionAndSavingsUnresolved :
    rulesEdition {dates['bermuda_judgment']} ⟨.unverified, .unverified, .unverified⟩ =
      .unverified := by decide

theorem sinclairOrdinaryIntentionDay :
    compare ({dates['sinclair_lower_decision']} : PlainDate) newRulesStart = .gt ∧
    rulesEdition {dates['sinclair_issue']} ⟨.ruledOut, .ruledOut, .unverified⟩ = .rules2024 ∧
    nominalLastDay (.proceedAfterCommitteeGrant {dates['sinclair_grant']}) =
      some {day_term('2025-12-24')} := by decide

theorem sinclairFilingTimeAndLaterRefusalAreUnresolved :
    nominalLastDay (.requestPermission {dates['sinclair_lower_decision']} .unverified) = none ∧
    filingBeforeBoundary none (some (CivilInstant.beginningOfDay {day_term('2025-12-25')})) =
      .unverified := by decide

theorem laterRefusalControlsPermissionClock :
    nominalLastDay (.requestPermission {day_term('2025-01-03')} (.refusedOn {day_term('2025-01-15')})) =
      some {day_term('2025-03-12')} := by decide

theorem nextRegistryOpeningAndLocalMidnight :
    registryDeadlineExclusive (.appealAsOfRightOnFinalLeave {day_term('2025-01-04')})
      [.ruledOut, .ruledOut, .established] .ordinary =
      some (CivilInstant.beginningOfDay {day_term('2025-03-04')}) := by decide

theorem deadlineAtLocalMidnightIsExclusive :
    let midnight := CivilInstant.beginningOfDay {day_term('2025-03-04')}
    filingBeforeBoundary (some midnight) (some midnight) = .ruledOut := by decide

theorem unknownOpeningDayLeavesDeadlineUnverified :
    registryDeadlineExclusive (.appealOnLowerDiscretionaryGrant {day_term('2025-01-04')})
      [.ruledOut, .unverified, .established] .ordinary = none := by decide

theorem trackedDeliveryUsesTheConfirmedDelivery :
    let delivered := CivilInstant.beginningOfDay {day_term('2025-03-03')}
    ordinaryFilingInstant false (.deliveredByTrackedService delivered) = some delivered ∧
    ordinaryFilingInstant true (.deliveredByTrackedService delivered) = none := by decide

end PrivyCouncilSourceChecks
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources", type=Path, default=INPUTS)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = read_evidence(args.sources)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "PrivyCouncilSourceChecks.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["model_sha256"] = digest(MODEL)
    result["generated_proof_sha256"] = digest(proof)
    if args.expect:
        require(json.loads(args.expect.read_bytes()) == result, "The procedure receipts changed on replay")
    json_file(args.output / "sources.json", result)


if __name__ == "__main__":
    main()
