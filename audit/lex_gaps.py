"""Recover the six missing Lex archive years through the documented public search API."""

import argparse
import gzip
import json
import time
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

from .bulk import json_file
from .bulk_inputs import digest
from .sources import CACHE

YEARS = (1996, 2000, 2001, 2002, 2003, 2004)
ENDPOINT = "https://lex.lab.i.ai.gov.uk/legislation/section/search"
PAGE_SIZE = 1000


def recover(directory: Path) -> None:
    directory.mkdir(parents=True, exist_ok=True)
    stats = {}
    manifest_path = directory / "manifest.json"
    if manifest_path.exists():
        stats.update(json.loads(manifest_path.read_text(encoding="utf-8"))["years"])
    for year in YEARS:
        path = directory / f"{year}.jsonl.gz"
        previous = stats.get(str(year), {})
        if path.is_file() and previous.get("sha256") == digest(path):
            continue
        temp = directory / f"{year}.incomplete"
        offset = 0
        pages = 0
        inconsistent_years = 0
        seen: set[tuple[str, str, str]] = set()
        with gzip.open(temp, "wt", encoding="utf-8") as output:
            while True:
                body = {"query": "", "year_from": year, "year_to": year,
                        "offset": offset, "size": PAGE_SIZE, "include_text": True}
                request = Request(ENDPOINT, json.dumps(body).encode(), {"Content-Type": "application/json"})
                for retry in range(4):
                    started = time.monotonic()
                    try:
                        with urlopen(request, timeout=60) as response:
                            rows = json.load(response)
                    except (HTTPError, URLError, TimeoutError) as error:
                        if retry == 3 or (isinstance(error, HTTPError) and error.code not in {429, 500, 502, 503, 504}):
                            raise
                        delay = error.headers.get("Retry-After") if isinstance(error, HTTPError) else None
                        time.sleep(max(2 ** (retry + 1), int(delay) if delay and delay.isdigit() else 0))
                    else:
                        # The published service rate is 60 requests per minute and 1,000 per hour.
                        time.sleep(max(0.0, 1.6 - (time.monotonic() - started)))
                        break
                if not isinstance(rows, list) or len(rows) > PAGE_SIZE:
                    raise ValueError(f"Unexpected Lex search response for {year} at offset {offset}")
                pages += 1
                prior = len(seen)
                for row in rows:
                    if row.get("legislation_year") != year:
                        inconsistent_years += 1
                    key = (row["id"], row.get("uri") or "", row.get("text") or "")
                    seen.add(key)
                    output.write(json.dumps(row, ensure_ascii=False) + "\n")
                if rows and prior == len(seen):
                    raise ValueError(f"Lex search repeated the entire page for {year} at offset {offset}")
                offset += len(rows)
                if len(rows) < PAGE_SIZE:
                    break
        temp.replace(path)
        stats[str(year)] = {"records": offset, "distinct_uri_text_pairs": len(seen),
                            "pages": pages, "inconsistent_year_rows": inconsistent_years, "sha256": digest(path)}
        json_file(manifest_path, {"endpoint": ENDPOINT, "page_size": PAGE_SIZE, "years": stats})
        print(f"{year} · {offset:,} Lex API rows over {pages} pages", flush=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=CACHE / "lex-gap-years-2026-12-10")
    recover(parser.parse_args().output)


if __name__ == "__main__":
    main()
