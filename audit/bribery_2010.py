"""Bribery Act 2010. Pin two editions and exercise selected offence elements and savings."""

import argparse
import hashlib
import re
import subprocess
from collections import Counter
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory

from . import appointment_capture_2010 as intake
from . import provision_assessment as audit
from . import westminster_orders_2010 as orders
from .bulk import json_file
from .bulk_inputs import digest
from .numbering_2010 import normalized
from .originals_2010 import AS_OF, ROOT, read
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

OUTPUT = ROOT / "bribery"
MODEL = Path("UKLaw/Legislation/Bribery2010.lean")
ACT = "ukpga/2010/23"
ORDER = "uksi/2011/1418"
DATE = "2011-07-01"
SECTIONS = {1, 2, 3, 4, 5, 6, 7, 8, 12, 13, 17, 19}
NAMES = (".established", ".ruledOut", ".unverified")


def passages(doc):
    result = {}
    for section in doc.root.iter(LEG + "P1"):
        if section.get("id") not in {f"section-{n}" for n in SECTIONS}:
            continue
        for e in section.iter():
            if not e.get("IdURI") or not re.fullmatch("P[1-7]", e.tag.removeprefix(LEG)):
                continue
            path = e.get("IdURI").split("/id/")[-1]
            if section.get("id") == "section-17" and not audit.within(ACT + "/section/17/1", path):
                continue
            require(path.startswith(ACT + "/section/") and path not in result, "Invalid or duplicate provision")
            result[path] = normalized(e)
    require(len(result) == 158, "The selected provision set differs")
    return result


def compare(before, after):
    require(before.keys() == after.keys(), "Address set changed")
    result = {}
    for name, old in before.items():
        new = after[name]
        same = old == new
        require(old.replace("“ ", "“").replace(" ”", "”") == new.replace("“ ", "“").replace(" ”", "”"),
                f"Check changed text at {name}")
        result[name] = {"comparison": "same" if same else "definitionQuoteSpacing",
                        "enacted": hashlib.sha256(old.encode()).hexdigest(),
                        "dated": hashlib.sha256(new.encode()).hexdigest()}
    return result


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    old = read(intake.INTAKE)["acts"][ACT]["original"]
    new = read(intake.DATES)["by_act"][ACT]
    require(old["sha256"] == "630115cc38b4f2af75538276d58af6550eac0d7dfac93cca7e91eb360e4351a0"
            and new["sha256"] == "9d9d0121faa46e98211f6877c3e52c18a8ad6bccfc681cd487bc33e34289a173",
            "New edition requires review")
    original, dated = (passages(audit.pinned(sources, r)) for r in (old, new))
    matches = compare(original, dated)
    source = read(orders.OUTPUT / "coverage.json")["orders"][ORDER]
    xml = audit.pinned(sources, source["original"])
    require("to the extent that it is not already in force" in normalized(xml.root)
            and source["parent"] == ACT and source["changes"] == intake.feed_for(sources, ORDER)
            and source["changes"]["complete"] and source["changes"]["unique_entries"] == 0,
            "Recheck the commencement order")
    rule, = source["readings"]
    require(rule["clause"] == ORDER + "/article/2" and rule["day"] == DATE and rule["quality"] == "remainder"
            and "other than subsections (5) to (7)" in original[ACT + "/section/19/2"],
            "Recheck the section 19 exceptions")
    feed = intake.feed_for(sources, ACT)
    require(feed["complete"] and read(intake.EFFECTS)["feeds"][ACT] == feed, "Act effects changed")
    starts, other = {}, {}
    for *_, element in audit.raw_effects(sources, feed):
        rec = audit.effect_record(element, AS_OF)
        key = rec["affected_label"]
        if rec["type"] == "coming into force":
            stage, = rec["stages"]
            require(rec["affecting_act"] == ORDER and rec["affecting_label"] == "art. 2"
                    and stage["day"] == DATE and key not in starts, f"Check appointment at {key}")
            starts[key] = rec["id"]
        else:
            require(re.match(r"^(Sch\. 1 para\. 2 |s\. (9|10|11|17)\()", key)
                    and not key.startswith("s. 17(1)"), f"Check later change {key}")
            other[rec["id"]] = key
    selected = {f"s. {n}" for n in SECTIONS - {17, 19}} | {"s. 17(1)-(3)", "s. 19(5)-(7)"}
    require(selected <= starts.keys() and len(starts) == 32 and len(other) == 15,
            "Check the selected commencement records and saved offences")
    paths = (MODEL, Path("UKLaw/Core.lean"), Path("audit/bribery_2010.py"), Path("audit/numbering_2010.py"),
             intake.INTAKE, intake.DATES, intake.EFFECTS, orders.OUTPUT / "coverage.json")
    return {"as_of": str(AS_OF), "act": ACT, "editions": [old, new], "passages": matches,
            "comparison": dict(Counter(r["comparison"] for r in matches.values())), "order": source,
            "selected_start_entries": {k: starts[k] for k in sorted(selected)}, "other_effects": other,
            "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in paths}}


def proof():
    lines = ["import UKLaw.Legislation.Bribery2010", "open UKLaw UKLaw.Legislation.Bribery2010", ""]
    def check(expression, result):
        lines.append(f"example : {expression} = {result} := by decide +kernel")

    yes, no, unknown = NAMES
    for uk, agency in product(NAMES, repeat=2):
        law = ".uk" if uk == yes else (".unresolved" if uk == unknown or agency == unknown
                                       else ".organisation" if agency == yes else ".foreign")
        check(f"applicable {uk} {agency}", law)
    for employee, status in product(NAMES, ("performs", "contraryShown", "noContraryShown", "unresolved")):
        result = {"performs": yes, "contraryShown": no, "noContraryShown": yes if employee == yes else unknown,
                  "unresolved": unknown}[status]
        check(f"associated {employee} .{status}", result)
    for abroad, linked in product(NAMES, repeat=2):
        ordinary = no if no in (abroad, linked) else yes if abroad == linked == yes else unknown
        context = f"⟨.ruledOut, {abroad}, {linked}⟩"
        check("reaches " + context, ordinary)
        check("reachesForPrevention " + context, abroad)
    lines += [
        "private def work : FunctionFacts := ⟨.ruledOut, .established, .ruledOut, .ruledOut,",
        "    .established, .ruledOut, .ruledOut⟩",
        "private def offer : Offer := ⟨.established, .ruledOut, .ruledOut, .established,",
        "    .established, .ruledOut, .ruledOut, .established, .ruledOut⟩",
        "private def official : Official := ⟨.established, .ruledOut, .ruledOut, .ruledOut,",
        "    .unverified, .unverified, .ruledOut, .established, .ruledOut, .established, .established⟩",
        "private def receiver : Receiving := ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut,",
        "    .established, .established, .ruledOut, .established, .unverified, .ruledOut, .ruledOut, .ruledOut⟩",
        "private def abroad : Place := ⟨.ruledOut, .established, .ruledOut⟩",
        "private def organisationFacts : CompanyCase := ⟨.foreignPartnership, .established, .established,",
        "    .established, .noContraryShown, fromOffer offer official abroad .ruledOut .ruledOut,",
        "    .ruledOut, .established, .ruledOut⟩", ""]
    for breach in NAMES:
        check(f"improper work ⟨.ruledOut, .established, {breach}, .established, .established⟩", breach)
    check("sectionOne offer", yes)
    check("caseTwo offer", no)
    check("sectionOne {offer with intendsInducement := .ruledOut, knowsOrBelievesAcceptanceImproper := .established}", yes)
    check("sectionSix offer official", yes)
    check("sectionSix offer {official with foreignWrittenLawPermitsOrRequiresInfluence := .established}", no)
    check("sectionTwo receiver", yes)
    check("caseSix {receiver with performedByAnotherWithRequestAssentOrAcquiescence := .ruledOut}", no)
    for fn, name in (("caseThree", "intendsConsequentImproperPerformance"), ("caseFour", "receiptStepItselfImproper"),
                     ("caseFive", "asRewardForImproperPerformance")):
        check(fn + " {receiver with requestsAgreesOrAcceptsAdvantage := .established, " + name + " := .established}", yes)
        check(fn + " receiver", no)
    for business, adequate in product(NAMES, repeat=2):
        result = (no if business == no or adequate == yes else yes
                  if business == yes and adequate == no else unknown)
        check("prevention {organisationFacts with businessInUK := " + business +
              ", adequateProceduresProved := " + adequate + "}", result)
    check("prevention {organisationFacts with services := .contraryShown}", no)
    check("prevention {organisationFacts with intendsBusinessAdvantageForC := .ruledOut}", no)
    check("savedEarlier [⟨2011, 7, 1, by decide⟩]", "false")
    check("savedEarlier [⟨2011, 7, 1, by decide⟩, ⟨2011, 6, 30, by decide⟩]", "true")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    data = evidence()
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        code = proof()
        lean.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.Bribery2010"], check=True)
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        data.update(kernel_examples=code.count("example :"), proof_sha256=digest(lean))
        json_file(work / "sources.json", data)
        for name in ("sources.json", "Checked.lean"):
            content = (work / name).read_bytes()
            if expected:
                require(content == (expected / name).read_bytes(), f"Review {name}")
            if output != expected:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(content)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["kernel_examples"])
