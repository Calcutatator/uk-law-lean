"""Reconcile the recognition charges schedules, revocations and historical validation."""

import argparse
import json
import re
import subprocess
from collections import Counter
from decimal import Decimal
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .primary_cohort_events import reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .removal_scopes import footnote_target
from .secondary_effects import OUTPUT as COHORT, json_gzip
from .sources import CACHE, LEG, META, OfficialSources, identifier

OLD, EWN, SCOT = "uksi/2024/942", "uksi/2025/256", "ssi/2025/67"
ACT = "ukpga/2025/31"
OLD_TITLE = "The Recognition of Overseas Qualifications (Charges) Regulations 2024"
INSTRUMENTS = {OLD: "original", EWN: "englandWalesNI", SCOT: "scotland"}
TERRITORIES = {"England": "england", "Wales": "wales", "Scotland": "scotland", "Northern Ireland": "northernIreland"}
X = "{http://www.w3.org/1999/xhtml}"
OUTPUT = COHORT / "qualification-charges"
MODULE = "UKLaw.Legislation.QualificationCharges"
MODEL = Path(MODULE.replace(".", "/") + ".lean")


def pence(cell, per_delegate=False):
    if cell == "Not applicable" and not per_delegate:
        return None
    pattern = r"([1-9]\d{0,2}(?:,\d{3})*(?:\.\d{2})?)" + (" per delegate" if per_delegate else "")
    match = re.fullmatch(pattern, cell)
    require(match, f"Unrecognised charge {cell!r}")
    return int(Decimal(match[1].replace(",", "")) * 100)


def area(text):
    parts = re.split(", | and ", text.removesuffix(".").removesuffix(" only"))
    require(len(parts) == len(set(parts)) and set(parts) <= TERRITORIES.keys(), f"Unknown territory {text}")
    return [TERRITORIES[p] for p in parts]


def service(code, text, original):
    """Match the service to its description within the table, including changed charge numbers."""
    if code.startswith("2."):
        kind = {"1": "standard", "2": "refugee", "3": "reference"}[code.split(".")[1]]
        require(re.fullmatch(r"[1-9]\d*", text), "Missing bundle size")
        return f"bundle .{kind} {text}"
    if code.startswith("3."):
        label, size, db = {
            "3.1": ("fiveOneDatabase", "Maximum of 5", "1 database"),
            "3.2": ("fiveFiveDatabases", "Maximum of 5", "5 databases"),
            "3.3": ("tenFiveDatabases", "Maximum of 10", "5 databases"),
            "3.4": ("thirtyFiveDatabases", "Maximum of 30", "5 databases"),
            "3.5": ("unlimitedFiveDatabases", "Unlimited number of", "5 databases"),
        }[code]
        base = f"{size} individuals, each of whom {'are' if original else 'is'} given access to {db}"
        if not original and code in ("3.3", "3.4", "3.5"):
            speed = "five" if code == "3.3" else "two"
            base += (", and support to the subscriber from the provider of the subscription package "
                     f"(within {speed} working days) in relation to any queries (not exceeding 300 in number)")
        require(text == base + ".", f"Package {code} changed")
        return label
    translation = ("translationDispensation", "The dispensation of any need for a certified translation into English")
    labels = {
        "1.1": ("comparability", "A statement of comparability"),
        "1.2": ("priority", "A statement of comparability provided under a priority service"),
        "1.3": ("superPriority", "A statement of comparability provided under a super priority service"),
        "1.4": ("reference", "A qualification reference statement"),
    }
    if original:
        labels.update({"4.1": ("electronicSignature", "The delivery of a statement of comparability or qualification"),
                       "4.2": translation, "4.3": ("halfDayTraining", "Provision of a half day of training"),
                       "4.4": ("fullDayTraining", "Provision of a full day of training"),
                       "4.5": ("originalConference", "as a delegate at a conference")})
    else:
        labels.update({"4.1": translation, "4.2": ("halfDayTraining", "Provision of half a day of training"),
                       "4.3": ("fullDayTraining", "Provision of a full day of training"),
                       "4.4": ("twoDayConference", "as a delegate at a two day conference"),
                       "4.5": ("oneDayConference", "as a delegate at a one day conference"),
                       "4.6": ("fiveDaySupport", "(within five working days) for up to 300 additional queries."),
                       "4.7": ("twoDaySupport", "(within two working days) for up to 300 additional queries.")})
    label, phrase = labels[code]
    require((text.rstrip(".") == phrase if code.startswith("1.") else phrase in text), f"Service {code} changed")
    return label


def extract_rates(root, original):
    result = []
    schedules = list(root.iter(LEG + "Schedule"))
    require([s.get("id") for s in schedules] == [f"schedule-{i}" for i in range(1, 5)], "Different schedules")
    for number, schedule in enumerate(schedules, 1):
        require(schedule.findtext(LEG + "Reference") == f"Regulation {number + 2}", "Wrong schedule authority")
        tables = list(schedule.iter(LEG + "Tabular"))
        expected = {1: [4], 2: [6, 9, 6], 3: [5], 4: [5 if original else 7]}[number]
        for table_no, (table, size) in enumerate(zip(tables, expected, strict=True), 1):
            title = table.findtext(LEG + "Title")
            if number == 2:
                bundle = ["standard", "refugee", "qualification reference statement"][table_no - 1]
                require(title.endswith(f"a {bundle} bundle service"), "Bundle table changed")
            headings = [plain(" ".join(n.itertext())) for n in table.findall(f".//{X}thead/{X}tr/{X}th")]
            columns = ["Amount of charge (£)"] + (["Amount of charge (£) for a subscriber"] if number == 4 else [])
            require(headings[0] == "Number of charge" and headings[2:] == columns, "Unexpected amount columns")
            lines = table.findall(f".//{X}tbody/{X}tr")
            require(len(lines) == size, "Incomplete charge table")
            for n, line in enumerate(lines, 1):
                # In the original ancillary table the last body cell uses a header tag.
                tags = [X + "td"] * len(headings)
                if original and number == 4:
                    tags[-1] = X + "th"
                require([t.tag for t in line] == tags, "Unexpected charge column layout")
                cells = [plain(" ".join(t.itertext())) for t in line]
                code = f"2.{table_no}.{n}" if number == 2 else f"{number}.{n}"
                require(len(cells) == len(headings) and cells[0] == code, f"Charge {code} moved")
                label = service(code, cells[1], original)
                amounts = [pence(cell, label.endswith("Conference")) for cell in cells[2:]]
                require(None not in amounts or (label.endswith("Support") and amounts[1] and amounts[0] is None),
                        f"Unexpected missing rate for charge {code}")
                result.append({"code": code, "service": label, "description": cells[1], "pence": amounts})
    require(len({r["service"] for r in result}) == len(result), "A charge has two rates in the same tariff")
    return result


def roles(words, base, scottish):
    prefix = "an organisation providing a statement, service or package pursuant to arrangements between that organisation and the Secretary of State"
    expected = ["the Secretary of State", prefix]
    if scottish:
        behalf = " acting on behalf of the Scottish Ministers"
        expected = ["the Scottish Ministers", prefix + behalf,
                    "the Secretary of State (pursuant to arrangements between an organisation providing a statement, service or package and the Secretary of State)" + behalf]
    paths = sorted(p for p in words if p.startswith(base + "/"))
    require([re.sub(r"[,\.](?: or| and)?$", "", words[p][0]) for p in paths] == expected, f"Different roles at {base}")


def instrument(doc, item):
    words = source_words(doc, item)
    scot, old = item == SCOT, item == OLD
    regs = {p: list(lines) for p, lines in words.items() if p.startswith("regulation/")}
    require({p.split("/")[1] for p in regs} == {str(i) for i in range(1, 8 if old else 10)}, "Different regulation set")
    opening = regs["regulation/1/1" if scot else "regulation/1/2"][0]
    day, = printed_date(opening)
    meta, = doc.root.iter(META + "DateTime")
    require("come into force on " in opening and day == meta.get("Date"), "Different commencement")
    extent = regs["regulation/1/2" if scot else "regulation/1/3"][0].removeprefix("These Regulations extend to ")
    power, = (plain("".join(n.itertext())) for n in doc.root.iter(LEG + "EnactingText"))
    require("section 56(1) and (2) of the Finance Act 1973" in power, "Different charging power")
    for i in range(1, 5):
        require(regs[f"regulation/{i + 2}"][0].startswith(f"Schedule {i} specifies the charges"), "Unlinked tariff")
    result = {"source": reference(doc), "regulations": regs, "day": day, "extent": area(extent),
              "revocation_extent": [], "power": power, "rates": extract_rates(doc.root, old)}
    definitions = regs["regulation/2/1"]
    bundle = [t.split(" means ")[1].rstrip(";,") for t in definitions
              if t.startswith(("“standard bundle service”", "“refugee bundle service”"))]
    require(len(bundle) == 2 and (bundle[0] == bundle[1]) == old, "Different bundle definitions")
    if old:
        require(regs["regulation/1/1"] == [f"These Regulations may be cited as the {OLD_TITLE[4:]}."] and
                regs["regulation/7/a"] == ["to the organisation providing that service on behalf of the Secretary of State, and"] and
                regs["regulation/7/b"] == ["at the time that the application is submitted."], "Different old charge rule")
        return result
    require("intended for refugee organisations" in bundle[0], "Different 2025 service definition")
    prefix = OLD_TITLE + " are revoked so far as they extend to "
    revoke, = regs["regulation/9"]
    require(revoke.startswith(prefix) and footnote_target(doc.root, "regulation/9" if scot else "regulation/8/2", OLD),
            "Wrong revocation target")
    result["revocation_extent"] = area(revoke.removeprefix(prefix))
    require(result["revocation_extent"] == result["extent"], "Revocation does not match replacement extent")
    require(regs["regulation/7/1"] == [
        "Any charge in relation to an application for a statement, service or package payable under these Regulations is payable to—",
        "at the time that the application is submitted."] and
        regs["regulation/8/1"] == [
        "Any charge, or any part of a charge, in relation to an application for a statement, service or package paid under these Regulations may be refunded by—"],
        "Different payment or refund wording")
    roles(regs, "regulation/7/1", scot)
    roles(regs, "regulation/8/1", scot)
    definition = "In this regulation, “statement, service or package” has the same meaning as in regulation 7(2)."
    require(regs["regulation/8/2" if scot else "regulation/8/3"] == [definition], "Service scope changed")
    if scot:
        require(not any("2024" in line for p, lines in regs.items() if p.startswith("regulation/8/")
                        for line in lines), "Review historic refund limb")
    else:
        require(regs["regulation/8/2"] == ["Any charge, or any part of a charge, which was paid for by a person under the "
                + OLD_TITLE[4:] + " before 28th March 2025 may be refunded by—"], "Different historic refund limb")
        roles(regs, "regulation/8/2", False)
    notes, = doc.root.iter(LEG + "ExplanatoryNotes")
    fragments = [plain("".join(n.itertext())) for n in notes.iter(LEG + "Text")]
    result["explanatory_passages"] = [t for t in fragments if "competence" in t or "drafting errors" in t]
    require(all(any(s in t for t in result["explanatory_passages"]) for s in ("competence", "drafting errors")),
            "Missing context for competence and drafting")
    return result


def validation(sources):
    documents = [sources.document(ACT, version) for version in ("enacted", str(AS_OF))]
    readings = []
    for doc in documents:
        part, = (p for p in doc.root.iter(LEG + "Part") if p.get("id") == "part-4")
        require(all(part.find(f".//*[@id='section-{n}']") is not None for n in (60, 64, 65)), "Validation in another Part")
        words = source_words(doc, ACT)
        readings.append({p: list(v) for p, v in words.items() if p.startswith("section/60/")
                         or p in ("section/64/1", "section/65/3", "section/65/3/d")})
    w, revised = readings
    require(w == revised, "Validation wording changed")
    for path, phrase in {
        "60/1": "before the day on which this Act is passed",
        "60/2": "for immigration or nationality purposes of a UK qualification or a non-UK qualification",
        "60/3": "of a non-UK qualification obtained by a person",
        "60/3/a": "employed or seeking employment with an early years provider",
        "60/3/b": "relevant to the welfare requirements",
        "60/4/a": "international agreement or arrangement requiring services",
        "60/4/a/i": "comparability, recognition or assessment",
        "60/4/a/ii": "information or advice about such qualifications or the systems for awarding them",
        "60/4/b": "associated services provided by a person providing services mentioned in paragraph (a)",
        "60/5/a": "the Secretary of State, and",
        "60/5/b": "pursuant to arrangements between that person and the Secretary of State",
        "60/6": "“fee” includes charge",
        "60/7": "This section binds the Crown.",
        "64/1": "extends to England and Wales, Scotland and Northern Ireland",
        "65/3": "come into force on the day on which this Act is passed",
        "65/3/d": "this Part;",
    }.items():
        require(phrase in " ".join(w["section/" + path]), f"Different validation provision {path}")
    require(w["section/60/1"][0].endswith("lawfully charged if condition A, B or C is met."), "Qualification changed")
    enacted, = documents[0].root.iter(META + "EnactmentDate")
    printed, = documents[0].root.iter(LEG + "DateOfEnactment")
    day, = printed_date(plain("".join(printed.itertext())))
    require(day == enacted.get("Date"), "Different assent")
    return {"day": day, "sources": [reference(d) for d in documents], "wording": w}


def effects(instruments):
    coverage = json.loads((COHORT / "coverage.json").read_bytes())
    tables = [COHORT / "instruments.jsonl.gz", COHORT / "incoming-effects.jsonl.gz"]
    require(coverage["audit_day"] == str(AS_OF) and {"uksi", "ssi"} <= set(coverage["completed_series"])
            and all(coverage["ledger_sha256"][p.name] == digest(p) for p in tables), "Missing completed series")
    controls = [r for r in json_gzip(tables[0]) if r["act"] in INSTRUMENTS]
    rows = [r for r in json_gzip(tables[1]) if r["affected_act"] in INSTRUMENTS]
    counts = Counter(r["affected_act"] for r in rows)
    require(len(controls) == 3 and {c["act"] for c in controls} == INSTRUMENTS.keys()
            and all(r["complete_published_effects_feed"] and r["incoming_count"] == counts[r["act"]] for r in controls),
            "Incomplete changes search")
    labels = [f"reg. {n}" for n in range(1, 8)] + ["Sch. 1 para. 1", "Sch. 1 para. 2", "Sch. 2", "Sch. 3",
                                                       "Sch. 4 para. 1", "Sch. 4 para. 2"]
    expected = {(OLD, name, OLD, "reg. 1(2)", "coming into force") for name in labels}
    expected |= {(OLD, "Regulations", i, "reg. 9", "revoked") for i in (EWN, SCOT)}
    observed = {(r["affected_act"], r["affected_label"], r["affecting_act"], r["affecting_label"], r["type"])
                for r in rows}
    require(observed == expected and len(rows) == len(expected), "Review additional effects")
    extent_map = {"E+W+N.I.": ["england", "wales", "northernIreland"], "S": ["scotland"]}
    results = []
    for row in rows:
        owner = row["affecting_act"]
        day, = [s["day"] for s in row["stages"]]
        extent = row["attributes"].get("AffectingEffectsExtent")
        require(day == instruments[owner]["day"] and not row["savings"], "Timing or savings changed")
        if owner != OLD:
            require(extent_map[extent] == instruments[owner]["revocation_extent"], "Different territorial effect")
        results.append({"id": row["id"], "target": row["affected_label"], "authority": owner,
                        "provision": row["affecting_label"], "action": row["type"], "day": day, "extent": extent,
                        "page": row["page"], "page_sha256": row["page_sha256"]})
    return {"cohort_hashes": {p.name: digest(p) for p in [COHORT / "coverage.json", *tables]},
            "incoming_count": {i: counts[i] for i in INSTRUMENTS}, "effects_on_2024_instrument": results}


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    data = {}
    for key in INSTRUMENTS:
        doc = sources.document(key, "made")
        require(identifier(doc.root.get("IdURI", "")) == key, "Unexpected instrument")
        data[key] = instrument(doc, key)
    require(data[EWN]["day"] == data[SCOT]["day"] > data[OLD]["day"] and data[EWN]["rates"] == data[SCOT]["rates"],
            "Review differing replacement dates or schedules")
    joint = data[EWN]["revocation_extent"] + data[SCOT]["revocation_extent"]
    require(Counter(joint) == Counter(data[OLD]["extent"]), "Gap or overlap in regulation 9")
    rates = [row for inst in data.values() for row in inst["rates"]]
    cells = [p for row in rates for p in row["pence"]]
    return {"audit_day": str(AS_OF), "instruments": data, "validation": validation(sources), "changes": effects(data),
            "charge_rows": len(rates), "amounts": len(cells) - cells.count(None), "not_applicable": cells.count(None),
            "model_sha256": digest(MODEL), "reader_sha256": digest(Path(__file__))}


def rate_term(row):
    values = row["pence"]
    if len(values) == 1:
        amount = f".flat {values[0]}"
    else:
        ordinary = "none" if values[0] is None else f"(some {values[0]})"
        amount = f".ancillary {ordinary} {values[1]}"
    return f"(.{row['service']}, {amount})"


def proof_source(result):
    tests = [f"import {MODULE}", "", "open UKLaw Std.Time UKLaw.Interpretation",
             "open UKLaw.Legislation.QualificationCharges", "set_option maxHeartbeats 0", ""]
    for key, name in INSTRUMENTS.items():
        doc = result["instruments"][key]
        dates = day_term(doc["day"])
        kind = ".scottishInstrument" if key == SCOT else ".ukSubordinateLegislation"
        tests.append(f"-- {key} regulations 1 and 3–{7 if key == OLD else 9}")
        tests.append(f"example : Instrument.{name}.start = {dates} := by decide +kernel")
        tests.append(f"example : commencementFor {kind} .established none (.specifiedDay Instrument.{name}.start) = "
                     f".established (.beginningOfDay {dates}) := by decide +kernel")
        for field, attr in (("extent", "extent"), ("revocation_extent", "revocationExtent")):
            ts = ", ".join("." + t for t in doc[field])
            tests.append(f"example : Instrument.{name}.{attr} = [{ts}] := by decide +kernel")
        for territory in doc["extent"]:
            tests.append(f"example : applicableText {dates} (some .{territory}) = .established .{name} := by decide +kernel")
        entries = ",\n  ".join(rate_term(row) for row in doc["rates"])
        tests.append(f"example : rates .{name} = [\n  {entries}] := by decide +kernel\n")
    tests.extend([f"example : assent = {day_term(result['validation']['day'])} := by decide +kernel",
                  f"example : cutoff = {day_term(result['audit_day'])} := by decide +kernel", """
example : charge (changeDay.addDays (-1)) (some .wales) .comparability .established .unverified = .established 4950 ∧
    charge changeDay (some .wales) .comparability .established .unverified = .established 5800 ∧
    charge changeDay (some .scotland) .electronicSignature .established .established = .outsideRule ∧
    charge cutoff (some .northernIreland) .twoDaySupport .established .ruledOut = .outsideRule ∧
    charge cutoff (some .england) .fiveDaySupport .established .established = .established 90000 ∧
    charge cutoff (some .scotland) .twoDayConference .established .unverified = .needsEvidence .subjectMatter ∧
    charge cutoff (some .scotland) (.bundle .refugee 25) .established .unverified = .established 64100 ∧
    charge cutoff (some .wales) (.bundle .standard 25) .established .unverified = .outsideRule ∧
    charge originalStart (some .scotland) (.bundle .refugee 5) .unverified .unverified =
      .needsEvidence .subjectMatter := by decide +kernel

example : atRequiredTimeAndToRecipient .englandWalesNI .secretary ⟨changeDay, 0⟩ ⟨changeDay, 0⟩ = .established ∧
    atRequiredTimeAndToRecipient .scotland .secretary ⟨changeDay, 0⟩ ⟨changeDay, 0⟩ = .ruledOut ∧
    atRequiredTimeAndToRecipient .scotland .secretaryUnderScottishArrangements
      ⟨changeDay, 0⟩ ⟨changeDay, 0⟩ = .established ∧
    atRequiredTimeAndToRecipient .original .providerOnBehalfOfSecretary
      ⟨originalStart, 0⟩ ⟨originalStart, 1⟩ = .ruledOut := by decide +kernel

example : withinRefundPower changeDay originalStart (some .england) .original .secretary 4950 4950 = .established ∧
    withinRefundPower changeDay originalStart (some .scotland) .original .scottishMinisters 4950 4950 = .ruledOut ∧
    withinRefundPower cutoff changeDay (some .england) .original .secretary 4950 100 = .ruledOut ∧
    withinRefundPower cutoff changeDay (some .scotland) .scotland .scottishMinisters 5800 100 = .established ∧
    withinRefundPower cutoff changeDay (some .scotland) .scotland .scottishMinisters 5800 5801 = .ruledOut :=
  by decide +kernel

private def international : ValidationFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩

example : validation assent (assent.addDays (-1)) international = .established ∧
    validation cutoff assent international = .ruledOut ∧
    validation (assent.addDays (-1)) originalStart international = .ruledOut ∧
    validation cutoff originalStart { international with secretaryOrPersonChargingByArrangement := .unverified }
      = .unverified ∧
    validation cutoff originalStart ⟨.established, .ruledOut, .established, .established,
      .ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut := by decide +kernel
"""])
    return "\n".join(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence()
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    source = proof_source(result)
    if args.expect:
        require(args.expect.resolve() != (args.output / "sources.json").resolve(), "Replay to a separate directory")
    proof.write_text(source, encoding="utf-8")
    subprocess.run(["lake", "build", MODULE], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "Qualification charges evidence changed")
    manifest_write(args.output / "sources.json", result)
    print(f"Checked {result['charge_rows']} rows and {result['amounts']} monetary amounts across three instruments.")


if __name__ == "__main__":
    main()
