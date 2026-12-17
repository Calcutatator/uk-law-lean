"""Capture Acts, editions and effect feeds for a primary legislation year."""

import argparse
import json
import re
from pathlib import Path
from xml.etree import ElementTree as ET

from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .primary_commencement import AS_OF, MAKER, ORDERS
from .sources import ATOM, CACHE, OfficialSources, identifier, xml_url

CATALOGUE = Path("results/2026-12-11/published-inventory/registrations.jsonl")
WORK = CACHE / "primary-cohorts"
SECONDARY = re.compile(r"(?:uksi|wsi|ssi|nisr|ukmd)/20[0-9]{2}/[0-9]+")


def catalogue(year):
    with CATALOGUE.open(encoding="utf-8") as file:
        rows = [row for row in map(json.loads, file) if row["year"] == year and row["series"] in MAKER]
    if not rows or len({row["act"] for row in rows}) != len(rows):
        raise ValueError(f"No unique primary catalogue for {year}")
    return sorted(rows, key=lambda row: (row["series"], int(row["act"].rsplit("/", 1)[-1])))


def document(sources, item, version):
    url = xml_url(item, version)
    try:
        capture = sources.document(item, version)
    except (OSError, ValueError, ET.ParseError) as error:
        return {"url": url, "error": str(error)}
    return {"url": capture.url, "sha256": capture.digest}


def collect_original(sources, act):
    result = document(sources, act, "enacted")
    if result.get("error", "").startswith("HTTP Error 404") and act.startswith("ukcm/"):
        return document(sources, act, "made")
    return result


def feed_for(sources, act):
    path = f"/changes/affected/{act}/data.feed"
    first = collect_feed(sources, path, atom_and_effect_identity=True)
    if first["complete"] or first["access_blocked"]:
        return first
    delivery_failure = first["error"].startswith((
        "TimeoutError:", "ConnectionResetError:", "HTTPError: HTTP Error 5",
    ))
    # Smaller pages can return the same complete effects set when a
    # large page times out. Both attempts enforce the reported total.
    if delivery_failure:
        fallback = collect_feed(sources, path, 50, atom_and_effect_identity=True)
    else:
        fallback = collect_feed(sources, path)
    if fallback["complete"] or fallback["access_blocked"] or fallback["unique_entries"] > first["unique_entries"]:
        return fallback
    return first


def manifest_write(path, data):
    temporary = path.with_suffix(".tmp")
    json_file(temporary, data)
    temporary.replace(path)


def appointment_items(sources, manifest):
    items = set()
    for record in manifest["acts"].values():
        for page in record.get("effects", {}).get("pages", []):
            source = sources.read(page["url"])
            if source.digest != page["sha256"]:
                raise ValueError(f"Effects page differs from its capture: {source.url}")
            for entry in source.root.findall(ATOM + "entry"):
                for effect in effects_in_entry(entry):
                    if effect.get("Type", "").casefold() == "coming into force":
                        order = identifier(effect.get("AffectingURI", ""))
                        if SECONDARY.fullmatch(order or ""):
                            items.add(order)
    return items


def collect_order_changes(work):
    manifest = json.loads((work / "sources.json").read_bytes())
    if not all(row.get("effects", {}).get("complete") for row in manifest["acts"].values()):
        raise ValueError("The parent Acts' changes feeds are still incomplete")
    sources = OfficialSources(CACHE / "official")
    items = appointment_items(sources, manifest)
    for row in json.loads(ORDERS.read_bytes())["orders"]:
        if row.get("parent") in manifest["acts"] and row.get("order_xml"):
            items.add(row["item"])
        if row["item"] in items and row.get("replacement"):
            items.add(row["replacement"])
    path = work / "order-changes.json"
    state = json.loads(path.read_bytes()) if path.exists() else {"as_of": str(AS_OF), "orders": {}}
    for number, item in enumerate(sorted(items), 1):
        if state["orders"].get(item, {}).get("complete"):
            continue
        results = feed_for(sources, item)
        state["orders"][item] = results
        manifest_write(path, state)
        detail = f"{results['unique_entries']}/{results['total_reported']} effects" if results["complete"] else results["error"]
        print(f"{number}/{len(items)} {item}: {detail}", flush=True)
        if results.get("access_blocked"):
            raise RuntimeError(f"The publisher declined access to {item}: {detail}")


def collect_welsh_editions(year, work):
    work.mkdir(parents=True, exist_ok=True)
    sources = OfficialSources(CACHE / "official")
    path = work / "welsh-editions.json"
    state = json.loads(path.read_bytes()) if path.exists() else {"as_of": str(AS_OF), "acts": {}}
    for row in catalogue(year):
        if row["series"] not in {"anaw", "asc"}:
            continue
        act = row["act"]
        versions = state["acts"].setdefault(act, {})
        for key, version in (("original", "enacted/welsh"), ("dated", f"{AS_OF}/welsh")):
            if versions.get(key, {}).get("sha256"):
                continue
            captured = document(sources, act, version)
            versions[key] = captured
            manifest_write(path, state)
            detail = captured.get("error", "captured " + key)
            print(f"{act}: {detail}", flush=True)
            if detail.startswith(("HTTP Error 403", "HTTP Error 429")):
                raise RuntimeError(f"The publisher declined access to {act}: {detail}")


def collect_year(year, work, stages):
    rows = catalogue(year)
    work.mkdir(parents=True, exist_ok=True)
    sources = OfficialSources(CACHE / "official")
    path = work / "sources.json"
    catalogue_hash = digest(CATALOGUE)
    roster = {row["act"]: {"title": row["title"], "source": row["source_url"],
                           "catalogue_page_sha256": row["source_sha256"]} for row in rows}
    manifest = json.loads(path.read_text(encoding="utf-8")) if path.is_file() else {
        "year": year, "audit_date": AS_OF.isoformat(), "catalogue_sha256": catalogue_hash,
        "acts": {}, "orders": {},
    }
    recorded = manifest["acts"]
    if (manifest["year"] != year or manifest["audit_date"] != str(AS_OF)
            or manifest["catalogue_sha256"] != catalogue_hash or not recorded.keys() <= roster.keys()
            or any(any(recorded[act].get(k) != v for k, v in roster[act].items()) for act in recorded)):
        raise ValueError("The catalogue differs from the capture manifest")
    manifest["acts"] = {act: recorded.get(act, identity) for act, identity in roster.items()}
    manifest_write(path, manifest)
    for stage in stages:
        if stage == "orders":
            for order in sorted(appointment_items(sources, manifest)):
                if manifest["orders"].get(order, {}).get("sha256"):
                    continue
                result = document(sources, order, "made")
                manifest["orders"][order] = result
                manifest_write(path, manifest)
                print(f"{order}: {'original order' if 'sha256' in result else result['error']}", flush=True)
            continue
        for number, (act, record) in enumerate(manifest["acts"].items(), 1):
            cached = record.get(stage, {})
            if cached.get("complete" if stage == "effects" else "sha256"):
                continue
            if stage == "effects":
                result = feed_for(sources, act)
                state = (f"{result['unique_entries']}/{result['total_reported']} effects" if result["complete"]
                         else result["error"])
            else:
                result = (collect_original(sources, act) if stage == "original"
                          else document(sources, act, AS_OF.isoformat()))
                state = stage if "sha256" in result else result["error"]
            record[stage] = result
            manifest_write(path, manifest)
            print(f"{number}/{len(rows)} {act}: {state}", flush=True)
            if result.get("access_blocked") or state.startswith(("HTTP Error 403", "HTTP Error 429")):
                raise RuntimeError(f"The publisher declined access to {act}: {state}")
    return manifest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--year", type=int, default=2025)
    parser.add_argument("--stage", choices=("original", "effects", "dated", "orders", "order-changes", "welsh"), action="append")
    args = parser.parse_args()
    stages = args.stage or ("original", "effects", "dated", "orders")
    work = WORK / str(args.year)
    main_stages = [stage for stage in stages if stage not in {"order-changes", "welsh"}]
    if main_stages:
        collect_year(args.year, work, main_stages)
    if "order-changes" in stages:
        collect_order_changes(work)
    if "welsh" in stages:
        collect_welsh_editions(args.year, work)


if __name__ == "__main__":
    main()
