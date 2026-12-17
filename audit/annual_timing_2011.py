"""Reconcile 2011 original primary legislation and check selected timing clauses."""

import argparse
import json
import subprocess
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import investments_2011 as funds
from . import pensions_reference_2011 as pensions
from . import welsh_measures as welsh
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort import authority_passages, primary_readings
from .primary_cohort_sources import CATALOGUE, catalogue, feed_for
from .primary_commencement import AS_OF, Rule, expected_day, prove, read_assent
from .primary_lifecycle import legal_defaults
from .provision_assessment import pinned
from .provision_commencement import day_term
from .published_inventory import catalogue_entries, read_pages
from .recovered_appointments import provisions, require
from .sources import CACHE, LEG, TNA, OfficialSources, xml_url

ROOT = Path(f"results/{AS_OF}/primary-2011")
ORIGINALS = ROOT / "primary-sources.json"
WELSH = welsh.published(2011)
CAPTURE = "5f7f33a96591f80985820a038af3042c40af6a41ad82aa2673d7829a501796dd"
MEASURES = "dd720e784300ae7c757262cdaeccab99cbedb52896588b34b561c97a9b01e657"
DEFAULTS = {"asp/2011/4", "nia/2011/2", "nia/2011/14", "nia/2011/26", "nia/2011/29",
            "ukpga/2011/2", "ukpga/2011/9", "ukpga/2011/10"}
DEPENDENCIES = set(welsh.DEPENDENCIES) | set(map(Path, (
    "audit/annual_timing_2011.py", "audit/pensions_reference_2011.py", "audit/investments_2011.py", "audit/primary_cohort.py",
    "audit/primary_lifecycle.py", "audit/primary_scope.py", "audit/commencement_catalogue.py",
    "audit/clml.py", "audit/provision_assessment.py", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Legislation/TimingConditions2011.lean", "UKLaw/Interpretation/Periods.lean", "UKLaw/Legislation/CollectiveInvestments2011.lean",
)))

# A clause is a clock for its stated subject. The passages do not in
# themselves specify which addresses the clock covers.
ORD = Rule("commencement", "byAppointment")
DAY = Rule("commencement", "daysFromAssent", 0)
NEXT = Rule("commencement", "daysFromAssent", 1)
TWO = Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 2, 0))
REVIEW = {
    "asp/2011/2": {"section/80/1": DAY},
    "asp/2011/8": {"section/33/2": Rule("fallback", "namedDay", "2012-10-01"), "section/33/3": NEXT},
    "asp/2011/11": {"section/32/2": NEXT},
    "asp/2011/12": {"section/16/2": NEXT},
    "asp/2011/13": {"section/5/2": Rule("commencement", "monthsFromAssent", 3)},
    "asp/2011/14": {"section/41/2": NEXT},
    "nia/2011/1": {"section/28/1": Rule("commencement", "daysFromAssent", 14)},
    "nia/2011/10": {"section/47/1": DAY},
    "nia/2011/27": {"section/5": Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 3, 0))},
    "ukpga/2011/1": {"section/19/1": ORD},
    "ukpga/2011/4": {"section/29/3": ORD},
    "ukpga/2011/7": {"section/4/3": Rule("earliestAppointment", "monthsAndDaysBeginningFromAssent", (0, 3, 0))},
    "ukpga/2011/8": {"section/2/2": ORD},
    "ukpga/2011/11": {"section/89/1": Rule("deemedCommencement", "namedDay", "2010-02-24")},
    "ukpga/2011/19": {"section/38/1": DAY, "section/38/2": DAY, "section/38/3": TWO, "section/38/4": ORD},
    "ukpga/2011/24": {"section/38/1": TWO},
}
OTHER = {
    "ukpga/2011/2": {"section/5/3": Rule("temporalApplication", "namedDay", "2010-11-23")},
    "ukpga/2011/9": {"section/1/3": Rule("deemedCommencement", "statutoryEvent")},
    "ukpga/2011/10": {"section/6": Rule("temporalApplication", "namedDay", "2011-04-01")},
}
WELSH_CLAUSES = {
    1: {"156/1": DAY, "156/2": ORD}, 2: {"11": TWO},
    3: {"9/2": NEXT, "9/3": ORD}, 4: {"178/1": NEXT, "178/2": TWO, "178/3": ORD},
    5: {"90/1": TWO, "90/2": ORD},
    6: {"16/1": Rule("commencement", "namedDay", "2014-10-01"), "16/2": TWO},
    7: {"33/1": TWO, "33/2": ORD},
}


def read(path):
    return json.loads(path.read_bytes())


def inventory(sources):
    require(digest(ORIGINALS) == CAPTURE and digest(WELSH / "coverage.json") == MEASURES,
            "Original source inventory changed")
    regular, measures = read(ORIGINALS), read(WELSH / "sources.json")
    receipt = read(WELSH / "coverage.json")
    for base, key in ((WELSH, "artifact_hashes"), (Path("."), "reader_hashes")):
        for path, sha in receipt[key].items():
            require(digest(base / path) == sha, f"Changed Welsh evidence at {path}")
    require(regular["year"] == measures["year"] == 2011 and regular["audit_date"] == measures["as_of"] == str(AS_OF)
            and regular["catalogue_sha256"] == measures["catalogue_sha256"] == digest(CATALOGUE),
            "Wrong original cohort")
    roster = catalogue_entries(read_pages(sources, f"{TNA}/primary/2011/data.feed?results-count=200"),
                               "primary", 2011, AS_OF)
    records = {row["act"]: row for row in catalogue(2011)}
    require(records.keys() == regular["acts"].keys(), "Ordinary roster differs")
    extra = welsh.registrations(sources, 2011)
    require(extra.keys() == measures["measures"].keys() == receipt["measures"].keys() and
            not (records.keys() & extra.keys()) and records.keys() | extra.keys() == roster.keys()
            and len(roster) == 80, "Missing, duplicate or unclassified primary registration")
    for owner, row in records.items():
        doc, entry = regular["acts"][owner], asdict(roster[owner])
        require((doc["title"], doc["source"], doc["catalogue_page_sha256"]) ==
                (entry["title"], entry["source_url"], entry["source_sha256"]) ==
                (row["title"], row["source_url"], row["source_sha256"]), f"Catalogue mismatch at {owner}")
    return regular["acts"], extra, measures["measures"], receipt["measures"]


def default_evidence(sources):
    defaults = legal_defaults(sources)
    scot = "asp/2010/10"
    act = sources.document(scot, "enacted")
    words = authority_passages(act, scot)[0]
    require(read_assent(act)["day"] == "2010-06-03" and "on or after" in words["section/1/1/a"]
            and "where no provision is made" in words["section/2/1"] and
            all("at the beginning of the day after the day on which the Bill for the Act receives Royal Assent"
                in words[path] for path in ("section/2/2", "section/58/2"))
            and "Parts 2, 4 and 5, and, in Part 6, section 55(3)" in words["section/58/3"],
            "Review Scottish default and commencement of Part 1")
    defaults["scottishParliamentAct"] = (scot + "/section/2/2", act.url)
    for maker, owner, path, day, fragment in (
        ("parliamentAct", "ukpga/1978/30", "section/4/b", "2011-03-16", "at the beginning of the day on which"),
        ("northernIrelandAct", "apni/1954/33", "section/14/1", "2011-01-25", "expiration of the day before"),
        (None, "apni/1954/33", "section/13/1", "2011-01-25", "the date on which the Bill for that Act receives"),
    ):
        historic = sources.document(owner + "/" + path.rsplit("/", 1)[0], day)
        words = " ".join(source_words(historic, owner)[path])
        require(fragment in words, f"Unverified historical default at {path}")
        if maker:
            current = sources.read(defaults[maker][1])
            require(words == " ".join(source_words(current, owner)[path]), f"Default changed at {path}")
            defaults[maker] = (defaults[maker][0], historic.url)
    return defaults


def tourism(sources, words):
    item = "nisr/2011/106"
    order = sources.document(item, "made")
    article, = source_words(order, item)["article/2"]
    changes = feed_for(sources, item)
    require(changes["complete"] and changes["total_reported"] == changes["unique_entries"] == 0
            and article == "The day appointed for the coming into operation of section 1(1), (2) and (4), "
            "and sections 2 and 3 of the Tourism (Amendment) Act (Northern Ireland) 2011 is 11th April 2011."
            and "3 years after the day appointed under subsection (4)" in words["section/6/3"]
            and "section 1(2)" in words["section/6/3"] and "may by order appoint" in words["section/6/4"],
            "Review the Tourism appointment and its dependencies")
    return {"trigger": "2011-04-11", "derived": "2014-04-11", "order": order.url,
            "article": article, "pages": changes["pages"]}


def measure(sources, owner, reg, capture, review):
    docs = {k: welsh.edition(sources, reg, k, capture[k]) for k in ("original", "original_cy")}
    dates = docs["original"]["preamble_dates"]
    require(dates and dates == docs["original_cy"]["preamble_dates"] == review["original_dates"],
            "Welsh passage and approval need review")
    original, translation = (pinned(sources, capture[k]) for k in ("original", "original_cy"))
    _words, authorities, headings = authority_passages(original, owner)
    cy = authority_passages(translation, owner)[0]
    row = {"act": owner, "maker": "welshPrimaryUnder1978", "event": "approvalInCouncil",
           "day": dates["approved_in_council"], "passed": dates["passed"], "headings": headings,
           "authority_text": authorities, "welsh_authority_text": {}, "unparsed": []}
    clauses = {}
    for suffix, rule in WELSH_CLAUSES[int(owner.rsplit("/", 1)[1])].items():
        path = "section/" + suffix
        text, cymraeg = authorities[path], cy[path]
        require("into force" in text and "i rym" in cymraeg, f"Missing bilingual timing at {owner}/{path}")
        if rule == ORD:
            matched = "order" in text and "orchymyn" in cymraeg
        elif rule == TWO:
            matched = "two months beginning" in text and ("ddau fis" in cymraeg or "ddeufis" in cymraeg)
        elif rule == DAY:
            matched = "on the day on which this Measure is approved" in text and "ar y diwrnod y cymeradwyir" in cymraeg
        elif rule == NEXT:
            matched = "day after" in text and ("ar ôl" in cymraeg or "drannoeth" in cymraeg)
        else:
            matched = "1 October 2014" in text and "1 Hydref 2014" in cymraeg
        require(matched, f"Review both texts at {owner}/{path}")
        row["welsh_authority_text"][path] = cymraeg
        clauses[path] = rule
    require(all(p in clauses for p, t in authorities.items() if "into force" in t), "Unclassified Welsh timing")
    return row, list(clauses.items()), original


def ordinary(owner, original, sources, defaults, evidence):
    initial = []
    row, _, words, _ = primary_readings(owner, original, None, provisions(original), sources, defaults, initial)
    event = row.pop("assent")
    require(event["printed_dates"] == (event["day"],) and event["day"].startswith("2011-"),
            f"Review assent at {owner}")
    row.update(day=event["day"], event="royalAssent", printed_dates=event["printed_dates"])
    row.pop("current_authority_differences")
    if owner.startswith("ukcm/"):
        prelims, = original.root.findall(".//" + LEG + "PrimaryPrelims")
        require("passed by the General Synod of the Church of England" in " ".join(" ".join(prelims.itertext()).split()),
                f"Check maker at {owner}")
    edits = dict(REVIEW.get(owner, {}))
    if owner == funds.ACT:
        evidence["funds"] = funds.verify(sources, original, row["day"])
        edits["section/84/4"] = Rule("commencement", "statutoryEvent", evidence["funds"]["first_sunday_after_passing"])
    if owner == pensions.NEW:
        days = evidence["pensions"]
        edits["section/29/7"] = Rule("deemedCommencement", "namedDay", days["section29_1_2_deemed"])
        edits["section/29/8"] = Rule("deemedCommencement", "statutoryEvent", days["section29_3_4_deemed"])
    if owner == "nia/2011/3":
        evidence["tourism"] = tourism(sources, words)
        edits["section/6/3"] = Rule("commencement", "statutoryEvent", evidence["tourism"]["derived"])
    readings = []
    raw = row.pop("readings")
    require((not raw) == (owner in DEFAULTS), f"Review original candidate set at {owner}")
    if owner in DEFAULTS:
        require(not row["headings"] and not row["unparsed"] and
                not any("comes into force" in text or "comes into operation" in text for text in words.values()),
                f"Check default at {owner}")
        row["default_source"] = defaults[row["maker"]]
        readings.append((None, Rule("commencement", "statutoryDefault")))
    for record in raw:
        path = record["clause"]
        previous = Rule(**record["rule"])
        if path in edits:
            require(previous.timing == "unresolved" or (owner, path) in {
                        ("nia/2011/3", "section/6/3"), (pensions.NEW, "section/29/7")},
                    f"Unexpected prior rule at {owner}/{path}")
            row.setdefault("superseded", []).append(record)
            previous = edits.pop(path)
        readings.append((path, previous))
    for path, rule in edits.items():
        require(path in row["unparsed"], f"Missing reviewed clause at {owner}/{path}")
        row["unparsed"].remove(path)
        readings.append((path, rule))
    for path, rule in OTHER.get(owner, {}).items():
        row["authority_text"][path] = words[path]
        readings.append((path, rule))
    return row, readings


def conditions(acts):
    checks = [
        ("asp/2011/2", "section/80/3", "commonDay", "same day for sections 1 to 7"),
        ("ukpga/2011/4", "schedule/4/paragraph/7/1", "servicesExcluded", "has a contractual duty to provide"),
        ("ukpga/2011/18", "schedule/2/paragraph/8/1", "evidence1967", "section 9(5) of the Criminal Justice Act 1967"),
        ("ukpga/2011/18", "schedule/2/paragraph/10/1", "juries1974", "section 9B(3) of the Juries Act 1974"),
    ]
    open_clauses = {(owner, r["clause"]) for owner, row in acts.items() for r in row["readings"]
                    if r["outcome"] == ("unresolvedWording",)}
    require(open_clauses == {(o, p) for o, p, *_ in checks}, "New condition requires review")
    for owner, path, model, fragment in checks:
        text = acts[owner]["authority_text"][path]
        require(fragment in text, f"Condition changed at {owner}/{path}")
        if owner == "ukpga/2011/18":
            require("has not come into force before the commencement of paragraph 1 of this Schedule" in text,
                    "Check the comparison against the commencement of paragraph 1")
        acts[owner].setdefault("conditions", {})[path] = model


def route_proof(acts, evidence, work):
    proof = work / "Origins.lean"
    checks = []
    for owner, row in acts.items():
        church = "generalSynod" if owner.startswith("ukcm/") else "unverified"
        checks.append(f'    registeredRoute "{owner}" true (.day {day_term(row["day"])}) .{church} = '
                      f'.established (.standard .{row["maker"]})')
    tourism = evidence["tourism"]
    finance = evidence["funds"]
    checks.extend((
        (f'    readClause .northernIrelandAct {day_term(tourism["trigger"])} .commencement (.monthsFromAssent 36) '
        f'.unconditional = .dated .commencement {day_term(tourism["derived"])}'),
        f'    firstSundayAfter {day_term(finance["passing"])} = some {day_term(finance["first_sunday_after_passing"])}',
    ))
    proof.write_text("""import UKLaw.Interpretation.PrimaryInventory
import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Legislation.CollectiveInvestments2011
import UKLaw.Legislation.TimingConditions2011

open UKLaw.Interpretation.PrimaryInventory UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Legislation.CollectiveInvestments2011

set_option maxHeartbeats 0
set_option maxRecDepth 8192

""" + "\n".join(f"theorem routesAndDateDependencies{i} :\n" + " ∧\n".join(checks[i:i+10])
               + " := by\n  decide +kernel\n" for i in range(0, len(checks), 10)))
    subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
    return {"file": proof.name, "sha256": digest(proof), "checks": len(checks)}


def verify(work):
    sources = OfficialSources(CACHE / "official", offline=True)
    regular, extra, records, measures = inventory(sources)
    defaults = default_evidence(sources)
    evidence = {"pensions": pensions.run(offline=True, expect=True)["days"]}
    acts, cases = {}, []
    for owner in sorted([*regular, *extra], key=lambda k: (k.split("/")[0], int(k.rsplit("/", 1)[1]))):
        if owner in extra:
            row, readings, original = measure(sources, owner, extra[owner], records[owner], measures[owner])
        else:
            original = pinned(sources, regular[owner]["original"])
            row, readings = ordinary(owner, original, sources, defaults, evidence)
        require(original.url == xml_url(owner, "enacted")
                and original.root.get("IdURI", "").replace("http:", "https:", 1) == f"{TNA}/id/{owner}"
                and original.root.get("DocumentURI", "").replace("http:", "https:", 1) == original.url.removesuffix("/data.xml")
                and readings, f"Wrong or unassessed enactment at {owner}")
        row["original"] = {"url": original.url, "sha256": original.digest}
        row["readings"] = []
        for path, rule in readings:
            result = expected_day(row["maker"], row["day"], rule)
            require(result[:2] != ("dated", "commencement") or result[2] >= row["day"],
                    f"Pre-enactment date treated as ordinary commencement at {owner}/{path}")
            cases.append((row["maker"], row["day"], rule, result))
            row["readings"].append({"clause": path, "rule": asdict(rule), "outcome": result,
                                    "proof_file": f"Verified{(len(cases)-1)//32:03d}.lean",
                                    "check_number": (len(cases)-1) % 32 + 1})
        acts[owner] = row
    conditions(acts)
    return {"as_of": str(AS_OF), "year": 2011, "registrations": len(acts), "acts": acts,
            "series": dict(Counter(k.split("/")[0] for k in acts)),
            "events": dict(Counter(r["event"] for r in acts.values())),
            "counts": dict(Counter(":".join(outcome[:2]) for *_, outcome in cases)),
            "default_readings": len(DEFAULTS), "unparsed_passages": sum(len(a["unparsed"]) for a in acts.values()),
            "proofs": prove(cases, work) + [route_proof(acts, evidence, work)],
            "sources": {str(p): digest(p) for p in (ORIGINALS, CATALOGUE, WELSH / "coverage.json",
                                                    pensions.OUTPUT / "coverage.json")},
            "references": evidence, "source_hashes": dict(sorted(sources.used.items())),
            "model_and_parser_hashes": {str(p): digest(p) for p in sorted(DEPENDENCIES)},
            "in_force_denominator": None}


def run(output, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = verify(work)
        json_file(work / "coverage.json", result)
        if expected:
            require(expected.name == "coverage.json" and
                    all((expected.parent / f.name).read_bytes() == f.read_bytes() for f in work.iterdir())
                    and {f.name for f in expected.parent.glob("*.lean")} == {f.name for f in work.glob("*.lean")},
                    "Review changes to the 2011 proofs or inputs")
        output.mkdir(exist_ok=True)
        for file in work.iterdir():
            file.replace(output / file.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "primary-timing")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.output, args.expect)
    print(result["series"], result["counts"], result["unparsed_passages"])
