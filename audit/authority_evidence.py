"""Reconstruct selected commencement dates from the published authority scopes and both ledgers."""

import gzip
import json
import subprocess
from collections import Counter
from itertools import batched
from pathlib import Path

from . import primary_lifecycle as life
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_assessment import Authority
from .provision_commencement import day_term
from .recovered_appointments import require

MODEL = Path("UKLaw/Interpretation/AuthorityEvidence.lean")


def original_rules(record):
    for source in record["direct_authorities"]:
        a = source["authority"]
        require(a["quality"] in ("whole", "remainder") and a["included"] and
                all(p == record["act"] or p.startswith(record["act"] + "/") for p in (*a["included"], *a["excluded"])),
                f"Improper scope in {a['clause']}")
        yield Authority(a["clause"], a["day"], tuple(a["included"]), tuple(a["excluded"]),
                        tuple(a["territories"]) if a["territories"] is not None else None, a["quality"])


def candidates(path, rules):
    # Examine every rule for the Act independently of the projection's
    # ancestor index. Only whole segment prefixes qualify.
    for i, a in enumerate(rules):
        if any(path == r or path.startswith(r + "/") for r in a.included):
            yield i, a


def compare(pub, row, active, scopes):
    path, area = row["path"], row["territory"]
    require(all(pub[k] == row[k] for k in ("path", "act", "territory", "edition_reading")),
            f"Different paired rows at {path}")
    original, extent = pub["in_original"], row["extent_reading"]
    claims, indexes = [], []
    for i, a in active:
        excepted = any(path == r or path.startswith(r + "/") or r.startswith(path + "/") for r in a.excluded)
        covers = not excepted and (a.territories is None or area in a.territories)
        claims.append((a.day, a.quality, covers))
        if original and extent == "insidePublishedExtent":
            scopes[a, path, area, covers] += 1
            if covers:
                indexes.append(i)
    require(indexes == row["primary_authority_indexes"], f"Selected authority mismatch for {path} in {area}")
    whole, rest = (tuple(sorted({a.day for i, a in active if i in indexes and a.quality == quality}))
                   for quality in ("whole", "remainder"))
    require(whole == tuple(row["whole_days"]) and rest == tuple(row["remainder_days"]),
            f"Dates without supporting authorities at {path} in {area}")
    return original, extent, tuple(sorted(claims)), whole, rest, tuple(row["start"])


def derive(directory, acts, expected):
    rules = {a["act"]: tuple(original_rules(a)) for a in acts}
    previous, active = None, ()
    checks, scopes = Counter(), Counter()
    with gzip.open(directory / "provisions.jsonl.gz") as pub, gzip.open(directory / "lifecycle.jsonl.gz") as life_rows:
        for before, after in zip(map(json.loads, pub), map(json.loads, life_rows), strict=True):
            key = after["act"], after["path"]
            if key != previous:
                active = tuple(candidates(key[1], rules[key[0]]))
                previous = key
            checks[compare(before, after, active, scopes)] += 1
    require(scopes == expected, "The independently enumerated scope results differ")
    require(sum(checks.values()) == 4 * sum(a["counts"]["distinct_provisions"] for a in acts),
            "Missing authority comparisons")
    return checks


def render(key, count):
    original, extent, claims, whole, rest, start = key
    items = ", ".join(f"⟨{day_term(day)}, .{kind}, {str(ok).lower()}⟩" for day, kind, ok in claims)
    days = ", ".join(map(day_term, whole))
    bounds = ", ".join(map(day_term, rest))
    return (f"  ⟨{str(original).lower()}, .{extent}, [{items}], [{days}], [{bounds}], "
            f"{life.lean_tagged(start)}, {count}⟩")


def prove(checks, directory):
    subprocess.run(["lake", "build", "UKLaw.Interpretation.AuthorityEvidence"], check=True)
    witnesses = []
    for n, group in enumerate(batched(checks.items(), 64)):
        rows = sum(count for _, count in group)
        body = ",\n".join(render(k, count) for k, count in group)
        path = directory / f"AuthorityEvidence{n:04d}.lean"
        path.write_text("\n".join(["import UKLaw.Interpretation.AuthorityEvidence",
                                  "open UKLaw.Interpretation.AuthorityEvidence",
                                  "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
                                  "private def cases : List Comparison := [", body, "]",
                                  f"example : cases.all (Comparison.matchesEvidence {day_term(str(AS_OF))}) = true ∧",
                                  f"    (cases.map (·.occurrences)).sum = {rows} := by decide +kernel", ""]))
        witnesses.append((path, {"file": path.name, "rows": rows, "cases": len(group), "sha256": digest(path)}))
    return life.check_witnesses(witnesses)
