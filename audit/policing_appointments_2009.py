"""Supplement original 2009 c.26 starts with explicitly appointed whole scopes, offline only."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import late_timing_2009 as base
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .effects_2009 import OUTPUT as EFFECTS
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources
from .tax_appointments_2009 import node, text

OUTPUT = ROOT / "policing-appointments"
MODULE = "UKLaw.Legislation.PolicingAppointments2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT = "ukpga/2009/26"
DAY = str(AS_OF)
INPUTS = (
    MODEL,
    base.MODEL,
    ROSTER,
    base.DATED,
    base.OUTPUT / "coverage.json",
    base.OUTPUT / "timing.jsonl.gz",
    EFFECTS / "coverage.json",
    EFFECTS / "changes.jsonl.gz",
    *map(
        Path,
        (
            "audit/policing_appointments_2009.py",
            "audit/late_timing_2009.py",
            "audit/provision_assessment.py",
            "audit/primary_cohort_sources.py",
            "audit/remote_gambling_2014.py",
            "audit/tax_appointments_2009.py",
            "audit/numbering_2010.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
        ),
    ),
)

PINS = {
    "uksi/2009/3096": (
        "3fc56db0e3e61d48ccfbc4ca2e83cc4a155145dfbca2c6ccc293a5880717a5fb",
        "2009-11-24",
        "a764e188c2c4834572aa8a58cbad97615f9d217ae75a02fd3acf4794828d91fe",
    ),
    "uksi/2010/125": (
        "cb88eb3821c3ea0ea9f9e105f28897b72e688b2367d4568a06e120df0b729eee",
        "2010-01-21",
        "38896a57135a7bc30f77ab4a0b75ec6ea483a2bb313c1da40a9b90bd8b84fe2c",
    ),
    "uksi/2010/1986": (
        "7f489476f7e69fe073eea46c0225a6c6450e8316e0bcb64258b336f4fe618be4",
        "2010-08-02",
        "eb2387ea5d798b5dd4cd6c2ef6daef84a94eb874c5198ed9b7ff530089cf822f",
    ),
    "uksi/2010/2988": (
        "a5f792646c5e9b49af06205763d30708d86d88eca9597b1f124819200de2ce07",
        "2010-12-14",
        "a7e5a2657573215a0382c92efb2f2b4c16625c24a0fa81ca0e1be7afaa76ce83",
    ),
    "uksi/2010/507": (
        "123a663e7e900567c13509bcac9a709e12f9383a70c35bb6a1776df00bc21805",
        "2010-02-27",
        "90d044215d6523ce5b994c31651e90066f40cd684d0b4dca45911c33c16f33f6",
    ),
    "uksi/2010/52": (
        "49705385a07ba6b801bd4c425e5a1a8e231e731e604181dcd549f79d29ae9a8f",
        "2010-01-12",
        "6b7c87b8de58103e864d5505095b83aa87173a803b3c95eb4e643dfcd1ce53ba",
    ),
    "uksi/2010/999": (
        "e21a2227bb5880d0a401337f7cd1640b4ea179ccfab0b7e7ed5fe2b264e27d51",
        "2010-03-25",
        "dc68c1a6d06ec4a9c6af1a158790f22a622e94b9bcfc22336dd6ca51b1890494",
    ),
}

A, B, C, D, E, F, H = sorted(PINS)
DAYS = {
    "nov": "2009-11-30",
    "jan25": "2010-01-25",
    "jan29": "2010-01-29",
    "mar12": "2010-03-12",
    "mar15": "2010-03-15",
    "apr1": "2010-04-01",
    "split": "2010-04-01",
    "apr19": "2010-04-19",
    "sep1": "2010-09-01",
    "nov6": "2010-11-06",
    "jan31": "2011-01-31",
}
PARTS = {1: (1, 11), 2: (12, 17), 4: (27, 28), 5: (29, 44), 9: (117, 117), 12: (121, 121)}
WHOLE = "wholly in force"


def roots():
    out = {}

    def add(stage, order, clause, nums, extra=()):
        for n in nums:
            path = f"section/{n}" if isinstance(n, int) else n
            require(path not in out, "Overlapping appointments")
            out[path] = (stage, order + "/article/" + clause, list(extra))

    def seq(stage, order, art, items):
        for i, n in enumerate(items):
            if n:
                add(stage, order, f"{art}/{chr(97 + i)}", [n])

    def paragraphs(stage, order, clause, ns):
        add(stage, order, clause, [f"schedule/7/paragraph/{n}" for n in ns])

    seq("nov", A, 2, [88, 91])
    seq("jan25", A, 3, [6, 7, 8, 9, 26, 51, 61, 62, 64, *range(67, 79)])
    paragraphs("jan25", A, "3/x", [*range(12, 18), 25, 117])
    add("jan25", F, "2", [98, 99, 101])
    seq("jan29", B, 2, [10, 11, 12, 13, 28, 29, 30, 31, 32, 33, None, None, 83, 97, 110])
    add("jan29", B, "2/r", ["schedule/4"])
    paragraphs("jan29", B, "2/t", range(27, 45))
    add("mar15", B, "4", [1])
    add("mar12", E, "4/a", [5])
    paragraphs("mar12", E, "4/c", range(1, 12))
    seq("apr1", E, 5, [14, 15, 16, 17, 18, 19, 20, None, 22, 23, 24, 25])
    add("apr1", E, "5/o", range(103, 108))
    add("apr1", E, "5/s", ["schedule/1"])
    paragraphs("apr1", E, "5/v", [18, 19, 20, 21, 22, 24, 26])
    paragraphs("apr1", E, "5/w", [121])
    for n, first, last in [(79, "k", "m"), (80, "l", "n"), ("schedule/6", "s", "u")]:
        add("split", E, "5/" + last, [n], [B + "/article/2/" + first])
    add("split", E, "5/p", [108, "section/108/4", "section/108/5"], [E + "/article/3"])
    add("apr1", E, "5/p", [f"section/108/{i}" for i in [1, 2, 3, 6]])
    seq("apr19", H, 2, [3, 4])
    add("sep1", H, "4", ["section/2/2"], [C + "/article/3"])
    add("nov6", C, "2", [109])
    add("jan31", D, "2", [*range(34, 51), "schedule/5"])
    return out


def check_sources(sources):
    docs, controls = {}, {}
    for k, (sha, made, pin) in PINS.items():
        doc = sources.document(k, "made")
        pre, parents = enabling_sources(doc)
        require(
            sha == doc.digest
            and [e.get("Date") for e in doc.root.iter(META + "Made")] == [made]
            and parents == [ACT]
            and ("Treasury" if k == F else "Secretary of State") in pre
            and ("section 116(3)" if k == F else "section 116(1)") in pre,
            "Check appointment " + k,
        )
        if k == E:
            require("has obtained the consent of the Scottish Ministers" in pre, "Scottish consent")
        hist = feed_for(sources, k)
        require(
            hist["complete"] and sha256(json.dumps(hist, sort_keys=True).encode()).hexdigest() == pin,
            "Recheck changes " + k,
        )
        events = changes(sources, hist, k)
        if k == H:
            require(
                len(events) == 5
                and {
                    (r["affected_label"], r["affecting_act"], r["type"], t["day"])
                    for r in events
                    for t in r["stages"]
                }
                == {(f"art. {i}", H, "coming into force", made) for i in range(1, 5)}
                | {("art. 4", C, "words substituted", "2010-08-02")},
                "Review amended appointment",
            )
        else:
            require(not events, "Check later order changes " + k)
        docs[k] = doc
        controls[k] = {"url": doc.url, "sha256": sha, "made": made, "preamble": pre, "history": hist}
    for key, art, needles in [
        (A, "2", ["30th November 2009", "section 88", "section 91"]),
        (A, "3", ["25th January 2010", "Part 2, paragraph 25 and Part 9 of Schedule 7"]),
        (A, "4", ["only in relation", "25th January 2010"]),
        (F, "2", ["sections 98, 99 and 101", "25th January 2010"]),
        (
            B,
            "2",
            [
                "29th January 2010",
                "England, Wales and Scotland only",
                "Schedule 4",
                "Part 4 and Part 5 of Schedule 7",
            ],
        ),
        (B, "3", ["section 84", "for the purpose of making regulations"]),
        (B, "4", ["section 1", "15th March 2010"]),
        (E, "3", ["section 108(4) and (5)", "purpose of making regulations", "2nd March 2010"]),
        (E, "4", ["12th March 2010", "section 5", "Part 1 of Schedule 7"]),
        (
            E,
            "5",
            [
                "Subject to article 6",
                "1st April 2010",
                "sections 103 to 107",
                "section 108",
                "insofar as not already in force",
                "Schedule 1",
                "paragraphs 18 to 22, 24 and 26",
                "Part 12 of Schedule 7",
            ],
        ),
        (E, "6", ["sections 17 and 18", "wholly or partly before 1st April 2010"]),
        (H, "2", ["19th April 2010", "section 3", "section 4"]),
        (H, "4", ["section 2 of the Act", "1st September 2010"]),
        (C, "2", ["section 109", "6th November 2010"]),
        (C, "3", ["Article 4", "section 2 of the Act", "substitute", "section 2(2) of the Act"]),
        (D, "2", ["Part 4 of the Act", "Schedule 5", "31st January 2011"]),
    ]:
        text(docs[key], "article/" + art, *needles)
    for n, first, last in [("section 79", "k", "m"), ("section 80", "l", "n"), ("Schedule 6", "s", "u")]:
        text(docs[B], "article/2/" + first, n, "England, Wales and Scotland only")
        text(docs[E], "article/5/" + last, n, "Northern Ireland only")
    for p, (_, basis, _) in roots().items():
        if p.startswith("section/") and p.count("/") == 1:
            n = int(p.split("/")[-1])
            if n not in [98, 99, 101, *range(34, 51), *range(103, 108)]:
                k, addr = basis.split("/article/")
                text(docs[k], "article/" + addr, "section " + str(n) + " ")
    return controls


def check_act(doc, revised):
    base.controls(26, doc, revised)
    text(
        doc,
        "section/116",
        "Secretary of State",
        "consent of the Scottish Ministers",
        "Treasury",
        "section 98",
        "section 99",
        "section 101",
        "Welsh Ministers",
        "different days for different purposes",
    )
    text(doc, "section/115/3", "England and Wales only", "Part 4")
    text(doc, "section/115/2", "England and Wales and Northern Ireland only", "section 21 and Schedule 2")
    for part, (lo, hi) in {0: (34, 50), **PARTS}.items():
        label = "part-4" if part == 0 else f"schedule-7-part-{part}"
        stem = "section-" if part == 0 else "schedule-7-paragraph-"
        actual = [e.get("id") for e in node(doc, label).iter(LEG + "P1") if e.get("id", "").startswith(stem)]
        require(actual == [stem + str(i) for i in range(lo, hi + 1)], "Part scope changed")
    require(
        {q.get("id") for q in node(doc, "section/108").iter(LEG + "P2")}
        == {f"section-108-{i}" for i in range(1, 7)},
        "Check s.108 subdivisions",
    )


def expected():
    entries = set()
    for path, (stage, ref, extra) in roots().items():
        if path.startswith("section/108"):
            continue
        if path.startswith("section/"):
            label = "s. 2(2)" if path == "section/2/2" else "s. " + path.split("/")[1]
            labels = [label]
        elif path == "schedule/1":
            labels = ["Sch. 1"]
        elif path.startswith("schedule/7/"):
            labels = ["Sch. 7 para. " + path.split("/")[-1]]
        else:
            n = int(path.split("/")[1])
            labels = [f"Sch. {n} para. {j}" for j in range(1, {4: 4, 5: 7, 6: 15}[n] + 1)]
        for label in labels:
            if stage == "split":
                entries.add((label, extra[0], DAYS["jan29"], "for E.W.S."))
                entries.add((label, ref, DAYS["apr1"], "for N.I."))
            else:
                entries.add((label, ref, DAYS[stage], WHOLE))
    return entries | {
        ("s. 108(1)-(3)(6)", E + "/article/5/p", DAYS["apr1"], WHOLE),
        ("s. 108(4)(5)", E + "/article/3", "2010-03-02", "for specified purposes"),
        ("s. 108(4)(5)", E + "/article/5/p", DAYS["apr1"], "in force in so far as not already in force"),
    }


def effects(sources):
    ledger = EFFECTS / "changes.jsonl.gz"
    cov = read(EFFECTS / "coverage.json")
    require(digest(ledger) == cov["outputs"][ledger.name], "Check changes")
    with gzip.open(ledger) as stream:
        events = [e["record"] for e in map(json.loads, stream) if e["record"]["affected_act"] == ACT]
    feed = cov["feeds"][ACT]
    require(feed["complete"] and len(events) == 467 and changes(sources, feed, ACT) == events, "Check Act effects")
    starts = [r for r in events if r["type"] == "coming into force"]
    lookup = expected()
    found = {}
    for r in starts:
        for t in r["stages"]:
            key = (
                r["affected_label"],
                r["affecting_refs"][-1]["path"],
                t["day"],
                t["attributes"].get("Qualification"),
            )
            if key in lookup:
                require(
                    key not in found and r["affecting_act"] in PINS and t["attributes"]["Applied"] == "true",
                    "Check order authority",
                )
                found[key] = r["id"]
    require(len(starts) == 357 and set(found) == lookup, "Missing appointment scopes")
    require(
        any(
            r["affecting_act"] == C
            and "earlier commencing SI 2010/999 art. 4" in r["type"]
            and [t["day"] for t in r["stages"]] == ["2010-08-02"]
            for r in events
        ),
        "Check s.2 change",
    )
    return {
        "starts": len(starts),
        "instruments": dict(Counter(r["affecting_act"] for r in starts)),
        "bound": [
            {"target": name, "basis": basis, "day": day, "scope": scope, "id": key}
            for (name, basis, day, scope), key in sorted(found.items())
        ],
        "changes_to_power": [r["id"] for r in events if r["affected_label"].startswith("s. 116")],
    }


def subject(path):
    tag, num, *tail = path.split("/")
    n = int(num)
    if tag == "section":
        return ("body", n, int(tail[0]) if n in (2, 108, 112) and tail else 0)
    require(tag == "schedule" and (not tail or tail[0] == "paragraph"), "Unknown address")
    return ("schedule", n, int(tail[1]) if tail else 0, 0)


def classify(path, prior_kind, policy):
    if prior_kind != "open":
        return "priorDate", None, []
    parts = path.split("/")
    return next(
        (policy[p] for i in range(len(parts), 1, -1) if (p := "/".join(parts[:i])) in policy),
        ("unresolved", None, []),
    )


def verify(sources, emit=None):
    original, revised = (sources.document(ACT, v) for v in ("enacted", DAY))
    item = read(ROSTER)["acts"][ACT]
    index = publication(original, ACT, False)
    require(
        original.digest == item["original"]["sha256"]
        and read_assent(original)["day"] == item["day"] == "2009-11-12"
        and revised.digest == read(base.DATED)["by_act"][ACT]["sha256"]
        and len(index) == item["address_count"]
        and sha256("".join(p + "\n" for p in sorted(index)).encode()).hexdigest() == item["address_sha256"],
        "Check original inventory",
    )
    check_act(original, revised)
    controls = check_sources(sources)
    overview = effects(sources)
    prior = read(base.OUTPUT / "coverage.json")
    ledger = base.OUTPUT / "timing.jsonl.gz"
    require(prior["as_of"] == DAY and prior["outputs"][ledger.name] == digest(ledger), "Check previous ledger")
    with gzip.open(ledger) as stream:
        lst = [r for r in map(json.loads, stream) if r["act"] == ACT]
    mapped = {r["path"]: r for r in lst}
    require(
        len(mapped) == len(lst)
        and set(mapped) == set(index)
        and Counter(r["kind"] for r in lst) == prior["acts"][ACT]["counts"],
        "Prior mismatch",
    )
    rules = base.rules(26)
    policy = roots()
    require({ACT + "/" + p for p in policy} <= set(mapped), "Missing root")
    groups, stats, stages, days = Counter(), Counter(), Counter(), Counter()
    for full, r in sorted(mapped.items()):
        path = full.removeprefix(ACT + "/")
        ids = [e["uri"] for e in index[full]]
        require(
            ids == r["source_ids"]
            and len(ids) == 1
            and base.classify(26, path, rules)[1:3] == (r["kind"], r["day"]),
            "Check identity and prior reading",
        )
        stage, basis, extra = classify(path, r["kind"], policy)
        selected = subject(path)
        groups[selected, stage] += 1
        stages[stage] += 1
        if not basis:
            continue
        require(r["kind"] == "open" and r["day"] is None, "Overlapping start")
        day = DAYS[stage]
        kind = "by" if stage == "split" else "exact"
        stats[kind] += 1
        days[day] += 1
        if emit:
            emit(
                {
                    "act": ACT,
                    "path": full,
                    "source_ids": ids,
                    "subject": selected,
                    "stage": stage,
                    "kind": kind,
                    "day": day,
                    "basis": basis,
                    "also": extra,
                    "start": ["fullyStartedBy" if kind == "by" else "wholeStarted", day],
                }
            )
    return {
        "act": ACT,
        "as_of": DAY,
        "baseline": prior["acts"][ACT]["counts"],
        "counts": dict(stats),
        "addresses": stats.total(),
        "stages": dict(stages),
        "days": dict(days),
        "remaining": stages["unresolved"],
        "in_force_denominator": None,
        "controls": controls,
        "effects": overview,
        "original": item["original"],
        "groups": [{"subject": list(u), "stage": stage, "count": n} for (u, stage), n in sorted(groups.items())],
        "inputs": {str(p): digest(p) for p in INPUTS},
        "sources": dict(sorted(sources.used.items())),
    }


def proof(result):
    lines = [
        "import " + MODULE,
        "",
        "open Std.Time UKLaw.Legislation.PolicingAppointments2009",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        "",
        "private def check (tag : Stage) (whole : Option StartReading)",
        "    (entries : List (Subject × Nat)) (total : Nat) : Bool :=",
        "  entries.all (fun (s,n) => n > 0 && decide (stage s = tag)) &&",
        "    decide (reading tag = whole) && decide ((entries.map Prod.snd).sum = total)",
        "",
    ]
    for stage, total in sorted(result["stages"].items()):
        subcounts = []
        groups = [g for g in result["groups"] if g["stage"] == stage]
        for i in range(0, len(groups), 50):
            entries = []
            subset = groups[i : i + 50]
            whole = "none"
            if stage in DAYS:
                kind = "fullyStartedBy" if stage == "split" else "wholeStarted"
                whole = f"some (.{kind} {day_term(DAYS[stage])})"
            for g in subset:
                tag, *nums = g["subject"]
                entries.append(f"  (.{tag} {' '.join(map(str, nums))}, {g['count']})")
            n = sum(g["count"] for g in subset)
            lines.extend(
                [
                    f"example : check .{stage} ({whole}) [",
                    ",\n".join(entries),
                    f"] {n} = true := by decide +kernel",
                    "",
                ]
            )
            subcounts.append(str(n))
        lines.append(f"example : {' + '.join(subcounts)} = {total} := by decide +kernel")
    terms = " + ".join(str(result["stages"][k]) for k in DAYS if k != "split")
    stages = result["stages"]
    prev = result["baseline"]
    lines.extend(
        [
            f"example : {terms} = {result['counts']['exact']} := by decide +kernel",
            f"example : {stages['split']} = {result['counts']['by']} := by decide +kernel",
            f"example : {result['counts']['exact']} + {result['counts']['by']} = {result['addresses']} := by decide +kernel",
            f"example : {result['addresses']} + {stages['unresolved']} = {prev['open']} := by decide +kernel",
            f"example : {stages['priorDate']} + {prev['open']} = {sum(prev.values())} := by decide +kernel",
        ]
    )
    return "\n".join(lines) + "\n"


def report(result):
    return f"""# Policing and Crime Act 2009 appointments

The [supplement](timing.jsonl.gz) assigns {result["counts"]["exact"]} exact starts and {result["counts"]["by"]} upper bounds among 1,087 original addresses previously open. It preserves all 172 [previously dated addresses](../late-timing/REPORT.md) outside the file. {result["remaining"]} remain open. The dates concern historical commencement alone. There is no current in-force denominator.

[Section 116](https://www.legislation.gov.uk/ukpga/2009/26/section/116/enacted) separates ministerial powers, territory, consent and purpose. The reader matches {len(result["effects"]["bound"])} stages against the 357 recorded commencement entries. It checks seven orders, their authority recitals and recorded later changes using the offline cache.

| Date | Authority and reviewed scope |
| --- | --- |
| 30 November 2009 and 25 January 2010 | [SI 2009/3096 arts.2–3](https://www.legislation.gov.uk/uksi/2009/3096/made), including the named sections and Schedule 7 paragraphs 12–17, 25 and 117. Article 4 limits application in specified cases. |
| 25 January 2010 | [Treasury SI 2010/52 art.2](https://www.legislation.gov.uk/uksi/2010/52/made) for ss.98, 99 and 101. |
| 29 January and 15 March 2010 | [SI 2010/125 arts.2 and 4](https://www.legislation.gov.uk/uksi/2010/125/made), including Schedule 4 and Schedule 7 Parts 4 and 5. Article 3 is purpose-limited. |
| 12 March and 1 April 2010 | [SI 2010/507 arts.4–5](https://www.legislation.gov.uk/uksi/2010/507/made), including Schedule 1 and named Schedule 7 material. The preamble records Scottish consent for ss.104–105. Article 6 limits the effect of ss.17–18 for periods falling wholly or partly before April. |
| By 1 April 2010 | Sections 79–80 and Schedule 6 combine the two preceding orders for Great Britain and Northern Ireland. Section 108(4)–(5) had an earlier regulation-making purpose on 2 March under article 3. Article 5(p) completes the remainder. The parent section receives the same bound. |
| 19 April, 1 September and 6 November 2010 | [SI 2010/999 arts.2 and 4](https://www.legislation.gov.uk/uksi/2010/999/made) and [SI 2010/1986 arts.2–3](https://www.legislation.gov.uk/uksi/2010/1986/made) cover ss.3–4, 2(2) and 109 respectively. The amendment on 2 August narrowed the September appointment to s.2(2). |
| 31 January 2011 | [SI 2010/2988 art.2](https://www.legislation.gov.uk/uksi/2010/2988/made) covers Part 4 and Schedule 5. The ledger contains original addresses only, excluding later insertions. |

The reader reserves the other orders and the remaining territorial, purpose-specific and incomplete scopes, including ss.21, 27 and 84, the uncompleted limbs of s.112 and the mixed Schedule 8. Later changes to the appointing power and intervening amendments remain distinct questions. The review relies on the stated authority of the orders and makes no wider finding about competence, savings or application. No appointment of a subset is extended to its parent.

[Lean](Checked.lean) checks the {len(result["groups"])} subject groups, split dates and disjointness with earlier starts against [the model](../../../../UKLaw/Legislation/PolicingAppointments2009.lean). Python checks original addresses, textual anchors and stage references. See [coverage](coverage.json) for source and output digests.

Offline replay

    python -m audit.policing_appointments_2009 --output .audit-cache/policing-appointments/replay --expect {OUTPUT}
"""


def run(output=OUTPUT, expected=None):
    subprocess.run(["lake", "build", MODULE], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=True), emit)
        checked = work / "Checked.lean"
        checked.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(checked)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), "Different " + p.name)
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
