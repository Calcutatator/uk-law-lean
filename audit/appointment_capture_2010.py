"""Assemble the 2010 changes and order captures from validated official cache entries."""

import argparse
from collections import Counter
from pathlib import Path

from . import effects_2010
from .bulk_inputs import digest
from .originals_2010 import AS_OF, CATALOGUE, ROOT, WORK, read
from .primary_cohort_sources import (
    appointment_items,
    document,
    feed_for,
    manifest_write,
)
from .provision_assessment import pinned
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

DATE = str(AS_OF)
ORDERS = WORK / "2010/appointment-orders"
EFFECTS = effects_2010.OUTPUT / "coverage.json"
INTAKE = ROOT / "originals/sources.json"
DATES = ROOT / "editions/dated-sources.json"
WELSH = ROOT / "welsh-orders/sources.json"


def capture(directory=ORDERS, online=False, strict=True):
    """Assemble deterministic captures. Partial captures are for local diagnostics only."""
    data = read(EFFECTS)
    require(data["as_of"] == DATE and data["hashes"][str(INTAKE)] == digest(INTAKE)
            and data["hashes"][str(DATES)] == digest(DATES), "Different primary sources")
    listed = data["inventory"]["candidate_instruments"]
    require(len(listed) == 161 and sorted(set(listed)) == listed, "Check order set")
    sources = OfficialSources(CACHE / "official", offline=not online, timeout=50)
    records, checks, missing = {}, {}, []
    for item in listed:
        original = document(sources, item, "made")
        require(not original.get("error", "").startswith(("HTTP Error 403", "HTTP Error 429")),
                "Official publisher declined the request")
        if "sha256" in original:
            records[item] = original
        else:
            missing.append((item, "original", original["error"]))
        try:
            result = feed_for(sources, item)
        except FileNotFoundError:
            if online:
                raise
            result = {"complete": False, "error": "Not cached"}
        require(not result.get("access_blocked"), "Publisher declined access to the changes feed")
        if result["complete"]:
            checks[item] = result
        else:
            missing.append((item, "changes", result["error"]))
        if online:
            print(item, item in records, item in checks, flush=True)
    require(not missing or not strict, f"Missing order sources {missing[:5]}")
    directory.mkdir(exist_ok=True, parents=True)
    state = {"year": 2010, "as_of": DATE, "effects_sha256": digest(EFFECTS),
             "complete": not missing, "orders": records, "changes": checks, "missing": missing}
    manifest_write(directory / "captures.json", state)
    return state


def collect(directory, sources, check=True):
    state = read(directory / "captures.json")
    require((state["complete"] and not state["missing"] or not check) and state["year"] == 2010
            and state["as_of"] == DATE and state["effects_sha256"] == digest(EFFECTS), "Wrong order capture")
    inventory = read(INTAKE)
    effects = read(EFFECTS)
    refs = read(DATES)["by_act"]
    acts, bilingual = {}, {}
    for owner, row in sorted((inventory["acts"] | inventory["measures"]).items()):
        incoming = feed_for(sources, owner)
        require(incoming["complete"] and incoming == effects["feeds"][owner], f"Different feed for {owner}")
        dated = {k: v for k, v in refs[owner].items() if k != "edition"}
        pinned(sources, row["original"])
        if dated.get("sha256"):
            pinned(sources, dated)
        else:
            require(owner.startswith("ukla/") and dated.get("error", "").startswith("HTTP Error 404"),
                    f"Missing dated text for {owner}")
        identity = {k: row[k] for k in ("title", "source", "catalogue_page_sha256") if k in row}
        if owner in inventory["measures"]:
            require(row["dated"] == dated and row["effects"] == incoming, "Welsh sources differ")
            identity["title"] = read(ROOT / "originals/coverage.json")["acts"][owner]["title"]
            bilingual[owner] = {k: row[k + "_cy"] for k in ("original", "dated")}
            for record in bilingual[owner].values():
                pinned(sources, record)
        acts[owner] = {**identity, "original": row["original"], "dated": dated, "effects": incoming}
    wanted = appointment_items(sources, {"acts": acts})
    require(len(acts) == 91 and len(bilingual) == 8 and
            sorted(wanted) == effects["inventory"]["candidate_instruments"], "Different 2010 roster")
    orders, controls = state["orders"], state["changes"]
    require(orders.keys() <= wanted and controls.keys() <= wanted and
            (not check or orders.keys() == controls.keys() == wanted), "Order sources differ")
    for item, ref in orders.items():
        require(ref == document(sources, item, "made") and ref.get("sha256"), f"Different order at {item}")
    for item, feed in controls.items():
        require(feed["complete"] and feed == feed_for(sources, item), f"Order control differs at {item}")
    for item, captured in read(WELSH)["orders"].items():
        require(orders[item] == captured["original"] and controls[item] == captured["changes"],
                f"Bilingual order differs at {item}")
    return ({"year": 2010, "audit_date": DATE, "catalogue_sha256": digest(CATALOGUE),
             "acts": acts, "orders": orders}, {"as_of": DATE, "orders": controls},
            {"as_of": DATE, "acts": bilingual})


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ORDERS)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--diagnostic", action="store_true")
    args = parser.parse_args()
    state = capture(args.output, args.download, not args.diagnostic)
    print(len(state["orders"]), len(state["changes"]), Counter(k for _, k, _ in state["missing"]))
