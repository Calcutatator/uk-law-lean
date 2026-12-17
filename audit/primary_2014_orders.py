"""Source-bound supplement for the seven otherwise silent 2014 instrument readings."""

import argparse
from collections import Counter
from copy import deepcopy
from datetime import timedelta
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, proof_batches, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .local_act_prints import download_pdf
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK, manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import Order, Timing, condition, provisions, require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

BASE = Path("results/2026-12-11/primary-2014")
OUTPUT = BASE / "reviewed-appointments"
ASSESSMENT = BASE / "provision-assessment"
MODEL = Path("UKLaw/Legislation/ReviewedAppointments2014.lean")
WELSH, SCOT, NI, POLICE = "wsi/2015/2046", "ssi/2020/237", "nisr/2016/101", "uksi/2021/1006"
BANK, FILM, PAYE = "uksi/2014/1943", "uksi/2014/2880", "uksi/2015/931"
FIRST_NI, NEXT_SCOT, FIRST_POLICE = "nisr/2014/125", "ssi/2020/405", "uksi/2015/987"
NEXT_BANK, NEXT_FILM = "uksi/2014/3074", "uksi/2015/1741"
FINANCE = "ukpga/2014/26"
SEVEN = {WELSH, SCOT, NI, POLICE, BANK, FILM, PAYE}
POWERS = {
    WELSH: ("anaw/2014/7", "145(3) and (4)"), SCOT: ("asp/2014/1", "34(2)"),
    NI: ("nia/2014/4", "25(2)"), POLICE: ("ukpga/2014/12", "185(1)"),
    BANK: ("ukpga/2014/22", "75(3)"), FILM: (FINANCE, "32(4) and (6)"), PAYE: (FINANCE, "18(5)"),
    FIRST_NI: ("nia/2014/4", "25(2)"), NEXT_SCOT: ("asp/2014/1", "34(2) and (3)"),
    FIRST_POLICE: ("ukpga/2014/12", "185(1) and (7)"), NEXT_BANK: ("ukpga/2014/22", "43(1) and 43(2)"),
    NEXT_FILM: ("ukpga/2015/11", "29(8)"),
}
TABLES = ([1, 2, 3, 4, 11, 15, 16, 17, 18, 21, 23], [5, 6, 7, 8, 9, 10, 12, 13, 14, 19])
FIRST_SECTIONS = [1, 2, 8, 12, 13, 20, 21]


def fixed_intro(root):
    """Render the explicit CLML separator in SI 2021/1006 without changing the source tree."""
    intro = deepcopy(root.find(f".//*[@id='article-3']//{LEG}Text"))
    marker, = intro.iter(LEG + "Character")
    require(marker.attrib == {"Name": "NonBreakingSpace"} and not marker.text, "Unexpected CLML separator")
    marker.text = " "
    return plain("".join(intro.itertext()))


def ni_tables(root):
    schedules = list(root.iter(LEG + "Schedule"))
    require([s.get("id") for s in schedules] == ["schedule-1", "schedule-2"], "Unexpected schedules")
    result = []
    for schedule, expected in zip(schedules, TABLES, strict=True):
        header, *rows = [[plain("".join(c.itertext())) for c in r] for r in schedule.iter() if r.tag.endswith("}tr")]
        require(header == ["Column 1 Provision of the Act", "Column 2 Subject matter"]
                and all(len(r) == 2 and r[1] for r in rows)
                and [r[0] for r in rows] == [f"Section {i}" for i in expected], "Column 1 or table structure changed")
        result.append(rows)
    return result


def compare_clauses(capture, item, doc):
    words = source_words(doc, item)
    if item == POLICE:
        words["article/3"] = (fixed_intro(doc.root),)
    if item in POWERS:
        start = {FIRST_POLICE: ("article/3",), POLICE: ("article/3",), NEXT_BANK: ("article/1", "article/2"),
                 NEXT_FILM: ("regulation/2",)}.get(item, ("article/2", "article/3"))
        require({p for p in words if p.startswith(start)} == capture["clauses"][item].keys(),
                f"Operative provision inventory changed at {item}")
    for path, expected in capture["clauses"][item].items():
        require(" ".join(words[path]) == expected, f"Changed operative words at {item}/{path}")
    return words


def verify_print(sources, receipts, original, dated):
    original_links = {n.get("URI").replace("http:", "https:") for n in original.root.iter(META + "Alternative")}
    slips = [n.get("URI").replace("http:", "https:") for n in dated.root.iter(META + "CorrectionSlip")]
    require(slips == [receipts[1]["url"]] and receipts[0]["url"] in original_links
            and [n.get("URI").replace("http:", "https:") for n in original.root.iter(META + "CorrectionSlip")] == slips,
            "Check the print and correction slips again")
    texts = []
    for receipt, name, page in zip(receipts, ("ukpga_20140026_en.pdf", "ukpgacs_20140026_en_001.pdf"),
                                   ("38", "1"), strict=True):
        path = WORK / "2014" / "seven" / name
        require(receipt["url"] == f"{TNA}/{FINANCE}/pdfs/{name}", "Wrong print identity")
        if not sources.offline:
            path.parent.mkdir(parents=True, exist_ok=True)
            download_pdf(receipt["url"], path, sources)
        require(digest(path) == receipt["sha256"], "Finance Act print or correction slip changed")
        texts.append(plain(subprocess.check_output(
            ["pdftotext", "-layout", "-f", page, "-l", page, str(path), "-"], text=True)))
    wording = "The amendments made subsections (2) to (4) have effect from such day as the Treasury may appoint"
    require(texts[0].startswith("20 Finance Act 2014") and "(5) " + wording in texts[0]
            and "The amendments made by this section" in texts[0]
            and all(wording in source_words(doc, FINANCE)["section/18/5"][0] for doc in (original, dated))
            and "Section 289(5)(c)" in texts[1] and "November 2018" in texts[1] and "Section 18" not in texts[1],
            "Recheck the grammar finding and its correction history")


def readings(order):
    at = order.appointment
    if order.item == WELSH:
        require(order.index.parts["schedule/3/part/4"] == ("schedule/3/paragraph/29",), "Schedule scope changed")
        section = order.parent.root.find(".//*[@id='section-139']")
        require("any period which pre-dates the coming into force of this section" in plain("".join(section.itertext())),
                "Missing s.12A(12) disregard")
        initial = Timing(str(order.made + timedelta(days=1)), "dayAfterMaking", "article/2/1")
        fact = "section 139 relating to section 12A for the purpose of section 12A(12)"
        return [at("article/2/1/a", initial, ["section 139"], [condition(fact, "article/2/2", holds=False)]),
                at("article/2/1/b", initial, ["Part 4 of Schedule 3"]),
                at("article/2/2", order.timing("article/2/2"), ["section 139"], [condition(fact, "article/2/2")])]
    if order.item == SCOT:
        test = condition("inserting section 253B to enable orders under subsection (5) or (6)", "article/2/2")
        return [at("article/2/1", order.timing("article/2/1"), ["section 25"], [test], ("scotland",))]
    if order.item == NEXT_SCOT:
        return [at("article/2/b", order.timing("article/2"), ["section 25"], territories=("scotland",),
                   remainder=True, notes=["article/3/1", "article/3/2"])]
    if order.item == FIRST_NI:
        result = []
        for (path, text), n in zip(order.clauses("article/2"), FIRST_SECTIONS, strict=True):
            require(text.startswith(f"section {n} ("), "First NI order changed")
            result.append(at(path, order.timing("article/2"), [f"section {n}"],
                             [condition("enable the Department to make Regulations", "article/2")], ("northernIreland",)))
        return result
    if order.item == NI:
        out = []
        for i, rows in enumerate(ni_tables(order.capture.root), 1):
            timing = order.timing("article/2/" + ("a" if i == 1 else "b"))
            for j, (citation, _) in enumerate(rows, 1):
                out.append(at(f"schedule/{i}/row/{j}/column/1", timing, [citation.lower()],
                              territories=("northernIreland",), remainder=True, notes=["article/2"]))
        return out
    if order.item in (POLICE, FIRST_POLICE):
        # The 2021 instrument's UK extent does not restart the three territories covered in 2015.
        scope = {"territories": ("scotland",), "remainder": True} if order.item == POLICE else {
            "territories": ("england", "wales", "northernIreland")}
        timing = order.timing("article/3")
        related = condition("only as related to Schedule 11 paragraph 113(3) to (6)", "article/3/a", "article/3/b")
        return [at("article/3/a", timing, ["section 181(1)"], [related], **scope),
                at("article/3/b", timing, ["paragraph 113(3) to (6) of Schedule 11"], **scope)]
    if order.item == BANK:
        require("section/40/7" not in order.index.paths, "The original already has section 40(7)")
        return [at("article/2", order.timing("article/2"), ["section 40"])]
    require(order.item in (NEXT_BANK, FILM, NEXT_FILM, PAYE), "Unexpected instrument")
    return []


def stage_receipt(effects, item):
    selected = [r for r in effects if r["affecting_act"] == item]
    if item == FIRST_POLICE:
        selected = [r for r in selected if "art. 3(b)" == r["affecting_label"] or "3(a)" in r["affecting_label"]]
    if item == NEXT_SCOT:
        selected = [r for r in selected if r["affected_label"] == "s. 25"]
    return [{"effect": r["id"], "target": r["affected_label"], "type": r["type"],
             "stages": [[v["day"], v["qualification"]] for v in r["stages"]]} for r in selected]


def compare_stages(item, rows, dates):
    expected_kind = {FIRST_NI: "coming into operation", NEXT_BANK: "inserted"}.get(item, "coming into force")
    require(rows and all(r["type"] == expected_kind for r in rows), "Effect type differs")
    if item == WELSH:
        require(len(rows) == 2 and {r["target"] for r in rows} == {"s. 139", "Sch. 3 para. 29"}
                and all(r["stages"] == [[dates[0], "qualified"], [dates[2], "remainder"]] for r in rows),
                "Recheck the Welsh Schedule 3 feed discrepancy")
        return "paragraph29SecondStageNeedsReview"
    if item in (FIRST_NI, NI):
        numbers = FIRST_SECTIONS if item == FIRST_NI else TABLES[0] + TABLES[1]
        for n, day in zip(numbers, dates, strict=True):
            qual = "qualified" if item == FIRST_NI else ("remainder" if n in FIRST_SECTIONS else "whole")
            match, = [r for r in rows if r["target"] == f"s. {n}"]
            require(match["stages"] == [[day, qual]], f"NI section {n} changed stage or qualification")
    else:
        police = {"s. 181(1)", "Sch. 11 para. 113(3)-(6)"}
        targets = {FIRST_POLICE: police, POLICE: police, SCOT: {"s. 25"}, NEXT_SCOT: {"s. 25"},
                   BANK: {"s. 40"}, NEXT_BANK: {"s. 40(7)"}, FILM: {"s. 32(2)(3)"}, PAYE: {"s. 18(2)-(4)"}}
        require({r["target"] for r in rows} == targets[item], f"Target differs at {item}")
    require(Counter(v[0] for r in rows for v in r["stages"]) == Counter(dates), f"Dates disagree at {item}")
    return "applicationDayAgrees" if item in (PAYE, FILM) else "stageDaysAgree"


def evidence(capture, sources, assessment=ASSESSMENT):
    paths = [assessment / name for name in ("source-capture.json", "order-changes.json", "coverage.json")]
    manifest, controls, coverage = [json.loads(p.read_bytes()) for p in paths]
    require(digest(paths[0]) == coverage["capture_sha256"]
            and digest(paths[1]) == coverage["order_effect_capture_sha256"], "Input capture differs from the cohort")
    originals = {o["item"]: o for act in coverage["acts"] for o in act["orders"]}
    require(len(originals) == 201 and originals.keys() == manifest["orders"].keys() == controls["orders"].keys()
            and all(o["status"] == "read" and o["order_change_feed"]["complete"] for o in originals.values()),
            "Expected the full 2014 instrument control set")
    silent = {k for k, o in originals.items() if not (o["appointments"] or o["unresolved"])}
    require(silent == SEVEN, "The silent instrument set changed")
    parents, effects, indexes = {}, {}, {}
    for parent in sorted({p for p, _ in POWERS.values()}):
        doc = sources.document(parent, "enacted")
        if parent in manifest["acts"]:
            pin = manifest["acts"][parent]["original"]
            effects[parent] = changes(sources, manifest["acts"][parent]["effects"], parent)
        else:
            pin = capture["text"][parent]
        require(reference(doc) == pin, "Wrong original parent edition")
        compare_clauses(capture, parent, doc)
        parents[parent], indexes[parent] = doc, provisions(doc)

    dated = sources.document(FINANCE, str(AS_OF))
    require(reference(dated) == manifest["acts"][FINANCE]["dated"], "Finance Act dated text changed")
    verify_print(sources, capture["print"], parents[FINANCE], dated)
    require(source_words(dated, FINANCE)["section/32/4"][0].startswith("The amendment made by subsection (2) has"),
            "Recheck the 2015 change")
    film_edits = [r for r in effects[FINANCE] if r["affecting_act"] == "ukpga/2015/11"
                  and r["affecting_label"].startswith("s. 29(7)")]
    require(sorted(r["affected_label"] for r in film_edits) == [f"s. 32({n})" for n in (3, 4, 5, 7)],
            "Unexpected consequential amendments")
    entries = []
    for item, (parent, power) in POWERS.items():
        doc = sources.document(item, "made")
        pin = manifest["orders"].get(item) or capture["text"][item]
        preamble, acts = enabling_sources(doc)
        require(reference(doc) == pin and acts == [parent] and power in preamble, f"Changed order or power at {item}")
        feed = controls["orders"].get(item) or capture["changes"][item]
        require(not changes(sources, feed, item), f"Review later changes to {item}")
        _, anchors = official_evidence(sources, {doc.url: doc.digest}, AS_OF)
        made, reason = verified_making_day(anchors[item], AS_OF)
        require(made is not None, f"Unverified making day for {item}")
        words = compare_clauses(capture, item, doc)
        order = Order(item, doc, parents[parent], indexes[parent], preamble, made, words)
        appointments = readings(order)
        row = dict(item=item, parent=parent, made=str(made), made_basis=reason, power=preamble,
                   supplemental=item not in SEVEN, appointments=appointments)
        dates = [a["day"] for a in appointments]
        if item in (FILM, PAYE, NEXT_FILM):
            path = "regulation/2" if item == NEXT_FILM else "article/2"
            day = order.timing(path).day
            targets = {FILM: ["section/32/2", "section/32/3"], NEXT_FILM: ["section/29"],
                       PAYE: ["section/18/2", "section/18/3", "section/18/4"]}[item]
            require(set(targets).issubset(order.index.paths), "Missing tax provision")
            row["application"] = dict(day=day, clause=path, targets=targets,
                                      condition="principalPhotographyNotCompletedBefore" if item != PAYE else "fromDay")
            dates = [day]
        if item == NEXT_BANK:
            text = plain("".join(doc.root.find(".//*[@id='article-2']").itertext()))
            require("7 The prohibition in subsection (1) does not apply" in text, "Recheck the new exception")
            dates = [order.timing("article/1").day]
            row["inserted"] = {"path": "section/40/7", "day": dates[0]}
        if item == NEXT_FILM:
            row["consequential_edits"] = [r["id"] for r in film_edits]
            require(all(r["stages"][-1]["day"] == str(made) for r in film_edits), "Recheck the amendment date")
        else:
            row["effects"] = stage_receipt(effects[parent], item)
            row["comparison"] = compare_stages(item, row["effects"], dates)
        if item == NI:
            row["tables"] = ni_tables(doc.root)
        entries.append(row)

    selected = [r for r in entries if not r["supplemental"]]
    counts = dict(instruments=len(originals), generic_readings=sum(len(o["appointments"]) for o in originals.values()),
                  unresolved_passages=sum(len(o["unresolved"]) for o in originals.values()),
                  instruments_with_unresolved_passages=sum(bool(o["unresolved"]) for o in originals.values()),
                  previously_silent=len(selected), new_appointments=sum(len(r["appointments"]) for r in selected),
                  new_application_dates=sum("application" in r for r in selected),
                  still_silent=sum(not (r["appointments"] or r.get("application")) for r in selected),
                  publisher_records=sum(len(r["effects"]) for r in selected),
                  publisher_stages=sum(len(e["stages"]) for r in selected for e in r["effects"]))
    files = [MODEL, Path("audit/primary_2014_orders.py"), Path("audit/commencement_catalogue.py"),
             Path("audit/recovered_appointments.py"), Path("audit/remote_gambling_2014.py"),
             Path("audit/clml.py"), Path("audit/sources.py"), Path("audit/instrument_date_audit.py"),
             Path("audit/appointed_commencement.py"), Path("audit/provision_commencement.py"),
             Path("audit/collect_effects.py"), Path("audit/provision_assessment.py"),
             Path("UKLaw/Interpretation/AppointedCommencement.lean")]
    result = {"as_of": str(AS_OF), "counts": counts, "official_source_hashes": sources.used,
              "cohort_hashes": {p.name: digest(p) for p in paths}, "model_and_parser_hashes": {str(p): digest(p) for p in files}}
    return result, {"orders": entries}


def proof_source(ledger):
    rows = {r["item"]: r for r in ledger["orders"]}
    def day(item, i=0):
        return day_term(rows[item]["appointments"][i]["day"])

    film, later, paye = [day_term(rows[item]["application"]["day"]) for item in (FILM, NEXT_FILM, PAYE)]
    tests = []
    for item, value, floor in ((FILM, film, "2014-04-01"), (NEXT_FILM, later, "2015-04-01")):
        made = day_term(rows[item]["made"])
        tests += [f"{value} = ({day_term(floor)} : PlainDate)", f"onOrAfter {value} {made} = false"]
    for when, result in (("2014-03-31", "before2014Changes"), ("2014-04-01", "section32Both"),
                         ("2015-03-31", "section32Both"), ("2015-04-01", "section32TwoAnd2015Changes")):
        tests.append(f"filmRule {film} {later} (.completed {day_term(when)}) = some .{result}")
    tests += [f"filmRule {film} {later} .incomplete = some .section32TwoAnd2015Changes",
              f"filmRule {film} {later} .unknown = none"]
    for n in range(1, 6):
        tests += [f"section18Order {paye} {day_term('2015-04-05')} {n} = false",
                  f"section18Order {paye} {day_term('2015-04-06')} {n} = {str(2 <= n <= 4).lower()}"]
    first, last = day_term("2021-02-09"), day_term("2021-02-10")
    tests += [f"scottishOffence {day(NEXT_SCOT)} {first} {last} = some false",
              f"scottishOffence {day(NEXT_SCOT)} {last} {last} = some true",
              f"scottishOffence {day(NEXT_SCOT)} {last} {first} = none"]
    for n in (5, 6):
        index = (TABLES[0] + TABLES[1]).index(n)
        d = day(NI, index)
        prev = day_term("2016-06-30")
        tests += [f"tobaccoOffences {d} [some {d}, some {prev}] = some false",
                  f"tobaccoOffences {d} [some {d}, none] = none", f"tobaccoOffences {d} [some {d}] = some true"]
    # One mentioned offence per test for s.23(3)–(7), after the limited earlier powers.
    for n in (2, 4, 11, 12, 18):
        index = (TABLES[0] + TABLES[1]).index(n)
        d = day(NI, index)
        earlier = day_term("2016-04-05" if n in TABLES[0] else "2016-06-30")
        tests += [f"onOrAfter {earlier} {d} = false", f"onOrAfter {d} {d} = true"]
    for territory in ("england", "wales", "scotland", "northernIreland"):
        expected = day_term("2021-09-17" if territory == "scotland" else "2015-04-15")
        for n in range(2, 8):
            answer = f"some {expected}" if 3 <= n <= 6 else "none"
            tests.append(f"paragraph113Day {day(FIRST_POLICE)} {day(POLICE)} .{territory} {n} = {answer}")
    tests += [f"{day(BANK)} = ({day_term(rows[NEXT_BANK]['inserted']['day'])} : PlainDate)",
              f"onOrAfter {day_term('2016-03-31')} {day(WELSH, 2)} = false",
              f"onOrAfter {day_term('2016-04-01')} {day(WELSH, 2)} = true"]
    heading = """import UKLaw.Legislation.ReviewedAppointments2014

open Std.Time UKLaw.Legislation.ReviewedAppointments2014

namespace UKLaw.CheckedAppointments2014

"""
    code = heading + "".join(f"theorem boundary{i:03} : {stmt} := by decide +kernel\n" for i, stmt in enumerate(tests, 1))
    return code + "\nend UKLaw.CheckedAppointments2014\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--assessment", type=Path, default=ASSESSMENT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download, timeout=40)
    result, ledger = evidence(json.loads(args.capture.read_bytes()), sources, args.assessment)
    result["capture_sha256"] = digest(args.capture)
    args.output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        subprocess.run(["lake", "build", "UKLaw.Legislation.ReviewedAppointments2014"], check=True)
        proof = draft / "Checked.lean"
        code, count = proof_source(ledger)
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proofs"] = [{"file": "Checked.lean", "sha256": digest(proof), "checks": count},
                            *proof_batches(ledger, draft, write=True)]
        manifest_write(draft / "orders.json", ledger)
        result["orders_sha256"] = digest(draft / "orders.json")
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The review replay differs")
        manifest_write(draft / "sources.json", result)
        for file in draft.iterdir():
            file.replace(args.output / file.name)
    print(json.dumps(result["counts"], indent=2))
    print(result["proofs"])


if __name__ == "__main__":
    main()
