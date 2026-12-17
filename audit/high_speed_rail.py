"""Reconcile both HS2 Acts across assent, commencement and amendment editions."""
import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import territory_profiles as tp
from .bulk import json_file
from .bulk_inputs import digest
from .clml import PROVISIONS
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_commencement import day_term
from .provision_versions import edition
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources
from .tax_parts import evidence, signature
from .tax_publications import extract, passage

F, S, SI = "ukpga/2017/7", "ukpga/2021/2", "uksi/2017/209"
LONDON, ORDER, CREWE = "2017-02-23", "2017-02-24", "2021-02-11"
OUTPUT = tp.span.ROOT / "high-speed-rail"
PROFILE = tp.OUTPUT / "profiles.json.gz"
MANIFEST = Path("audit/high_speed_rail.json")
MODEL = Path("UKLaw/Legislation/HighSpeedRail.lean")
NOTES = CACHE / "primary-cohorts/2017/rail/ukpgaen_20170007_en.pdf"
NOTES_SHA = "5c037b73919e7ef5817e48d0dd88de3597b78a197e069af276dea74408f3b988"
ORIGINS = {
    "atPassage .london": LONDON, "atPassage .crewe": CREWE,
    "section11OrSchedule14": ORDER, "amendmentBySchedule14": ORDER, "amendmentByCrewe": CREWE,
}
# All three supplied editions have distinct legal roles. A restriction date
# in the last edition cannot establish the commencement of an amendment.
AMEND = {
    F: {"schedule/14/paragraph/" + src: dst for src, dst in {
        "2": "section/7/2/c", "3": "section/8/2/c",
        "5/2": "schedule/6/paragraph/2/3", "5/3": "schedule/6/paragraph/2/3A",
        "5/4": "schedule/6/paragraph/2/4A", "6": "schedule/6/paragraph/3",
        "8/3": "schedule/9/paragraph/2/8A", "8/4": "schedule/9/paragraph/2/8B",
        "9": "schedule/9/paragraph/4/7"}.items()},
    S: {"section/5/7": "section/5/4A", "section/45/10": "section/49/6A",
        "schedule/9/paragraph/5": "schedule/9/paragraph/2/8B"},
}


def under(path, parent):
    return path == parent or path.startswith(parent + "/")


def appoint(rows):
    expected = {"s. 11", *(f"Sch. 14 para. {i}" for i in range(1, 11))}
    actual = []
    for r in rows:
        if r["type"] != "coming into force":
            continue
        actual.append(r["affected_label"])
        require(r["affecting_path"] == SI + "/regulation/2" and not r["savings"]
                and [(t["day"], t["qualification"], t["additional_scope"]) for t in r["stages"]]
                == [(ORDER, "whole", False)], "Check London appointment")
    require(Counter(actual) == Counter(expected), "Appointment coverage changed")


def controls(s):
    captured, docs, feeds = {}, {}, {}
    for k, versions in ((F, ("enacted", LONDON, ORDER, CREWE, tp.DAY)),
                        (S, ("enacted", CREWE, tp.DAY)), (SI, ("made",))):
        for v in versions:
            doc = docs[k, v] = s.document(k, v)
            require(doc.url == f"https://www.legislation.gov.uk/{k}/{v}/data.xml", "Wrong capture")
            captured[doc.url] = doc.digest
            if v not in ("made", "enacted"):
                view = edition(doc.root)
                require(view and view["act"] == k and view["scope"] == "whole"
                        and view["edition_selector"] == v, "Check dated edition")
        if k != SI:
            feed = feed_for(s, k)
            feeds[k] = changes(s, feed, k)
            captured.update({p["url"]: p["sha256"] for p in feed["pages"]})
    order_feed = feed_for(s, SI)
    require(not changes(s, order_feed, SI), "Review changes to the commencement order")
    captured.update({p["url"]: p["sha256"] for p in order_feed["pages"]})
    omission = s.document("ukpga/1965/56", tp.DAY)
    captured[omission.url] = omission.digest
    require(edition(omission.root)["edition_selector"] == tp.DAY
            and "six months after the right" in passage(omission, "section-22")
            and "whether or not the period specified in section 4 of this Act has expired" in passage(omission, "section-22")
            and "section 10(1)" in passage(docs[F, "enacted"], "schedule-6-paragraph-2-4")
            and "section 9(1)" in passage(docs[S, "enacted"], "schedule-7-paragraph-2-5"),
            "Check omitted interests and the modified expiry references")
    require(captured == json.loads(MANIFEST.read_bytes()), "Rail source changed")
    notes = extract(NOTES, NOTES_SHA, 12)
    require("this Act does not expressly limit its territorial extent. This means that the Act "
            "extends to the United Kingdom." in notes, "Check explanatory notes, paragraph 14")
    captured[f"https://www.legislation.gov.uk/{F}/pdfs/{NOTES.name}"] = NOTES_SHA
    x, y, z = docs[F, "enacted"], docs[S, "enacted"], docs[SI, "made"]
    require(read_assent(x)["day"] == LONDON and read_assent(y)["day"] == CREWE
            and "on the day on which it is passed (subject to subsection (2))" in passage(x, "section-70-1")
            and "Section 11 and Schedule 14" in passage(x, "section-70-2")
            and "may appoint by regulations" in passage(x, "section-70-2")
            and "comes into force on the day on which it is passed." in passage(y, "section-64-1"),
            "Check commencement provisions")
    require("section 70(2) of the High Speed Rail" in text(z.root.find(".//" + LEG + "SecondaryPreamble"))
            and all([n.get("Date") for n in z.root.iter(tag)] == [LONDON]
                for tag in (META + "Made", LEG + "DateSigned"))
            and "Section 11 of and Schedule 14" in passage(z, "regulation-2")
            and "come into force on the day after the day these Regulations are made." in passage(z, "regulation-2"),
            "Check making and appointment")
    appoint(feeds[F])
    require(not any(r["type"] == "coming into force" for r in feeds[S]), "Check 2021 appointments")
    schedule = passage(x, "schedule-13").replace("Section 10", "Section 9").replace("section 10(2)", "section 9(2)")
    require(passage(x, "section-10")[3:] == passage(y, "section-9")[2:]
            and schedule.replace("the following provisions", "paragraphs 2 to 4").replace(
                "Those provisions", "Those paragraphs") == passage(y, "schedule-13")
            and "previous report was published" in passage(y, "section-59-4"), "Check shared rule text")
    return docs, feeds[F], captured


NOTE = ("NOTE: References in column (3) of table 2 to a footpath or bridleway include any highway over which "
        "members of the public have, or are to have, a right of way on foot and (in the case of a bridleway) "
        "on horseback or leading a horse, whether or not with any other public rights of way.")


def identity(node, moved_note=False):
    """Compare visible characters and the full nesting of the printed labels."""
    body, shape = signature(node)
    if moved_note:
        require(body.count(NOTE) == 1, "Review highways table note")
        body = body.replace(NOTE, "")
    return re.sub(r"\s+", "", body.replace('""', '"')), shape


def one(table, path, when):
    (pair,) = table[path]
    n, v = pair
    scope = v.scope
    require(n is not None and not scope.suppressed and scope.marker == "ordinary"
            and scope.extent == tp.TERRITORIES and scope.start == when, f"Check extent or version {path}")
    return n


def aliases(owner, original, first):
    """Only the two numbered paragraph-one families may change their root identifier."""
    mapping = {}
    for num in (1, 18):
        root = f"{owner}/schedule/{num}/paragraph/1n1"
        target = root[:-2]
        node = original[root][0][0]
        require(node.findtext(LEG + "Pnumber") == "1" and target not in original and root not in first,
                "Ambiguous rail paragraph")
        nodes = [n for n in node.iter() if n.tag in PROVISIONS and n.get("IdURI")]
        children = {n.get("IdURI"): n for n in nodes}
        require(len(children) == len(nodes), "Duplicate alias identifiers")
        for path in original:
            if under(path, root):
                q = target + path[len(root):]
                uri = "http://www.legislation.gov.uk/id/" + (path if path == root else q)
                require(uri in children and q in first and len(original[path]) == 1
                        and len(first[q]) == 1 and identity(children[uri]) == identity(first[q][0][0]),
                        f"Recheck printed labels and descendants at {path}")
                mapping[path] = q
    require(set(original) - set(first) == mapping.keys() and set(first) - set(original) == set(mapping.values())
            and len(mapping) == len(set(mapping.values())) == (22 if owner == F else 26), "Unmatched alias")
    return mapping


def originals(k, original, first, next_day):
    mapped = aliases(k, original, first)
    table = {}
    for path, nodes in original.items():
        q = mapped.get(path, path)
        deferred = under(q, F + "/section/11") or under(q, F + "/schedule/14")
        day = ORDER if deferred else LONDON if k == F else CREWE
        require(len(nodes) == 1 and first[q][0][1].scope.suppressed == deferred, "Check delayed provision")
        shown = one(next_day if deferred else first, q, day)
        if path not in mapped:
            moved = path in (F + "/schedule/4", S + "/schedule/5")
            require(identity(nodes[0][0], moved) == identity(shown, moved), f"Check original text {path}")
        basis = SI + "/regulation/2" if deferred else k + ("/section/70/1" if k == F else "/section/64/1")
        route = "section11OrSchedule14" if deferred else "atPassage .london" if k == F else "atPassage .crewe"
        table[path] = table[q] = (route, basis)
    return table, mapped


def amendments(owner, doc, rows, prior, current):
    day, route = (ORDER, "amendmentBySchedule14") if owner == F else (CREWE, "amendmentByCrewe")
    result = {}
    for ref, target in AMEND[owner].items():
        source, root = owner + "/" + ref, F + "/" + target
        matches = [r for r in rows if r["affecting_act"] == owner
                   and r["affecting_refs"] and r["affecting_refs"][-1]["path"] == source
                   and r["affected_refs"][-1]["path"] == root]
        require(len(matches) == 1 and matches[0]["type"].startswith(("inserted", "substituted"))
                and [(v["day"], v["qualification"]) for v in matches[0]["stages"] if v["day"]] == [(day, "whole")],
                f"Check operative amendment {source}")
        block = doc.root.find(".//*[@id='" + ref.replace("/", "-") + "']//" + LEG + "BlockAmendment")
        require(block is not None and identity(block[-1]) == identity(one(current, root, day)),
                f"Check receiving text {root}")
        for path in current.keys() - prior.keys():
            if under(path, root):
                one(current, path, day)
                require(path not in result, "Overlapping amendments")
                result[path] = (route, source)
    require(result.keys() == current.keys() - prior.keys(), "Unchecked later additions")
    return result


def review(s):
    docs, rows, captures = controls(s)
    table, links = {}, {}
    next_day = evidence(docs[F, ORDER], F)
    for k, start in ((F, LONDON), (S, CREWE)):
        orig, first, last = (evidence(docs[k, day], k) for day in ("enacted", start, tp.DAY))
        readings, mapped = originals(k, orig, first, next_day)
        if k == F:
            second = evidence(docs[F, CREWE], F)
            readings.update(amendments(F, docs[F, "enacted"], rows, first, next_day))
            readings.update(amendments(S, docs[S, "enacted"], rows, next_day, second))
        require(readings.keys() == orig.keys() | last.keys(), "Unaccounted historical path")
        table.update(readings)
        links.update(mapped)
    return table, links, captures


def study(work):
    require(digest(PROFILE) == "642eab92333125e925bb560db26ce5dcd913824034226fa102bf9b4456a3b523",
            "Review changed territory evidence")
    table, links, captures = review(OfficialSources(CACHE / "official", offline=True))
    with gzip.open(PROFILE) as stream:
        data = json.load(stream)
    records, groups = [], Counter()
    for path, idx in data["rows"]:
        owner = "/".join(path.split("/")[:3])
        if owner not in (F, S):
            continue
        origin, basis = table.pop(path)
        day = ORIGINS[origin]
        for area, cell in zip(tp.TERRITORIES, data["profiles"][idx], strict=True):
            code, old_day, later, _, source = data["results"][cell]
            if code not in tp.OPEN:
                require(owner == S and (code, old_day) == ("wholeStarted", day), "Earlier review disagrees")
                continue
            require(not old_day and source == "annual" and later == "startNeedsReview", "Check prior")
            groups[owner, origin, code] += 1
            records.append({"act": owner, "path": path, "territory": area, "prior": [code], "basis": basis,
                                "start": ["wholeStarted", day]})
    require(not table and groups.total() == 11508, "Rail inventory changed")
    payload = "".join(json.dumps(row, separators=(",", ":")) + "\n" for row in records)
    (work / "resolutions.jsonl.gz").write_bytes(gzip.compress(payload.encode(), mtime=0))
    json_file(work / "aliases.json", dict(sorted(links.items())))
    files = [PROFILE, MANIFEST, MODEL, Path("UKLaw/Interpretation/Periods.lean"),
             *(Path(f"audit/{name}.py") for name in ("high_speed_rail", "tax_parts", "tax_insertions_2017",
                                                     "tax_publications", "remote_gambling_2014", "provision_versions"))]
    return {"as_of": tp.DAY, "in_force_denominator": None, "resolved": groups.total(), "aliases": len(links),
            "captures": captures, "dependencies": {str(p): digest(p) for p in files},
            "groups": [{"act": k, "origin": o, "prior": c, "day": ORIGINS[o], "pairs": n}
                       for (k, o, c), n in sorted(groups.items())]}


def proof(inv):
    lines = ["import UKLaw.Legislation.HighSpeedRail", "open UKLaw UKLaw.Legislation.HighSpeedRail Std.Time",
             "set_option maxHeartbeats 1500000", "set_option maxRecDepth 8192"]
    for row in inv["groups"]:
        lines += [f"-- {row['act']} · {row['prior']} · {row['pairs']} territory results",
                  f"example : start (.{row['origin']}) = {day_term(row['day'])} := by decide +kernel"]
    lines += ["example : " + " + ".join(str(r["pairs"]) for r in inv["groups"]) +
              f" = {inv['resolved']} := by decide +kernel"]
    for expression, expected in (
        ("ordinaryLastDay .london", "2022-02-22"), ("ordinaryLastDay .crewe", "2026-02-10"),
        ("woodlandDeadline none", "2022-02-10"),
        ("woodlandDeadline (some " + day_term("2024-02-29") + ")", "2025-02-28"),
        ("responseDeadline " + day_term("2023-11-30"), "2024-02-29"),
    ):
        lines += [f"example : {expression} = {day_term(expected)} := by decide +kernel"]
    lines += [
        f"private def first : PlainDate := {day_term('2026-02-11')}",
        f"private def cap : PlainDate := {day_term('2031-02-10')}",
        "private def lease (n : Nat) : Interest := ⟨.ruledOut, .ruledOut, .established, some n⟩",
        "private def order : Extension := ⟨.ruledOut, .established, cap⟩",
        "private def request (n : Nat) : Request := ⟨lease 21, .established, some n, .established⟩",
        "private def omitted : Omission := ⟨.established, .established, .disputed first,",
        "    some (first.addMonthsClip 6), .established, .established⟩",
        "private def last := responseDeadline first",
        "private def history : History := ⟨first, last.addDays 1, [], .established, .ruledOut, .ruledOut⟩",
    ]
    cases = {
        "timeBar .crewe (ordinaryLastDay .crewe) .noExtension": "ruledOut",
        "timeBar .crewe first .noExtension": "established", "timeBar .crewe first .unknown": "unverified",
        "timeBar .crewe cap (.reviewed order)": "ruledOut",
        "timeBar .crewe (cap.addDays 1) .unknown": "established",
        "extensionWithinLimits .crewe {order with finalDay := cap.addDays 1}": "ruledOut",
        "timeBar .crewe first (.reviewed {order with earlierExtensionOfThisLand := .established})": "unverified",
        "undisturbedPossession omitted": "established",
        "undisturbedPossession {omitted with clock := .unresolved}": "unverified",
        "undisturbedPossession {omitted with completedOn := some ((first.addMonthsClip 6).addDays 1)}": "ruledOut",
        "qualifies (lease 20)": "ruledOut", "qualifies (lease 21)": "established",
        "qualifies ⟨.established, .established, .ruledOut, none⟩": "ruledOut",
        "qualifies ⟨.established, .ruledOut, .ruledOut, none⟩": "established",
        "responseRequired .crewe order (request 9000)": "established",
        "responseRequired .crewe order (request 9001)": "ruledOut",
        "failure {history with asOf := last}": "ruledOut",
        "failure {history with completeThroughAsOf := .unverified}": "unverified",
        "failure history": "established",
        "failure {history with replies := [(last, .agreedWholeOrPart)]}": "ruledOut",
        "failure {history with replies := [(last.addDays 1, .agreedWholeOrPart)]}": "established",
        "ceased .established {history with replies := [(last, .declinedAllByNotice)]} .ruledOut": "established",
        "ceased .established {history with replies := [(last, .exercisedPowersWholeOrPart)], "
        "acquiredOnlyPartInPursuanceOfResponse := .established} .ruledOut": "ruledOut",
        "woodlandOmission .ruledOut .ruledOut .ruledOut": "ruledOut",
        "woodlandOmission .established .established .unverified": "unverified",
    }
    for expression, expected in cases.items():
        lines.append(f"example : {expression} = .{expected} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    rows = "\n".join(f"| {r['act']} | {r['origin']} | {r['prior']} | {r['day']} | {r['pairs']:,} |"
                     for r in inv["groups"])
    return f"""# High Speed Rail Acts

The [reader](../../../audit/high_speed_rail.py) dates **{inv['resolved']:,} previously open address and territory pairs**. It finds 48 [pairs of addresses](aliases.json) for the same printed material in Schedules 1 and 18. Both keys remain searchable. These counts measure historical records, not independent provisions or active powers.

| Act | Origin in Lean | Earlier question | Start | Pairs |
| --- | --- | --- | --- | ---: |
{rows}

## Source checks

[Section 70 of the 2017 Act](https://www.legislation.gov.uk/ukpga/2017/7/section/70/enacted) sets the assent date as the default. [SI 2017/209 regulation 2](https://www.legislation.gov.uk/uksi/2017/209/regulation/2/made) appoints the day after making for section 11 and Schedule 14. The reader checks the making date, eleven commencement entries, suppression at assent and appearance on 24 February. New addresses from [Schedule 14](https://www.legislation.gov.uk/ukpga/2017/7/schedule/14/enacted) are matched to the text inserted or substituted in the receiving Act. The 2021 Act starts on assent under [section 64](https://www.legislation.gov.uk/ukpga/2021/2/section/64/enacted). Its sections 5(7), 45(10) and Schedule 9 paragraph 5 account for four more addresses in the 2017 Act.

The checks compare visible characters after removing whitespace and normalising quotes, and compare the nesting and printed labels of numbered provisions. A table note moves in Schedule 4 of the 2017 Act and Schedule 5 of the 2021 Act. Its full text is checked separately. For the two paragraph-one families in each Act, the enacted parent has suffix 1n1 while child URIs already use 1. A unique matching subtree is required for every alias. The [2017 notes, paragraph 14](https://www.legislation.gov.uk/ukpga/2017/7/pdfs/ukpgaen_20170007_en.pdf#page=12) explain why UK extent can coexist with a geographically limited project. Extent here is from the relevant historical edition.

## Legal rules tested

The [Lean model](../../../UKLaw/Legislation/HighSpeedRail.lean) covers the time limit on serving notices to treat and executing vesting declarations in [2017 section 10](https://www.legislation.gov.uk/ukpga/2017/7/section/10/enacted) and [2021 section 9](https://www.legislation.gov.uk/ukpga/2021/2/section/9/enacted). The ordinary final days are 22 February 2022 and 10 February 2026. A land-specific extension needs separate evidence. Its validity and parliamentary procedure are inputs. An attempted second extension leaves the effect of any earlier order open.

The expiry rule has a specific limit. The 2017 Act Schedule 6 paragraph 2(4) and the 2021 Act Schedule 7 paragraph 2(5) adapt [section 22 of the Compulsory Purchase Act 1965](https://www.legislation.gov.uk/ukpga/1965/56/section/22). For an accidentally omitted interest after entry the model checks the separate protection of undisturbed possession. Its six-month deadline runs from notice or, for a dispute, final establishment of the right in the claimant’s favour. The payment procedure, compensation and recoverable mesne profits are inputs.

Both [2017 Schedule 13](https://www.legislation.gov.uk/ukpga/2017/7/schedule/13/enacted) and [2021 Schedule 13](https://www.legislation.gov.uk/ukpga/2021/2/schedule/13/enacted) are checked for matching rules. The model tests the interest when notice is given, exclusive deep subsurface use, a three-calendar-month window following receipt and loss of powers for that interest. A timely agreement for part can satisfy the response duty. Actual partial acquisition ends the powers over the remainder. The day model excludes receipt day and clips a missing corresponding date. Supply a consistent event history, with withdrawal and partial acquisition assessed through the query date. It does not infer a real order, decide service or adjudicate any parcel.

[2021 section 59](https://www.legislation.gov.uk/ukpga/2021/2/section/59/enacted) is modelled separately for the annual publication deadline and omitted information per phase. Subsequent deadlines run from actual publication. Work history and the Secretary of State’s specifications are inputs.

[Lean checks](Checked.lean) · [Ledger](resolutions.jsonl.gz) · [Source hashes](coverage.json)

Python joins the XML, changes feeds and previous results. Lean checks the supplied dates, rule properties, boundary cases and grouped totals. To repeat with the captured sources, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.high_speed_rail --expect {OUTPUT} --output .audit-cache/rail-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = study(work)
        (work / "Checked.lean").write_text(proof(inv))
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv))
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["resolved"])
