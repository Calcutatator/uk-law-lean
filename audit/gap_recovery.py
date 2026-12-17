"""Recover text for official catalogue entries absent from the December corpus."""

import argparse
import csv
import fcntl
import json
import re
import subprocess
import time
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import NamedTemporaryFile
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import HTTPRedirectHandler, Request, build_opener
from xml.etree import ElementTree as ET

from .bulk import json_file
from .bulk_inputs import DOMESTIC, digest
from .clml import plain, read_document
from .clml_bulk import WHOLE_SCOPES, document_record
from .instrument_dates import title_key
from .local_act_prints import download_pdf, inspect_pdf
from .primary_scope import PRIMARY
from .published_inventory import AS_OF, OUTPUT, REPLAY
from .sources import ATOM, CACHE, META, TNA, OfficialSources

MIRROR = "openlegislation.uk"
FILES = "files.openlegislation.uk"
OFFICIAL = "www.legislation.gov.uk"
WORK = REPLAY / "gap-mirror"
DIRECT_CONTROLS = ("uksi/2026/264", "wsi/2026/86", "wsi/2026/78", "uksi/2026/91")
MISSING = OUTPUT / "without-screened-text.csv"
OUT = OUTPUT / "recovered-text"


def at_host(url: str, host: str) -> bool:
    parts = urlsplit(url)
    return parts.scheme == "https" and parts.netloc == host and not (parts.query or parts.fragment)


def printed_copies(act: str, copies: list[dict]) -> list[dict]:
    """Return the main original prints with matching source and mirror paths."""
    primary = [row for row in copies if row.get("main") is True]
    selected = primary or copies
    pattern = rf"/{re.escape(act)}/pdfs/[0-9A-Za-z_\-]+\.pdf"
    for row in selected:
        source, url = row["source_url"], row["url"]
        path = urlsplit(source).path
        if (not at_host(source, OFFICIAL) or not at_host(url, FILES)
                or path != urlsplit(url).path or not re.fullmatch(pattern, path)):
            raise ValueError(f"Mirror print identity differs for {act}: {url!r}, {source!r}")
    if len({row["url"] for row in selected}) != len(selected):
        raise ValueError(f"Duplicate mirror print for {act}")
    return selected


class SameHostRedirect(HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        if not at_host(newurl, urlsplit(req.full_url).netloc):
            raise ValueError(f"Unexpected redirect target for {req.full_url}")
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def mirror_capture(url: str, work: Path, download: bool = False) -> Path:
    host = urlsplit(url).netloc
    suffix = Path(urlsplit(url).path).suffix
    if host not in {MIRROR, FILES} or not at_host(url, host) or suffix not in {".json", ".md", ".pdf"}:
        raise ValueError(f"Unsupported mirror URL {url!r}")
    path = work / "items" / (sha256(url.encode()).hexdigest() + suffix)
    if path.is_file() or not download:
        return path
    path.parent.mkdir(parents=True, exist_ok=True)
    opener = build_opener(SameHostRedirect)
    for attempt in range(2):
        try:
            with (work / "request-clock").open("a+", encoding="utf-8") as clock:
                fcntl.flock(clock.fileno(), fcntl.LOCK_EX)
                if path.is_file():
                    return path
                clock.seek(0)
                time.sleep(max(0.0, 1.15 - (time.time() - float(clock.read() or 0))))
                clock.seek(0)
                clock.truncate()
                clock.write(str(time.time()))
                clock.flush()
                request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
                with opener.open(request, timeout=16) as response:
                    data = response.read()
            if suffix == ".pdf" and not data.startswith(b"%PDF-"):
                raise ValueError(f"No PDF data at {url}")
            if suffix == ".json" and not isinstance(json.loads(data), dict):
                raise ValueError(f"No JSON object at {url}")
            with NamedTemporaryFile(dir=path.parent, delete=False) as temp:
                temp.write(data)
            Path(temp.name).replace(path)
            return path
        except (URLError, TimeoutError) as error:
            if attempt or isinstance(error, HTTPError) and error.code not in {500, 502, 503, 504}:
                raise
            time.sleep(2)
    raise AssertionError("Expected a captured file or an error")


def mirror_index(work: Path, wanted: set[str]) -> tuple[dict, dict]:
    found = {}
    sources = {}
    series_index = json.loads((work.parent / "open-browse.json").read_bytes())["jurisdictions"]
    links = {item["type"]: item["url"] for region in series_index for item in region["types"]}
    for series, year in sorted({tuple(act.split("/")[:2]) for act in wanted}):
        url = f"{links[series]}/{year}.json"
        file = work / f"{series}-{year}.json"
        source = json.loads(file.read_bytes())
        rows = source["legislation"]
        if (source["json_url"] != url or source["type"] != series or source["year"] != year
                or source["count"] != len(rows) or len({row["id"] for row in rows}) != len(rows)):
            raise ValueError(f"Inconsistent mirror listing at {url}")
        sources[url] = digest(file)
        for row in rows:
            if row["id"] in wanted:
                if not row["id"].startswith(f"{series}/{year}/") or row["type"] != series or row["id"] in found:
                    raise ValueError(f"Unexpected mirror registration at {url}")
                found[row["id"]] = row
    return found, sources


def mirror_metadata(act: str, index: dict, path: Path) -> dict:
    metadata = json.loads(path.read_bytes())
    source = metadata["provenance"]["source_url"]
    series, year, number = act.split("/")
    if ((metadata["id"], metadata["type"], metadata["year"], metadata["number"]) != (act, series, year, number)
            or metadata["json_url"] != index["json_url"] or metadata["url"] != index["url"]
            or not at_host(source, OFFICIAL) or urlsplit(source).path != f"/{act}"
            or type(metadata["has_text"]) is not bool):
        raise ValueError(f"Mirror text identity differs for {act}")
    return metadata


def mirror_assets(act: str, index: dict, work: Path, download: bool) -> tuple[dict, list[dict]]:
    url = index["json_url"]
    file = mirror_capture(url, work, download)
    meta = mirror_metadata(act, index, file)
    receipt = {"url": url, "sha256": digest(file), "as_reported": meta["provenance"],
               "date": meta["date"], "version": meta["version"], "revised": meta["revised"],
               "unapplied_effects": meta["unapplied_effects"], "has_text": meta["has_text"]}
    if meta["has_text"]:
        md_url = meta["url"] + ".md"
        text = mirror_capture(md_url, work, download).read_text(encoding="utf-8")
        if (not text.startswith(f"# {meta['title']}\n")
                or f"\nSource: {meta['provenance']['source_url']} (the official version)\n" not in text
                or not re.search(r"^## (?:\[?\d|Part |Schedule )", text, re.M)):
            raise ValueError(f"Mirror transcription lacks verified title, source or a numbered division for {act}")
        return receipt, [{"kind": "mirror_markdown", "url": md_url, "sha256": sha256(text.encode()).hexdigest(),
                          "text_characters": sum(char.isalnum() for char in text)}]
    assets = []
    for copy in printed_copies(act, meta["pdfs"]):
        pdf = mirror_capture(copy["url"], work, download)
        assets.append(pdf_receipt(act, meta["title"], pdf, copy["url"], copy["source_url"], copy["language"],
                                  "mirror", copy.get("size")))
    return receipt, assets


def print_identity(act: str, title: str, first_page: str) -> str:
    _, year, number = act.split("/")
    number_printed = re.search(rf"\b{year}\s+(?:No\.?|Rhif)\s*{number}\b", first_page, re.I)
    title_printed = bool(title_key(title)) and title_key(title) in title_key(first_page)
    return "title_and_number_match" if title_printed and number_printed else "unverified"


def pdf_receipt(act: str, title: str, path: Path, url: str, source_url: str, language: str | None,
                origin: str, reported_size: int | None = None) -> dict:
    actual_size = path.stat().st_size
    pages, chars = inspect_pdf(path)
    first_page = (subprocess.check_output(["pdftotext", "-f", "1", "-l", "1", "-layout", str(path), "-"], text=True)
                  if chars else "")
    return {"kind": f"{origin}_pdf_{'text' if chars else 'scan'}", "url": url, "sha256": digest(path),
            "source_url": source_url, "language": language, "bytes": actual_size,
            "mirror_reported_bytes": reported_size, "pages": pages, "text_characters": chars,
            "first_page_identity": print_identity(act, title, first_page)}


def official_print_path(act: str, url: str, work: Path = WORK) -> Path:
    path = urlsplit(url).path
    if not at_host(url, OFFICIAL) or not re.fullmatch(rf"/{re.escape(act)}/pdfs/[0-9A-Za-z_\-]+\.pdf", path):
        raise ValueError(f"Official print identity differs for {act}: {url}")
    name = Path(path).name
    if act.startswith("ukla/"):
        return REPLAY / "original-prints" / name
    return work / "official-prints" / (act.replace("/", "-") + "--" + name)


def official_assets(act: str, work: Path, sources: OfficialSources, download: bool) -> tuple[dict, list[dict]]:
    series = act.split("/", 1)[0]
    version = "enacted" if series in PRIMARY else "made"
    capture = sources.document(act, version)
    info = document_record(capture.root, AS_OF)
    if info["act"] != act or info["edition_kind"] != "original" or info["extent_selector"]:
        raise ValueError(f"Official edition does not identify a whole original item at {capture.url}")
    receipt = {"url": capture.url, "sha256": capture.digest, "scope": info["scope"], "version": version}
    if info["scope"] in WHOLE_SCOPES:
        document = read_document(capture, str(AS_OF), include_prospective=True)
        passages = [row for row in document.passages if plain(row.text)]
        if passages:
            return receipt, [{"kind": "official_original_xml", "url": capture.url,
                              "sha256": capture.digest, "language": info["language"],
                              "passages": len(passages), "text_characters": sum(
                                  sum(char.isalnum() for char in row.text) for row in passages)}]
    meta = capture.root.find(META + "Metadata")
    links = [] if meta is None else meta.findall(f"{ATOM}link[@type='application/pdf'][@rel='alternate']")
    assets = []
    for node in links:
        url = node.get("href", "").replace("http:", "https:", 1)
        pdf = official_print_path(act, url, work)
        if download and not pdf.is_file():
            download_pdf(url, pdf, sources)
        assets.append(pdf_receipt(act, info["title"], pdf, url, url, node.get("hreflang"), "official"))
    return receipt, assets


def recover(mode: str = "both", download: bool = False, work: Path = WORK, missing: Path = MISSING,
            direct_series: tuple[str, ...] = (), through_year: int | None = None) -> dict:
    with missing.open(encoding="utf-8", newline="") as stream:
        gaps = list(csv.DictReader(stream))
    if direct_series:
        if mode != "official" or any(series not in DOMESTIC for series in direct_series):
            raise ValueError("A direct series requires a domestic series and official mode")
        gaps = [row for row in gaps if row["act"].split("/", 1)[0] in direct_series]
    wanted = {row["act"] for row in gaps}
    allowed = direct_series or ("ukla", "uksi", "ukmo", "ssi", "wsi", "nisr")
    if len(wanted) != len(gaps) or any(
        act.split("/", 1)[0] not in allowed or not re.fullmatch(r"[a-z]+/[0-9]{4}/[0-9]+", act) for act in wanted
    ):
        raise ValueError("Invalid gap ledger")
    if through_year is not None:
        if not direct_series:
            raise ValueError("A year limit requires a direct series")
        gaps = [row for row in gaps if int(row["act"].split("/")[1]) <= through_year]
        wanted = {row["act"] for row in gaps}
    mirror, listings = ({}, {}) if direct_series else mirror_index(work, wanted)
    sources = OfficialSources(CACHE / "official", offline=not download, timeout=21)
    rows = []
    for row in gaps:
        act = row["act"]
        probe_mirror = act in mirror and not act.startswith("ukla/") and mode in {"both", "mirror"}
        probe_official = (act not in mirror or act.startswith("ukla/") or act in DIRECT_CONTROLS) and mode in {"both", "official"}
        if not (probe_mirror or probe_official):
            continue
        result = {"act": act, "title": row["title"], "mirror_listed": act in mirror,
                  "sources": {}, "assets": [], "issues": {}}
        for label, probe, fetch in (("official", probe_official, lambda: official_assets(act, work, sources, download)),
                                    ("mirror", probe_mirror, lambda: mirror_assets(act, mirror[act], work, download))):
            if not probe:
                continue
            try:
                receipt, assets = fetch()
                result["sources"][label] = receipt
                result["assets"].extend(assets)
            except HTTPError as error:
                if error.code in {401, 403, 429}:
                    raise
                result["issues"][label] = f"HTTP {error.code}"
            except (URLError, TimeoutError, ValueError, OSError, ET.ParseError, subprocess.SubprocessError) as error:
                result["issues"][label] = f"{type(error).__name__}: {error}"
        rows.append(result)
        if download:
            print(act, ", ".join(asset["kind"] for asset in result["assets"]), result["issues"], flush=True)
    result = {"as_of": str(AS_OF), "gap_list_sha256": digest(missing), "listings": listings,
              "mode": mode, "total_gaps": len(wanted), "mirror_registrations": len(mirror), "items": rows}
    if direct_series:
        result["direct_series"] = list(direct_series)
    if through_year is not None:
        result["through_year"] = through_year
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true", help="get the sources for the measured gaps")
    parser.add_argument("--mode", choices=("both", "mirror", "official"), default="both")
    parser.add_argument("--missing", type=Path, default=MISSING, help="published catalogue gap ledger")
    parser.add_argument("--direct-series", action="append", choices=sorted(DOMESTIC), default=[],
                        help="read the listed series directly from the official source in official mode")
    parser.add_argument("--through-year", type=int, help="last calendar year in the selected direct series")
    parser.add_argument("--output", type=Path, default=OUT / "sources.json")
    args = parser.parse_args()
    result = recover(args.mode, args.download, missing=args.missing, direct_series=tuple(args.direct_series),
                     through_year=args.through_year)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    json_file(args.output, result)
    print(Counter(asset["kind"] for row in result["items"] for asset in row["assets"]), flush=True)
    print("Items with at least one source:", sum(bool(row["assets"]) for row in result["items"]), flush=True)


if __name__ == "__main__":
    main()
