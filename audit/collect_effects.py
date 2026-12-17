"""Capture public legislation.gov.uk changes feeds and record page coverage."""

import argparse
import json
import re
from datetime import datetime
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urljoin, urlsplit, urlunsplit
from xml.etree import ElementTree as ET

from .sources import ATOM, CACHE, META, OPEN_SEARCH, TNA, OfficialSources

ITEM = re.compile(r"[a-z]+/(?:[A-Za-z0-9._%&-]+/){1,2}[0-9]+")
EFFECT_FEED = re.compile(r"/changes(?:/(?:affected|affecting)/[^?#]+){1,2}/data\.feed")


def collection_paths(affected: list[str], affecting: list[str]) -> list[str]:
    paths = []
    for role, items in (("affected", affected), ("affecting", affecting)):
        for item in items:
            if not ITEM.fullmatch(item):
                raise ValueError(f"Unsupported legislation identifier {item!r}")
            paths.append(f"/changes/{role}/{item}/data.feed")
    return list(dict.fromkeys(paths))


def next_page(url: str, href: str, path: str) -> str:
    resolved = urlsplit(urljoin(url, href))
    if (resolved.scheme not in {"http", "https"} or resolved.netloc != "www.legislation.gov.uk"
            or resolved.path != path or resolved.fragment):
        raise ValueError(f"Next page is outside its feed: {href!r}")
    return urlunsplit(("https", resolved.netloc, resolved.path, resolved.query, ""))


def read_page(sources: OfficialSources, url: str):
    for attempt in range(2):
        try:
            return sources.read(url)
        except HTTPError as exc:
            if attempt or not 500 <= exc.code <= 504:
                raise
        except (TimeoutError, ConnectionResetError):
            if attempt:
                raise
    raise AssertionError("Page read exhausted without returning or raising")


def effects_in_entry(entry):
    return entry.findall(f"./{ATOM}content/{META}Effect")


def collect_feed(sources: OfficialSources, path: str, page_size: int = 100, *, effect_uri_identity: bool = False,
                 atom_and_effect_identity: bool = False) -> dict:
    if not EFFECT_FEED.fullmatch(path):
        raise ValueError(f"Unsupported effects feed {path!r}")
    if not 1 <= page_size <= 500:
        raise ValueError("Effects page size must be between 1 and 500")
    url = f"{TNA}{path}?results-count={page_size}"
    pages = []
    seen_urls: set[str] = set()
    seen_entries: set[str | tuple[str, str]] = set()
    total = None
    error = ""
    blocked = False
    while url:
        try:
            if url in seen_urls:
                raise ValueError("Repeated pagination URL")
            seen_urls.add(url)
            capture = read_page(sources, url)
            root = capture.root
            if root.tag != ATOM + "feed":
                raise ValueError("Expected an Atom feed")
            entries = root.findall(ATOM + "entry")
            page_total = int(root.findtext(OPEN_SEARCH + "totalResults", "-1"))
            start = int(root.findtext(OPEN_SEARCH + "startIndex", "-1"))
            position_matches = start == len(seen_entries) + 1 or start == page_total == 0
            if page_total < 0 or not position_matches or (total is not None and total != page_total):
                raise ValueError("Feed total or page position changed during pagination")
            keys = [entry.findtext(ATOM + "id", "") for entry in entries]
            if "" in keys:
                raise ValueError("Missing or repeated Atom entry identifier")
            if effect_uri_identity or atom_and_effect_identity:
                # The publisher can reuse an Atom ID for different effect URIs.
                # Check that each entry supplies one distinct effect identifier.
                effect_keys = []
                for entry in entries:
                    records = effects_in_entry(entry)
                    uri = records[0].get("URI", "") if len(records) == 1 else ""
                    parsed = urlsplit(uri)
                    if (parsed.scheme not in {"http", "https"} or parsed.netloc != "www.legislation.gov.uk"
                            or not parsed.path.startswith("/id/effect/")):
                        raise ValueError("Expected one official effect URI per Atom entry")
                    effect_keys.append(parsed.path)
                keys = list(zip(keys, effect_keys, strict=True)) if atom_and_effect_identity else effect_keys
            if len(set(keys)) != len(keys) or seen_entries.intersection(keys):
                if atom_and_effect_identity:
                    raise ValueError("Repeated Atom identifier and official effect URI pair")
                if effect_uri_identity:
                    raise ValueError("Repeated official effect URI")
                raise ValueError("Missing or repeated Atom entry identifier")
            if len(seen_entries) + len(entries) > page_total:
                raise ValueError("More entries than the reported total")
            total = page_total
            seen_entries.update(keys)
            pages.append({"url": url, "sha256": capture.digest, "start": start, "entries": len(keys),
                          "updated": root.findtext(ATOM + "updated", ""),
                          "effect_entries": sum(len(effects_in_entry(e)) for e in entries)})
            link = root.find(f"{ATOM}link[@rel='next']")
            url = next_page(url, link.attrib["href"], path) if link is not None else ""
            if url and (not keys or len(seen_entries) == total):
                raise ValueError("Unexpected next page after the declared total")
        except (OSError, ValueError, ET.ParseError) as exc:
            blocked = isinstance(exc, HTTPError) and exc.code in (403, 429)
            error = f"{type(exc).__name__}: {exc}"
            break
    complete = total == len(seen_entries) and not error
    if not complete and not error:
        error = "Pagination ended before the reported total"
    result = {"path": path, "total_reported": total, "unique_entries": len(seen_entries),
              "complete": complete, "access_blocked": blocked, "error": error, "pages": pages}
    if atom_and_effect_identity:
        result["entry_identity"] = "atom_id_and_official_effect_uri"
    elif effect_uri_identity:
        result["entry_identity"] = "official_effect_uri"
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--affected", action="append", default=[])
    parser.add_argument("--affecting", action="append", default=[])
    parser.add_argument("--cache", type=Path, default=CACHE / "official")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--page-size", type=int, default=100)
    parser.add_argument("--offline", action="store_true")
    args = parser.parse_args()
    paths = collection_paths(args.affected, args.affecting)
    if not paths:
        parser.error("At least one --affected or --affecting identifier is required")
    src = OfficialSources(args.cache, offline=args.offline)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    record = {"recorded_at": datetime.now().astimezone().isoformat(), "feeds": []}
    for path in paths:
        result = collect_feed(src, path, args.page_size)
        record["feeds"].append(result)
        temp = args.output.with_suffix(".tmp")
        temp.write_text(json.dumps(record, indent=2) + "\n", encoding="utf-8")
        temp.replace(args.output)
        print(f"{path}: {result['unique_entries']}/{result['total_reported']} "
              f"{'complete' if result['complete'] else result['error']}", flush=True)
        if result["access_blocked"]:
            break


if __name__ == "__main__":
    main()
