"""Check the two 2010 street-trading application conditions and the Bournemouth succession rule."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2010/street-trading")
MODULE = "UKLaw.Legislation.StreetTrading2010"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
BOURNEMOUTH, MANCHESTER = "ukla/2010/2", "ukla/2010/3"
COUNCILS = {BOURNEMOUTH: "Bournemouth Borough Council", MANCHESTER: "Manchester City Council"}
INTERPRETATION, ADOPTION = "ukpga/1978/30", "ukpga/1982/30"
ORDER, TRANSFER = "uksi/2018/648", "uksi/2008/2867"
EXCLUSION, SAVING = "uksi/2009/486", "uksi/2026/169"
DAY = str(AS_OF)
CONDITION = "This Act applies so long as any resolution by the council under section 3 of the 1982 Act remains in force."


def words(doc, item):
    return {k: " ".join(v) for k, v in source_words(doc, item).items()}


def checked_effects(sources, item):
    feed = feed_for(sources, item)
    require(feed["complete"], "Incomplete changes feed " + item)
    rows = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    require(feed["total_reported"] == len(rows) and all(e["affected_act"] == item for e in rows),
            "Check effect count and identity for " + item)
    return rows


def require_all(w, checks):
    for p, fragment in checks:
        require(fragment in w[p], "Review " + p)


def check_act(w, council):
    require_all(w, [
        ("section/2", "Local Government (Miscellaneous Provisions) Act 1982 (c. 30)"),
        ("section/2", "“the council” means the " + council + ";"),
        ("section/4/1", "the provisions of Schedule 4 to the 1982 Act shall apply with the following modifications"),
        ("section/4/2", "In paragraph 1(1), for the definition of “street trading”")])
    require(w["section/3"] == CONDITION, "Check local application condition")
    require(not any(re.search(r"comes? into force|commencement|commenced|appointed day|shall have effect from", t, re.IGNORECASE)
                    for t in w.values()), "Review possible express commencement")


def local_acts(sources):
    acts = {}
    for key, council in COUNCILS.items():
        doc = sources.document(key, "enacted")
        assent = read_assent(doc)["day"]
        w = authority_passages(doc, key)[0]
        check_act(w, council)
        preamble, = [text(e) for e in doc.root.iter(LEG + "PrimaryPreamble")]
        require(council in preamble and "Certain powers relating to street trading" in preamble
                and "are exercisable by the council" in preamble, "Check enactment recital")
        service = text(next(doc.root.iter(LEG + "BlockAmendment")))
        require(service.startswith("“street trading” means, subject to sub-paragraph (2) below")
                and "the supplying of or offering to supply any service in a street for gain or reward" in service,
                "Review inserted definition")
        require(not checked_effects(sources, key), "Review later change against " + key)
        acts[key] = {"assent": assent, "council": council, "condition": w["section/3"], "indexed_effects": 0,
                     "specified_schedule_day": None, "resolution_text_captured": False,
                     "resolution_in_force_at_review": "unverified"}
    require(acts[BOURNEMOUTH]["assent"] == acts[MANCHESTER]["assent"], "Review assent days")
    return acts


def national_rules(sources, assent):
    default = words(sources.document(INTERPRETATION + "/section/4", assent), INTERPRETATION)
    require(default["section/4/b"] == "where no provision is made for its coming into force, at the beginning "
            "of the day on which the Act receives the Royal Assent.", "Review general default")
    historical, reviewed = (words(sources.document(ADOPTION + "/section/3", day), ADOPTION) for day in (assent, DAY))
    require(historical == reviewed and reviewed["section/3"] ==
            "A district council may resolve that Schedule 4 to this Act shall apply to their district and, "
            "if a council so resolve, that Schedule shall come into force in their district on such day "
            "as may be specified in the resolution.", "Review Schedule 4 adoption")
    schedule = sources.document(ADOPTION + "/schedule/4", assent)
    require_all(words(schedule, ADOPTION), [
        ("schedule/4/paragraph/1/2", "not street trading for the purposes of this Schedule"),
        ("schedule/4/paragraph/2/1", "may by resolution designate any street"),
        ("schedule/4/paragraph/2/2", "the designation of the street shall take effect")])
    notes = [text(n) for n in schedule.root.iter(LEG + "Commentary")]
    linked = {k: [line for line in notes if "applied (with modifications) (8.4.2010) by " + council in line]
              for k, council in COUNCILS.items()}
    require(all(len(lines) == 1 for lines in linked.values()), "Check corresponding editorial application notes")
    return {"default": default["section/4/b"], "adoption": reviewed["section/3"], "editorial_links": linked}


def transfer_rule(sources):
    order = sources.document(ORDER, "made")
    w = words(order, ORDER)
    require("sections 7, 11, 12 and 13 of the Local Government and Public Involvement in Health Act 2007"
            in enabling_sources(order)[0], "Review section 7 order")
    require_all(w, [
        ("article/1", "comes into force on the day after the day on which the Order is made"),
        ("article/3/1", "areas of the districts of Bournemouth, Christchurch and Poole"),
        ("article/3/3", "Bournemouth, Christchurch and Poole Council, is established as the sole principal authority"),
        ("article/3/4/a", "is not a local authority"),
        ("article/4/1/a", "county and borough of Bournemouth are abolished"),
        ("article/4/1/b", "Bournemouth Borough Council is wound up and dissolved")])
    made, = [date.fromisoformat(e.get("Date")) for e in order.root.iter(META + "Made")]
    start = str(made + timedelta(days=1))
    change, = printed_date(w["article/4/1"])
    require(start < change <= DAY and printed_date(w["article/3/4"]) == (change,) and
            not checked_effects(sources, ORDER), "Review order timing or later effects")
    w = words(sources.document(TRANSFER, change), TRANSFER)
    require_all(w, [
        ("regulation/1/2", "general application"),
        ("regulation/2/1", "will cease to exist on the reorganisation date"),
        ("regulation/2/1", "sole principal authority for an area"),
        ("regulation/2/2/a", "area of the single tier council includes that of the predecessor council"),
        ("regulation/3/3", "substituted the name of its related single tier council"),
        ("regulation/3/4", "immediately before the reorganisation date"),
        ("regulation/3/4", "continue to apply to, but only to, the area"),
        ("regulation/3/5", "by reason only of a resolution passed or order made by that council"),
        ("regulation/3/5/a", "the related single tier council"),
        ("regulation/3/6", "includes a local and personal Act")])
    reg3 = {k: v for k, v in w.items() if k.startswith("regulation/3/")}
    require(reg3 == words(sources.document(TRANSFER + "/regulation/3", DAY), TRANSFER),
            "Check subsequent changes to regulation 3")
    rows = checked_effects(sources, TRANSFER)
    starts = [e for e in rows if re.match(r"reg\. [123](?:\D|$)", e["affected_label"])]
    day, = printed_date(w["regulation/1/1"])
    require({e["affected_label"] for e in starts} == {"reg. 1", "reg. 2", "reg. 3"} and len(starts) == 3 and
            all(e["type"] == "coming into force" and e["affecting_act"] == TRANSFER and e["stages"][0]["day"] == day
                for e in starts) and day < change, "Revisit relevant regulation effects")
    whole, = [e for e in rows if e["affected_label"] == "Regulations"]
    require(whole["affecting_act"] == SAVING and whole["type"] == "continued (temp.)", "Review later saving")
    saving = words(sources.document(SAVING, "made"), SAVING)
    require_all(saving, [("regulation/4", "saving and transitional provisions in relation to plan making"),
                         ("schedule/1/paragraph/2/2/f", "Transitional Arrangements) (No.2) Regulations 2008")])
    exclusion = words(sources.document(EXCLUSION, "made"), EXCLUSION)
    require_all(exclusion, [("regulation/3/2", "Regulation 4 of the 2008 Regulations"),
                            ("regulation/3/2/a", "categorisation of a predecessor council")])
    return {"order_made": str(made), "order_start": start, "change": change, "regulations_start": day,
            "indexed_regulation_effects": len(rows), "regulation_3_passages_matched": len(reg3),
            "planning_saving": whole["id"], "area_preserved": "former Bournemouth only, subject to proof"}


def evidence(sources):
    acts = local_acts(sources)
    assent = acts[BOURNEMOUTH]["assent"]
    rules = national_rules(sources, assent)
    transfer = transfer_rule(sources)
    return {"acts": acts, "national": rules, "transfer": transfer,
            "dates": {"assent": assent, "reorganisation": transfer["change"], "reviewed": DAY},
            "source_hashes": dict(sorted(sources.used.items()))}


def proof_source(result):
    tests = [f"{term} = {day_term(value)}" for term, value in result["dates"].items()]
    for item, name in [(BOURNEMOUTH, "bournemouth"), (MANCHESTER, "manchester")]:
        value = result["acts"][item]["resolution_in_force_at_review"]
        require(value == "unverified", "Review external evidence and update proof")
        tests.extend([f"application (evidenceAtReview .{name}) = .condition .{value}",
                      f"modification (evidenceAtReview .{name}) = .condition .{value}"])
    tests.extend([
        "council .bournemouth (reorganisation.addDays (-1)) = .bournemouth",
        "council .bournemouth reorganisation = .bcp",
        "council .manchester reorganisation = .manchester",
        "application {city with day := assent.addDays (-1)} = .beforeCommencement",
        "application {city with day := assent} = .condition .established",
        "application {city with day := reviewed.addDays 1} = .beyondReview",
        "application city = .condition .established",
        "modification city = .condition .established",
        "application {city with records := [designation]} = .condition .ruledOut",
        "application {city with records := [designation], complete := false} = .condition .unverified",
        "application {city with records := [designation, adopted], complete := false} = .condition .established",
        "application {city with records := [consent], complete := false} = .condition .unverified",
        "application {city with records := [ended]} = .condition .ruledOut",
        "application {city with records := [uncertain]} = .condition .unverified",
        "application {city with records := [noDate]} = .condition .established",
        "modification {city with records := [noDate]} = .condition .unverified",
        "modification {city with records := [futureDate]} = .condition .ruledOut",
        "application {city with records := [old]} = .condition .ruledOut",
        "application coast = .condition .established",
        "application {coast with transfer := openCase} = .condition .unverified",
        "application {coast with transfer := displaced} = .condition .ruledOut",
        "application {coast with area := .christchurch} = .outsideOriginalArea",
        "application {coast with area := .poole} = .outsideOriginalArea",
        "application {coast with day := reorganisation.addDays (-1), transfer := openCase} = .condition .established",
        "application {coast with localActOtherwiseOperative := .unverified} = .condition .unverified",
        "serviceLimb coast paid = .condition .established",
        "serviceLimb city {paid with forGainOrReward := .ruledOut} = .condition .ruledOut",
        "serviceLimb city {paid with noExclusion := .unverified} = .condition .unverified",
        "serviceLimb (evidenceAtReview .manchester) paid = .condition .unverified"])
    code = f"import {MODULE}\n\nopen {MODULE}\n\nnamespace UKLaw.CheckedStreetTrading2010\n"
    code += """
-- Synthetic examples only. Neither council resolution was supplied.
def clear : Continuity := ⟨.established, .established, .established⟩
def openCase : Continuity := {clear with appliedImmediatelyBefore := .unverified}
def displaced : Continuity := {clear with noDisplacingProvision := .ruledOut}
def adopted : Record := ⟨.adoption, .manchester, .established, .established, some assent⟩
def old : Record := {adopted with madeBy := .bournemouth}
def designation : Record := {adopted with kind := .streetDesignation}
def consent : Record := {adopted with kind := .licenceOrConsent}
def ended : Record := {adopted with remainsInForce := .ruledOut}
def uncertain : Record := {adopted with remainsInForce := .unverified}
def noDate : Record := {adopted with scheduleDay := none}
def futureDate : Record := {adopted with scheduleDay := some (reviewed.addDays 1)}
def city : Review := ⟨.manchester, .manchester, reviewed, clear, [adopted], true, .established⟩
def coast : Review := ⟨.bournemouth, .oldBournemouth, reviewed, clear, [old], true, .established⟩
def paid : Service := ⟨.established, .established, .established, .established⟩

"""
    for i, test in enumerate(tests, 1):
        code += f"theorem check{i:03} : {test} := by decide +kernel\n"
    return code + "\nend UKLaw.CheckedStreetTrading2010\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    result = evidence(OfficialSources(CACHE / "official", offline=not args.download))
    capture = OUTPUT / "capture.json"
    require(json.loads(capture.read_bytes()) == result["source_hashes"], "Changed legislation captures")
    result["capture_sha256"] = digest(capture)
    paths = [MODEL, Path("UKLaw/Core.lean")]
    paths.extend(Path("audit") / f"{name}.py" for name in (
        "street_trading_2010", "commencement_catalogue", "primary_cohort", "primary_scope",
        "primary_cohort_sources", "primary_commencement", "collect_effects", "recovered_appointments",
        "provision_assessment", "provision_commencement", "sources"))
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        manifest_write(draft / "sources.json", result)
        require(args.expect is None or (draft / "sources.json").read_bytes() == args.expect.read_bytes(),
                "Street trading replay differs")
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, {len(result['source_hashes'])} captures, two open resolution conditions.")


if __name__ == "__main__":
    main()
