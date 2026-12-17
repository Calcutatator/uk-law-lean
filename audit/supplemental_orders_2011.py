"""Capture appointment orders absent from the older primary collector for 2011."""

from .annual_timing_2011 import ROOT, WELSH, read
from .primary_cohort_sources import WORK, document, feed_for, manifest_write
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .reviewed_timing_2013 import effect_inventory
from .sources import CACHE, OfficialSources


def additional(sources):
    acts = read(ROOT / "primary-timing/coverage.json")["acts"]
    ordinary = read(ROOT / "primary-sources.json")["acts"]
    measures = read(WELSH / "sources.json")["measures"]
    require(ordinary.keys() | measures.keys() == acts.keys(), "Check primary roster")
    existing = effect_inventory(sources, ordinary)
    complete = effect_inventory(sources, acts)
    church = {a for a in complete["other_cited_authorities"] if a.startswith("ukci/")}
    return sorted((set(complete["candidate_instruments"]) - set(existing["candidate_instruments"])) | church)


def collect(directory=WORK / "2011" / "supplement"):
    directory.mkdir(exist_ok=True, parents=True)
    order_list = additional(OfficialSources(CACHE / "official", offline=True))
    sources = OfficialSources(CACHE / "official")
    for mode in ("original", "changes"):
        path = directory / f"{mode}.json"
        data = read(path) if path.exists() else {"as_of": str(AS_OF), "orders": {}}
        require(data["as_of"] == str(AS_OF) and data["orders"].keys() <= set(order_list), "Check supplement")
        for i, item in enumerate(order_list, 1):
            if data["orders"].get(item, {}).get("sha256" if mode == "original" else "complete"):
                continue
            entry = document(sources, item, "made") if mode == "original" else feed_for(sources, item)
            data["orders"][item] = entry
            manifest_write(path, data)
            msg = entry.get("error", "") or mode
            print(f"{i}/{len(order_list)} {item} {msg}", flush=True)
            require(not entry.get("access_blocked") and not msg.startswith(("HTTP Error 403", "HTTP Error 429")),
                    f"The publisher declined access to {item}")


if __name__ == "__main__":
    collect()
