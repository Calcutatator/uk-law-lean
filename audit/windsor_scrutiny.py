"""Capture the Assembly's inventories and the published instruments they name."""

import argparse
import csv
import json
import re
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from hashlib import sha256
from html import unescape
from html.parser import HTMLParser
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import quote, urljoin, urlsplit
from urllib.request import Request, urlopen
from xml.etree import ElementTree as ET

from .bulk import json_file
from .clml import plain
from .eu_cellar import CDM, ENDPOINT, request_batch
from .reul_audit import AS_OF
from .windsor_sources import WORK, XHTML, printed_celex, words

WORK = WORK / "scrutiny"
ASSEMBLY = "https://www.niassembly.gov.uk"
TRACKER = ASSEMBLY + "/assembly-business/brexit-and-beyond/eu-law-scrutiny-tracker/"
PUBLISHED = (ASSEMBLY + "/assembly-business/committees/2022-2027/windsor-framework-democratic-scrutiny-committee"
             "/eu-acts/published-eu-acts/")
CELLAR = "https://publications.europa.eu/resource/celex/"
ACT = re.compile(r"^(?:(?:Commission|Council) )?(?:(?:Delegated|Implementing) )?(?:Regulation|Directive|Decision)\b")
DETAIL_HEADINGS = re.compile(r"<(title|h1|h2)\b[^>]*>(.*?)</\1>", re.IGNORECASE | re.DOTALL)


class TableReader(HTMLParser):
    """Keep row cells and their links from each top-level table."""

    def __init__(self):
        super().__init__()
        self.tables = []
        self.depth = 0
        self.rows = None
        self.row = None
        self.cell = None

    def handle_starttag(self, tag, attrs):
        if tag == "table":
            self.depth += 1
            if self.depth == 1:
                self.rows = []
        if self.depth != 1:
            return
        if tag == "tr":
            self.row = []
        elif tag in {"td", "th"}:
            self.cell = {"text": [], "links": []}
        elif self.cell is not None and tag in {"br", "p", "li"}:
            self.cell["text"].append(" ")
        elif self.cell is not None and tag == "a" and (href := dict(attrs).get("href")):
            self.cell["links"].append(href)

    def handle_endtag(self, tag):
        if self.depth == 1:
            if tag in {"td", "th"} and self.cell is not None:
                self.cell["text"] = plain("".join(self.cell["text"]))
                self.row.append(self.cell)
                self.cell = None
            elif tag == "tr" and self.row:
                self.rows.append(self.row)
                self.row = None
            elif tag == "table":
                self.tables.append(self.rows)
        if tag == "table":
            self.depth -= 1

    def handle_data(self, data):
        if self.depth == 1 and self.cell is not None:
            self.cell["text"].append(data)


def inventory(data, source):
    parser = TableReader()
    parser.feed(data.decode("utf-8-sig"))
    headers = ("EU Act", "Current status") if source == PUBLISHED else ("Type", "EU Law or proposed EU law", "Status")
    [table] = [table for table in parser.tables if table and tuple(cell["text"] for cell in table[0]) == headers]
    rows = []
    for row in table[1:]:
        if len(row) != len(headers):
            raise ValueError(f"Unexpected table width at {source}: {row}")
        listing, status = row[-2:]
        title = listing["text"]
        celex = printed_celex(title) if ACT.match(title) else ""
        if not listing["links"] and not celex:
            raise ValueError(f"No link or recognised identifier for {title}")
        rows.append({"title": title, "kind": row[0]["text"] if source == TRACKER else "Published EU Act",
                     "celex": celex, "status": status["text"],
                     "links": [urljoin(source, href) for href in listing["links"]],
                     "status_links": [urljoin(source, href) for href in status["links"]]})
    return rows


def capture(work, name, url, *, xhtml=False, language="eng"):
    path = work / (name + ".html")
    saved = work / (name + ".json")
    if path.exists() and saved.exists():
        data = path.read_bytes()
        receipt = json.loads(saved.read_text(encoding="utf-8"))
        if (receipt["url"] != url or receipt["sha256"] != sha256(data).hexdigest()
                or receipt.get("accept_language", "eng") != language):
            raise ValueError(f"Source changed at {path}")
        receipt.setdefault("file", path.name)
        return data, receipt
    headers = {"User-Agent": "UK-Legislation-Lean-Audit/0.1"}
    if xhtml:
        headers |= {"Accept": "application/xhtml+xml", "Accept-Language": language}
    with urlopen(Request(url, headers=headers), timeout=28) as response:
        data = response.read()
        resolved = response.geturl()
    if xhtml:
        root = ET.fromstring(data)
        if root.tag != XHTML + "html":
            raise ValueError(f"No XHTML for {url}")
    path.write_bytes(data)
    receipt = {"url": url, "resolved": resolved, "sha256": sha256(data).hexdigest(), "bytes": len(data),
               "file": path.name}
    if language != "eng":
        receipt["accept_language"] = language
    json_file(saved, receipt)
    return data, receipt


def capture_indexes(work):
    sources = {}
    rows = {}
    for name, url in (("tracker", TRACKER), ("published", PUBLISHED)):
        data, sources[name] = capture(work, name, url)
        rows[name] = inventory(data, url)
    return rows, sources


def original_capture(work, celex):
    data, receipt = capture(work, celex, CELLAR + quote(celex, safe=""), xhtml=True)
    root = ET.fromstring(data)
    titles = [words(node) for node in root.iter(XHTML + "p") if node.get("class") in {"oj-doc-ti", "doc-ti"}]
    if not titles and not celex.startswith("0"):
        raise ValueError(f"No official title for {celex}")
    return root, receipt


def detail_identity(data):
    seen = []
    for _, markup in DETAIL_HEADINGS.findall(data.decode("utf-8-sig")):
        heading = plain(unescape(re.sub(r"<[^>]*>", "", markup)))
        if ACT.match(heading) and (identifier := printed_celex(heading)):
            seen.append(identifier)
    if not seen or any(identifier != seen[0] for identifier in seen):
        return ""
    return seen[0]


def edition_query(identifiers):
    values = " ".join(f'"{item}"^^xsd:string' for item in sorted(identifiers))
    return f"""PREFIX cdm: <{CDM}>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
SELECT DISTINCT ?base ?edition ?day WHERE {{
 VALUES ?base {{ {values} }}
 ?original cdm:resource_legal_id_celex ?base .
 ?consolidation cdm:act_consolidated_based_on_resource_legal ?original ;
     cdm:resource_legal_id_celex ?edition ; cdm:act_consolidated_date ?day .
 FILTER(?day <= "{AS_OF}"^^xsd:date)
}}
ORDER BY ?base ?day ?edition
"""


def published_editions(work, identifiers):
    query = edition_query(identifiers)
    queries = work / "editions.csv"
    if not queries.exists():
        queries.write_bytes(request_batch(query))
    data = queries.read_bytes()
    reader = csv.DictReader(data.decode("utf-8-sig").splitlines())
    if reader.fieldnames != ["base", "edition", "day"]:
        raise ValueError("Unexpected Office editions columns")
    latest = {}
    for row in reader:
        base, edition, day = row["base"], row["edition"], date.fromisoformat(row["day"])
        if base not in identifiers or edition != f"0{base[1:]}-{day:%Y%m%d}" or day > AS_OF:
            raise ValueError(f"Unexpected edition: {row}")
        if base not in latest or row["day"] > latest[base]["day"]:
            latest[base] = row
    return latest, {"endpoint": ENDPOINT, "query": query, "sha256": sha256(data).hexdigest()}


def collect_corrigenda(work, identifiers):
    values = " ".join(f'"{item}"^^xsd:string' for item in sorted(identifiers))
    query = f"""PREFIX cdm: <{CDM}>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
SELECT DISTINCT ?base ?correction ?published ?language WHERE {{
 VALUES ?base {{ {values} }}
 ?item cdm:resource_legal_id_celex ?base .
 ?corrected cdm:resource_legal_corrects_resource_legal ?item ; cdm:resource_legal_id_celex ?correction .
 OPTIONAL {{ ?corrected cdm:official-journal-act_date_publication ?published }}
 OPTIONAL {{ ?corrected cdm:resource_legal_uses_originally_language ?language }}
}} ORDER BY ?base ?correction ?language"""
    path = work / "corrigenda.csv"
    if not path.exists():
        path.write_bytes(request_batch(query))
    data = path.read_bytes()
    rows = list(csv.DictReader(data.decode("utf-8-sig").splitlines()))
    if any(row["base"] not in identifiers or not row["correction"] for row in rows):
        raise ValueError("Unrelated response to the corrigenda query")
    json_file(work / "corrigenda-query.json", {"endpoint": ENDPOINT, "query": query,
                                              "sha256": sha256(data).hexdigest(), "rows": len(rows)})
    english = {row["correction"] for row in rows if not row["language"] or row["language"].endswith("/ENG")}

    def correction(celex):
        root, receipt = original_capture(work, celex)
        wording = words(root.find(XHTML + "body"))
        timing = re.search(r"applica(?:tion|ble)|entry into force|transposition|shall apply", wording, re.IGNORECASE)
        return celex, [receipt, wording if timing else ""]

    with ThreadPoolExecutor(max_workers=4) as executor:
        manifest = dict(executor.map(correction, sorted(english)))
    json_file(work / "english-corrigenda.json", manifest)


def collect(work, rows):
    by_id = {}
    for row in (*rows["published"], *rows["tracker"]):
        identifier = row["celex"]
        if identifier:
            by_id.setdefault(identifier, []).extend(row["links"])
    print(f"{len(by_id)} named published acts", flush=True)

    def collect_original(celex):
        _, receipt = original_capture(work, celex)
        return celex, receipt

    def collect_edition(celex):
        try:
            return collect_original(celex)
        except (HTTPError, URLError, TimeoutError) as error:
            return celex, {"url": CELLAR + quote(celex, safe=""), "error": str(error)}

    with ThreadPoolExecutor(max_workers=4) as executor:
        originals = dict(executor.map(collect_original, sorted(by_id)))
        editions, query = published_editions(work, set(by_id) | {"32023R1115"})
        found = dict(executor.map(collect_edition, (row["edition"] for row in editions.values())))
    for row in editions.values():
        row["capture"] = found[row["edition"]]
    details = {}
    unavailable = {}
    for celex, links in by_id.items():
        failures = []
        for url in dict.fromkeys(links):
            if urlsplit(url).netloc != urlsplit(ASSEMBLY).netloc:
                continue
            name = "assembly-" + celex + "-" + sha256(url.encode()).hexdigest()[:10]
            try:
                data, receipt = capture(work, name, url)
                if (identity := detail_identity(data)) != celex:
                    failures.append({**receipt, "reason": "detailIdentityMismatch", "found_celex": identity})
                    continue
                details[celex] = receipt
            except (HTTPError, URLError, TimeoutError) as error:
                failures.append({"url": url, "error": str(error)})
                continue
            finally:
                time.sleep(0.18)
            break
        if failures:
            unavailable[celex] = failures
    return {"originals": originals, "details": details, "editions": editions, "edition_query": query,
            "unavailable_detail_links": unavailable}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--work", type=Path, default=WORK)
    args = parser.parse_args()
    args.work.mkdir(parents=True, exist_ok=True)
    rows, sources = capture_indexes(args.work)
    json_file(args.work / "indexes.json", {"sources": sources, "rows": rows})
    for name, table in rows.items():
        print(f"{name}: {len(table)} rows, {sum(bool(r['celex']) for r in table)} numbered instrument rows", flush=True)
    if args.collect:
        captures = collect(args.work, rows)
        collect_corrigenda(args.work, set(captures["originals"]))
        json_file(args.work / "captures.json", captures)
        for name in ("originals", "details"):
            print(f"{len(captures[name])} {name} captured", flush=True)
        editions = captures["editions"].values()
        print(f"{sum('sha256' in row['capture'] for row in editions)} of {len(editions)} consolidations captured",
              flush=True)


if __name__ == "__main__":
    main()
