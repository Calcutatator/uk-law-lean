"""Offline historical appointment review for Welfare Reform Act 2009 s.61(3)."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .editions_2009 import AS_OF, ROOT, read
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = ROOT / "welfare-appointments"
PRIOR = ROOT / "late-timing"
LEDGER = PRIOR / "timing.jsonl.gz"
EFFECTS = ROOT / "effects/coverage.json"
DATED = ROOT / "editions/dated-sources.json"
OWNER = "ukpga/2009/24"
MODULE = "UKLaw.Legislation.WelfareAppointments2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
DEPS = (
    MODEL,
    LEDGER,
    PRIOR / "coverage.json",
    EFFECTS,
    DATED,
    *map(
        Path,
        (
            "audit/welfare_appointments_2009.py",
            "audit/remote_gambling_2014.py",
            "audit/primary_cohort_sources.py",
            "audit/provision_assessment.py",
            "audit/commencement_catalogue.py",
            "audit/sources.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
        ),
    ),
)
ORDERS = {
    "uksi/2010/2377": "aa892323093378e7cb2d054497952ba4af096315820802c50ab92be613056d8b",
    "uksi/2010/293": "ee4c12476aba12b7bbcd00fc0eb1c630e3375c17a2392f6079de8bf908522556",
    "uksi/2010/45": "cd79d8e4324b713d281f29c08372346b452845e4f4e0edfe81aa0ab44e0f7d50",
    "uksi/2011/2427": "1c79086f1bd8cad3608d4e3884fe0e6e53e35af368cc2e171733e597fe20bb23",
    "uksi/2011/2857": "df56a3e6e2821c7f3d0b34eb177ad0cc876d3da6285f2b4fa9fbaeb40a6495a5",
    "uksi/2011/682": "e96072d102aca7e6103a3722ccc1b8ed03d2ed5eceda4727f76df6dba659ab87",
    "uksi/2012/1256": "8220fc73ec4cdf981c41b33b3363457490ad0f795d55d45767581724aba32340",
    "uksi/2012/2523": "45a6e0b35ec41369a88e76abaebed674af65f3e8b808e9b6769016f6c21e5918",
    "uksi/2012/68": "91e3564d17be84737d2318a0d3f4b3321bffc60761dd169c69ffb5391b8c56d5",
    "uksi/2016/913": "cbb411cb31f6035cf39f0bc3ebeeb22e84bbeadfc09c6276e05bc9d8d1932a4e",
}

# These readings attach only to the specified subject and its descendants.
RULES = (
    ("by", "2010-04-01", "2010/45 art.2(1)–(2)", "section/24 schedule/4"),
    ("exact", "2010-01-14", "2010/45 art.2(3)", "section/55/3"),
    ("exact", "2010-02-10", "2010/293 art.2(1)", "section/10 section/35"),
    ("by", "2011-04-11", "2010/293 art.2(2)", "section/14"),
    ("by", "2010-04-06", "2010/293 arts.2(6), 3", "section/33"),
    ("exact", "2010-10-01", "2010/2377 art.2(1)(a)–(b)", "section/12/1 section/12/3 section/13/1"),
    (
        "exact",
        "2010-11-01",
        "2010/2377 art.2(2)(a)–(b)",
        "section/12/2 section/12/4 section/12/6 section/13/2 section/13/3",
    ),
    ("by", "2010-11-01", "2010/2377 art.2(1)(c), (2)(c)", "section/13/4"),
    ("by", "2011-10-31", "2011/2427 art.2(1)", "section/3/2 section/3/5"),
    ("exact", "2011-10-31", "2011/2427 art.2(2)", "section/3/3"),
    ("exact", "2011-11-29", "2011/2857 art.2(b)", "section/13/5/a section/13/5/b"),
    ("exact", "2012-01-19", "2012/68 art.2", "section/29"),
    (
        "by",
        "2012-05-28",
        "2012/1256 art.2(2)(b) (later of two published dates)",
        " ".join(f"schedule/6/paragraph/{n}" for n in (5, 6, 7, 8, 9, "12/4", 14, 20)),
    ),
    ("by", "2012-10-08", "2012/2523 art.2(1)(e)", "section/54 section/55/1 section/55/2"),
    ("by", "2012-10-08", "2012/2523 art.2(1)(e) with SI 2010/45 art.2(3)", "section/55"),
    ("exact", "2016-09-19", "2016/913 art.2(b)", "schedule/6/paragraph/1 schedule/6/paragraph/17"),
)
START = {"by": "fullyStartedBy", "exact": "wholeStarted", "open": "noWholeAuthorityLocated"}


def norm(node):
    return " ".join(" ".join(node.itertext()).split())


def subject(path):
    kind, n, *rest = path.split("/")
    n = int(n)
    if kind == "section":
        sub = int(rest[0]) if n in (3, 12, 13, 55) and rest else 0
        letter = " abc".index(rest[1]) if n == 13 and sub == 5 and len(rest) > 1 else 0
        return ("body", n, sub, letter)
    require(kind == "schedule", path)
    p = int(rest[1]) if n == 6 and rest else 0
    return ("schedule", n, p, int(rest[2]) if p == 12 and len(rest) > 2 else 0)


def choose(path):
    matches = [
        (len(k), kind, day, cite)
        for kind, day, cite, roots in RULES
        for k in roots.split()
        if path == k or path.startswith(k + "/")
    ]
    if not matches:
        return "open", None, None
    _, kind, day, cite = max(matches)
    return kind, day, f"{OWNER} s.61(3)–(4), SI {cite}"


def evidence(sources, rows, dated):
    external = [r for r in rows if r["type"] == "coming into force" and r["affecting_act"] != OWNER]
    require(
        len(rows) == 170 and len(external) == 63 and {r["affecting_act"] for r in external} == set(ORDERS),
        "Index scope changed",
    )
    results = {}
    for k, h in ORDERS.items():
        doc = sources.document(k, "made")
        require(reference(doc)["sha256"] == h, "Changed order " + k)
        feed = feed_for(sources, k)
        require(feed["complete"] and not changes(sources, feed, k), "Order effects " + k)
        preamble, _ = enabling_sources(doc)
        require(all(x in preamble for x in ("Secretary of State", "61(3)", "Welfare Reform Act 2009")), k)
        (made,) = [x.get("Date") for x in doc.root.iter(META + "Made")]
        body = norm(next(doc.root.iter(LEG + "Body")))
        records = [
            {
                "label": r["affected_label"],
                "article": r["affecting_label"],
                "id": r["id"],
                "stages": [[t["day"], t["qualification"]] for t in r["stages"]],
            }
            for r in external
            if r["affecting_act"] == k
        ]
        require(
            all(r["stages"] for r in records)
            and all("2009-11-12" < made <= day <= str(AS_OF) for r in records for day, _ in r["stages"]),
            k,
        )
        for _, day, cite, _ in RULES:
            if "uksi/" + cite.split()[0] != k:
                continue
            indexed = "2012-05-21" if k == "uksi/2012/1256" else day
            require(any(t[0] == indexed for r in records for t in r["stages"]), cite)
        item = {
            **reference(doc),
            "preamble": preamble,
            "made": made,
            "body": body,
            "feed": feed,
            "records": records,
        }
        results[k] = item
        if k in ("uksi/2012/1256", "uksi/2016/913"):
            require("61(5)" in preamble and "consulted the Registrar General for England and Wales" in preamble, k)
        if k == "uksi/2012/68":
            item["dated_annotation"] = [
                norm(x)
                for x in dated.root.iter(LEG + "Commentary")
                if x.get("Type") == "I" and "2012/68" in norm(x)
            ]
            require(item["dated_annotation"] == ["S. 29 in force at 19.1.2012 by S.I. 2012/68 , art. 2"], k)
            heading = norm(next(doc.root.iter(LEG + "SecondaryPrelims")))
            require(
                "Made 11th January 2011" in heading
                and made == "2011-01-11"
                and "11th January 2012" in body
                and "19th January 2012" in body,
                k,
            )
            item["prelims"] = heading
        if k == "uksi/2012/1256":
            require("28th May 2012" in body and "paragraphs 5 to 9, 12(4), 14 and 20 of Schedule 6" in body, k)
            item["note"] = norm(next(doc.root.iter(LEG + "ExplanatoryNotes")))
            require("28th May 2012, section 56" in item["note"], k)
            mismatch = [r for r in records if r["article"].startswith("art. 2(2)")]
            require(
                len(mismatch) == 10 and all([t[0] for t in r["stages"]] == ["2012-05-21"] for r in mismatch), k
            )
            item["dated_conflicts"] = [
                norm(x)
                for x in dated.root.iter(LEG + "Commentary")
                if x.get("Type") == "I" and "2012/1256" in norm(x) and "art. 2(2)" in norm(x)
            ]
            require(
                len(item["dated_conflicts"]) == 10 and all("21.5.2012" in x for x in item["dated_conflicts"]), k
            )
        if k in ("uksi/2012/2523", "uksi/2016/913"):
            earlier = norm(next(doc.root.iter(LEG + "EarlierOrders")))
            item["earlier_orders"] = [
                f"{label} (partially) 28th May 2012 2012/1256" for label in ("section 56", "Schedule 6")
            ]
            require(all(t in earlier for t in item["earlier_orders"]), k)
    return results


def verify(sources, emit=None):
    original = sources.document(OWNER, "enacted")
    dated = sources.document(OWNER, str(AS_OF))
    require(reference(original) == read(PRIOR / "coverage.json")["acts"][OWNER]["original"], "Changed original")
    require(reference(dated).items() <= read(DATED)["by_act"][OWNER].items(), "Changed edition")
    indexed = publication(original, OWNER, False)
    words = {
        k: v
        for k, v in authority_passages(original, OWNER)[0].items()
        if k.startswith(("section/60/", "section/61/"))
    }
    require(
        "Secretary of State may by order" in words["section/61/3"]
        and "different purposes" in words["section/61/4/a"]
        and "must consult" in words["section/61/5"],
        "Appointment power",
    )
    for key, phrase in (
        ("section-3-1", "1B Subsection"),
        ("section-12-5", "b with a view to securing"),
        ("section-13-5-c", "in paragraph (b)"),
        ("schedule-6-paragraph-20-2", "does not extend to Scotland"),
    ):
        (node,) = [x for x in original.root.iter() if x.get("id") == key]
        words[key] = norm(node)
        require(phrase in words[key], key)
    rows = changes(sources, read(EFFECTS)["feeds"][OWNER], OWNER)
    orders = evidence(sources, rows, dated)
    with gzip.open(LEDGER, "rt") as stream:
        base = [r for r in map(json.loads, stream) if r["act"] == OWNER]
    require(
        len(base) == len(indexed) == 827 and {r["path"] for r in base} == set(indexed),
        "Changed original inventory",
    )
    groups = Counter()
    counts = Counter()
    prior = set()
    for r in base:
        full = r["path"]
        require([x["uri"] for x in indexed[full]] == r["source_ids"], "Source mismatch " + full)
        if r["kind"] != "open":
            continue
        path = full.removeprefix(OWNER + "/")
        prior.add(path)
        kind, day, basis = choose(path)
        s = subject(path)
        groups[s, kind, day] += 1
        if kind == "open":
            continue
        counts[kind] += 1
        if emit:
            emit(
                {
                    "act": OWNER,
                    "path": full,
                    "source_ids": r["source_ids"],
                    "kind": kind,
                    "day": day,
                    "basis": basis,
                    "subject": list(s),
                    "start": [START[kind], day],
                }
            )
    require(
        len(prior) == 504 and all(k in prior for *_, roots in RULES for k in roots.split()), "Wrong open subjects"
    )
    return {
        "as_of": str(AS_OF),
        "act": OWNER,
        "original": reference(original),
        "dated": reference(dated),
        "authority": words,
        "orders": orders,
        "previous_open": len(prior),
        "remaining_open": len(prior) - counts.total(),
        "counts": dict(counts),
        "groups": [
            {"subject": list(s), "kind": k, "day": d, "count": count}
            for (s, k, d), count in sorted(groups.items())
        ],
        "inputs": {str(p): digest(p) for p in DEPS},
        "in_force_denominator": None,
    }


def proof(data):
    lines = [
        f"import {MODULE}",
        f"open Std.Time {MODULE}",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        f"private def snapshot : PlainDate := {day_term(str(AS_OF))}",
    ]
    weighted = []
    for g in data["groups"]:
        arg = "(." + " ".join(map(str, g["subject"])) + ")"
        weighted.append(f"  ({arg}, {g['count']})")
        param = " " + day_term(g["day"]) if g["day"] else ""
        rule = "." + ({"exact": "exactDay", "by": "byDay", "open": "unresolved"}[g["kind"]]) + param
        start = "." + START[g["kind"]] + param
        lines.append(
            f"example : select {arg} = {rule} ∧ evaluate snapshot (select {arg}) = {start} := by decide +kernel"
        )
    totals = {**data["counts"], "open": data["remaining_open"]}
    lines.extend(
        [
            "private def subjects : List (Subject × Nat) := [",
            ",\n".join(weighted),
            "]",
            "private def weight (test : StartReading → Bool) : Nat :=",
            "  (subjects.map (fun (s,n) => if test (evaluate snapshot (select s)) then n else 0)).sum",
        ]
    )
    for k, total in totals.items():
        pattern = "." + START[k] + (" _" if k != "open" else "")
        lines.append(f"example : weight (fun r => r matches {pattern}) = {total} := by decide +kernel")
    lines.append(
        f"example : ({list(totals.values())} : List Nat).sum = {data['previous_open']} := by decide +kernel"
    )
    for expr, d in (
        ("lossOfBenefit .established", "2010-01-12"),
        ("lossOfBenefit .ruledOut", "2010-04-01"),
        ("lossOfBenefit .unverified", None),
        ("mobility .regulations", "2010-04-11"),
        ("mobility .assessmentOrEligibility", "2010-10-15"),
        ("mobility .other", "2011-04-11"),
        ("mobility .unresolved", None),
        ("repealDay .ruledOut none", "2010-03-22"),
        (f"repealDay .established (some {day_term('2010-03-21')})", None),
        (f"repealDay .established (some {day_term('2010-03-24')})", "2010-03-24"),
    ):
        result = "some " + day_term(d) if d else "none"
        lines.append(f"example : {expr} = {result} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(data):
    return f"""# Welfare Reform Act 2009 appointments

Of the {data["previous_open"]} original addresses left open by the [first review](../late-timing/REPORT.md),
[the additional ledger](timing.jsonl.gz) assigns **{data["counts"]["exact"]} exact days**
and **{data["counts"]["by"]} upper bounds**. **{data["remaining_open"]} stay open**. The first
review's settled entries are unchanged. An upper bound records a day by which the
whole address had a commencement direction within its scope. It allows earlier
starts for particular purposes. Addresses include parents and children.

## Controlling directions

[Section 61(3)–(5)](https://www.legislation.gov.uk/ukpga/2009/24/section/61/enacted)
allows the Secretary of State to appoint different days by purpose or area.
Both birth registration orders recite consultation with the Registrar General.
[Section 60](https://www.legislation.gov.uk/ukpga/2009/24/section/60/enacted) gives
section 24 and Schedule 4 UK extent and limits section 56 and Schedule 6 to
England and Wales. The general rule for other provisions is Great Britain, subject
to the inherited extent of amendments, repeals and revocations and the exception
in Schedule 6 paragraph 20(2). This review counts addresses once within their scope.

* [SI 2010/45](https://www.legislation.gov.uk/uksi/2010/45/article/2/made)
  starts section 24 and all of Schedule 4 for regulation powers on 12 January 2010
  and all other purposes on 1 April. That covers 57 addresses. Article 2(3)
  starts section 55(3) and part of (1) on 14 January. [SI 2012/2523](https://www.legislation.gov.uk/uksi/2012/2523/article/2/made)
  expressly names this Act at article 2(1)(e) and covers sections 54 and
  55(1)–(2) so far as outstanding on 8 October 2012. Its general references
  to the 2008 Act supply no extra readings.
* [SI 2010/293](https://www.legislation.gov.uk/uksi/2010/293/made) starts
  sections 10 and 35 on 10 February 2010. Section 14 has three stages for
  regulations, assessment and eligibility, and remaining purposes ending
  11 April 2011. Section 33 has two ending 6 April 2010, subject to the temporary
  substitutions in article 3. Section 26 stays open even though the feed marks
  22 March 2010 as whole. Article 2(4) substitutes the first qualifying benefit
  week for a person subject to the specified restriction immediately before
  that date. The model requires that fact and a verified first day. Partial
  repeal entries do not settle Schedule 7 or section 58(1).
* [SI 2010/2377](https://www.legislation.gov.uk/uksi/2010/2377/article/2/made)
  starts named subsections of sections 12 and 13 on 1 October or 1 November
  2010, splitting section 13(4) by purpose. [SI 2011/2857](https://www.legislation.gov.uk/uksi/2011/2857/article/2/made)
  starts section 13(5)(a) and (b) on 29 November 2011. It omits (c) and
  limits section 12(5) to inserting (3B)(a) and (3C), leaving (3B)(b)
  outside that reading. Neither enclosing section receives a whole date.
* [SI 2011/682](https://www.legislation.gov.uk/uksi/2011/682/article/2/made)
  limits section 32(1)–(2) by function. [SI 2011/2427](https://www.legislation.gov.uk/uksi/2011/2427/article/2/made)
  starts section 3(3) on 31 October 2011 and completes (2) and (5) that day.
  Section 3(1) has separate wording beyond the insertion of (1A).

## Conflicting dates

[SI 2012/68](https://www.legislation.gov.uk/uksi/2012/68/made) shows
11 January 2011 in its XML heading and metadata and 11 January 2012 in its
signature. Both precede the express 19 January 2012 appointment of section 29,
which agrees with the dated annotation. The making year remains disputed.

[SI 2012/1256 article 2](https://www.legislation.gov.uk/uksi/2012/1256/article/2/made)
gives **21 May 2012** for part of section 3(1) and **28 May 2012** for the
specified birth registration provisions. Ten feed records and ten annotations in
the [dated Act](https://www.legislation.gov.uk/ukpga/2009/24/2026-12-11) give
21 May for article 2(2), including overlapping range and individual labels.
The order's explanatory note and earlier commencement tables in SI 2012/2523
and [SI 2016/913](https://www.legislation.gov.uk/uksi/2016/913/made) corroborate
28 May. The ledger uses the later bound for 14 addresses in Schedule 6 paragraphs
5–9, 12(4), 14 and 20. SI 2016/913 appoints paragraphs 1 and 17 on
19 September 2016. Both orders limit section 56 itself to the named entries.
These are XML comparisons. No printed text or correction history was examined.

## Verification

[Coverage](coverage.json) records the source identities, all 63 external
commencement records, the ten as-made orders and complete empty incoming
effect searches for those orders. The searches cannot exclude unrecorded
changes. [Lean](Checked.lean) checks {len(data["groups"])} distinct subject groups,
[rule selection and date evaluation](../../../../UKLaw/Legislation/WelfareAppointments2009.lean),
totals and examples. XML reading, legal interpretation, mapping and weights
remain external. These are historical appointment findings only. They leave
subsequent repeal, continued wording, individual entitlement and present force
undecided.

Run `python -m audit.welfare_appointments_2009 --expect` with the official cache
present to rerun Lean and compare all four files byte for byte.
"""


def run(output=OUTPUT, expected=None):
    if expected is True:
        expected = OUTPUT
    if expected and expected.is_file():
        require(expected.name == "coverage.json", "Expected receipt or its directory")
        expected = expected.parent
    with TemporaryDirectory() as tmp:
        work = Path(tmp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            data = verify(OfficialSources(CACHE / "official", offline=True), emit)
        path = work / "Checked.lean"
        script = proof(data)
        path.write_text(script, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        (work / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["kernel_checks"] = script.count("example :")
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Changed welfare evidence {p.name}")
        if expected is None or (output != OUTPUT and output != expected):
            output.mkdir(exist_ok=True, parents=True)
            for p in work.iterdir():
                (output / p.name).write_bytes(p.read_bytes())
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
