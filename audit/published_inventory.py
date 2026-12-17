"""Reconcile public catalogue membership and the evidence captured in this audit."""

import argparse
import csv
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict, dataclass
from hashlib import sha256
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.error import HTTPError
from urllib.parse import urljoin, urlsplit
from xml.etree import ElementTree as ET

import duckdb

from .bulk import json_file
from .bulk_inputs import ACT_ID, DOMESTIC, canonical, digest
from .clml_bulk import WHOLE_SCOPES, document_record
from .sources import ATOM, CACHE, LEG, META, OPEN_SEARCH, TNA, Capture, OfficialSources

AS_OF = date(2026, 12, 11)
CORPUS = CACHE / "uk-verification-2026-12-11"
OUTPUT = Path("results/2026-12-11/published-inventory")
ALL_TYPES = f"{TNA}/all/data.feed?results-count=1"
FIRST_YEAR = 1988
HISTORICAL_YEARS = (1200, 1962)
REPLAY = CACHE / "catalogue-2026-12-11"
PROOF_BATCH = 128
PROOF_PART_BATCHES = 24
YearSelection = int | tuple[int, int] | None


@dataclass(frozen=True)
class Facet:
    series: str
    name: str
    count: int


@dataclass(frozen=True)
class PublicationLinks:
    dated_clml: tuple[str, ...]
    other_clml: tuple[str, ...]
    original_prints: tuple[str, ...]
    unmatched: tuple[str, ...]

    def fields(self) -> tuple[bool, bool, bool]:
        return bool(self.dated_clml), bool(self.other_clml), bool(self.original_prints)


@dataclass(frozen=True)
class Registration:
    act: str
    series: str
    year: int
    date: str
    title: str
    catalogue: str
    source_url: str
    source_sha256: str
    identifier_kind: str
    publication_links: PublicationLinks | None = None
    alternative_numbers: tuple[str, ...] = ()


@dataclass(frozen=True)
class TextFacts:
    dated_revised: bool = False
    other_whole: bool = False
    screened_provision: bool = False
    screened_item: bool = False
    fragment: bool = False

    def fields(self) -> tuple[bool, ...]:
        return (self.dated_revised, self.other_whole, self.screened_provision,
                self.screened_item, self.fragment)


TEXT_EVIDENCE = (
    "dated_revised_clml", "other_whole_clml", "screened_provision_rows",
    "screened_item_rows_only", "official_fragment_only", "no_captured_text",
)
LINK_EVIDENCE = ("dated_clml_link", "other_clml_link", "original_print_link", "no_matching_text_link")


def text_evidence(facts: TextFacts) -> str:
    return next((label for label, fact in zip(TEXT_EVIDENCE, facts.fields()) if fact), TEXT_EVIDENCE[-1])


def link_evidence(links: PublicationLinks) -> str:
    return next((label for label, fact in zip(LINK_EVIDENCE, links.fields()) if fact), LINK_EVIDENCE[-1])


def facet_counts(capture: Capture) -> dict[str, Facet]:
    if capture.root.tag != ATOM + "feed":
        raise ValueError(f"Expected an Atom catalogue at {capture.url}")
    result = {}
    for node in capture.root.findall(f"{LEG}facets/{LEG}facetTypes/{LEG}facetType"):
        name = node.attrib["type"]
        # These are slices of EU types already present, and overlap the inventory.
        if "|" in name:
            continue
        path = canonical(node.attrib["href"])
        series = path.split("/", 1)[0]
        value = node.get("value", "")
        if not re.fullmatch(r"[a-z]+", series) or not re.fullmatch(r"[0-9]+", value) or series in result:
            raise ValueError(f"Unexpected or duplicate type facet {name!r} at {capture.url}")
        result[series] = Facet(series, name, int(value))
    return result


def next_page(capture: Capture) -> str | None:
    nodes = capture.root.findall(f"{ATOM}link[@rel='next']")
    if not nodes:
        return None
    if len(nodes) != 1:
        raise ValueError(f"Multiple next links at {capture.url}")
    url = urljoin(capture.url, nodes[0].attrib["href"]).replace("http:", "https:", 1)
    if not url.startswith(TNA + "/") or urlsplit(url).path != urlsplit(capture.url).path:
        raise ValueError(f"Unexpected next link {url} at {capture.url}")
    return url


def identifier_kind(key: str, number: str, isbn: str) -> str:
    if key == number:
        return "numbered_registration"
    if (not number and key == isbn and re.fullmatch(r"97[89][0-9]{10}", key)
            and sum(int(digit) * (1 if index % 2 == 0 else 3) for index, digit in enumerate(key)) % 10 == 0):
        return "isbn_registration"
    raise ValueError(f"Registration and catalogue number disagree for {key!r}")


def historical_links(entry: ET.Element, act: str) -> PublicationLinks:
    dated, other, prints, unmatched = set(), set(), set(), set()
    base = re.escape(act)
    for link in entry.findall(f"{ATOM}link[@rel='alternate']"):
        kind = link.get("type")
        if kind not in {"application/xml", "application/pdf"}:
            continue
        url = link.attrib["href"].replace("http:", "https:", 1)
        path = canonical(url)
        if kind == "application/xml" and re.fullmatch(base + r"/\d{4}-\d{2}-\d{2}/data\.xml", path):
            dated.add(url)
        elif kind == "application/xml" and re.fullmatch(base + r"(?:/(?:enacted|made|revised|prospective))?/data\.xml", path):
            other.add(url)
        elif kind == "application/pdf" and re.fullmatch(base + r"/pdfs/[^/]+\.pdf", path):
            prints.add(url)
        elif not (kind == "application/pdf" and re.fullmatch(base + r"(?:/[^/]+)?/data\.pdf", path)):
            # A generated PDF does not identify a King's Printer original.
            unmatched.add(url)
    return PublicationLinks(*(tuple(sorted(urls)) for urls in (dated, other, prints, unmatched)))


def catalogue_scope(catalogue: str, year: YearSelection) -> str:
    if isinstance(year, tuple):
        return f"{catalogue}/{year[0]}-{year[1]}"
    return f"{catalogue}/{year}" if year is not None else catalogue


def catalogue_entries(captures: list[Capture], catalogue: str, year: YearSelection,
                      as_of: date) -> dict[str, Registration]:
    if not captures or len({capture.url for capture in captures}) != len(captures):
        raise ValueError("Missing or duplicate catalogue pages")
    records: dict[str, Registration] = {}
    expected: int | None = None
    observed_facets: dict[str, Facet] | None = None
    historical = isinstance(year, tuple)
    if historical:
        year_attributes = {"year": None, "start-year": str(year[0]), "end-year": str(year[1])}
    else:
        year_attributes = {"year": str(year) if year is not None else None, "start-year": None, "end-year": None}
    for i, capture in enumerate(captures, start=1):
        root = capture.root
        query = root.find(f"{OPEN_SEARCH}Query[@role='request']")
        attrs = query.attrib if query is not None else {}
        if attrs.get(LEG + "type") != catalogue or any(attrs.get(LEG + name) != wanted for name, wanted in year_attributes.items()):
            raise ValueError(f"Unexpected catalogue query at {capture.url}")
        if root.findtext(LEG + "page") != str(i) or root.findtext(OPEN_SEARCH + "startIndex") != str(len(records) + 1):
            raise ValueError(f"Catalogue page sequence is incomplete at {capture.url}")
        following = captures[i].url if i < len(captures) else None
        if next_page(capture) != following:
            raise ValueError(f"Catalogue page chain is incomplete at {capture.url}")
        facets = facet_counts(capture)
        advertised = root.findtext(OPEN_SEARCH + "totalResults")
        if not facets and advertised != "0":
            raise ValueError(f"No advertised count at {capture.url}")
        total = sum(facet.count for facet in facets.values())
        if advertised is not None and advertised != str(total):
            raise ValueError(f"Catalogue facet count {total} differs from total {advertised} at {capture.url}")
        if expected is not None and (expected != total or observed_facets != facets):
            raise ValueError(f"Catalogue counts changed between pages at {capture.url}")
        expected, observed_facets = total, facets

        def metadata(entry: ET.Element, tag: str, attr: str = "Value") -> str:
            node = entry.find(META + tag)
            return node.get(attr, "") if node is not None else ""

        for entry in root.findall(ATOM + "entry"):
            act = canonical(entry.findtext(ATOM + "id", ""))
            fields = act.split("/")
            if not ACT_ID.fullmatch(act) or fields[0] not in facets or fields[0] not in DOMESTIC:
                raise ValueError(f"Unsupported registration {act!r} at {capture.url}")
            series, number = fields[0], fields[-1]
            calendar_key = len(fields) == 3 and re.fullmatch(r"[0-9]{4}", fields[1]) is not None
            metadata_year = metadata(entry, "Year")
            links = None
            alternatives = ()
            if historical:
                self_ids = [canonical(link.attrib["href"]) for link in entry.findall(f"{ATOM}link[@rel='self']")]
                if self_ids != [act] or not re.fullmatch(r"[0-9]{4}", metadata_year) or not year[0] <= int(metadata_year) <= year[1]:
                    raise ValueError(f"Historical registration year or self identifier disagrees for {act} at {capture.url}")
                links = historical_links(entry, act)
                alternatives = tuple(node.get("Value", "") for node in entry.findall(META + "AlternativeNumber"))
            elif not calendar_key or metadata_year != fields[1] or (year is not None and metadata_year != str(year)):
                raise ValueError(f"Registration and catalogue year disagree for {act} at {capture.url}")
            if act in records:
                raise ValueError(f"Duplicate registration {act} at {capture.url}")
            kind = identifier_kind(number, metadata(entry, "Number"), metadata(entry, "ISBN"))
            if historical and not calendar_key:
                kind = "session_registration" if series == "aosp" and fields[2].startswith("Sess") else "regnal_registration"
                if kind == "session_registration" and fields[1] != metadata_year:
                    raise ValueError(f"Session registration year differs for {act}")
            if (calendar_key and fields[1] != metadata_year) or metadata(entry, "DocumentMainType") != facets[series].name:
                raise ValueError(f"Registration and catalogue metadata disagree for {act} at {capture.url}")
            created = metadata(entry, "CreationDate", "Date")
            if created and date.fromisoformat(created) > as_of:
                raise ValueError(f"Registration {act} has a creation date after {as_of}")
            title_node = entry.find(ATOM + "title")
            title = " ".join("".join(title_node.itertext()).split()) if title_node is not None else ""
            if not title and not (catalogue == "secondary" and historical and title_node is not None):
                raise ValueError(f"Registration {act} has no title at {capture.url}")
            records[act] = Registration(act, series, int(metadata_year), created, title,
                                        catalogue, capture.url, capture.digest, kind, links, alternatives)
    actual = Counter(row.series for row in records.values())
    if len(records) != expected or actual != Counter({series: row.count for series, row in observed_facets.items()}):
        raise ValueError(f"Catalogue advertised count differs from the registrations at {captures[0].url}")
    return dict(sorted(records.items()))


def read_pages(sources: OfficialSources, url: str) -> list[Capture]:
    pages = []
    seen = set()
    while url is not None:
        if url in seen:
            raise ValueError(f"Catalogue page loop at {url}")
        seen.add(url)
        capture = sources.read(url)
        pages.append(capture)
        url = next_page(capture)
    return pages


def read_catalogue(sources: OfficialSources, catalogue: str, year: YearSelection, as_of: date,
                   page_size: int = 200):
    scope = catalogue_scope(catalogue, year)
    sizes = dict.fromkeys((page_size, 200 if isinstance(year, tuple) else 100, 100, 50))
    sort = "&sort=created" if isinstance(year, tuple) else ""
    urls = [f"{TNA}/{scope}/data.feed?results-count={size}{sort}" for size in sizes]
    last_error = None
    # Prefer any already captured complete result over a new request. Querying
    # for fewer items per page can help when a listing intermittently times out.
    for candidate in (OfficialSources(sources.directory, offline=True), sources):
        for url in urls:
            try:
                pages = read_pages(candidate, url)
            except (FileNotFoundError, TimeoutError) as error:
                last_error = error
                continue
            except HTTPError as error:
                if error.code not in {500, 502, 503, 504}:
                    raise
                last_error = error
                continue
            return catalogue_entries(pages, catalogue, year, as_of), pages
        if sources.offline:
            break
    raise last_error


def screened_rows(corpus: Path, registrations: dict[str, Registration]):
    shards = sorted((corpus / "shards").glob("*/*.parquet"))
    if not shards:
        raise ValueError(f"No screened text shards under {corpus}")
    with duckdb.connect() as con:
        con.execute("create table wanted(act varchar primary key)")
        con.executemany("insert into wanted values (?)", [(act,) for act in registrations])
        con.read_parquet([str(shard) for shard in shards]).create_view("screened")
        rows = con.execute(r"""
            select s.act, count(*), count(*) filter (where regexp_matches(
              substring(path, length(s.act) + 1), '^/(section|article|regulation|rule|schedule|part|chapter|annex)(/|$)')),
              list(distinct origin order by origin)
            from screened s join wanted w using (act) group by s.act order by s.act
        """).fetchall()
    return {act: {"rows": count, "provision_rows": provisions, "sources": origins}
            for act, count, provisions, origins in rows}, shards


def official_texts(directory: Path, registrations: dict[str, Registration],
                   expected: list[dict] | None = None):
    by_item: dict[str, list[dict]] = defaultdict(list)
    receipts: list[dict] = []
    files = sorted(directory.glob("*.xml")) if expected is None else [directory / row["file"] for row in expected]
    for path in files:
        raw = path.read_bytes()
        root = ET.fromstring(raw)
        if root.tag != LEG + "Legislation":
            continue
        # Skip unrelated captures before walking their text. Missing IdURI can
        # still be located from the concordant publication metadata.
        act = canonical(root.get("IdURI", ""))
        if act and act not in registrations:
            continue
        row = document_record(root, AS_OF)
        act = row["act"]
        if act not in registrations or row["scope"] not in WHOLE_SCOPES | {"fragment"}:
            continue
        if row["scope"] in WHOLE_SCOPES and row["edition_kind"] == "audit_date_uri" and not row["extent_selector"] and row["publication_status"] == "revised":
            kind = "dated_revised_clml"
        elif row["scope"] in WHOLE_SCOPES and not row["extent_selector"]:
            kind = "other_whole_clml"
        else:
            kind = "official_fragment_only"
        receipt = {"file": path.name, "sha256": sha256(raw).hexdigest(), "act": act,
                   "kind": kind, "document_uri": row["document_uri"], "self_uri": row["self_uri"],
                   "edition": row["edition_kind"], "language": row["language"],
                   "extent_selector": row["extent_selector"]}
        receipts.append(receipt)
        by_item[act].append(receipt)
    if expected is not None and receipts != expected:
        raise ValueError("Official XML source receipts differ from the replay input")
    return by_item, receipts


def render_proof(batches: list[list[dict]], first_batch: int = 0) -> str:
    out = ["import UKLaw.Interpretation.PublishedInventory", "", "open UKLaw.Interpretation.PublishedInventory",
           "set_option maxRecDepth 8192", "set_option maxHeartbeats 0", "", "namespace PublishedInventoryRun"]
    labels = [".datedRevisedCLML", ".otherWholeCLML", ".screenedProvisionRows", ".screenedItemRowsOnly",
              ".officialFragmentOnly", ".noCapturedText"]
    code = dict(zip(TEXT_EVIDENCE, labels, strict=True))
    link_code = dict(zip(LINK_EVIDENCE, [".datedCLML", ".otherCLML", ".originalPrint", ".noMatchingLink"], strict=True))
    for index, entries in enumerate(batches, start=first_batch):
        out.extend(["", f"private def batch{index} : List (String × TextFacts × TextEvidence) := ["])
        rows = []
        for row in entries:
            flags = ", ".join(str(row["facts"][field]).lower() for field in TextFacts.__dataclass_fields__)
            rows.append(f'  ("{row["act"]}", ⟨{flags}⟩, {code[row["text_evidence"]]})')
        out.append(",\n".join(rows))
        counts = Counter(row["text_evidence"] for row in entries)
        expected = ", ".join(str(counts[label]) for label in TEXT_EVIDENCE)
        out.extend([
            "]", "", f"theorem catalogue{index} :",
            f"    let ids := batch{index}.map Prod.fst",
            "    ((ids.zip (ids.drop 1)).all (fun (a, b) => compare a b == .lt)) = true ∧",
            f"    batch{index}.all (fun (_, facts, label) => classify facts == label) = true ∧",
            f"    totals (batch{index}.map (fun (_, facts, _) => facts)) = [{expected}] ∧",
            f"    batch{index}.length = {len(entries)} := by decide +kernel",
        ])
        if "publication_links" in entries[0]:
            links = [PublicationLinks(**row["publication_links"]) for row in entries]
            link_rows = []
            for link in links:
                flags = ", ".join(str(flag).lower() for flag in link.fields())
                link_rows.append(f"  (⟨{flags}⟩, {link_code[link_evidence(link)]})")
            counts = Counter(link_evidence(link) for link in links)
            expected_links = ", ".join(str(counts[label]) for label in LINK_EVIDENCE)
            out.extend([
                "", f"private def links{index} : List (LinkFacts × LinkEvidence) := [",
                ",\n".join(link_rows), "]", "", f"theorem advertisedSources{index} :",
                f"    links{index}.length = batch{index}.length ∧",
                f"    links{index}.all (fun (facts, label) => classifyLink facts == label) = true ∧",
                f"    linkTotals (links{index}.map Prod.fst) = [{expected_links}] := by decide +kernel",
            ])
    out.extend(["", "end PublishedInventoryRun", ""])
    return "\n".join(out)


def check_proof_parts(directory: Path, batches: list[list[dict]]) -> None:
    directory.mkdir()
    paths = []
    # Each batch depends only on the imported rules and its own definitions.
    for start in range(0, len(batches), PROOF_PART_BATCHES):
        path = directory / f"Part{start:04d}.lean"
        path.write_text(render_proof(batches[start:start + PROOF_PART_BATCHES], start), encoding="utf-8")
        paths.append(path)

    def check(path: Path) -> None:
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)

    with ThreadPoolExecutor(max_workers=6) as pool:
        list(pool.map(check, paths))


def registration_totals(all_types: Capture, titles: Path, mirror: Path) -> list[dict]:
    facets = facet_counts(all_types)
    with titles.open(newline="", encoding="utf-8") as file:
        local = Counter(act.split("/", 1)[0] for act in {row[0] for row in csv.reader(file)}
                        if ACT_ID.fullmatch(act))
    index = json.loads(mirror.read_bytes())
    external = {row["type"]: row["count"] for country in index["jurisdictions"] for row in country["types"]}
    return [dict(asdict(row), screened_catalogue_ids=local[row.series],
                 mirror_listing_count=external.get(row.series)) for row in sorted(facets.values(), key=lambda row: row.series)]


def registration_evidence(registration: Registration, group: str, screened, official) -> dict:
    store = screened.get(registration.act, {"rows": 0, "provision_rows": 0, "sources": []})
    sources = official.get(registration.act, [])
    kinds = {row["kind"] for row in sources}
    facts = TextFacts("dated_revised_clml" in kinds, "other_whole_clml" in kinds,
                      bool(store["provision_rows"]), bool(store["rows"]), "official_fragment_only" in kinds)
    identity = asdict(registration)
    if registration.publication_links is None:
        identity.pop("publication_links")
        identity.pop("alternative_numbers")
    else:
        identity["advertised_text"] = link_evidence(registration.publication_links)
    return {**identity, "group": group, "facts": asdict(facts), "text_evidence": text_evidence(facts),
            "screened": store, "official_text": sources}


def reconcile(sources: OfficialSources, corpus: Path, output: Path, first_year: int,
              last_year: int, include_ni_orders: bool, include_current_secondary: bool,
              mirror: Path, expected: dict | None = None, include_historical_primary: bool = False):
    registrations = {}
    group_ids: dict[str, list[str]] = {}
    page_hashes: dict[str, str] = {}
    queries: list[tuple[str, YearSelection, int]] = [("primary", year, 200) for year in range(first_year, last_year + 1)]
    if include_historical_primary:
        queries.insert(0, ("primary", HISTORICAL_YEARS, 500))
    if include_ni_orders:
        queries.append(("nisi", None, 100))
    if include_current_secondary:
        queries.append(("secondary", AS_OF.year, 200))
    for catalogue, year, size in queries:
        if expected is not None:
            scope = catalogue_scope(catalogue, year)
            initial = [url for url in expected["inputs"]["catalogue_pages"]
                       if re.fullmatch(re.escape(f"{TNA}/{scope}/data.feed?results-count=") + r"[0-9]+(?:&sort=created)?", url)]
            if len(initial) != 1:
                raise ValueError(f"Expected one pinned starting page for {scope}")
            pages = read_pages(sources, initial[0])
            rows = catalogue_entries(pages, catalogue, year, AS_OF)
        else:
            rows, pages = read_catalogue(sources, catalogue, year, AS_OF, size)
        group = "-".join(map(str, year)) if isinstance(year, tuple) else (
            str(year) if catalogue == "primary" else f"{catalogue}-{year}" if year else catalogue
        )
        if registrations.keys() & rows.keys():
            raise ValueError(f"Overlapping catalogue group {group}")
        group_ids[group] = list(rows)
        registrations.update(rows)
        page_hashes.update({capture.url: capture.digest for capture in pages})
    all_types = sources.read(ALL_TYPES)
    page_hashes[all_types.url] = all_types.digest
    if expected is not None and page_hashes != expected["inputs"]["catalogue_pages"]:
        raise ValueError("Catalogue pages differ from their checked receipts")
    official, official_receipts = official_texts(sources.directory, registrations,
                                                expected["inputs"]["official_text"] if expected else None)
    screened, shards = screened_rows(corpus, registrations)
    groups: dict[str, list[dict]] = {}
    all_records: list[dict] = []
    for group, ids in group_ids.items():
        records = [registration_evidence(registrations[act], group, screened, official) for act in ids]
        groups[group] = records
        all_records.extend(records)

    by_series: dict[str, Counter] = defaultdict(Counter)
    for row in all_records:
        by_series[row["series"]][row["text_evidence"]] += 1
    batches = [group[offset:offset + PROOF_BATCH] for group in groups.values()
               for offset in range(0, len(group), PROOF_BATCH)]
    coverage = {"as_of": str(AS_OF), "annual_primary_range": [first_year, last_year],
                "include_ni_orders": include_ni_orders, "include_current_secondary": include_current_secondary,
                "registrations": len(all_records),
                "identifier_kinds": dict(Counter(row["identifier_kind"] for row in all_records)),
                "text_evidence": dict(Counter(row["text_evidence"] for row in all_records)),
                "by_catalogue_group": {group: len(records) for group, records in groups.items()},
                "by_series": dict(sorted(by_series.items())),
                "without_screened_rows": sum(not row["screened"]["rows"] for row in all_records),
                "type_facet_counts": registration_totals(all_types, corpus / "titles.csv", mirror),
                "in_force_denominator": None,
                "inputs": {"catalogue_pages": dict(sorted(page_hashes.items())), "official_text": official_receipts,
                           "mirror_index_sha256": digest(mirror), "local_titles_sha256": digest(corpus / "titles.csv"),
                           "screened_shards_sha256": {str(path.relative_to(corpus)): digest(path) for path in shards}},
                "proof_groups": len(batches)}
    if include_historical_primary:
        coverage["historical_primary_range"] = list(HISTORICAL_YEARS)
        coverage["historical_advertised_text"] = dict(Counter(row["advertised_text"] for row in all_records
                                                             if "advertised_text" in row))
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="catalogue-", dir=output.parent) as scratch:
        directory = Path(scratch)
        proof = directory / "Verified.lean"
        proof.write_text(render_proof(batches), encoding="utf-8")
        if include_historical_primary:
            check_proof_parts(directory / "parts", batches)
        else:
            subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        ledger = directory / "registrations.jsonl"
        with ledger.open("w", encoding="utf-8") as file:
            for row in all_records:
                file.write(json.dumps(row, ensure_ascii=False) + "\n")
        missing = directory / "without-screened-text.csv"
        with missing.open("w", newline="", encoding="utf-8") as file:
            fields = ("act", "title", "date", "text_evidence", "official_listing", "official_document")
            writer = csv.DictWriter(file, fieldnames=fields)
            writer.writeheader()
            for row in all_records:
                if not row["screened"]["rows"]:
                    writer.writerow({**{field: row[field] for field in fields[:4]}, "official_listing": row["source_url"],
                                     "official_document": f"{TNA}/{row['act']}"})
        coverage.update(proof_sha256=digest(proof), registration_ledger_sha256=digest(ledger),
                        without_screened_text_sha256=digest(missing))
        if expected is not None and expected != coverage:
            raise ValueError("Catalogue replay differs from the checked coverage receipt")
        json_file(directory / "coverage.json", coverage)
        output.mkdir(parents=True, exist_ok=True)
        for path in (proof, ledger, missing, directory / "coverage.json"):
            path.replace(output / path.name)
    print(f"Lean checked {len(all_records)} registrations in {len(groups)} catalogue groups", flush=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true", help="retrieve missing public catalogue pages")
    parser.add_argument("--include-ni-orders", action="store_true")
    parser.add_argument("--include-current-secondary", action="store_true")
    parser.add_argument("--include-historical-primary", action="store_true",
                        help="include the official primary listings through 1962")
    parser.add_argument("--first-year", type=int, default=FIRST_YEAR)
    parser.add_argument("--last-year", type=int, default=AS_OF.year)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, help="reproduce a checked coverage receipt using exactly its XML captures")
    args = parser.parse_args()
    expected = json.loads(args.expect.read_bytes()) if args.expect else None
    years = expected["annual_primary_range"] if expected else (args.first_year, args.last_year)
    ni_orders = expected["include_ni_orders"] if expected else args.include_ni_orders
    secondary = expected["include_current_secondary"] if expected else args.include_current_secondary
    historical = "historical_primary_range" in expected if expected else args.include_historical_primary
    if not 1963 <= years[0] <= years[1] <= AS_OF.year:
        parser.error("The annual cohort uses calendar-year numbering from 1963 onward")
    reconcile(OfficialSources(CACHE / "official", offline=not args.download, timeout=45), CORPUS, args.output,
              *years, ni_orders, secondary, REPLAY / "open-browse.json", expected=expected,
              include_historical_primary=historical)


if __name__ == "__main__":
    main()
