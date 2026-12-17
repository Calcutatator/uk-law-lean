"""Dated sources from legislation.gov.uk and the government Lex export."""

import argparse
import fcntl
import json
import time
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from datetime import date
from hashlib import sha256
from pathlib import Path
from shutil import copyfileobj
from tempfile import NamedTemporaryFile
from urllib.error import HTTPError
from urllib.parse import urljoin, urlsplit
from urllib.request import Request, urlopen
from xml.etree import ElementTree as ET

TNA = "https://www.legislation.gov.uk"
LEX = "https://lexdownloads.blob.core.windows.net/downloads"
YEARS = range(2020, 2026)
SNAPSHOT = date(2026, 12, 6)
CACHE = Path(".audit-cache")
LEG = "{http://www.legislation.gov.uk/namespaces/legislation}"
META = "{http://www.legislation.gov.uk/namespaces/metadata}"
ATOM = "{http://www.w3.org/2005/Atom}"
OPEN_SEARCH = "{http://a9.com/-/spec/opensearch/1.1/}"


def identifier(uri: str) -> str:
    return urlsplit(uri).path.strip("/").removeprefix("id/")


def xml_url(item: str, version: str) -> str:
    return f"{TNA}/{item}/{version}/data.xml"


@dataclass(frozen=True)
class Capture:
    url: str
    digest: str
    root: ET.Element


class OfficialSources:
    def __init__(self, directory: Path, offline: bool = False, timeout: int = 16):
        self.directory = directory
        self.offline = offline
        self.timeout = timeout
        self.used: dict[str, str] = {}

    def _download(self, url: str, path: Path) -> tuple[bytes, ET.Element]:
        if not url.startswith(TNA + "/"):
            raise ValueError(f"Expected a legislation.gov.uk HTTPS URL, got {url}")
        self.directory.mkdir(parents=True, exist_ok=True)
        with (self.directory / "request-clock").open("a+", encoding="utf-8") as clock:
            fcntl.flock(clock.fileno(), fcntl.LOCK_EX)
            if path.is_file():
                data = path.read_bytes()
                return data, ET.fromstring(data)
            clock.seek(0)
            previous = float(clock.read() or 0)
            # The site's robots.txt specifies a five-second crawl delay.
            time.sleep(max(0, 5 - (time.time() - previous)))
            clock.seek(0)
            clock.truncate()
            clock.write(str(time.time()))
            clock.flush()
            request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
            with urlopen(request, timeout=self.timeout) as response:
                data = response.read()
            root = ET.fromstring(data)
            with NamedTemporaryFile(dir=self.directory, delete=False) as temp:
                temp.write(data)
            Path(temp.name).replace(path)
            return data, root

    def read(self, url: str) -> Capture:
        path = self.directory / f"{sha256(url.encode()).hexdigest()}.xml"
        if path.is_file():
            data = path.read_bytes()
            root = ET.fromstring(data)
        else:
            if self.offline:
                raise FileNotFoundError(f"Official XML absent from cache for {url}")
            data, root = self._download(url, path)
        digest = sha256(data).hexdigest()
        self.used[url] = digest
        return Capture(url, digest, root)

    def document(self, item: str, version: str) -> Capture:
        capture = self.read(xml_url(item, version))
        act = identifier(capture.root.get("IdURI", ""))
        if capture.root.tag != f"{LEG}Legislation" or not act:
            raise ValueError(f"No CLML legislation document at {capture.url}")
        if item != act and not item.startswith(f"{act}/"):
            raise ValueError(f"Unexpected legislation identity at {capture.url}")
        document_uri = capture.root.get("DocumentURI", "")
        if not urlsplit(document_uri).path.endswith(f"/{version}"):
            raise ValueError(f"Unexpected source edition {document_uri!r} at {capture.url}")
        return capture

    def catalogue(self) -> dict[str, str]:
        catalogue = {}
        for year in YEARS:
            url = f"{TNA}/ukpga/{year}/data.feed?results-count=100"
            acts = {}
            visited = set()
            while url:
                if url in visited:
                    raise ValueError(f"Catalogue pagination loop at {url}")
                visited.add(url)
                root = self.read(url).root
                expected = int(root.findtext(f"{OPEN_SEARCH}totalResults", "-1"))
                for entry in root.findall(f"{ATOM}entry"):
                    act = identifier(entry.findtext(f"{ATOM}id", ""))
                    title = entry.findtext(f"{ATOM}title", "")
                    if not act.startswith(f"ukpga/{year}/") or not act.rsplit("/", 1)[-1].isdigit():
                        raise ValueError(f"Unexpected catalogue identifier {act!r}")
                    acts[act] = title
                next_link = root.find(f"{ATOM}link[@rel='next']")
                url = urljoin(url, next_link.attrib["href"]).replace("http:", "https:", 1) if next_link is not None else ""
            if len(acts) != expected:
                raise ValueError(f"{year}: catalogue listed {expected} Acts and returned {len(acts)}")
            catalogue.update(acts)
        return catalogue


def collect_cohort(sources: OfficialSources, snapshot: date) -> None:
    catalogue = sources.catalogue()
    print(f"Official catalogue lists {len(catalogue)} Acts", flush=True)
    available = 0
    for act in sorted(catalogue, key=lambda item: tuple(map(int, item.split("/")[1:]))):
        try:
            capture = sources.document(act, str(snapshot))
        except HTTPError as error:
            if error.code in (403, 429):
                raise
            print(f"{act}: HTTP {error.code}", flush=True)
        except (OSError, ValueError, ET.ParseError) as error:
            print(f"{act}: {error}", flush=True)
        else:
            available += 1
            print(f"{act}: {capture.digest[:12]}", flush=True)
    print(f"{available}/{len(catalogue)} dated Acts available", flush=True)


def lex_directory(cache: Path, snapshot: date) -> Path:
    return cache / f"lex-{snapshot}"


def lex_manifest(cache: Path, snapshot: date) -> dict:
    path = lex_directory(cache, snapshot) / "manifest.json"
    if path.exists():
        result = json.loads(path.read_bytes())
        if result["export_date"] == str(snapshot):
            return result
    with urlopen(f"{LEX}/archive/{snapshot}/manifest.json", timeout=30) as response:
        data = response.read()
    result = json.loads(data)
    if result["export_date"] != str(snapshot):
        raise ValueError(f"Lex manifest date differs from {snapshot}")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    return result


def lex_files(manifest: dict, years: set[int]):
    collections = manifest["collections"]
    yield from collections["legislation"]["files"]
    yield from collections["amendment"]["files"]
    yield from (row for row in collections["legislation_section"]["files"] if row["year"] in years)


def lex_url(manifest: dict, item: dict) -> str:
    return f"{LEX}/archive/{manifest['export_date']}/{item['name']}"


def fetch_lex(cache: Path, snapshot: date, years: set[int]) -> None:
    manifest = lex_manifest(cache, snapshot)

    def download(item):
        path = lex_directory(cache, snapshot) / item["name"]
        if path.exists() and path.stat().st_size == item["bytes"]:
            return
        path.parent.mkdir(parents=True, exist_ok=True)
        url = lex_url(manifest, item)
        with urlopen(url, timeout=40) as response, NamedTemporaryFile(dir=path.parent, delete=False) as temp:
            temporary = Path(temp.name)
            try:
                copyfileobj(response, temp, length=1024 * 1024)
                if temp.tell() != item["bytes"]:
                    raise ValueError(f"Byte count differs from the manifest for {url}")
                temporary.replace(path)
            finally:
                temporary.unlink(missing_ok=True)
        print(f"Downloaded {url}", flush=True)

    with ThreadPoolExecutor(max_workers=4) as pool:
        list(pool.map(download, lex_files(manifest, years)))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", choices=["lex", "catalogue", "cohort"])
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--snapshot", type=date.fromisoformat, default=SNAPSHOT)
    parser.add_argument("--target-years", type=int, nargs="*", default=[])
    parser.add_argument("--all-years", action="store_true", help="Download every published Lex text partition.")
    args = parser.parse_args()
    sources = OfficialSources(args.cache / "official")
    if args.source == "lex":
        years = set(YEARS) | set(args.target_years)
        if args.all_years:
            manifest = lex_manifest(args.cache, args.snapshot)
            years.update(row["year"] for row in manifest["collections"]["legislation_section"]["files"])
        fetch_lex(args.cache, args.snapshot, years)
    elif args.source == "catalogue":
        print(json.dumps(sources.catalogue(), indent=2))
    else:
        collect_cohort(sources, args.snapshot)


if __name__ == "__main__":
    main()
