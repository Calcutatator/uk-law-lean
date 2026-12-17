"""Scottish 2009 original-address commencement readings, without a present-force claim."""

import argparse
import json
import re
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import scottish_timing_2009 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, TNA, OfficialSources

OUTPUT = ROOT / "scottish-addresses"
PRIOR = timing.OUTPUT
MODULE = "UKLaw.Interpretation.ScottishAddresses2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
DEPS = (
    ROSTER,
    MODEL,
    PRIOR / "coverage.json",
    PRIOR / "sources.json",
    *map(
        Path,
        (
            "audit/scottish_addresses_2009.py",
            "audit/provision_assessment.py",
            "audit/provision_versions.py",
            "audit/sources.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
        ),
    ),
)
ACTS = timing.ACTS
SCHEDULES = {
    1: {1: 110, 2: 5, 3: 23},
    2: dict.fromkeys(range(1, 6), 0),
    3: {0: 4},
    5: {0: 2},
    6: {1: 14, 2: 14, 3: 14, 4: 0},
    9: {1: 34, 2: 0, 3: 0, 4: 18, 5: 7, 6: 0},
    10: {0: 3},
    12: {1: 13, 2: 7},
}
SUBS = {**timing.SPLITS, 6: {79: 3, 82: 2}, 7: {1: 9, 18: 2, 19: 2}, 9: {**timing.SPLITS[9], 53: 5}}
LETTERS = {(6, 79): 9, (6, 82): 6, (9, 53): 7}
ROUTES = {
    "implicitAssent": "exact",
    "direct": "exact",
    "byDay": "by",
    "limited": "open",
    "contingent": "open",
    "missing": "open",
}
START = {"exact": "wholeStarted", "by": "fullyStartedBy", "open": "noWholeAuthorityLocated"}
DEFAULT = "SI 1999/1379 art.6, Sch.1 para.2(b) and Scotland Act 1998 s.28(3)"
FLOOD = "SSI 2009/393 art.2 and Schedule"
FLOOD_TWO = "SSI 2010/401"
DATES = {
    "flood_first": "2009-11-26",
    "flood_nov": "2010-11-29",
    "flood_dec": "2010-12-24",
    "flood_last": "2011-06-01",
    "ninth": "2010-12-01",
    "ninth_rest": "2013-12-16",
}


def root(number):
    return "schedule" + (f"/{number}" if number else "")


def check_inventory(n, owner, roster, index):
    paths = {p.removeprefix(owner + "/") for p in index}
    checksum = sha256("".join(p + "\n" for p in sorted(index)).encode()).hexdigest()
    require(
        len(paths) == roster["address_count"]
        and checksum == roster["address_sha256"]
        and not roster["extra_variants"],
        "Changed original addresses",
    )
    roots = {p for p in paths if re.fullmatch(r"(?:section/\d+|schedule(?:/\d+)?)", p)}
    expected = {f"section/{k}" for k in range(1, timing.COUNTS[n - 1] + 1)}
    require(roots == expected | {root(k) for k in SCHEDULES.get(n, {})}, "Different Schedule or body inventory")

    def numbered(prefix, expected):
        seen = {x.removeprefix(prefix + "/").split("/")[0] for x in paths if x.startswith(prefix + "/")}
        require(
            seen == {str(k) for k in expected} and all(prefix + "/" + k in paths for k in seen),
            f"Incomplete split {owner}/{prefix}",
        )

    for num, count in SCHEDULES.get(n, {}).items():
        numbered(root(num) + "/paragraph", range(1, count + 1))
    for section, count in SUBS.get(n, {}).items():
        numbered(f"section/{section}", range(1, count + 1))
        if (n, section) in LETTERS:
            numbered(f"section/{section}/2", "abcdefghi"[: LETTERS[n, section]])


def subject(n, path):
    parts = path.split("/")
    if parts[0] == "section":
        number = int(parts[1])
        sub = int(parts[2]) if number in SUBS.get(n, {}) and len(parts) > 2 else 0
        letter = ord(parts[3]) - 96 if (n, number) in LETTERS and sub == 2 and len(parts) > 3 else 0
        return ("body", number, sub, letter)
    match = re.fullmatch(r"schedule(?:/(\d+))?(?:/paragraph/(\d+)(?:/.+)?)?", path)
    require(match is not None, "Unknown original subject")
    number, para = (int(x or 0) for x in match.groups())
    require(number in SCHEDULES[n] and para <= SCHEDULES[n][number], "Unexpected Schedule")
    return ("schedule", number, para)


def schedule(n, row, k, p):
    if n == 1:
        target = f"schedule/{k}/paragraph/{p}"
        if target in row["clauses"]["section/5/1"]["scope"]:
            return "direct", row["day"], "s.5(1)"
        kind = "byDay" if not p and k in (1, 3) else "direct"
        return kind, row["limits"]["remaining"], "ss.5(1) and 5(3)" if kind == "byDay" else "s.5(3)"
    if n == 2:
        return "implicitAssent", row["day"], DEFAULT
    if n == 3:
        return "direct", row["clauses"]["section/15/2"]["day"], "s.15(2)"
    if n == 5:
        if p == 1:
            return "direct", "2010-01-08", "s.11(4), SSI 2009/433 art.2"
        return "missing", None, "s.11(4), only para.1 appointed. SSI 2010/50 art.3 repeals para.2"
    if n == 6:
        if k == 1 or (k == 3 and p in (2, 7, 14)):
            return "direct", DATES["flood_first"], "s.97(1), " + FLOOD
        if k == 2 and p in (13, 14):
            return "direct", DATES["flood_nov"], "s.97(1), SSI 2010/401 art.2(b)"
        if k in (2, 3):
            return (
                "byDay",
                DATES["flood_dec"],
                "s.97(1), "
                + ("SSI 2010/401 arts.2(b) and 3(g)" if k == 2 else FLOOD + " and SSI 2010/401 art.3(h)"),
            )
        return "missing", None, "s.97(1), no appointment traced for Sch.4 despite reference in s.95(3)"
    if n == 9:
        return "byDay", DATES["ninth"], "s.62(2), SSI 2010/357 art.2(a)"
    if n == 10:
        return "byDay", "2010-04-30", "s.3(3), SSI 2010/132 art.2"
    if n == 12:
        if k == 2 and p in (1, 2, 7):
            return "direct", "2009-10-31", "s.100(2), SSI 2009/341 art.2(2)(c)"
        return "missing", None, "s.100(2), no whole appointment located for this subject"
    raise ValueError(f"Unknown Schedule in asp {n}")


def stages(n, number, sub, letter):
    if n == 6:
        if number in (79, 82):
            if not sub or (sub == 2 and not letter):
                return (
                    "byDay",
                    DATES["flood_last" if number == 79 else "flood_dec"],
                    FLOOD + " and SSI 2010/401 " + ("arts.3(d), 4(b)" if number == 79 else "art.3(e)"),
                )
            if sub != 2 or (number == 79 and letter <= 4) or (number == 82 and letter == 6):
                return "direct", DATES["flood_first"], FLOOD
            if number == 79 and letter == 8:
                return "direct", DATES["flood_last"], FLOOD_TWO + " art.4(b)"
            return "direct", DATES["flood_dec"], FLOOD_TWO + (" art.3(d)" if number == 79 else " art.3(e)")
        if number == 96:
            return "byDay", DATES["flood_dec"], FLOOD + " (limited purposes) and SSI 2010/401 art.3(f)"
    if (n, number) == (7, 1):
        if sub == 5:
            return "direct", "2010-04-02", "SSI 2010/129 art.2(a)"
        return "byDay", "2010-11-14", "SSI 2010/129 art.2(a) and SSI 2010/277 art.2"
    if (n, number) == (9, 53):
        if not sub or (sub == 2 and not letter):
            return "byDay", DATES["ninth_rest"], "SSI 2010/357 art.2(a) and SSI 2013/341 art.2(b)"
        if sub == 2 and 1 <= letter <= 4:
            return "direct", DATES["ninth_rest"], "SSI 2013/341 art.2(b)"
        return "byDay", DATES["ninth"], "SSI 2010/357 art.2(a)"
    raise ValueError("Unreviewed staged appointment")


def body(n, row, directions, number, sub, letter):
    if number in timing.SPLITS.get(n, {}) and not sub:
        if n == 1:
            return "byDay", row["limits"]["remaining"], "s.5(1) and (3), mixed introductions"
        if n == 4:
            return "byDay", "2009-06-17", "s.4(1), " + DEFAULT + " and SSI 2009/172 art.2"
        if n == 5:
            return "contingent", None, "ss.6(2), 11(2) and (3), first trigger unresolved"
        if n == 9:
            return "byDay", DATES["ninth"], "s.62(2), " + DEFAULT + " and SSI 2010/357 art.2(a)"
    key = (number, sub if number in timing.SPLITS.get(n, {}) else 0)
    if n == 1 and number == 1 and sub in (1, 3):
        return "byDay", row["limits"]["remaining"], "s.5(1) and (3), mixed introductions"
    path = f"section/{number}" + (f"/{key[1]}" if key[1] else "")
    if path in row["default"]["scope"] or row["default"]["scope"] == ["whole"]:
        return "implicitAssent", row["default"]["day"], DEFAULT
    specific = [k for k, c in row["clauses"].items() if path in c["scope"]]
    (clause,) = specific or [k for k, c in row["clauses"].items() if c["scope"] in (["whole"], ["remainder"])]
    c = row["clauses"][clause]
    basis = "s." + timing.old.display(clause)
    if c["day"]:
        if n == 1 and number == 3:
            basis += " subject to the temporary motion restriction"
        return "direct", c["day"], basis
    if c["kind"] == "statutoryEvent":
        return (
            "contingent",
            None,
            basis + (" and s.6(2), first trigger unresolved" if n == 5 else " and s.26, designation unresolved"),
        )
    require(c["kind"] == "byAppointment", "Unclassified clock")
    direction = directions[key]
    mode = direction["direction"]
    if mode == "untraced":
        return "missing", None, basis + ", no appointment identified"
    if mode == "pilotOnly":
        return "limited", None, "ss.4 and 11(1), SSI 2009/242 art.2, two Board areas only. See SSI 2013/364"
    if mode == "purposeOnly":
        return "limited", None, basis + ", SSI 2009/341 art.2(2)(b), only for Sch.2 paras.1, 2 and 7"
    if mode == "staged":
        clock, day, source = stages(n, number, sub, letter)
        require(day in direction["days"], "Unexpected staged day")
        return clock, day, basis + ", " + source
    require(mode in ("named", "remainder"), "Unknown order scope")
    (day,) = direction["days"]
    refs = sorted({"SSI " + x["source"].removeprefix("ssi/") + " art." + x["article"] for x in direction["trace"]})
    basis += ", " + " and ".join(refs)
    if n == 8:
        return "limited", None, basis + ", offences committed on or after " + day + " only"
    if n == 7 and number in (18, 19):
        basis += ", art.2(3) places s.18(2) immediately after s.19(2)"
    if n == 4 and number in (1, 2, 4):
        basis += ", deemed effect and exceptions under ss.4(2)–(3) separate"
    if (n, number) == (9, 15):
        basis += ", remainder wording, no separate s.15 index entry"
    return ("direct" if mode == "named" else "byDay"), day, basis


def review(sources):
    baseline = read(PRIOR / "coverage.json")
    for group in ("inputs", "code"):
        for path, sha in baseline[group].items():
            require(digest(Path(path)) == sha, f"Changed timing dependency {path}")
    for name, sha in baseline["outputs"].items():
        require(digest(PRIOR / name) == sha, f"Changed timing evidence {name}")
    current = timing.verify(sources)
    require(json.loads(json.dumps(current)) == read(PRIOR / "sources.json"), "Initial timing receipt diverged")
    # Inspect the schedules omitted by the two lists of express appointments.
    markers = {}
    dated = read(timing.EDITS)["editions"]
    for n, number in ((6, 4), (12, 1)):
        k = ACTS[n - 1]
        doc = sources.document(k, str(AS_OF))
        (schedule_node,) = [x for x in doc.root.iter(LEG + "Schedule") if x.get("id") == f"schedule-{number}"]
        require(
            timing.reference(doc) == dated[k]["dated"]
            and schedule_node.get("Status") == "Prospective"
            and schedule_node.get("Match") == "false",
            "Check untraced Schedule",
        )
        markers[k + "/schedule/" + str(number)] = {"source": timing.reference(doc), "status": "Prospective"}
    return current, markers


def verify(sources, emit=None):
    data, markers = review(sources)
    roster = read(ROSTER)["acts"]
    totals = Counter()
    acts = {}
    for n, k in enumerate(ACTS, 1):
        row = data["acts"][k]
        doc = sources.document(k, "enacted")
        require(
            timing.reference(doc) == row["original"] == roster[k]["original"] and row["day"] == roster[k]["day"],
            "Original or assent mismatch",
        )
        index = publication(doc, k, False)
        check_inventory(n, k, roster[k], index)
        directed = {(r["section"], r["subsection"]): r for r in data["directions"][k]}
        counts = Counter()
        groups = Counter()
        ids = set()
        for full, entries in sorted(index.items()):
            (entry,) = entries
            require(
                entry["uri"] and entry["uri"] not in ids and not entry["alternate"], "Ambiguous source identifier"
            )
            ids.add(entry["uri"])
            category = subject(n, full.removeprefix(k + "/"))
            if category[0] == "body":
                clock, day, basis = body(n, row, directed, *category[1:])
            else:
                clock, day, basis = schedule(n, row, *category[1:])
            kind = ROUTES[clock]
            require(
                (day is None) == (kind == "open") and (not day or row["day"] <= day <= str(AS_OF)),
                f"Unexpected start {full}",
            )
            start = [START[kind]] + ([day] if day else [])
            counts[kind] += 1
            groups[category, clock, tuple(start)] += 1
            if emit:
                emit(
                    {
                        "act": k,
                        "path": full,
                        "source_ids": [entry["uri"]],
                        "subject": category,
                        "clock": clock,
                        "kind": kind,
                        "day": day,
                        "start": start,
                        "basis": k + " " + basis,
                    }
                )
        require(
            len(groups) == len({s for s, _, _ in groups}) and len(ids) == roster[k]["source_identifier_count"],
            "Ambiguous subject or incomplete coverage",
        )
        acts[k] = {
            "title": row["title"],
            "day": row["day"],
            "original": row["original"],
            "counts": dict(counts),
            "addresses": counts.total(),
            "groups": [
                {"subject": list(s), "clock": c, "start": list(r), "count": w}
                for (s, c, r), w in sorted(groups.items())
            ],
        }
        totals.update(counts)
    return {
        "as_of": str(AS_OF),
        "in_force_denominator": None,
        "counts": dict(totals),
        "addresses": totals.total(),
        "acts": acts,
        "schedule_markers": markers,
        "inputs": {str(p): digest(p) for p in DEPS},
        "sources": dict(sorted(sources.used.items())),
    }


def proof(data):
    lines = [
        f"import {MODULE}",
        f"open Std.Time {MODULE}",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        f"private def snapshot : PlainDate := {day_term(str(AS_OF))}",
        "private def check (act : Nat) (assent : PlainDate)",
        "    (entries : List (Subject × Reading × StartReading × Nat)) (count : Nat) : Bool :=",
        "  entries.all (fun (s, r, result, n) => n > 0 && decide (select act assent s = r) &&",
        "      decide (evaluate snapshot assent r = result)) &&",
        "    decide ((entries.map (fun x => x.2.2.2)).sum = count)",
        "",
    ]
    for n, owner in enumerate(ACTS, 1):
        row = data["acts"][owner]
        terms = []
        for g in row["groups"]:
            label = "." + " ".join(map(str, g["subject"]))
            kind = g["clock"]
            outcome, *value = g["start"]
            d = " " + day_term(value[0]) if value else ""
            parameter = d if kind in ("direct", "byDay") else ""
            terms.append(f"  ({label}, .{kind}{parameter}, .{outcome}{d}, {g['count']})")
        for i in range(0, len(terms), 35):
            weight = sum(g["count"] for g in row["groups"][i : i + 35])
            lines.extend(
                [
                    f"example : check {n} {day_term(row['day'])} [",
                    ",\n".join(terms[i : i + 35]),
                    f"] {weight} = true := by decide +kernel",
                    "",
                ]
            )
    for kind in START.values():
        summed = [g["count"] for row in data["acts"].values() for g in row["groups"] if g["start"][0] == kind]
        (key,) = [k for k, v in START.items() if v == kind]
        lines.append(f"example : ({summed} : List Nat).sum = {data['counts'][key]} := by decide +kernel")
    lines.append(
        f"example : ({list(data['counts'].values())} : List Nat).sum = {data['addresses']} := by decide +kernel"
    )
    return "\n".join(lines) + "\n"


def report(data):
    lines = []
    for owner, row in data["acts"].items():
        values = " | ".join(f"{row['counts'].get(k, 0):,}" for k in ("exact", "by", "open"))
        lines.append(f"| [{row['title']}]({TNA}/{owner}/enacted) | {values} |")
    counts = data["counts"]
    groups = sum(len(row["groups"]) for row in data["acts"].values())
    return f"""# Historical commencement by original address in Scotland’s 2009 Acts

Of **{data["addresses"]:,} original addresses**, **{counts["exact"]:,}** have an exact
whole commencement day, **{counts["by"]:,}** have a day by which the whole
address was covered and **{counts["open"]:,}** remain open. The count includes
enclosing provisions and their subdivisions. Each row represents a
published address in the original Act, including Schedules. These results
concern timing within the relevant scope. They provide no count of law
currently in force or guarantee that the original wording survived unchanged.

| Act | Exact date | Started by | Open |
|---|---:|---:|---:|
{chr(10).join(lines)}

## How to read the ledger

The [ledger](timing.jsonl.gz) carries the full address, original source identifier,
subject, rule, date, kind, commencement reading and citation. The
[separate timing study](../scottish-timing/README.md) examines the governing
law, actual appointments and limits on their operation. This reader repeats
the source checks and requires the previous receipt to match. It then
checks the entire [original address inventory](../originals/coverage.json)
and all split sections and Schedule ranges.

* **Exact** records a specific whole day, including the assent-day default
  under [SI 1999/1379 Schedule 1 paragraph 2](https://www.legislation.gov.uk/uksi/1999/1379/schedule/1/paragraph/2/made).
  An express rule starting on Royal Assent retains its own basis.
* **Started by** records an upper bound because an appointment addresses
  what remains or because an enclosing address contains different dates.
  No earlier date is inferred for an unallocated subdivision.
* **Open** retains limited appointments, unresolved events and subjects
  for which no sufficient authority was identified. The category alone
  cannot establish that the address never commenced.

## Checks on difficult cases

* [Parliamentary pensions s.5](https://www.legislation.gov.uk/asp/2009/1/section/5/enacted)
  names particular items of Schedules 1 and 3. Those items have the assent
  date. The two Schedule roots and the mixed introductions have the
  later bound of 1 September 2009.
* [Damages s.4](https://www.legislation.gov.uk/asp/2009/4/section/4/enacted)
  starts subsection (1) at assent through the default. The other limbs
  fall within [SSI 2009/172](https://www.legislation.gov.uk/ssi/2009/172/made)
  on 17 June. Deemed retrospective effect and the exceptions for final
  settlements or proceedings are separate questions.
* The [Health Boards pilot](https://www.legislation.gov.uk/ssi/2009/242/made)
  covers only two areas. The conditional trigger under s.6 is left open.
  [SSI 2009/433](https://www.legislation.gov.uk/ssi/2009/433/made) identifies
  paragraph 1 of the single Schedule. The later repeal of paragraph 2
  supplies no commencement day for it.
* The [first](https://www.legislation.gov.uk/ssi/2009/393/made) and
  [second](https://www.legislation.gov.uk/ssi/2010/401/made) flood orders
  allocate the lettered limbs of ss.79(2) and 82(2) individually.
  Section 79(2)(h) waits until 1 June 2011. Section 96 and Schedules 2
  and 3 have a 24 December 2010 remainder appointment following partial
  starts. Section 95(3) mentions Schedule 4, which has no traced
  appointment of its own.
* The [education order](https://www.legislation.gov.uk/ssi/2010/277/made)
  places s.18(2) immediately after s.19(2). The bound of 14 November 2010
  is a calendar-day statement. The [timing study](../scottish-timing/README.md)
  separately checks the order in which the edits take effect.
* [SSI 2010/115](https://www.legislation.gov.uk/ssi/2010/115/made) specifies
  24 March 2010 in respect of offences committed on or after that date.
  The ledger conservatively leaves the 44 addresses under ss.1–2 open
  for an unqualified whole start. The earlier model checks that condition.
* [SSI 2010/357](https://www.legislation.gov.uk/ssi/2010/357/made)
  includes s.15 of 2009 asp 9 through its remainder despite the lack of
  a separate entry. [SSI 2013/341](https://www.legislation.gov.uk/ssi/2013/341/made)
  names s.52 and s.53(2)(a)–(d). The latter date bounds all of s.53.
* [Climate appointments](https://www.legislation.gov.uk/ssi/2009/341/made)
  name Schedule 2 paragraphs 1, 2 and 7. Section 99 only starts for those
  purposes. The remaining Schedule text, section 25 and its Schedule 1
  have no whole day in the reviewed orders. The seven designation-dependent
  sections stay open. The deadline for ss.44–52 is separate from the
  actual appointment under article 2(4).

## Proof and replay

[Lean](Checked.lean) checks **{groups:,} weighted subjects** using an
[independent rule selection](../../../../UKLaw/Interpretation/ScottishAddresses2009.lean)
and the provision lifecycle evaluator, assuming the address is within the
relevant extent. It checks each result and the three weighted totals.
Grouping preserves the distinctions that change the timing rule. The
Python reader supplies the mapping from CLML, weights, citations and
source hashes. The interpretation of the original instruments, their legal
validity, territorial coverage and case-specific savings remain outside
the kernel.

[Source and proof receipt](coverage.json). Replay offline with
`python -m audit.scottish_addresses_2009 --expect`. This recompiles
the checks and compares all outputs byte for byte.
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
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Changed Scottish evidence {p.name}")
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
