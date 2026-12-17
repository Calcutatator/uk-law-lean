"""Historical starts for reviewed Energy Act 2023 provisions and enforcement undertakings."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .commencement_followups import PRIOR, validate
from .finance_originals import same_text
from .primary_2023_orders import review_removal
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources
from .tax_insertions_2017 import BASE, named, unique
from .tax_parts import evidence

DAY = str(AS_OF)
ACT = "ukpga/2023/52"
ANNUAL = BASE / "primary-2023" / "coverage.json"
LEDGER = ANNUAL.parent / "lifecycle.jsonl.gz"
PROFILES = BASE / "territory-profiles" / "profiles.json.gz"
OUTPUT = ANNUAL.parent / "energy"
FILES = (
    ANNUAL,
    LEDGER,
    PROFILES,
    Path("UKLaw/Legislation/Energy2023.lean"),
    *(
        Path(f"audit/{n}.py")
        for n in (
            "energy_2023",
            "finance_originals",
            "primary_2023_orders",
            "primary_cohort_sources",
            "commencement_catalogue",
            "primary_commencement",
            "provision_versions",
            "tax_parts",
            "tax_insertions_2017",
            "remote_gambling_2014",
            "commencement_followups",
            "sources",
        )
    ),
)
NOTICE = CACHE / "energy-2023" / "notice.json"
GOV = "https://www.gov.uk/government/publications/convention-on-supplementary-compensation-for-nuclear-damage-csc-entry-into-force"
ASSENT, DEC, JAN, END, SEP, OCT, DISPOSAL, PLANS, CONVENTION, FEES = (
    "2023-10-26",
    "2023-12-26",
    "2024-01-11",
    "2024-01-31",
    "2024-09-10",
    "2024-10-01",
    "2025-12-02",
    "2025-12-18",
    "2026-01-01",
    "2026-09-30",
)
EXACT, BOUND, OUT = "wholeStarted", "fullyStartedBy", "outsidePublishedExtent"
NI = "northernIreland"
A = ACT + "/section/334/"
R = "uksi/2024/32/regulation/"
FIRST, SECOND, THIRD, FOURTH, FIFTH = (
    "uksi/2024/32",
    "uksi/2024/890",
    "uksi/2024/957",
    "uksi/2025/1173",
    "uksi/2026/846",
)
INSERT = "ukpga/2025/34"
INHERITED = ACT + "/section/333/5 + "
LINKED = {1: (16, 4), 2: (21, 13), 3: (32, 10), 4: (52, 13), 5: (54, 9), 7: (113, 7), 8: (125, 6), 18: (219, 74)}
MIXED = {57: "ii", 58: "ii", 81: "iv", 83: "v", 85: "vi", 88: "vi"}


def address(path):
    require(path.startswith(ACT + "/"), "Unexpected owner")
    pieces = path[len(ACT) + 1 :].split("/")
    typ, num = pieces[:2]
    if num == "165A" and typ == "section":
        return "inserted165A", 0, 0
    if typ == "section":
        return "sectionOf", int(num), int(pieces[2]) if len(pieces) > 2 and pieces[2].isdigit() else 0
    require(typ == "schedule" and (len(pieces) == 2 or pieces[2] == "paragraph"), f"Unexpected address {path}")
    return "scheduleOf", int(num), int(pieces[3]) if len(pieces) > 2 else 0


def clock(typ, n, limb):
    """The first level of the provision controls the reviewed day. None reserves the root."""
    if typ == "inserted165A":
        return EXACT, PLANS, INSERT + "/section/18/1 + " + INSERT + "/section/118/1/f"
    if typ == "scheduleOf":
        if n in LINKED:
            section, _ = LINKED[n]
            clause = "3/a" if n <= 5 else "2/l" if n == 18 else "3/b"
            return EXACT, ASSENT if n == 18 else DEC, A + clause + f" + {ACT}/section/{section}"
        if n in (9, 10, 15, 16):
            return EXACT, ASSENT, A + {9: "2/h/ii", 10: "2/h/ii", 15: "2/i", 16: "2/j"}[n]
        if n == 11:
            early = R + "3/a/ix"
            late = THIRD + "/regulation/2/c"
            if limb in (3, 6, 7, 8):
                return EXACT, END, early
            if limb in (1, 2, 4, 5):
                return EXACT, OCT, late
            return (BOUND, OCT, early + " + " + late) if limb == 0 else None
        if n in (12, 13, 14):
            return EXACT, SEP, SECOND + "/regulation/2/b/" + ("x" if n == 14 else "ix")
        if n in (6, 19, 20, 21, 22):
            return clock("sectionOf", {6: 103, 19: 245, 20: 284, 21: 300, 22: 305}[n], 0)
        return None
    if typ != "sectionOf":
        return None
    if n in (56, 65, 66):
        return EXACT, ASSENT, A + ("2/a/i" if n == 56 else "2/a/iii")
    if n in MIXED and not (n == 81 and limb == 4):
        return BOUND, DEC, A + "2/a/" + MIXED[n] + " + " + A + "3/b"
    if 57 <= n <= 102 or 107 <= n <= 128:
        return EXACT, DEC, A + "3/b"
    if 103 <= n <= 106:
        return EXACT, JAN, R + "2/a/" + ("i", "ii", "iii", "iv")[n - 103]
    if 143 <= n <= 152:
        return EXACT, ASSENT, A + "2/c"
    if n in (160, 202):
        return EXACT, DEC, A + "3/f (section " + str(n) + ")"
    if n in (166, 168):
        early = R + "3/a/" + ("iii" if n == 166 else "v")
        late = THIRD + "/regulation/2/" + ("a" if n == 166 else "b")
        if limb == 0:
            return BOUND, OCT, early + " + " + late
        return (EXACT, OCT, late) if limb == 2 else (EXACT, END, early)
    if n in (174, 175):
        return EXACT, ASSENT, A + "2/h/ii"
    if n == 178:
        early = A + "2/h/iii"
        late = R + "3/a/viii"
        return (EXACT, END, late) if limb == 1 else (BOUND, END, early + " + " + late)
    if n == 179:
        return EXACT, END, R + "3/a/ix"
    if n in (200, 201):
        return EXACT, SEP, SECOND + "/regulation/2/b/" + ("ix" if n == 200 else "x")
    if n == 218:
        return EXACT, ASSENT, A + "2/l"
    if 245 <= n <= 249:
        return EXACT, JAN, R + "2/b/iii"
    if 254 <= n <= 263 or n == 266:
        return EXACT, ASSENT, A + "2/m"
    if n == 284:
        return EXACT, JAN, R + "2/c/vii"
    if 290 <= n <= 295:
        return EXACT, DEC, A + "3/j"
    if 296 <= n <= 298:
        return EXACT, JAN, R + "2/d/i"
    if n == 299:
        early = R + "2/d/ii"
        late = FIFTH + "/regulation/1/2 + " + FIFTH + "/regulation/2"
        if not limb:
            return BOUND, FEES, early + " + " + late
        return (EXACT, JAN, early) if limb <= 2 else (EXACT, FEES, late)
    if n in (300, 301):
        return EXACT, JAN, R + "2/d/" + ("iii" if n == 300 else "iv")
    if n == 304:
        basis = "uksi/2024/98/regulation/2 + " + FOURTH + "/regulation/2"
        return (BOUND, DISPOSAL, R + "2/e + " + basis) if limb in (0, 3) else (EXACT, DISPOSAL, basis)
    if n == 305:
        return EXACT, CONVENTION, A + "4 + " + GOV
    if n == 310:
        return EXACT, END, R + "3/c"
    if 311 <= n <= 329:
        return EXACT, ASSENT, A + "2/o"
    return None


def decision(label, territory):
    typ, n, limb = label
    if territory == NI:
        if typ == "sectionOf" and n == 80:
            return (OUT, None, INHERITED + "ukpga/1986/44/section/68/6") if limb == 1 else None
        if typ == "sectionOf" and n == 91:
            if not limb:
                return None
            if limb == 13:
                return OUT, None, INHERITED + "ukpga/2000/27/section/110/5"
        if typ == "scheduleOf" and n in (5, 16):
            if limb == 0 or (n, limb) == (5, 1):
                return None
            if (n == 5 and limb in (2, 3, 5)) or (n, limb) == (16, 35):
                return OUT, None, INHERITED + "ukpga/2000/27/section/110/5"
            if (n, limb) == (5, 4):
                status, day, basis = clock(*label)
                return status, day, basis + " + " + ACT + "/section/333/6"
    return clock(*label)


def prior_rows():
    require(
        digest(ANNUAL) == "54e16206dc217ddf48860f26785321913f7a2ca092148232d62228143f10458e",
        "Annual receipt changed",
    )
    annual = json.loads(ANNUAL.read_bytes())
    require(
        annual["as_of"] == DAY and digest(LEDGER) == annual["ledger_hashes"][LEDGER.name], "Annual ledger changed"
    )
    require(
        digest(PROFILES) == "642eab92333125e925bb560db26ce5dcd913824034226fa102bf9b4456a3b523",
        "Profile baseline changed",
    )
    with gzip.open(PROFILES) as fp:
        profiles = json.load(fp)
    states = {
        (path, t): profiles["results"][idx]
        for path, group in profiles["rows"]
        if path.startswith(ACT + "/")
        for t, idx in zip(TERRITORIES, profiles["profiles"][group], strict=True)
    }
    require(profiles["as_of"] == DAY and len(states) == 28448, "Unexpected Energy Act baseline")
    unreviewed = []
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            state = states.pop((row["path"], row["territory"]))
            first, day, ordinary, reading, source = state
            require(
                source == "annual"
                and first == row["start"][0]
                and day == (row["start"][1] if len(row["start"]) > 1 else "")
                and ordinary == row["ordinary"][0]
                and reading == row["edition_reading"],
                "Prior assessment differs",
            )
            if first in PRIOR:
                require(
                    row["extent_reading"] == PRIOR[first]
                    and not row["whole_days"]
                    and not row["remainder_days"]
                    and type(row["reported_later_effects"]) is bool,
                    "Inconsistent baseline",
                )
                unreviewed.append(row)
    require(not states and len(unreviewed) == 16693, "Unexpected open population")
    return unreviewed, next(a for a in annual["acts"] if a["act"] == ACT)


def edition_at(s, day):
    doc = s.document(ACT, day)
    data = edition(doc.root)
    require(
        data
        and data["act"] == ACT
        and data["edition_selector"] == day
        and data["scope"] == "whole"
        and not data["extent_selector"]
        and data["language"] == ""
        and data["self_uri"].replace("http:", "https:") == doc.url
        and "principal objectives of the Secretary of State and the GEMA" in text(named(doc.root, "section-1")),
        "Wrong or regional edition",
    )
    return doc


def notice(path=NOTICE):
    require(
        digest(path) == "6ba07c75eac938c9d6dadb3689998a023c3e887496a1e6e6ced41fa8eccf9c69",
        "Convention notice changed",
    )
    data = json.loads(path.read_bytes())
    body = data["details"]["body"]
    require(
        "https://www.gov.uk" + data["base_path"] == GOV
        and data["first_published_at"][:10] == "2026-01-21"
        and "entered into force in respect of the UK on 1 January 2026" in body
        and "section 305 and schedule 22 of the Energy Act 2023" in body,
        "Wrong commencement event",
    )
    return {
        "url": GOV,
        "content_api": "https://www.gov.uk/api/content" + data["base_path"],
        "sha256": digest(path),
        "published": data["first_published_at"],
        "entry_into_force": CONVENTION,
        "description": data["description"],
    }


def orders(s, annual):
    details = {}
    checks = {
        FIRST: {
            "2": "11th January 2024",
            "2/b/iii": "sections 245 to 249 and Schedule 19",
            "2/c/vii": "section 284 and Schedule 20",
            "2/d/ii": "section 299(1) and (2)",
            "2/e": "section 304(3)",
            "3": "31st January 2024",
            "3/a/iii": "section 166(1) and (3) to (10)",
            "3/a/v": "section 168(1) and (3) to (5)",
            "3/a/viii": "section 178",
            "3/a/ix": "paragraphs 3, 6, 7 and 8 only of Schedule 11",
            "3/c": "section 310",
        },
        SECOND: {
            "2": "10th September 2024",
            "2/b/ix": "section 200 and Schedules 12 and 13",
            "2/b/x": "section 201 and Schedule 14",
        },
        THIRD: {
            "2": "1st October 2024",
            "2/a": "subsection (2) of section 166",
            "2/b": "subsection (2) of section 168",
            "2/c": "paragraphs 1, 2, 4 and 5 of Schedule 11",
        },
        FOURTH: {"2": "comes into force on 2nd December 2025, insofar as it is not already in force."},
        FIFTH: {
            "1/2": "30th September 2026",
            "2": "Section 299(3) to (7)",
            "3/3": "A fee relating",
            "3/4": "A fee relating",
        },
    }
    for r in annual["orders"]:
        si = r["item"]
        h = s.document(si, "made")
        require(
            r["status"] == "read"
            and r["order_xml"] == {"url": h.url, "sha256": h.digest}
            and enabling_sources(h)[1] == [ACT]
            and r["enabling_acts"] == [ACT],
            "Wrong enabling Act or SI",
        )
        words = source_words(h, si)
        for key, phrase in checks[si].items():
            require(phrase in " ".join(words["regulation/" + key]), f"Check {si} reg {key}")
        impacts = changes(s, feed_for(s, si), si)
        details[si] = {
            "made": r["made"],
            "effects": len(impacts),
            "clauses": {
                p: " ".join(v)
                for p, v in words.items()
                if p.startswith(("regulation/2", "regulation/3")) or (si == FIFTH and p == "regulation/1/2")
            },
        }
        if si == FIRST:
            removal = review_removal(s, si, h, [e for e in impacts if e["type"] != "coming into force"])
            require(
                len(impacts) == 4
                and removal == r["appointment_removal"]
                and removal["amended_day"] == "2024-01-30"
                and not changes(s, feed_for(s, "uksi/2024/98"), "uksi/2024/98"),
                "Check reg.3(b) removal",
            )
            details[si]["removal"] = removal
        else:
            require(not impacts, "Unreviewed SI amendment")
    require(set(details) == checks.keys(), "Order set changed")
    return details


def original_checks(s, original, current):
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Unexpected assent")
    control = {}
    for label, needle in (
        ("section-333", "Any amendment, repeal or revocation has the same extent"),
        ("section-334", "section 160; f section 202;"),
        ("section-284", "may not at any time be convicted"),
        ("schedule-20", "within 14 days beginning with the day after"),
    ):
        words = text(named(original.root, label))
        require(needle in words and words == text(named(current.root, label)), f"Check controls at {label}")
        control[label] = words
    feed = changes(s, feed_for(s, ACT), ACT)
    starts = [r for r in feed if r["type"] == "coming into force"]
    nonstarts = [r for r in feed if r["type"] != "coming into force"]
    require(
        len(starts) == 918
        and len(nonstarts) == 8
        and {x["affecting_act"] for x in starts} == {ACT, FIRST, SECOND, THIRD, FOURTH, FIFTH},
        "Reassess authority coverage",
    )
    for n, (hook, count) in LINKED.items():
        require(f"Section {hook}" in text(named(original.root, f"schedule-{n}"))[:150], "Missing statutory hook")
        expected = clock("scheduleOf", n, 0)
        prefix = f"Sch. {n} para. "
        subset = [r for r in starts if r["affected_label"].startswith(prefix)]
        require(
            len(subset) == count
            and {r["affected_label"] for r in subset} == {prefix + str(i) for i in range(1, count + 1)}
            and all(
                r["affecting_path"] == expected[2].split(" + ")[0]
                and [(z["day"], z["qualification"]) for z in r["stages"]] == [(expected[1], "whole")]
                for r in subset
            ),
            f"Recheck consequential schedule {n}",
        )
    notes = [text(x) for x in current.root.iter(LEG + "Commentary")]
    anomalies = {}
    for n, roman in ((65, "iii"), (66, "iii"), (88, "vi")):
        wrong = f"s. 334(3)(a)({roman})"
        (entry,) = (r for r in starts if r["affected_label"] == f"s. {n}" and r["affecting_label"] == wrong)
        (note,) = (word for word in notes if word.startswith(f"S. {n} in force") and wrong in word)
        require(
            entry["stages"][0]["day"] == ASSENT
            and str(n) in text(named(original.root, "section-334-2-a-" + roman)),
            "Check accession citation",
        )
        anomalies[str(n)] = {"note": note, "effect": entry["id"], "authority": A + "2/a/" + roman}
    later = [
        {key: r[key] for key in ("id", "affected_label", "affecting_act", "affecting_label", "type")}
        | {"days": [st["day"] for st in r["stages"] if st["day"]]}
        for r in nonstarts
    ]
    require(
        Counter((r["affected_label"], tuple(r["days"])) for r in later)
        == Counter(
            {
                ("s. 165A", (PLANS,)): 1,
                ("s. 89(1)", (SEP,)): 3,
                ("Sch. 16 para. 5", ("2024-07-24",)): 1,
                ("Sch. 16 para. 6", ("2024-07-24",)): 1,
                ("Sch. 16 para. 14(2)", ("2024-07-24",)): 1,
                ("s. 218", ("2026-04-06",)): 1,
            }
        ),
        "Additional changes to review",
    )
    return {
        "control_text": control,
        "linked_schedule_paragraphs": {str(n): num for n, (_, num) in LINKED.items()},
        "commencement_entries": len(starts),
        "later_changes": later,
        "editorial_citations": anomalies,
    }


def inserted(s, doc):
    amender = s.document(INSERT, "enacted")
    require(
        read_assent(amender)["day"] == PLANS
        and "sections 14 to 18 come into force on the day" in text(named(amender.root, "section-118-1-f"))
        and "same extent" in text(named(amender.root, "section-117-1"))
        and "Part 5 of the Energy Act 2023" in text(named(amender.root, "section-18-1")),
        "Check insertion timing or extent",
    )
    (candidate,) = named(amender.root, "section-18-1").iter(LEG + "P1")
    require(
        same_text(candidate, unique(evidence(doc, ACT), ACT + "/section/165A")) == "identical",
        "Different inserted block",
    )
    return candidate


def target_checks(s, original, current):
    from .energy_commencement import CORRECTION, PRINTS, verify_print

    prints = verify_print(PRINTS)
    require(
        prints[CORRECTION]["sha256"] == "dd65e0461544120b513e2b459808206c378f175dba9511937c8ec9abf5491eab",
        "Correction changed",
    )
    slip = " ".join(
        subprocess.check_output(["pdftotext", "-layout", str(PRINTS / CORRECTION), "-"], text=True).split()
    )
    require(
        all(
            word in slip
            for word in (
                "“section 217(2)” should read “section 216(2)”",
                "“paragraph (i)” should read “paragraph (j)”",
                "“paragraph (j)” should read “paragraph (k)”",
                "inserted paragraph (k) should be paragraph (l)",
            )
        ),
        "Correction scope changed",
    )
    wording = {}
    for label, needle, old in [
        ("section-232-8", "section 216(2)", "section 217(2)"),
        (
            "section-248-7",
            "paragraph (j), and b after paragraph (k) insert or, l",
            "paragraph (i), and b after paragraph (j) insert or, k",
        ),
    ]:
        fixed = text(named(original.root, label))
        stale = text(named(current.root, label))
        require(needle in fixed and fixed.replace(needle, old) == stale, "Check correction against editions")
        wording[label] = {"enacted_xml": fixed, "dated_xml": stale}
    require(
        "“communal heat network” means" in text(named(current.root, "section-216-2"))
        and "“communal heat network” means" not in text(named(current.root, "section-217-2")),
        "Check definition",
    )
    controls = {}
    for owner in (
        "ukpga/1989/29",
        "ukpga/1986/44",
        "ukpga/2002/40",
        "ukpga/2000/27",
        "ukpga/1965/57",
        "ukpga/1998/17",
        "ukpga/2008/32",
        "uksi/1995/1436",
        "uksi/1999/160",
        "uksi/2004/352",
        "uksi/2008/225",
        "uksi/2014/1686",
        "uksi/2010/2221",
        "ukpga/2004/20",
        "ukpga/2013/24",
        "ukpga/2008/27",
    ):
        doc = s.document(owner, DAY)
        notes = [text(z) for z in doc.root.iter(LEG + "Commentary") if "Energy Act 2023" in text(z)]
        require(
            notes and edition(doc.root)["act"] == owner and edition(doc.root)["edition_selector"] == DAY,
            "Wrong amendment target",
        )
        controls[owner] = {"notes": len(notes), "extent_root": doc.root.get("RestrictExtent")}
        if owner in ("ukpga/1986/44", "ukpga/2000/27"):
            idx = evidence(doc, owner)
            gas = owner == "ukpga/1986/44"
            citation = "section-68-6" if gas else "section-110-5"
            targets = ("7B",) if gas else ("4", "5", "81/2", "105", "105/1", "105/3")
            require(
                "does not extend to Northern Ireland" in text(named(doc.root, citation))
                and all(idx[owner + "/section/" + k][0][1].scope.extent == TERRITORIES[:3] for k in targets),
                "Check inherited exclusion",
            )
            controls[owner]["GB_targets"] = list(targets)
            if not gas:
                limbs = [
                    text(n)
                    for n in named(doc.root, "section-33-1").iter(LEG + "P3")
                    if text(n).startswith("kunder")
                ]
                require(
                    len(limbs) == 2 and "Energy Prices Act 2022" in limbs[0] and "Energy Act 2023" in limbs[1],
                    "Check repeated k",
                )
                wording["utilities_33_1"] = limbs
        if owner == "ukpga/1965/57":
            ids = [n.get("id") for n in named(doc.root, "section-7B").iter(LEG + "P2")]
            require(
                "section-7B-2B" in ids
                and "section-7B-2A" not in ids
                and "after subsection (2A)" in text(named(original.root, "section-304-2-a")),
                "Check disposal site insertion",
            )
            wording["nuclear_7B"] = ids
        if owner.startswith("uksi/"):
            require(
                doc.root.get("RestrictExtent") == "E+W+S+N.I." and any("11.1.2024" in w for w in notes),
                "Check licence amendments",
            )
    return {"prints": prints, "wording": wording, "target_controls": controls}


def resolve(row, reading):
    mode, day, basis = reading
    result = {k: row[k] for k in ("path", "territory", "act")}
    result.update(basis=basis, prior=row["start"], start=[mode] if day is None else [mode, day])
    validate(result, (ACT,))
    return result


def same_address(original, initial, path):
    from .tax_insertions_2017 import signature

    left, right = unique(original, path), unique(initial, path)
    require(right is not None, f"Missing source provision {path}")
    if path.startswith(ACT + "/section/165A"):
        require(left is None, "Inserted section already present")
        return "verifiedInsertion"
    require(left is not None, "Absent original")
    identical = same_text(left, right)
    if identical:
        return identical
    if path in {ACT + "/section/248" + suffix for suffix in ("", "/7", "/7/a", "/7/b")}:
        corrected = (
            signature(right)[0]
            .replace("paragraph (i), and", "paragraph (j), and")
            .replace("paragraph (j) insert or, k", "paragraph (k) insert or, l")
        )
        require(corrected == signature(left)[0], f"Additional change beyond slip {path}")
        return "slipDifference"
    if path in {ACT + "/schedule/22" + suffix for suffix in ("", "/paragraph/1", "/paragraph/7")}:
        a, ai = signature(left)
        b, bi = signature(right)
        require(
            ai == bi
            and a
            == b.replace("Nuclear installations Act", "Nuclear Installations Act").replace(
                "international Monetary Fund", "International Monetary Fund"
            ),
            "Additional convention difference",
        )
        return "caseDifference"
    raise ValueError(f"Different at initial date {path}")


def inventory():
    rows, annual = prior_rows()
    s = OfficialSources(CACHE / "official", offline=True)
    original = s.document(ACT, "enacted")
    current = edition_at(s, DAY)
    data = {
        "as_of": DAY,
        "act": ACT,
        "in_force_denominator": None,
        "baseline_open": len(rows),
        "dependencies": {str(p): digest(p) for p in FILES + (Path("audit/energy_commencement.py"),)},
        "orders": orders(s, annual),
        "notice": notice(),
        **original_checks(s, original, current),
        **target_checks(s, original, current),
    }
    before = evidence(original, ACT)
    revised = evidence(current, ACT)
    require(
        len(before) == 7108 and len(revised) == 7106 and len(before.keys() | revised.keys()) == 7112,
        "Address universe changed",
    )
    by_day = defaultdict(list)
    resolutions = []
    reserved = Counter()
    flag = Counter()
    for row in rows:
        path, t = row["path"], row["territory"]
        reading = decision(address(path), t)
        if reading is None:
            reserved["/".join(path.split("/")[3:5])] += 1
            continue
        out = resolve(row, reading)
        if reading[0] == OUT:
            require(
                t == NI and unique(before, path) is not None and unique(revised, path) is not None,
                "Unexpected territorial exclusion",
            )
        else:
            by_day[reading[1]].append((path, t))
        flag[str(row["reported_later_effects"]).lower()] += 1
        resolutions.append(out)
    checks = Counter()
    for day, items in sorted(by_day.items()):
        h = edition_at(s, day)
        idx = evidence(h, ACT)
        if day == PLANS:
            require(
                not any(p in idx for p, t in items)
                and all(p.startswith(ACT + "/section/165A") and t != NI for p, t in items),
                "Check publication lag",
            )
            day = CONVENTION
            h = edition_at(s, day)
            idx = evidence(h, ACT)
            inserted(s, h)
            require(
                any("S. 165A inserted (18.12.2025)" in text(z) for z in h.root.iter(LEG + "Commentary")),
                "Check insertion note",
            )
            data["insertion"] = {"statutory_day": PLANS, "missing_in_edition": PLANS, "later_text_confirmed": day}
        for path in sorted({p for p, t in items}):
            checks[same_address(before, idx, path)] += 1
        for path, t in items:
            require(read_in(idx[path][0][1], day, t) == "displayedWording", f"Unconfirmed scope {path} {t}")
    require(
        sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest()
        == "03f87ac9e652ee27a8d6445ae284869fa3b428785dda112340746cdf38f0e21d",
        "Official inputs changed",
    )
    counts = Counter(r["start"][0] for r in resolutions)
    require(sum(counts.values()) + sum(reserved.values()) == len(rows), "Reconcile all rows")
    data.update(
        sources=dict(sorted(s.used.items())),
        resolved=len(resolutions),
        counts=dict(counts),
        reserved=dict(reserved),
        historical_editions=dict(checks),
        annual_later_effect_flags=dict(flag),
        dates={day: len(items) for day, items in sorted(by_day.items())},
    )
    return resolutions, data


def proof_key(path, territory):
    typ, n, limb = address(path)
    # Retain exactly those limb splits on which either clock or territorial outcome depends.
    if not (
        (typ == "sectionOf" and n in (80, 81, 91, 166, 168, 178, 299, 304))
        or (typ == "scheduleOf" and n in (5, 11, 16))
    ):
        limb = 0
    return (typ, n, limb), territory == NI


def proof(data, rows):
    statements = {}
    for row in rows:
        key = proof_key(row["path"], row["territory"])
        (typ, n, limb), ni = key
        addr = ".inserted165A" if typ == "inserted165A" else f"(.{typ} {n} {limb})"
        expected = "." + row["start"][0] + (" " + day_term(row["start"][1]) if len(row["start"]) == 2 else "")
        statement = (
            f"example : territoryResult snapshot {str(ni).lower()} {addr} = {expected} := by decide +kernel"
        )
        require(statements.setdefault(key, statement) == statement, "Contradictory projection")
    data["proved_classes"] = len(statements)
    return (
        f"""import UKLaw.Legislation.Energy2023

open UKLaw.Legislation.Energy2023 UKLaw.Legislation.Energy2023.Undertaking
private def snapshot : Std.Time.PlainDate := {day_term(DAY)}

example : {data["resolved"]} + {sum(data["reserved"].values())} = {data["baseline_open"]} := by decide +kernel
example : convention none = .openQuestion := by decide +kernel
example : nuclear true none 304 3 = .openQuestion := by decide +kernel
example : result snapshot (.sectionOf 303 2) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.scheduleOf 17 2) = .noWholeAuthorityLocated := by decide +kernel
private def sample : Offer := ⟨.direction271, true, true, true, ⟨true, false, false, false, true, false⟩⟩
example : convictionBar sample true .noFailure ⟨false,false,false⟩ = true := by decide +kernel
example : convictionBar sample false .noFailure ⟨false,false,false⟩ = false := by decide +kernel
example : eligible (.regulations272 true) = false ∧ eligible (.regulations276 false) = true := by decide +kernel
example : accountForPart true .partlyCompliedAndFailed = true := by decide +kernel
example : mustRevokeByNotice ⟨true,true,true⟩ = true := by decide +kernel
example : mustRevokeByNotice ⟨true,false,true⟩ = false := by decide +kernel
example : canVary true false = false := by decide +kernel
example : (duties false (some {day_term("2024-02-15")})).writtenDecisionBy = some {day_term("2024-02-29")} := by decide +kernel
example : noticeInWindow {day_term("2024-02-15")} {day_term("2024-02-15")} true = false := by decide +kernel
example : noticeInWindow {day_term("2024-02-15")} {day_term("2024-02-16")} true = true := by decide +kernel
example : noticeInWindow {day_term("2024-02-15")} {day_term("2024-02-29")} false = false := by decide +kernel
example : noticeInWindow {day_term("2024-02-15")} {day_term("2024-02-29")} true = true := by decide +kernel
example : noticeInWindow {day_term("2024-02-15")} {day_term("2024-03-01")} true = false := by decide +kernel
example : firstTierAppeal .treatedAsFailure .otherwiseWrong = true := by decide +kernel
example : firstTierAppeal .refusedApplication .legalError = true := by decide +kernel
example : firstTierAppeal .other .legalError = false := by decide +kernel

"""
        + "\n".join(sorted(statements.values()))
        + "\n"
    )


def report(d):
    dates = "\n".join(f"| {day} | {number:,} |" for day, number in d["dates"].items())
    return f"""# Energy Act 2023

The [Act as passed](https://www.legislation.gov.uk/ukpga/2023/52/enacted) and the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2023/52/2026-12-11) cover 7,112 distinct provision addresses in the annual ledger. Of {d["baseline_open"]:,} previously unresolved address and territory combinations, {d["resolved"]:,} have new historical findings. There are {d["counts"][EXACT]:,} whole dates, {d["counts"][BOUND]:,} upper bounds and {d["counts"][OUT]} exclusions. The remaining {sum(d["reserved"].values())} stay open. Each prior reading is checked against the annual ledger and the consolidated territory profiles. All later-effect flags remain unchanged, including {d["annual_later_effect_flags"]["true"]} positive flags.

| Statutory day or upper bound | Pairs |
| --- | ---: |
{dates}

## Authority and limitations

[Section 334](https://www.legislation.gov.uk/ukpga/2023/52/section/334/enacted) distinguishes assent, two months from assent, delegated appointments and one external event. Both printed (3)(f) clauses are retained for sections 160 and 202. The first hydrogen commencement under (2)(a) concerns limited purposes for sections 57, 58, 81(1)–(3), 83, 85 and 88. The remainder under (3)(b) gives an upper bound. Section 81(4) starts on 26 December. The links from sections 16, 21, 32, 52, 54, 113, 125 and 219 to Schedules 1–5, 7, 8 and 18 agree with all 136 corresponding paragraph appointments. Paragraphs conferring powers give no inference that the powers have been exercised.

* [SI 2024/32](https://www.legislation.gov.uk/uksi/2024/32/made) appoints 11 and 31 January. Sections 166 and 168 and Schedule 11 have staggered starts completed by [SI 2024/957](https://www.legislation.gov.uk/uksi/2024/957/made) on 1 October. Section 178(2) and (3) already applied for some purposes on assent. [SI 2024/890](https://www.legislation.gov.uk/uksi/2024/890/made) appoints Part 6 provisions and Schedules 12–14 on 10 September.
* [SI 2024/98](https://www.legislation.gov.uk/uksi/2024/98/made) removed regulation 3(b) on 30 January before its appointed day. The old 31 January records for sections 303 and 304 cannot be used. Section 304(3) had a limited purpose from 11 January. [SI 2025/1173](https://www.legislation.gov.uk/uksi/2025/1173/made) starts the remainder on 2 December 2025. Section 303 stays open. Section 304(2)(a) locates an insertion after a subsection dependent on section 303. [Nuclear Installations Act 1965 s.7B](https://www.legislation.gov.uk/ukpga/1965/57/section/7B/2026-12-11) displays (2B) after (2), without (2A). This review dates the appointment only.
* The [GOV.UK notice]({GOV}) gives 1 January 2026 as the Convention date for section 305 and Schedule 22. Its publication was 21 January. [SI 2026/846](https://www.legislation.gov.uk/uksi/2026/846/made) starts section 299(3)–(7) on 30 September and preserves specified earlier fees under regulation 3. Section 299(1)–(2) started in January 2024.
* The [Planning and Infrastructure Act 2025](https://www.legislation.gov.uk/ukpga/2025/34/enacted), sections 18(1), 117 and 118(1)(f), inserts section 165A into GB Part 5 on 18 December 2025. That day's Energy Act XML lacks it. The 1 January 2026 edition reproduces the full inserted block and records the statutory date.
* [Section 333(5)–(6)](https://www.legislation.gov.uk/ukpga/2023/52/section/333/enacted) carries the amended provision's extent. For Northern Ireland this excludes section 80(1), section 91(13), Schedule 5 paragraphs 2, 3 and 5, and Schedule 16 paragraph 35 under [Gas Act 1986 s.68(6)](https://www.legislation.gov.uk/ukpga/1986/44/section/68) and [Utilities Act 2000 s.110(4)–(5)](https://www.legislation.gov.uk/ukpga/2000/27/section/110). Schedule 5 paragraph 4 expressly extends across the UK. Eight Northern Ireland combinations remain open for mixed or introductory scope. Sections 205–208, 210 and Schedule 17 have no verified appointment here.

The reader checks all 926 Act effects and the changes feeds of all five appointments and the correcting instrument. Source words, numbered structure and applicable publication scope are compared at the supported date or bound. Exceptions are recorded for section 165A, the correction slip below and capitalisation alone in Schedule 22 paragraphs 1 and 7. Later changes include section 89(1), omitted Schedule 16 material and omitted section 218. These results concern commencement only. They neither resolve subsequent modifications or savings for a particular case nor establish current enforceability.

## Editorial issues

The [February 2024 correction slip](https://www.legislation.gov.uk/ukpga/2023/52/pdfs/ukpgacs_20230052_en_001.pdf) changes the definition reference in section 232(8) from 217(2) to 216(2). It also shifts the three references or labels in section 248(7) from (i), (j), (k) to (j), (k), (l). The enacted XML incorporates those corrections. The dated XML retains the old readings and [Utilities Act 2000 s.33(1)](https://www.legislation.gov.uk/ukpga/2000/27/section/33/2026-12-11) displays two (k) labels. The section-wide appointment is explicit regardless of that difference. No conclusion on the authoritative amended words follows. Section 232 is outside the newly assigned dates. The changes feed and dated notes cite 334(3)(a) instead of 334(2)(a) for the assent limbs of sections 65, 66 and 88. See the side-by-side readings, target labels and effect identifiers in `coverage.json`.

## Enforcement undertakings

[Section 284](https://www.legislation.gov.uk/ukpga/2023/52/section/284) and [Schedule 20](https://www.legislation.gov.uk/ukpga/2023/52/schedule/20) started on 11 January 2024 under SI 2024/32 regulation 2(c)(vii). Lean models the eligible offences, reasonable suspicion, accepted offer, qualifying action and same conduct. A compliant undertaking bars conviction on that matter. Partial failure removes this bar but the partial compliance must inform any decision to institute proceedings. Neither failure nor an ineligible offer establishes criminal liability.

The certificate issue duty depends on satisfaction. A valid application independently triggers a written decision notice within the fourteen days beginning the day after receipt. The window test leaves the effect of an earlier notice open. Defective information requires a discretionary decision to treat it as failure before revocation by notice is mandatory. The model tests written variation, procedural publication and consultation, appealable decisions and grounds before the First-tier Tribunal. Tribunal remedies, evidential findings, later subordinate definitions and individual outcomes remain outside the model.

Python checks the source inventory and binds each row to one of {d["proved_classes"]} classes. Lean checks the resulting class readings and separate enforcement examples. The legal mapping from prose to inputs remains reviewable. The external files for offline replay include the two official PDFs and the [notice JSON]({d["notice"]["content_api"]}) cached as `.audit-cache/energy-2023/notice.json`.

```sh
lake build UKLaw.Legislation.Energy2023
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.energy_2023 --expect {OUTPUT} --output .audit-cache/energy-2023/replay
```
"""


def run(output=OUTPUT, expected=None):
    rows, data = inventory()
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp)
        with json_lines(path / "resolutions.jsonl.gz") as emit:
            for row in rows:
                emit(row)
        checked = path / "Checked.lean"
        checked.write_text(proof(data, rows), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(checked)], check=True)
        (path / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["outputs"] = {file.name: digest(file) for file in sorted(path.iterdir())}
        json_file(path / "coverage.json", data)
        if expected is not None:
            for file in path.iterdir():
                require(digest(expected / file.name) == digest(file), f"Different {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for file in path.iterdir():
                file.replace(output / file.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
