"""Reconcile the repeated section 82(1) appointment and distinguish the article 9 transition."""

import argparse
import json
import re
import subprocess
from collections import defaultdict
from dataclasses import asdict, replace
from pathlib import Path
from tempfile import TemporaryDirectory

from . import police_reform_orders_2011 as police
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import WORK, feed_for, manifest_write
from .primary_commencement import AS_OF
from .provision_assessment import Authority, raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, OfficialSources, xml_url

ACT, ITEM, LAST = police.ACT, police.THREE, police.SEVEN
MODEL = Path("UKLaw/Legislation/PoliceRepetition2011.lean")
MODULE = "UKLaw.Legislation.PoliceRepetition2011"
TARGET = "ukpga/1996/16"
BASIS = "ukpga/1978/30"
OUTPUT = Path("results/2026-12-11/primary-2011/police-repetition")
PRINT = WORK / "2011/police-repetition/uksi_20113019_en.pdf"
PRINT_URL = "https://www.legislation.gov.uk/uksi/2011/3019/pdfs/uksi_20113019_en.pdf"
PRINT_SHA = "3841814aadef807fe5ba2f4b85ba3a59cb04334db4332b8900d9c8c324fd89ad"
DEC, JAN, NOV = "2011-12-15", "2012-01-16", "2012-11-22"
S82 = ACT + "/section/82"
INTRO, LAST_SUB = S82 + "/1", S82 + "/12"
EARLY = Authority(ITEM + "/article/2/c", DEC, (INTRO, LAST_SUB), (), None, "whole")
LATER = Authority(ITEM + "/article/3", JAN, (S82,), (LAST_SUB,), None, "whole")
EDITION = {
    (ACT, DEC): "368e3fcf4a209efb955fc6e2edbc87af85091d8209023dd91d3edebd58321b8d",
    (ACT, JAN): "e7e6c8ed1b7a193045764dbaedaf4e77a8e157f5076297a30d8b661854853ba8",
    (ACT, NOV): "560b09fd03e8c6ec245ccf5750d5feaaf5b22867c48a23a7fce9e0e8bd595146",
    (ACT, str(AS_OF)): "446cb7f23365f560df92c6c6e7411177b829afbbd5bcdf02d02e27667e3b0942",
    (TARGET, DEC): "9e00ebf4fe46b5d68130406064e5f6b1cbcc0a31bab7ca9416140e439004cde2",
    (TARGET, JAN): "814bb66db65b7e5e70701be09ab884cc89b7d96bc2fdfefa92fd981434aa97bf",
    (TARGET, NOV): "69f516eaf966ce30414ef8e85f46bb52512b19c49bef62635444da93eeaff7c3",
    (BASIS, "enacted"): "77221f238b94e6eec43d39a0d37e38434296af8ced2d0b571cd943be11a34c9a",
}


def print_evidence(made):
    require(PRINT_URL in [e.get("URI", "").replace("http://", "https://") for e in made.root.iter(META + "Alternative")]
            and not list(made.root.iter(META + "CorrectionSlip")) and digest(PRINT) == PRINT_SHA,
            "Review the official print")
    pages = [plain(p) for p in subprocess.check_output(["pdftotext", "-layout", str(PRINT), "-"], text=True).split("\f")]
    require("(c) section 82(1) and (12)." in pages[0] and "15th December 2011" in pages[0]
            and "16th January 2012" in pages[0] and "(ll) section 82, with the exception of subsection (12);" in pages[5]
            and "9.—(1) This article applies until the coming into force of section 1" in pages[3]
            and "continues to have effect without the amendments set out in section 82" in pages[3],
            "Recheck the printed appointments")
    return {"url": PRINT_URL, "sha256": PRINT_SHA, "pages": [1, 4, 6]}


def edition(sources, item, day):
    capture = sources.document(item, day)
    require(capture.digest == EDITION[item, day] and capture.url == xml_url(item, day), "Review historical edition")
    return capture


def publication(doc, day):
    words = source_words(doc, ACT)
    require(words["section/82/1"] == ("The Police Act 1996 is amended as follows.",), "Different introductory provision")
    nodes = {n.get("id"): n for n in doc.root.iter(LEG + "P2")}
    intro, last = nodes["section-82-1"], nodes["section-82-12"]
    require(intro.get("RestrictStartDate") == (DEC if day == DEC else JAN)
            and intro.get("RestrictEndDate") == (JAN if day == DEC else None) and last.get("RestrictStartDate") == DEC,
            "Review the two published versions of subsection (1)")
    if day == DEC:
        parents = {child: node for node in doc.root.iter() for child in node}
        current = intro
        while current in parents:
            require(current.get("RestrictStartDate", "") <= day < current.get("RestrictEndDate", "9999")
                    and not current.get("Status"), "December selection is suppressed")
            current = parents[current]
    notes = [text(e) for e in doc.root.iter(LEG + "Commentary") if e.get("Type") == "I"]
    first = "S. 82(1)(12) in force at 15.12.2011 by S.I. 2011/3019, art. 2(c)"
    second = "S. 82(1)-(11) in force at 16.1.2012 by S.I. 2011/3019, art. 3, Sch. 1 (with art. 9(3))"
    require(first in notes and (second in notes) == (day != DEC), "Review both commencement annotations")
    if day >= NOV:
        require("S. 1 in force at 22.11.2012 by S.I. 2012/2892, art. 2(a)" in notes,
                "Review the end of article 9")
    return {"intro_version_starts": intro.get("RestrictStartDate"), "intro_version_ends": intro.get("RestrictEndDate"),
            "subsection12_version_starts": last.get("RestrictStartDate"),
            "commencement_notes": sorted(n for n in notes if n.startswith(("S. 82(", "S. 1 in force at ")))}


def amended(doc, day):
    words = source_words(doc, TARGET)
    notes = [text(n) for n in doc.root.iter(LEG + "Commentary") if n.get("Type") == "F"
             and "82(" in text(n) and "2011/3019" in text(n)]
    insertion, = [n for n in notes if n.startswith("S. 50(2A)(2B) inserted (15.12.2011)")]
    require("82(12)" in insertion and insertion.endswith("art. 2(c)")
            and {"section/50/2A", "section/50/2B"} <= words.keys(), "Review December insertion")
    changed = [n for n in notes if n != insertion]
    expected = {"3", "4", "5", "6", "7)(a", "7)(b", "8", "9", "10", "11"}
    require(("section/42/4C" in words) == (day == DEC)
            and len(changed) == (0 if day == DEC else 10)
            and all("s. 42" in n.lower() and "(16.1.2012)" in n and "(with art. 9(1)(3))" in n for n in changed)
            and {re.search(r"ss\. 82\(([^,]+)\),", n)[1] for n in changed} == (set() if day == DEC else expected),
            "Review January substitutions and omission")
    return sorted(notes)


def published_starts(sources):
    feed = feed_for(sources, ACT)
    require(feed["complete"] and feed["unique_entries"] == 1284, "Review Act feed")
    records = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    hits = [e for e in records if re.match(r"^s\. (1|82)\b", e["affected_label"]) and e["type"] == "coming into force"]
    dates = {(e["affected_label"], e["affecting_act"], e["affecting_label"], stage["day"])
             for e in hits for stage in e["stages"]}
    require(len(hits) == 3 and dates == {("s. 82(1)(12)", ITEM, "art. 2(c)", DEC),
            ("s. 82(1)-(11)", ITEM, "art. 3 Sch. 1", JAN), ("s. 1", LAST, "art. 2(a)", NOV)},
            "Review commencement feed")
    return sorted([list(t) for t in dates])


def evidence(sources, original, dated, row):
    require(row["act"] == ACT and row["day"] == "2011-09-15" and dated.url == xml_url(ACT, str(AS_OF))
            and dated.digest == EDITION[ACT, str(AS_OF)], "Review the historical subject")
    index = provisions(original)
    police.parent(original, index)
    law = source_words(original, ACT)
    basis = source_words(edition(sources, BASIS, "enacted"), BASIS)
    require("at the beginning of that day" in basis["section/4/a"][0]
            and "Section 42" in law["section/82/2"][0] and "subsections (3) to (11)" in law["section/82/2"][0]
            and "In section 50" in law["section/82/12"][0], "Review the two amendment subjects")
    made, clauses = police.made_order(ITEM, sources)
    _, revised = police.checked_revision(clauses, sources)
    _, final = police.made_order(LAST, sources)
    require(police.day_readings(ITEM, clauses) == (DEC, JAN) and police.day_readings(LAST, final) == (NOV,)
            and revised[police.PREFIX + "ll"] == "section 82, with the exception of subsection (12);"
            and revised["article/9/1"] == "This article applies until the coming into force of section 1 of the 2011 Act."
            and "continues to have effect without the amendments set out in section 82" in revised["article/9/3"]
            and "each reference" in revised["article/9/3/a"] and "section 48" in revised["article/9/3/b"],
            "Review the express saving and modifications")
    require(not any("section/1" in roots for i in police.ORDERS if i != LAST
                    for _, roots, _, _ in police.direct(i))
            and not any("section/1" in roots for _, roots, _, _ in police.schedule(revised)),
            "Section 1 has a possible earlier appointment")
    captures = {i: police.reference(sources.document(i, "made")) for i in (ITEM, LAST)}
    feeds = {i: feed_for(sources, i) for i in captures}
    orders = police.appointment_sources(ACT, original, set(captures), captures, feeds, sources, index, {})
    reviewed = police.reviewed_changes(ACT, orders, index, sources)
    remaining = police.supplemental(ACT, orders, index, sources)
    require(all(any(a == check for a, _ in reviewed) for check in (EARLY, LATER))
            and any(a.day == NOV and ACT + "/section/1" in a.included and a.quality == "remainder" for a, _ in remaining),
            "Missing checked appointments")
    dates = (DEC, JAN, NOV)
    versions = {d: publication(edition(sources, ACT, d), d) for d in dates}
    versions[str(AS_OF)] = publication(dated, str(AS_OF))
    annotations = {d: amended(edition(sources, TARGET, d), d) for d in dates}
    return {"act": ACT, "subject": INTRO, "first_day": DEC, "repeated_day": JAN, "article_9_ends": NOV,
            "provisions": {"article_2_c": clauses["article/2/c"], "schedule_1_ll": revised[police.PREFIX + "ll"],
                           "article_9": [revised["article/" + p] for p in ("9/1", "9/3", "9/3/a", "9/3/b")],
                           "article_2_a_final_order": final["article/2/a"]},
            "print": print_evidence(made), "publication": versions, "target_amendments": annotations,
            "published_starts": published_starts(sources)}


def adjust(bindings):
    """Keep both published readings on the order record. Exclude only the already started introduction."""
    later = bindings.get(LATER.clause, [])
    if not later:
        return
    first = (EARLY, {"url": xml_url(ITEM, "made"), "sha256": police.PINS[ITEM][1]})
    repeated = (LATER, {"url": xml_url(ITEM, JAN), "sha256": police.REVISED[JAN]})
    require(bindings.get(EARLY.clause, []).count(first) == 1 and later.count(repeated) == 1
            and DEC < JAN, "Review the two independent section 82 readings")
    bindings[LATER.clause] = [(replace(a, excluded=(LAST_SUB, INTRO)) if a == LATER else a, ref) for a, ref in later]


def witness(acts, proofs):
    row, = [a for a in acts if a["act"] == ACT]
    rules = [Authority(**r["authority"]) for r in row["direct_authorities"]]
    require(EARLY in rules and replace(LATER, excluded=(LAST_SUB, INTRO)) in rules and LATER not in rules,
            "The repeated reading was not isolated")
    tests = ["firstStart 0 = none", "firstStart 13 = none"]
    for number in range(1, 13):
        days = {a.day for a in rules if a.quality == "whole" and
                police.life.scope_covers(a, f"{S82}/{number}", "england")}
        require(days == {DEC if number in (1, 12) else JAN}, f"Incorrect first start for section 82({number})")
        tests.append(f"firstStart {number} = some {day_term(next(iter(days)))}")
    tests += [
        f"november = {day_term(NOV)}", "section50Reached (december.addDays (-1)) = false",
        "section50Reached december = true", "section42 december (some november) = .beforeJanuaryAppointment",
        "section42 (january.addDays (-1)) (some november) = .beforeJanuaryAppointment",
        "section42 january (some november) = .priorTextWithArticle9Modifications",
        "section42 (november.addDays (-1)) (some november) = .priorTextWithArticle9Modifications",
        "section42 november (some november) = .article9Ended",
        "section42 january none = .missingSection1Evidence",
    ]
    proof = proofs / "PoliceRepetition.lean"
    source = f"import {MODULE}\nopen {MODULE}\n\n"
    proof.write_text(source + "".join(f"example : {t} := by decide +kernel\n" for t in tests))
    return proof, {"file": proof.name, "sha256": digest(proof), "checks": len(tests)}


def verify(sources, output):
    original = sources.document(ACT, "enacted")
    result = evidence(sources, original, sources.document(ACT, str(AS_OF)), {"act": ACT, "day": "2011-09-15"})
    bindings = defaultdict(list)
    for a, ref in police.candidates(ITEM, provisions(original), sources):
        bindings[a.clause].append((a, ref))
    adjust(bindings)
    rules = [{"authority": asdict(a)} for pairs in bindings.values() for a, _ in pairs if a.quality == "whole"]
    proof, receipt = witness([{"act": ACT, "direct_authorities": rules}], output)
    subprocess.run(["lake", "build", MODULE], check=True)
    subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
    result.update(proof=receipt, official_source_hashes=dict(sorted(sources.used.items())),
                  source_hashes={str(p): digest(p) for p in (MODEL, Path("UKLaw/Core.lean"), Path(__file__).relative_to(Path.cwd()),
                                 Path("audit/police_reform_orders_2011.py"))})
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    if args.download:
        download_pdf(PRINT_URL, PRINT, sources)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        receipt = verify(sources, draft)
        require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "Police repetition replay differs")
        manifest_write(draft / "sources.json", receipt)
        for file in ("PoliceRepetition.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(receipt["first_day"], receipt["repeated_day"], receipt["article_9_ends"], receipt["proof"]["checks"])
