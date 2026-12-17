"""Check every citation endpoint in the captured, dated official CLML editions."""

import argparse
import csv
import gzip
import io
import json
import os
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from datetime import date
from itertools import batched
from pathlib import Path
from urllib.parse import urlsplit

from .bulk import json_file
from .bulk_inputs import ACT, canonical, digest
from .bulk_proofs import LEAN_ROOT, VERSION, check, lean_list, tree
from .clml import EDITION, Document, plain, read_document
from .clml_bulk import document_record, view
from .scan import context_for, excerpt
from .sources import CACHE, TNA, OfficialSources

OWNER = re.compile(rf"^({ACT})(?=/|$)")
DIVISIONS = frozenset({"section", "regulation", "article", "rule", "schedule", "part", "chapter", "annex",
                       "crossheading", "paragraph"})
DIVISION_PATH = re.compile(
    r"/(?:section|regulation|article|rule|schedule|part|chapter|annex|crossheading|paragraph)"
    r"(?:/[A-Za-z0-9._%-]+)+$"
)
STATES = {"present": 1, "omitted": 2, "prospective": 3, "inactive": 4, "conflicting": 5}


@dataclass(frozen=True)
class Endpoint:
    source_url: str
    source_path: str
    extent: str
    source_status: str
    context: str
    tag: str
    role: str
    raw: str
    target: str
    disposition: str
    phrase: str
    snippet: str


def library(sources: OfficialSources, paths: list[Path], as_of: date):
    urls: dict[str, str] = {}
    for path in paths:
        value = json.loads(path.read_bytes())
        for url, checksum in value.get("legislation_gov_uk", value).items():
            if url.startswith(TNA + "/") and view(url)[1] == str(as_of):
                if url in urls and urls[url] != checksum:
                    raise ValueError(f"Different source receipts for {url}")
                urls[url] = checksum
    inventory: dict[str, set[str]] = defaultdict(set)
    complete = set()
    docs: list[Document] = []
    receipts = []
    for url, checksum in sorted(urls.items()):
        capture = sources.read(url)
        if capture.digest != checksum:
            raise ValueError(f"Cached XML differs from the dated source receipt for {url}")
        row = document_record(capture.root, as_of)
        scope, act = row["scope"], row["act"]
        if (row["edition_kind"] != "audit_date_uri" or row["extent_selector"] or not row["id_uri"]
                or row["language"] not in {"", "en"} or scope not in {"whole", "fragment"}):
            continue
        doc = read_document(capture, str(as_of), include_prospective=True,
                            include_act_citations=True, retain_unresolved_citations=True)
        for key, variants in doc.targets.items():
            inventory[key].update(variant.status for variant in variants)
        if scope == "whole":
            complete.add(act)
            root = EDITION.get(row["root_attributes"].get("Status", ""))
            body = {EDITION.get(part["attributes"].get("Status", ""), "present") for part in row["body_attributes"]}
            inventory[act].update({root} if root else (body or {"present"}))
        receipts.append({"url": url, "sha256": checksum, "act": act, "scope": scope,
                         "language": row["language"], "publication_status": row["publication_status"]})
        docs.append(doc)
    if not docs:
        raise ValueError(f"No dated CLML records with supported scope on {as_of}")
    return docs, {key: next(iter(status)) if len(status) == 1 else "conflicting"
                  for key, status in inventory.items()}, complete, receipts


def parent_keys(target: str, owner: str) -> list[str]:
    keys = [target]
    current = target
    while current != owner:
        current = current.rsplit("/", 1)[0]
        if current == owner or current.rsplit("/", 1)[-1] not in DIVISIONS:
            keys.append(current)
    return keys


def pointer(raw: str, target: str, date_string: str, known: dict[str, str]) -> tuple[str, str, list[str]]:
    if not raw:
        return "noTarget", "", []
    if not target:
        return ("unsupported", "", []) if urlsplit(raw).netloc else ("noTarget", "", [])
    if canonical(raw):
        structural, edition, extent = view(raw)
        # A URI explicitly selecting another edition or an extent needs its own inventory.
        if extent or (edition and edition != date_string) or urlsplit(raw).fragment:
            return "otherEdition", "", []
        target = structural
    owner_match = OWNER.match(target)
    if owner_match is None:
        return "unsupported", "", []
    owner = owner_match[1]
    if target != owner and target not in known and DIVISION_PATH.fullmatch(target[len(owner):]) is None:
        return "unsupported", "", []
    return "sameEdition", owner, parent_keys(target, owner)


def expected(mode: str, keys: list[str], statuses: dict[str, str], complete: bool) -> str:
    if mode != "sameEdition":
        return "unsupportedPointer" if mode == "unsupported" else mode
    for index, key in enumerate(keys):
        state = statuses.get(key)
        if state is not None and (index == 0 or state != "present"):
            return state
    return "absentInEdition" if complete else "snapshotMissing"


def endpoints(documents, statuses, complete, as_of: str):
    # Whole item captures take priority over fragments. Overlapping fragments should not
    # add copies of the same XML paragraph and tags, while repetition within a single response counts.
    whole_docs = {doc.act: doc.capture.url for doc in documents if view(doc.capture.url)[0] == doc.act}
    known_passages: Counter[tuple] = Counter()
    for doc in documents:
        if doc.act in whole_docs and doc.capture.url != whole_docs[doc.act]:
            continue
        this_response: Counter[tuple] = Counter()
        for passage in doc.passages:
            if not passage.links:
                continue
            claim = (doc.act, passage.source.path, passage.source.status, passage.source.extent,
                     passage.text, passage.links)
            this_response[claim] += 1
            if this_response[claim] <= known_passages[claim]:
                continue
            context = context_for(f"{passage.heading} {passage.text}")
            for tag in passage.links:
                for role, raw, target in (
                    ("start", tag.raw_target, doc.link_target(tag.target)),
                    ("end", tag.raw_end, tag.end_target),
                ):
                    if role == "end" and (not raw or raw == tag.raw_target):
                        continue
                    mode, owner, keys = pointer(raw, target or "", as_of, statuses)
                    disposition = expected(mode, keys, statuses, owner in complete)
                    yield (Endpoint(doc.capture.url, passage.source.path, passage.source.extent,
                                    passage.source.status, context, tag.tag, role, raw, keys[0] if keys else "",
                                    disposition, plain(passage.text[tag.start:tag.end]),
                                    excerpt(passage.text, tag.start, tag.end)),
                           mode, owner, keys)
        known_passages |= this_response


def render_batch(rows, complete, statuses, slot: int) -> str:
    ids = {key for _, _, _, keys in rows for key in keys}
    ids.update(f"!{owner}" for _, _, owner, _ in rows if owner)
    ranks = {key: idx for idx, key in enumerate(sorted(ids), 1)}
    inventory = {rank: 1 if key.startswith("!") and key[1:] in complete else STATES.get(statuses.get(key), 0)
                 for key, rank in ranks.items()}
    queries = [f"⟨.{mode}, {ranks.get(f'!{owner}', 0)}, [{', '.join(str(ranks[key]) for key in keys)}]⟩"
               for _, mode, owner, keys in rows]
    results = [f".{row.disposition}" for row, *_ in rows]
    return (
        f"namespace Batch{slot}\n"
        f"def inventory : Inventory := {tree([(i, value) for i, value in inventory.items() if value])}\n"
        f"def rows : List Endpoint := {lean_list(queries)}\n"
        f"theorem ordered : inventory.ordered 0 {len(ids) + 1} = true := by decide +kernel\n"
        f"theorem exactOutcomes : outcomes inventory rows = {lean_list(results)} := by decide +kernel\n"
        f"end Batch{slot}\n\n"
    )


def run(sources: OfficialSources, manifests: list[Path], as_of: date, output: Path, jobs: int) -> dict:
    docs, status, complete, receipts = library(sources, manifests, as_of)
    output.mkdir(parents=True, exist_ok=True)
    (output / "coverage.json").unlink(missing_ok=True)
    proof_dir = output / "lean"
    proof_dir.mkdir(exist_ok=True)
    env = os.environ | {"LEAN_PATH": str(proof_dir.resolve()), "LEAN_NUM_THREADS": "1"}
    for rules in ("CorpusRules", "DatedRules"):
        subprocess.run(["lean", VERSION, "-o", str(proof_dir / f"{rules}.olean"),
                        str(LEAN_ROOT / f"{rules}.lean")], env=env, check=True)
    counts: Counter[tuple[str, str, str]] = Counter()
    modules = []
    slot = grouped = 0
    ledger = output / "all-endpoints.csv.gz"
    with (ledger.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as zipped,
          io.TextIOWrapper(zipped, encoding="utf-8", newline="") as handle,
          (output / "edition-leads.csv").open("w", encoding="utf-8", newline="") as leads):
        writer = csv.writer(handle)
        issues = csv.writer(leads)
        header = ["batch", "position", *Endpoint.__dataclass_fields__]
        writer.writerow(header)
        issues.writerow(header)
        bodies = []
        for batch in batched(endpoints(docs, status, complete, str(as_of)), 100):
            for position, (row, *_) in enumerate(batch):
                record = (slot, position, *vars(row).values())
                writer.writerow(record)
                counts[row.source_status, row.context, row.disposition] += 1
                if row.disposition in {"absentInEdition", "omitted", "prospective", "inactive", "conflicting"}:
                    issues.writerow(record)
            bodies.append(render_batch(batch, complete, status, slot))
            slot += 1
            if len(bodies) == 10:
                modules.append(write_module(proof_dir, grouped, bodies))
                grouped += 1
                bodies = []
        if bodies:
            modules.append(write_module(proof_dir, grouped, bodies))
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        list(pool.map(lambda p: check(p, env), modules))
    for path in proof_dir.glob("DatedBatch*.lean"):
        if path not in modules:
            path.unlink()
    with (output / "inventory.csv").open("w", encoding="utf-8", newline="") as handle:
        writer = csv.writer(handle)
        writer.writerow(("target", "observed_xml_status"))
        writer.writerows(sorted(status.items()))
    json_file(output / "official-sources.json", receipts)
    summary = {
        "as_of": str(as_of), "in_force_denominator": None, "records_checked": len(docs),
        "whole_acts_and_instruments": len(complete), "inventory_keys": len(status),
        "endpoint_occurrences": sum(counts.values()), "lean_theorems": 2 * slot,
        "counts": [{"source_xml_status": key[0], "context": key[1], "target_result": key[2], "endpoints": value}
                   for key, value in sorted(counts.items())],
        "lean": VERSION.removeprefix("+"), "endpoint_ledger_sha256": digest(ledger),
        "inventory_sha256": digest(output / "inventory.csv"),
        "sources_sha256": digest(output / "official-sources.json"),
        "rule_modules_sha256": {rules: digest(LEAN_ROOT / rules) for rules in ("CorpusRules.lean", "DatedRules.lean")},
        "proof_modules_sha256": {path.name: digest(path) for path in modules},
    }
    json_file(output / "coverage.json", summary)
    print(f"{as_of}: Lean checked {summary['endpoint_occurrences']:,} endpoints across {len(docs)} XML responses", flush=True)
    return summary


def write_module(directory: Path, group: int, bodies: list[str]) -> Path:
    path = directory / f"DatedBatch{group:04}.lean"
    path.write_text("import DatedRules\nopen UKAudit UKAudit.Dated\nset_option maxRecDepth 8192\n"
                    "set_option maxHeartbeats 0\n\n" + "".join(bodies), encoding="utf-8")
    return path


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--as-of", required=True, type=date.fromisoformat)
    parser.add_argument("--manifest", required=True, type=Path, action="append")
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    run(OfficialSources(args.cache / "official", offline=True), args.manifest, args.as_of, args.output, args.jobs)


if __name__ == "__main__":
    main()
