"""Verify the dates and full-commencement dependencies of Welsh education modifications."""

import argparse
import json
import re
from pathlib import Path
from urllib.parse import urlencode

from .appointment_amendments import full_clause, receipt
from .bulk import json_file
from .bulk_inputs import digest
from .clml import read_document
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import WELSH_EDUCATION_PERIODS, enabling_sources, parent_title, source_words
from .instrument_dates import DAY
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import citation_and_qualifier, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OPEN_SEARCH, TNA, OfficialSources, identifier
from .welsh_education_repeal import ACT, ORDER

ASSOCIATED = "wsi/2026/72"
EARLIER = "wsi/2024/806"
LEAN = Path("UKLaw/Legislation/WelshEducationPeriodSources.lean")
DEPENDENCIES = {
    "schedule/4/paragraph/6/3/c": "section65Repeal",
    "schedule/4/paragraph/31": "higherEducationActRepeal",
}
# The semantic readings were reviewed against these as-made instruments.
REVIEWED = {
    ORDER: "da8f077049a966dddfb18faa3bdd98cc30d0bef5bce0721164a292fd11ab9246",
    ASSOCIATED: "646154e552444e733e750a7c7aa36bdbe8b39795e65ca14920e942c3066ec47c",
}
APPOINTING_ORDERS = {
    "wsi/2022/1318": "f4e99e3be2dd5c80297b5fc308632511db3bd9da82d1e903dfd37540f55469cb",
    "wsi/2023/919": "755a510761a8ee5c5c597874d90b0f007587a2bc9ff1152a6deef2d38caec3f6",
    "wsi/2023/1106": "945437acb60d3801d50f6fcadc8be49c2a1f67cd14963f1b2574a87109e035d6",
    EARLIER: "9c014f32fdcc231c299413fc87c0a61db1d703026982319432a4e507f10cedc5",
    "wsi/2025/432": "3f6d309af5f9b75f5b9d69125974d553f09628c5e5057d530cb026a1489c5a0d",
    "wsi/2025/966": "3c30aa01d8371626a418eeb9f7d12ef3f39b9a05b67fd46f690d99bae9984d29",
    ORDER: REVIEWED[ORDER],
}
AMENDMENT = "wsi/2024/217"
OTHER_FAMILY_INSTRUMENTS = {
    AMENDMENT: "1200ba4a4d15c9cc8792c827a7478cb7f5c6fd434ed4a3dafd2e77759ee6b41f",
    "wsi/2024/803": "97697b3e4a701dfc6463809e3714ed8e0e12d8ad7448e1bfa982871d8cc38205",
    "wsi/2024/1126": "7c0ad48cb59106f3bbd0d307ad15b544f5a7e67a66687280de40d0cb0f30bb1f",
    "wsi/2025/435": "4853ab3c4022982246ca28604160c6518d614fbdafbe65c5c8bfb7a32d99e908",
    ASSOCIATED: REVIEWED[ASSOCIATED],
}
WINDOWS = (
    ("monitoringLegacyFunding", ORDER, "article/4/2", None, ("article/4/4/a",)),
    ("qualityOfUnregisteredProviders", ORDER, "article/4/3", None, ("article/4/4/b", "article/4/5")),
    ("financialSupportDirections", ORDER, "article/5/1", None, ("article/5/2", "article/5/3")),
    ("regulatedInstitutionInformation", ORDER, "article/6/1", None, ("article/6/2",)),
    ("higherEducationAssessment", ORDER, "article/18/2", None, ("article/18/3",)),
    ("careersApprovedPlan", ORDER, "article/19/2", "article/19/2/a", ("article/19/3/a",)),
    ("careersLegacyFunding", ORDER, "article/19/2", "article/19/2/b", ("article/19/3/b",)),
    ("definitionOfLegacyFundedUniversity", ORDER, "article/20/2", "article/20/2/a", ("article/20/3/a", "article/20/3/c")),
    ("definitionOfRegulatedUniversity", ORDER, "article/20/2", "article/20/2/b", ("article/20/3/b",)),
    ("childrensCommissionerReview", ORDER, "article/21/2", None, ("article/21/3",)),
    ("olderPeoplesCommissionerFunctions", ORDER, "article/21/2", None, ("article/21/4",)),
    ("olderPeoplesCommissionerArrangements", ORDER, "article/21/2", None, ("article/21/5",)),
    ("applicationAndAcceptanceInformation", ORDER, "article/23/1", None, ("article/23/2", "article/23/3")),
    ("childrensCommissionerArrangements", ASSOCIATED, "regulation/1/3", "regulation/3/2", ("regulation/3/3",)),
)


def read_period(wording: str, end_wording: str, separate_end: bool, index, title: str) -> dict:
    start = re.search(rf"beginning with ({DAY})", wording) or re.search(rf"comes into force on ({DAY})", wording)
    require(start is not None, f"Missing start of transitory period in {wording!r}")
    begins, = printed_date(start[1])
    if end := re.search(rf"ending with ({DAY})", end_wording):
        closes, = printed_date(end[1])
        require(begins <= closes, "The transitory period ends before it begins")
        return {"starts": begins, "ending": "endOfDay", "day": closes}
    marker = "the coming into force in full of"
    if marker in end_wording:
        target = end_wording.split(marker, 1)[1].strip()
    else:
        require(separate_end and wording.endswith(marker + "—"), f"Unresolved ending in {end_wording!r}")
        target = end_wording
    citation, rest = citation_and_qualifier(target)
    owner = re.split(r" in the case of ", rest, maxsplit=1, flags=re.I)[0].casefold()
    require(owner in {"to the act", "to the " + title.casefold()}, f"Unexpected dependency owner in {target!r}")
    provision, = index.resolve(citation)
    require(provision in DEPENDENCIES, f"Unexpected full-commencement dependency {provision}")
    return {"starts": begins, "ending": "fullCommencement", "trigger": DEPENDENCIES[provision], "trigger_provision": provision}


def reviewed_family(sources: OfficialSources, title: str) -> dict:
    query = urlencode({"title": title, "results-count": 100})
    catalogue = sources.read(f"{TNA}/wsi/data.feed?{query}")
    expected = APPOINTING_ORDERS | OTHER_FAMILY_INSTRUMENTS
    entries = catalogue.root.findall(ATOM + "entry")
    registered = {identifier(e.findtext(ATOM + "id", "")): text(e.find(ATOM + "title")) for e in entries}
    require(len(entries) == len(expected) and set(registered) == set(expected)
            and catalogue.root.findtext(OPEN_SEARCH + "totalResults") == str(len(expected))
            and catalogue.root.find(f"./{ATOM}link[@rel='next']") is None,
            "The Welsh catalogue title selection changed")
    checked = {}
    for item, sha in expected.items():
        capture = sources.document(item, "made")
        require(capture.digest == sha, f"The reviewed family instrument {item} changed")
        preamble, _ = enabling_sources(capture)
        does_appoint_or_amend = item in APPOINTING_ORDERS or item == AMENDMENT
        require(("section 148(2)" in preamble) == does_appoint_or_amend,
                f"The cited authority at {item} requires review")
        checked[item] = {**receipt(capture), "title": registered[item], "preamble": preamble}
    earlier = sources.document("wsi/2023/919", AS_OF.isoformat())
    words = source_words(earlier, "wsi/2023/919")
    require("article/4/d" not in words and "article/4/e" not in words and "article/3/bb" in words,
            "The dated No. 2 order does not reflect the reviewed amendment")
    return {"catalogue": receipt(catalogue), "instruments": checked, "dated_no_2_order": receipt(earlier)}


def trigger_record(sources: OfficialSources, parent, index) -> dict:
    original_words = source_words(parent, ACT)
    require(original_words["schedule/4/paragraph/6/3"] == ("Omit—",)
            and original_words["schedule/4/paragraph/6/3/c"] == ("section 65 (administration of funds by the HEFCW);",)
            and original_words["schedule/4/paragraph/31"] == ("The Higher Education (Wales) Act 2015 is repealed.",),
            "The trigger provisions in the enacted Act have changed")
    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The parent Act effects feed is incomplete")
    rows = {path: [] for path in DEPENDENCIES}
    appointing_orders = set()
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for row in effects_in_entry(entry):
                if row.get("Type") == "coming into force":
                    appointing_orders.add(identifier(row.get("AffectingURI", "")))
                label = row.get("AffectedProvisions", "")
                if label == "Sch. 4 para. 31":
                    path = "schedule/4/paragraph/31"
                elif label == "Sch. 4 para. 6(3)(c)":
                    path = "schedule/4/paragraph/6/3/c"
                else:
                    continue
                rows[path].append({"type": row.get("Type"), "instrument": identifier(row.get("AffectingURI", "")),
                                   "clause": row.get("AffectingProvisions"), "record": row.get("URI"),
                                   "timing": [dict(n.attrib) for n in row.iter(META + "InForce")]})
    require(appointing_orders == set(APPOINTING_ORDERS), "The recorded set of commencement instruments changed")
    expected = {(EARLIER, "art. 3(c)(iv)", "2024-08-01"), (ORDER, "art. 17", "2026-07-31")}
    partial = rows["schedule/4/paragraph/31"]
    require(len(partial) == len(expected) and not rows["schedule/4/paragraph/6/3/c"],
            "New effects for a full-commencement dependency require review")
    actual = set()
    for row in partial:
        stage, = row["timing"]
        require(row["type"] == "coming into force" and stage.get("Qualification") == "for specified purposes",
                "The remit of the recorded commencement changed")
        actual.add((row["instrument"], row["clause"], stage.get("Date")))
    require(actual == expected, "The effects feed's two limited dates have changed")
    earlier = sources.document(EARLIER, "made")
    earlier_words = source_words(earlier, EARLIER)
    earlier_paths = ["article/3", "article/3/c/iv", "article/3/c/iv/aa", "article/3/c/iv/bb", "article/3/c/iv/cc"]
    earlier_appointment = {path: " ".join(earlier_words[path]) for path in earlier_paths}
    require(printed_date(earlier_appointment["article/3"]) == ("2024-08-01",)
            and "paragraph 31 to the extent it omits" in earlier_appointment["article/3/c/iv"],
            "The earlier limited appointment changed")
    later = sources.document(ORDER, "made")
    later_limited = " ".join(source_words(later, ORDER)["article/17"])
    require(printed_date(later_limited) == ("2026-07-31",)
            and "to the extent it omits paragraph 4 of the Schedule" in later_limited, "The 2026 limited appointment changed")
    dated = {}
    for path in DEPENDENCIES:
        require(path in index.paths, f"Missing statutory dependency {path}")
        snapshot = sources.document(f"{ACT}/{path}", AS_OF.isoformat())
        notes = [text(n) for n in snapshot.root.iter(LEG + "Commentary") if n.get("Type") == "I"]
        dated[path] = {**receipt(snapshot), "commencement_notes": notes}
    require(sum("for specified purposes" in note for note in dated["schedule/4/paragraph/31"]["commencement_notes"]) == 2,
            "The publisher's dated paragraph 31 has different commencement annotations")
    surviving = {}
    for path in ("anaw/2015/1/section/7", "ukpga/1992/13/section/65"):
        capture = sources.document(path, AS_OF.isoformat())
        text_record = read_document(capture, AS_OF.isoformat(), include_prospective=True)
        require(any(row.status == "present" for row in text_record.targets.get(path, ())),
                f"The dated source for {path} needs review")
        surviving[path] = receipt(capture)
    return {"parent_feed": feed, "exact_effects": rows, "dated_trigger_provisions": dated,
            "instrument_family": reviewed_family(sources, parent_title(parent)),
            "incomplete_through": AS_OF.isoformat(),
            "earlier_instrument": receipt(earlier), "earlier_partial_appointment": earlier_appointment,
            "later_partial_appointment": later_limited, "dated_provisions_affected_by_future_repeal": surviving}


def build(sources: OfficialSources) -> tuple[dict, str]:
    parent = sources.document(ACT, "enacted")
    index = provisions(parent)
    captures = {item: sources.document(item, "made") for item in REVIEWED}
    for item, capture in captures.items():
        require(capture.digest == REVIEWED[item], f"The operative wording of {item} requires review")
    words = {item: source_words(capture, item) for item, capture in captures.items()}
    windows = {}
    for name, item, start_path, end_path, change_paths in WINDOWS:
        start = " ".join(words[item][start_path])
        end = " ".join(words[item][end_path]) if end_path else start
        read = read_period(start, end, end_path is not None, index, parent_title(parent))
        windows[name] = {**read, "item": item, "opening_clause": start_path, "ending_clause": end_path or start_path,
                         "starting_wording": start, "ending_wording": end,
                         "modifications": {p: full_clause(captures[item], p) for p in change_paths}}
    data = {"as_of": AS_OF.isoformat(), "enacted_act": receipt(parent), "instruments": {i: receipt(c) for i, c in captures.items()},
            "periods": windows, "full_commencement_evidence": trigger_record(sources, parent, index)}
    trigger_constructors = "\n".join(f"  | {name}" for name in DEPENDENCIES.values())
    constructors = "\n".join(f"  | {name}" for name in windows)
    reviewed = ", ".join(f".{name}" for name in windows)
    cases = []
    for name, row in windows.items():
        finish = f".endOfDay {day_term(row['day'])}" if row["ending"] == "endOfDay" else f".fullCommencement .{row['trigger']}"
        cases.append(f"  | .{name} => ⟨{day_term(row['starts'])}, {finish}⟩")
    branches = "\n".join(cases)
    lean = f"""-- Generated by python -m audit.welsh_education_periods --write.
import UKLaw.Interpretation.TransitoryPeriod

namespace UKLaw.WelshEducationPeriodSources

open Std.Time Interpretation.TransitoryPeriod

inductive Trigger where
{trigger_constructors}
deriving DecidableEq, Repr

inductive Modification where
{constructors}
deriving DecidableEq, Repr

def reviewedModifications : List Modification := [{reviewed}]

def period : Modification → Period Trigger
{branches}

def auditDay : PlainDate := {day_term(AS_OF.isoformat())}

def evidenceAtSnapshot : Trigger → FullCommencement :=
  fun _ => .incompleteThrough auditDay

end UKLaw.WelshEducationPeriodSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    result, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean periods differ from the checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(WELSH_EDUCATION_PERIODS, result)
    else:
        require(json.loads(WELSH_EDUCATION_PERIODS.read_bytes()) == json.loads(json.dumps(result)), "The Welsh education period evidence has changed")
    print(f"Verified the source wording and timing of {len(result['periods'])} Welsh education modifications.")


if __name__ == "__main__":
    main()
