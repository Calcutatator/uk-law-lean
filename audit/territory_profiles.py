"""Reconcile each primary address and all four territories after every dated review."""

import argparse
import base64
import gzip
import json
import subprocess
from collections import Counter
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from . import additional_followups as latest
from . import extended_series, primary_series_2010
from . import primary_span as span
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF, MAKER
from .recovered_appointments import require

OUTPUT = span.ROOT / "territory-profiles"
INPUT = latest.OUTPUT / "coverage.json"
PIN = "c7e70544760695120d75f816458ea24141c083cc9198fc74777aad4562c9cac4"
TEMPLATE = Path("audit/territory_lookup.html")
OPEN = {"extentUnresolved", "noWholeAuthorityLocated"}
POSITIVE = {"wholeStarted", "fullyStartedBy"}
FUTURE = set(span.GROUPS["future"])
# The Act leaves the start to an appointed day and none is on the official record. Counted with the future group.
UNSTARTED = "startNotAppointed"
OUTSIDE = "outsidePublishedExtent"
DAY = str(AS_OF)
TERRITORIES = span.TERRITORIES
FIRST = latest.earlier.OUTPUT
MODEL = Path("UKLaw/Interpretation/TerritoryProfiles.lean")
CORRECTION_DAYS = {
    "ukpga/2013/22": {t: "2013-05-08" for t in TERRITORIES},
    "nia/2015/9": {"northernIreland": "2015-07-25"},
    "ukpga/2017/22": {t: "2021-06-28" if t == "northernIreland" else "2017-10-31" for t in TERRITORIES},
}


FINAL = {
    "localism": ("primary-2011/localism-start", "c4aa36ae571dd800c7dcd47b5bec040210a47ecf2cba57f884640aab447bb606"),
    "bags": ("primary-2021/environment-extent", "a0127cb34cbe5c18489feee4eb01a3fd1894af16934898230942515449e60ead"),
    "waste": ("primary-2021/waste-extent", "3ee5c048baaa3fd1e066f59326980dd0396f3b9df9bc196cfd367933dd9e0037"),
    "water": ("primary-2021/water-extent", "38cc3e0467b951c56466bce93299f7a3879c7a4f0a8030b15529be2426ce995a"),
}


def adjusted(files=None):
    """Apply the four source reviews to a fresh copy. The prior receipts remain immutable."""
    current = span.read(INPUT)
    before = current["totals"].copy()
    decisions = {}
    movements = Counter()
    for source, (folder, sha) in FINAL.items():
        path = span.ROOT / folder / "coverage.json"
        require(digest(path) == sha, f"Source review changed at {path}")
        data = span.read(path)
        require(data["as_of"] == DAY, "Mismatched date")
        if files is not None:
            files[str(path)] = sha
            latest.verify_files(Path("."), data["dependencies"], files)
            latest.verify_files(path.parent, data["outputs"], files)
        for r in data["decisions"]:
            key = r["path"], r["territory"]
            owner = r["act"]
            year = owner.split("/")[1]
            old, new = r["prior"][0], r["start"][0]
            require(key not in decisions and r["path"].startswith(owner + "/") and r["territory"] in TERRITORIES
                    and r["basis"].strip() and r["reported_later_effects"] is True, "Missing or duplicate review")
            if source == "localism":
                require(key == ("ukpga/2011/20/section/46", "england")
                        and r["prior"] == ["fullyStartedBy", "2012-04-01"]
                        and r["start"] == ["wholeStarted", "2012-04-01"]
                        and r["ordinary"] == ["laterEffectNeedsReview"], "Check English commencement")
            else:
                require(owner == "ukpga/2021/30" and old in POSITIVE | {"noWholeAuthorityLocated"}
                        and r["start"] == r["ordinary"] == [OUTSIDE], "Check Environment Act correction")
            if old in OPEN:
                current["unresolved_by_registration"][owner][old] -= 1
            movements[source, old, new] += 1
            current["classifications"][old] -= 1
            current["classifications"][new] += 1
            for counts in (current["totals"], current["annual"][year]):
                counts["unresolved" if old in OPEN else latest.earlier.DESTINATION[old]] -= 1
                counts[latest.earlier.DESTINATION[new]] += 1
            decisions[key] = (source, r)
    require(sum(sum(v.values()) for v in current["unresolved_by_registration"].values()) == current["totals"]["unresolved"]
            and all(v >= 0 for row in current["unresolved_by_registration"].values() for v in row.values())
            and all(current["totals"][k] == sum(y[k] for y in current["annual"].values()) for k in span.GROUPS),
            "Inconsistent updated annual counts")
    current["before_final"] = before
    current["movements"] = [{"study": k, "old": x, "new": y, "pairs": n} for (k, x, y), n in sorted(movements.items())]
    return current, decisions


def evidence():
    require(digest(INPUT) == PIN, "Review latest primary totals")
    files = {str(INPUT): PIN}
    current, targeted = adjusted(files)
    require(current["as_of"] == DAY and current["in_force_denominator"] is None, "Check assessment scope")
    series = span.read(latest.earlier.BASE)
    latest.verify_files(Path("."), current["sources"], files)
    latest.verify_files(latest.OUTPUT, current["outputs"], files)
    latest.verify_files(Path("."), series["sources"], files)
    history = span.read(primary_series_2010.PRIOR)
    latest.verify_files(Path("."), history["sources"], files)
    _, changes = extended_series.courts_adjustment(
        extended_series.check_bundle(extended_series.BASE)["annual"],
        extended_series.check_bundle(extended_series.REVIEW)["conflicts"], history["further_resolutions"])
    corrections = {}
    for c in changes:
        key = c["path"], c["territory"]
        require(key not in corrections, "Duplicate date correction")
        corrections[key] = c
    require(len(corrections) == series["earlier_resolutions"] == 34, "Missing date correction")
    reviews = {}
    for label, folder, count in (("first", FIRST, current["earlier_resolved"]),
                                 ("second", latest.OUTPUT, current["resolved"])):
        before = len(reviews)
        with gzip.open(folder / "resolutions.jsonl.gz", "rt") as stream:
            for row in map(json.loads, stream):
                key = row["path"], row["territory"]
                require(key not in reviews and key not in corrections, f"Two reviews at {key}")
                reviews[key] = (label, row)
        require(len(reviews) == before + count, "Changed decision count")
    require(not (targeted.keys() & (reviews.keys() | corrections.keys())), "Corrections overlap an earlier decision")
    reviews.update(targeted)
    years = set(range(2010, 2026))
    with span.CATALOGUE.open() as stream:
        acts = {r["act"]: r["title"] for r in map(json.loads, stream)
                if r["year"] in years and r["series"] in MAKER}
    for item in series["annual"]:
        if item["year"] in (2010, 2011):
            src = span.ROOT / item["source"]
            latest.verify_files(span.ROOT, {item["source"]: item["source_sha256"]}, files)
            acts.update({k: v["title"] for k, v in span.read(src)["acts"].items() if k.startswith("mwa/")})
    require(len(acts) == current["totals"]["registrations"] and all(acts.values()), "Missing Act titles")
    return current, series, dict(sorted(acts.items())), reviews, corrections, files


def apply(row, reviews, corrections):
    key = row["path"], row["territory"]
    ordinary, start, source = row["ordinary"], row["start"], "annual"
    if key in corrections:
        revised = corrections.pop(key).copy()
        day = revised.pop("reviewed_start")
        require(revised == row and start == ["conflictingWholeDates"] and ordinary == ["startNeedsReview"]
                and day == CORRECTION_DAYS.get(row["act"], {}).get(row["territory"])
                and not row["remainder_days"] and (day in row["whole_days"] or
                    (row["act"] == "ukpga/2017/22" and row["territory"] == "northernIreland" and day == "2021-06-28")), f"Different conflicting dates {key}")
        start, source = ["wholeStarted", day], "conflict"
        ordinary = [latest.ORDINARY[row["reported_later_effects"]]]
    elif key in reviews:
        source, review = reviews.pop(key)
        if source in FINAL:
            expected = ["startNeedsReview"] if start[0] in OPEN else ["laterEffectNeedsReview"]
            require(row["act"] == review["act"] and start == review["prior"]
                    and row["extent_reading"] == "insidePublishedExtent"
                    and ordinary == expected and row["reported_later_effects"] is review["reported_later_effects"] is True,
                    f"Incorrect prior assessment {key}")
        else:
            require(latest.ordinary(review, row) == review["ordinary"] and ordinary == ["startNeedsReview"]
                    and row["reported_later_effects"] is review["reported_later_effects"],
                    f"Conflicting prior flags {key}")
        start, ordinary = review["start"], review["ordinary"]
    if start[0] in extended_series.CONFLICTS:
        raise ValueError(f"No decision on conflicting dates at {key}")
    if len(start) != (2 if start[0] in POSITIVE or start[0] in FUTURE else 1):
        raise ValueError(f"Different start shape at {key}")
    return (start[0], start[1] if len(start) == 2 else "", ordinary[0], row["edition_reading"], source)


def valid_result(result):
    code, day, ordinary, edition, source = result
    require(bool(edition) and source in ("annual", "conflict", "first", "second", *FINAL), "Unknown provenance")
    if code in POSITIVE | FUTURE:
        require(date.fromisoformat(day).isoformat() == day and (day > DAY) == (code in FUTURE),
                "Check date against snapshot")
    else:
        require(not day and code in OPEN | {OUTSIDE, UNSTARTED}, "Unknown status or unlabelled date")
    if code in OPEN:
        require(ordinary == "startNeedsReview", "Pending date or extent lost")
    if code == OUTSIDE:
        require(ordinary == OUTSIDE, "Territorial exclusion mismatch")


def intern(index, value):
    return index.setdefault(value, len(index))


def build():
    current, series, acts, reviews, corrections, files = evidence()
    results, profiles, rows, observed = {}, {}, [], set()
    total = Counter()
    for entry in series["annual"]:
        year = str(entry["year"])
        ledger = (span.ROOT / entry["receipt"]).parent / "lifecycle.jsonl.gz"
        latest.verify_files(span.ROOT, {entry["receipt"]: entry["receipt_sha256"]}, files)
        hashes = span.read(span.ROOT / entry["receipt"])["ledger_hashes"]
        sha = hashes[ledger.name]
        require(digest(ledger) == sha, f"Wrong annual ledger {year}")
        files[str(ledger)] = sha
        entries, counts = {}, Counter()
        with gzip.open(ledger, "rt") as stream:
            for row in map(json.loads, stream):
                path, owner, area = row["path"], row["act"], row["territory"]
                if owner not in acts or owner.split("/")[1] != year or not path.startswith(owner + "/"):
                    raise ValueError(f"Unregistered address in {year} at {path}")
                observed.add(owner)
                cells = entries.setdefault(path, {})
                if area not in TERRITORIES or area in cells:
                    raise ValueError(f"Wrong or duplicate territory at {path}")
                result = apply(row, reviews, corrections)
                cells[area] = intern(results, result)
                counts[result[0]] += 1
        require(len(entries) == entry["addresses"]
                and all(v == current["annual"][year][k] for k, v in span.partition(counts).items()),
                f"Annual results disagree at {year}")
        for path, cells in sorted(entries.items()):
            require(len(cells) == 4, "Missing territory")
            rows.append((path, intern(profiles, tuple(cells[k] for k in TERRITORIES))))
        total.update(counts)
    require(not reviews and not corrections and observed == acts.keys(), "Unmatched address or decision")
    require(total == Counter(current["classifications"]) and total.total() == 4 * len(rows)
            and len(rows) == current["totals"]["addresses"], "Review the combined results")
    for result in results:
        valid_result(result)
    return {"as_of": DAY, "acts": acts, "rows": rows, "profiles": list(profiles), "results": list(results)}, files


def packed(data):
    raw = json.dumps(data, ensure_ascii=False, separators=(",", ":")).encode()
    return gzip.compress(raw, 6, mtime=0)


def project(result):
    code, day = result[:2]
    if code in POSITIVE:
        ordinal = date.fromisoformat(day).toordinal()
        return ("exact" if code == "wholeStarted" else "upper", ordinal)
    if code in FUTURE:
        return ("scheduled",)
    if code == UNSTARTED:
        return ("unappointed",)
    return ({OUTSIDE: "outside", "noWholeAuthorityLocated": "missingAuthority",
             "extentUnresolved": "missingExtent"}[code],)


def classify(profile):
    """Report differences in constraints separately from incompatible whole starts."""
    pending = sum(r[0].startswith("missing") for r in profile)
    past = {r for r in profile if len(r) == 2}
    days = {r[1] for r in past}
    exact = {r[1] for r in past if r[0] == "exact"}
    distinct = bool(exact) and max(exact) > min(days)
    ahead = ("scheduled",) in profile or ("unappointed",) in profile
    return pending, bool(past), ahead, len(past) > 1, len(days) > 1, distinct


def tally(data, *, receipt=None, reviewed=None):
    counts = Counter(p for _, p in data["rows"])
    classes, grouped, readers, sources = Counter(), Counter(), Counter(), Counter()
    areas = {k: Counter() for k in TERRITORIES}
    open_by_owner = Counter()
    for i, profile in enumerate(data["profiles"]):
        n = counts[i]
        require(n > 0 and len(profile) == 4, "Missing or unused profile")
        readings = [data["results"][idx] for idx in profile]
        for area, (code, _, ordinary, _, source) in zip(TERRITORIES, readings, strict=True):
            areas[area][code] += n
            readers[ordinary] += n
            sources[source] += n
        shape = tuple(project(r) for r in readings)
        classes[classify(shape)] += n
        grouped[shape] += n
    open_indices = {i for i, profile in enumerate(data["profiles"])
                    if any(data["results"][k][0] in OPEN for k in profile)}
    for path, i in data["rows"]:
        if i in open_indices:
            owner = "/".join(path.split("/")[:3])
            open_by_owner[owner] += 1
    open_dist = [sum(n for key, n in classes.items() if key[0] == k) for k in range(5)]
    def total(pred):
        return sum(n for key, n in classes.items() if pred(*key))
    measures = {
        "positive": total(lambda u, positive, *_: positive),
        "positive_resolved": total(lambda u, positive, *_: positive and not u),
        "positive_pending": total(lambda u, positive, *_: positive and bool(u)),
        "only_pending_or_outside": total(lambda u, positive, future, *_: u and not positive and not future),
        "only_future_or_outside": total(lambda u, positive, future, *_: not u and not positive and future),
        "different_readings": total(lambda u, p, f, diff, *_: diff),
        "different_days": total(lambda u, p, f, r, days, _: days),
        "different_starts_required": total(lambda *key: key[-1]),
    }
    if receipt is None:
        receipt, decisions = adjusted()
        reviewed = {k: sum(r[0] == k for r in decisions.values()) for k in FINAL}
    require(reviewed and sum(open_dist) == sum(measures[k] for k in ("positive", "only_pending_or_outside", "only_future_or_outside"))
            == len(data["rows"]) == grouped.total()
            and sum(i * n for i, n in enumerate(open_dist)) == receipt["totals"]["unresolved"]
            and open_by_owner.total() == sum(open_dist[1:])
            and open_by_owner.keys() == set(receipt["unresolved_by_registration"])
            and all(c.total() == len(data["rows"]) for c in areas.values())
            and all(sources[k] == n for k, n in reviewed.items())
            and sources["conflict"] == 34 and sources["first"] == receipt["earlier_resolved"]
            and sources["second"] == receipt["resolved"], "Territory projection mismatch")
    return {"as_of": DAY, "in_force_denominator": None, "addresses": len(data["rows"]),
            "registrations": len(data["acts"]), "profiles": len(counts), "start_profiles": len(grouped),
            "before_final": receipt["before_final"], "movements": receipt["movements"],
            "totals": receipt["totals"], "classifications": receipt["classifications"], "annual": receipt["annual"],
            "unresolved_by_registration": receipt["unresolved_by_registration"],
            "territories": list(TERRITORIES), "territory_counts": areas, "provenance": sources, "ordinary": readers,
            "addresses_by_unresolved_territories": open_dist, "addresses_by_finding": measures,
            "addresses_with_open_territories": dict(sorted(open_by_owner.items()))}, grouped


def comparison(key):
    return "⟨" + ", ".join(str(x).lower() for x in key) + "⟩"


def terms(profile):
    return "⟨" + ", ".join("." + " ".join(map(str, r)) for r in profile) + "⟩"


def proof(inv, grouped):
    lines = ["import UKLaw.Interpretation.TerritoryProfiles", "open UKLaw.Interpretation.TerritoryProfiles",
             "", "-- The date values are calendar day ordinals. Future and outside are not past starts.",
             "set_option maxRecDepth 8192", "set_option maxHeartbeats 2000000",
             "private def checkGroup (key : Comparison) (xs : List (Nat × Profile)) (size : Nat) : Bool :=",
             "  xs.all (fun r => decide (classify r.2 = key)) && xs.foldl (fun n r => n + r.1) 0 == size", ""]
    groups = {}
    for shape, count in sorted(grouped.items()):
        groups.setdefault(classify(shape), []).append((count, shape))
    sums = {}
    for key, rows in sorted(groups.items()):
        chunks = []
        for i in range(0, len(rows), 48):
            batch = rows[i:i+48]
            size = sum(n for n, _ in batch)
            chunks.append(size)
            lines += [f"example : checkGroup {comparison(key)} [",
                      ",\n".join(f"    ({n}, {terms(p)})" for n, p in batch),
                      f"  ] {size} = true := by decide +kernel", ""]
        sums[key] = sum(chunks)
        lines.append("example : " + " + ".join(map(str, chunks)) + f" = {sums[key]} := by decide +kernel")
    def check(pred, answer):
        vals = [str(n) for key, n in sums.items() if pred(*key)]
        lines.append("example : " + " + ".join(["0", *vals]) + f" = {answer} := by decide +kernel")
    for pending, n in enumerate(inv["addresses_by_unresolved_territories"]):
        check(lambda u, *_, target=pending: u == target, n)
    totals = inv["addresses_by_finding"]
    check(lambda u, p, *_: p, totals["positive"])
    check(lambda u, p, *_: p and u == 0, totals["positive_resolved"])
    check(lambda u, p, *_: p and u > 0, totals["positive_pending"])
    check(lambda u, p, f, *_: u and not p and not f, totals["only_pending_or_outside"])
    check(lambda u, p, f, *_: not u and not p and f, totals["only_future_or_outside"])
    for idx, field in enumerate(("different_readings", "different_days", "different_starts_required"), 3):
        check(lambda *key, index=idx: key[index], totals[field])
    counts = inv["addresses_by_unresolved_territories"]
    lines.append("example : " + " + ".join(map(str, counts)) + f" = {inv['addresses']} := by decide +kernel")
    lines.append("example : " + " + ".join(f"{n} * {i}" for i, n in enumerate(counts)) +
                 f" = {inv['totals']['unresolved']} := by decide +kernel")
    for key, codes in span.GROUPS.items():
        codes = (*codes, UNSTARTED) if key == "future" else codes
        lost = [v["pairs"] for v in inv["movements"] if v["old"] in codes]
        gained = [v["pairs"] for v in inv["movements"] if v["new"] in codes]
        lhs = " + ".join(map(str, [inv["before_final"][key], *gained]))
        rhs = " + ".join(map(str, [inv["totals"][key], *lost]))
        lines.append(f"example : {lhs} = {rhs} := by decide +kernel")
    for area in TERRITORIES:
        values = inv["territory_counts"][area].values()
        lines.append("example : " + " + ".join(map(str, values)) + f" = {inv['addresses']} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    m = inv["addresses_by_finding"]
    counts = inv["addresses_by_unresolved_territories"]
    remain = sum(counts[1:])
    lines = ["# Commencement by territory, 2010–2025", "",
             "**[Search by Act, provision or address](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json)", "",
             (f"The comparison covers **{inv['addresses']:,} addresses in {inv['registrations']:,} primary registrations** "
              "on 11 December 2026. Each address has four results. A section, its numbered children and "
              "provisions found only in an earlier edition can all have addresses. They are not independent legal rules."), "",
             (f"**{remain:,} addresses have an open question in at least one territory.** "
              f"For {m['positive_pending']:,} of them the evidence already supports a historical start somewhere else. "
              f"Across {len(inv['addresses_with_open_territories']):,} registrations at least one question remains open. "
              "No inference of current legal effect follows from a past start."), "",
             "| Result across the four territories | Addresses |", "| --- | ---: |",
             f"| Past whole start or bound somewhere, no open territory | {m['positive_resolved']:,} |",
             f"| Past whole start or bound somewhere, another territory open | {m['positive_pending']:,} |",
             f"| Only open questions or exclusions from extent | {m['only_pending_or_outside']:,} |",
             f"| Only scheduled starts or bounds and exclusions from extent | {m['only_future_or_outside']:,} |",
             f"| **Total** | **{inv['addresses']:,}** |", "",
             "## What changed after comparing territories", "",
             ("The [earlier series](../primary-followups-2/REPORT.md) left 887,053 pairs open. "
              "Three reviews of the Environment Act 2021 identify 364 exclusions from extent. "
              "Of these, 246 previously lacked a start date and 118 had a historical date or bound. "
              "The [carrier bag amendment](../primary-2021/environment-extent/REPORT.md) illustrates the difference. "
              "Section 56 amends a Schedule whose extent excludes Scotland. "
              "The [waste and air quality](../primary-2021/waste-extent/REPORT.md) and "
              "[water amendments](../primary-2021/water-extent/REPORT.md) also follow the law they amend "
              "where the Act directs this. Mixed provisions require a separate check."), "",
             ("The [Localism Act review](../primary-2011/localism-start/REPORT.md) also replaces an English "
              "upper bound with an exact date. That improves the evidence without reducing the unresolved count."), "",
             "| Historical finding | Before | Updated pairs |", "| --- | ---: | ---: |",
             *[f"| {label} | {inv['before_final'][k]:,} | {inv['totals'][k]:,} |" for k, label in (
                ("whole_started", "Exact whole start"), ("started_by", "Whole by a known day"),
                ("future", "Scheduled"), ("outside_extent", "Outside extent"), ("unresolved", "Unresolved"))], "",
             "## When dates differ", "",
             (f"**{m['different_days']:,} addresses** have at least two different dates for past starts or bounds. "
              f"For **{m['different_starts_required']:,}**, the recorded constraints rule out a common start. "
              f"For the other **{m['different_days'] - m['different_starts_required']:,}**, the dates allow one. "
              "Different territorial dates are expected in legislation with separate commencement powers."), "",
             ("An exact date fixes the only possible common day. An upper bound requires the day to fall on or before that date. "
             "Where there are only upper bounds, no lower bound is assumed. The calculation does not choose an actual "
             "date in such cases. It compares only historical whole starts. A pending question or future appointment adds "
             "no past-date constraint."), "",
             "Examples from the ledgers", "",
             ("* [Flood and Water Management Act 2010, Schedule 2 paragraph 1](https://www.legislation.gov.uk/ukpga/2010/29/schedule/2/paragraph/1) "
             "has exact starts on 19 July 2011 in England and 1 October 2011 in Wales."),
             ("* [Welsh Language (Wales) Measure 2011, Schedule 1 paragraph 13](https://www.legislation.gov.uk/mwa/2011/1/schedule/1/paragraph/13) "
             "has a Welsh start of 28 June 2011 and an English upper bound of 1 April 2012. Those two pieces of evidence allow a common day."),
             ("* [Localism Act 2011 section 46](https://www.legislation.gov.uk/ukpga/2011/20/section/46) "
             "now has the same exact date in England and Wales, 1 April 2012. The annual reader "
             "previously gave only an upper bound for England. The two appointments were separate."), "",
             "## Counts by territory", "",
             "| Territory | Exact | By a day | Scheduled | Outside | Authority missing | Extent unresolved |",
             "| --- | ---: | ---: | ---: | ---: | ---: | ---: |"]
    for title, area in zip(("England", "Wales", "Scotland", "Northern Ireland"), TERRITORIES, strict=True):
        c = inv["territory_counts"][area]
        values = [c["wholeStarted"], c["fullyStartedBy"], sum(c.get(k, 0) for k in (*sorted(FUTURE), UNSTARTED)), c[OUTSIDE],
                  c["noWholeAuthorityLocated"], c["extentUnresolved"]]
        lines.append(f"| {title} | " + " | ".join(f"{n:,}" for n in values) + " |")
    lines += ["", "| Open territories per address | Addresses | Open pairs |", "| ---: | ---: | ---: |"]
    for i, n in enumerate(counts):
        lines.append(f"| {i} | {n:,} | {i*n:,} |")
    lines += ["", "## What was checked", "",
              ("The [reader](../../../audit/territory_profiles.py) applies the [30 conflict decisions]"
               "(../primary-span-conflicts/REPORT.md) and [four later decisions](../primary-2013/courts-repetition/REPORT.md) "
               "at their original addresses. It then applies [45,310 first reviews](../primary-followups/REPORT.md) "
               "and [228,341 additional reviews](../primary-followups-2/REPORT.md). It checks every annual ledger against "
               "its receipt, verifies one row per territory, rejects duplicate or unused decisions and recovers the "
               "annual and combined totals. The 34 conflict decisions were already counted in the published series."), "",
              ("The annual edition column records what the earlier reader found. A later territorial decision can "
               "override inherited XML extent. The separate later-effects column retains the annual assessment or "
               "uses the corresponding review with the annual warning flag. A remainder scheduled after the cutoff "
               "leaves the earlier position open. Even where no ending was located, unexamined changes, qualifications, "
               "savings and case law may affect operation."), "",
              (f"The [Lean model](../../../{MODEL}) proves for arbitrary lists that a common ordinal day is possible "
               f"exactly when one day satisfies every recorded historical constraint. [Generated checks](Checked.lean) "
               f"apply that test to all {inv['start_profiles']:,} distinct combinations of start evidence after "
               "projecting out dates of future appointments. The proof checks grouped multiplicities and sums. "
               "Python supplies Gregorian ordinals, groups identical inputs and links them to addresses. "
               "Legal interpretation, extraction and the browser interface are outside the kernel proof."), "",
              ("The lookup runs locally in a modern browser. Its embedded gzip document matches the linked data. "
              "Each row holds an address and an index into the profile table. Each profile indexes four results "
              "in the order England, Wales, Scotland, Northern Ireland. Each result records the start type, "
              "ISO date where present, later-effects assessment, original edition reading and review source. "
              "Indices start at zero."), "",
              "~~~sh", (f"uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_profiles --expect {OUTPUT} "
              "--output .audit-cache/territory-comparison"), "~~~"]
    return "\n".join(lines) + "\n"


def render(blob):
    template = TEMPLATE.read_text()
    require(template.count("__DATA__") == 1, "Missing or duplicate lookup payload")
    return template.replace("__DATA__", base64.b64encode(blob).decode("ascii"))


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        data, files = build()
        inv, grouped = tally(data)
        blob = packed(data)
        (work / "profiles.json.gz").write_bytes(blob)
        (work / "index.html").write_text(render(blob))
        (work / "Checked.lean").write_text(proof(inv, grouped))
        (work / "REPORT.md").write_text(report(inv))
        subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", str(work / "Checked.lean")], check=True)
        for file in (TEMPLATE, MODEL, Path("audit/territory_profiles.py"), Path("audit/extended_series.py"),
                     Path("audit/primary_span.py"), Path("audit/primary_series_2010.py")):
            files[str(file)] = digest(file)
        inv["dependencies"] = dict(sorted(files.items()))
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
    print(run(args.output, args.expect)["addresses_by_finding"])
