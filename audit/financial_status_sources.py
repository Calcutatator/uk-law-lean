"""Capture official texts and changes feeds for financial schedule entries."""

import argparse
import gzip
import json
from pathlib import Path
from urllib.error import HTTPError, URLError
from xml.etree import ElementTree as ET

from .bulk import json_file
from .collect_effects import collect_feed
from .reul_audit import AS_OF, RESULT
from .sources import CACHE, OfficialSources

CROSSWALK = RESULT / "financial-revocation/named-schedule-crosswalk.jsonl.gz"
RECEIPTS = CACHE / "financial-status"


def schedule_entries(crosswalk=CROSSWALK):
    with gzip.open(crosswalk, "rt", encoding="utf-8") as source:
        return list(map(json.loads, source))


def capture_document(sources, item, edition):
    try:
        capture = sources.document(item, edition)
    except (HTTPError, URLError, TimeoutError, ValueError, ET.ParseError) as exc:
        return {"edition": edition, "error": f"{type(exc).__name__}: {exc}"}
    return {"edition": edition, "url": capture.url, "sha256": capture.digest}


def source_receipt(sources, item):
    feed = collect_feed(sources, f"/changes/affected/{item}/data.feed", atom_and_effect_identity=True)
    edition = capture_document(sources, item, str(AS_OF))
    texts = [edition]
    if "url" not in edition:
        texts.append(capture_document(sources, item, "adopted" if item.startswith("eur/") else "made"))
    return {"item": item, "texts": texts, "effects": feed}


def receipt_file(directory, item):
    return directory / (item.replace("/", "-") + ".json")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=RECEIPTS)
    parser.add_argument("--crosswalk", type=Path, default=CROSSWALK)
    parser.add_argument("--include-appointed", action="store_true")
    parser.add_argument("--retry-incomplete", action="store_true")
    parser.add_argument("--item", action="append", default=[])
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    sources = OfficialSources(CACHE / "official", timeout=20)
    entries = schedule_entries(args.crosswalk)
    items = sorted({row["item"] for row in entries if args.include_appointed
                    or row["appointment_class"] == "no_appointment_in_reviewed_orders"})
    if args.item:
        unknown = set(args.item) - set(items)
        if unknown:
            parser.error(f"Identifiers outside the requested Schedule 1 cohort: {sorted(unknown)}")
        items = sorted(set(args.item))
    for pos, item in enumerate(items, 1):
        output = receipt_file(args.out, item)
        if output.exists():
            earlier = json.loads(output.read_bytes())
            complete = earlier["effects"]["complete"] and any(
                text["edition"] == str(AS_OF) and "sha256" in text for text in earlier["texts"]
            )
            if not args.retry_incomplete or complete:
                continue
        receipt = source_receipt(sources, item)
        temp = output.with_suffix(".tmp")
        json_file(temp, receipt)
        temp.replace(output)
        print(f"{pos}/{len(items)} {item} "
              f"{receipt['effects']['unique_entries']} effects, "
              f"edition {next((t['edition'] for t in receipt['texts'] if 'sha256' in t), 'unavailable')}",
              flush=True)


if __name__ == "__main__":
    main()
