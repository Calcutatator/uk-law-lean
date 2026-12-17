"""Inventory the wider cohort of registered orders with commencement titles."""

import argparse
import json
import re

from .bulk import json_file
from .bulk_inputs import digest
from .gap_recovery import OUT
from .published_inventory import AS_OF, OUTPUT as CATALOGUE
from .recovered_appointments import OUTPUT
from .sources import CACHE, OfficialSources

NAME = re.compile(r"\(Commencement\b", re.I)


def build(baseline: dict | None = None) -> dict:
    catalogue = CATALOGUE / "registrations.jsonl"
    captures = OUT / "sources.json"
    appointments = OUTPUT / "appointments.json"
    stages = json.loads(appointments.read_bytes())
    reviewed = {o["item"]: {"kind": "recovered_order" if o["in_recovery_cohort"] else "related_order",
                            "appointment_readings": len(o["appointments"])} for o in stages["orders"]}
    reviewed["uksi/2026/1128"] = {"kind": "leasehold_order", "appointment_readings": None}
    recovered = {r["act"]: r["assets"] for r in json.loads(captures.read_bytes())["items"]}
    source = OfficialSources(CACHE / "official", offline=True)
    recorded = {r["item"]: r["official_original_xml"] for r in baseline["items"]} if baseline else None
    rows = []
    for line in catalogue.open(encoding="utf-8"):
        item = json.loads(line)
        if item["catalogue"] != "secondary" or not NAME.search(item["title"]):
            continue
        act = item["act"]
        official = None
        if recorded is None or recorded.get(act) is not None:
            try:
                capture = source.document(act, "made")
            except FileNotFoundError:
                pass
            else:
                official = {"url": capture.url, "sha256": capture.digest}
        rows.append({"item": act, "title": item["title"], "catalogue_url": item["source_url"],
                     "screened_text_records": item["screened"]["rows"],
                     "screened_provision_records": item["screened"]["provision_rows"],
                     "screened_sources": item["screened"]["sources"],
                     "recovered_sources": recovered.get(act, []), "official_original_xml": official,
                     "appointment_model": reviewed.get(act)})
    rows.sort(key=lambda r: r["item"])
    if len({r["item"] for r in rows}) != len(rows):
        raise ValueError("Duplicate registration in the commencement title cohort")
    totals = {"title_matches": len(rows),
              "with_screened_text": sum(r["screened_text_records"] > 0 for r in rows),
              "with_screened_provision_text": sum(r["screened_provision_records"] > 0 for r in rows),
              "with_recovered_source": sum(bool(r["recovered_sources"]) for r in rows),
              "with_cached_official_original_xml": sum(r["official_original_xml"] is not None for r in rows),
              "with_appointment_model": sum(r["appointment_model"] is not None for r in rows)}
    return {"as_of": AS_OF.isoformat(), "catalogue_sha256": digest(catalogue),
            "recovered_sources_sha256": digest(captures), "appointments_sha256": digest(appointments),
            "title_pattern": NAME.pattern, "totals": totals, "items": rows}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="record the current cache coverage")
    args = parser.parse_args()
    target = OUTPUT / "candidate-inventory.json"
    baseline = None if args.write else json.loads(target.read_bytes())
    result = build(baseline)
    if args.write:
        json_file(target, result)
    elif baseline != result:
        raise ValueError("The archived source inventory differs from the checked cohort")
    print(json.dumps(result["totals"], indent=2))


if __name__ == "__main__":
    main()
