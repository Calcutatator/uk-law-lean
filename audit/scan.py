"""Screen the 2020–2025 UK Public General Acts for suspect provision citations."""

import argparse
from collections import Counter
from collections.abc import Iterator
import csv
from dataclasses import dataclass
from datetime import date
from hashlib import sha256
import json
from pathlib import Path
import random
from urllib.error import HTTPError
from xml.etree import ElementTree as ET

from .clml import Document, Passage, plain, read_document
from .index import LexIndex, act_of, lineage
from .references import AMENDING, PRESERVING, Titles, extract, title_key
from .sources import CACHE, SNAPSHOT, TNA, YEARS, OfficialSources, fetch_lex, lex_directory, lex_files, lex_manifest, lex_url


@dataclass(frozen=True)
class Citation:
    source: str
    extent: str
    target: str | None
    reference: str
    passage: str
    extraction: str
    context: str
    owner: str


@dataclass(frozen=True)
class Check:
    outcome: str
    evidence: str = ""
    authority: str = ""
    extent: str = ""


def context_for(text: str) -> str:
    if AMENDING.search(text):
        return "amending"
    if PRESERVING.search(text):
        return "historical_or_saving"
    return "ordinary"


def excerpt(text: str, start: int, end: int) -> str:
    left = max(0, start - 150)
    right = min(len(text), start + min(max(end - start, 30), 160) + 180)
    return ("…" if left else "") + plain(text[left:right]) + ("…" if right < len(text) else "")


def extract_citations(
    act: str, passages: list[Passage], titles: Titles, document: Document | None,
) -> Iterator[Citation]:
    aliases = titles.aliases("\n".join(passage.text for passage in passages))
    for passage in passages:
        context = context_for(f"{passage.heading} {passage.text}")
        captured = set()
        for link in passage.links:
            target = document.link_target(link.target) if document else None
            for path in dict.fromkeys((target, link.end_target)):
                if path == "":
                    continue
                key = (path, link.start, link.end)
                if key in captured:
                    continue
                captured.add(key)
                yield Citation(
                    passage.source.path, passage.source.extent, path,
                    plain(passage.text[link.start:link.end]), excerpt(passage.text, link.start, link.end),
                    "CLML tag", context, "tagged",
                )
        tagged = tuple(captured)
        for mention in extract(passage.text, passage.source.path, act, titles, aliases):
            overlap = [path for path, start, end in tagged if start < mention.end and end > mention.start]
            if mention.target in overlap or (overlap and mention.target is None):
                continue
            known = [path for path in overlap if path]
            if known and mention.relation == "unqualified" and all(
                act_of(path) != act for path in known
            ):
                continue
            if context == "amending" and mention.relation == "unqualified":
                # The local owner is unreliable in instructions to amend another Act.
                target = None
            else:
                target = mention.target
            key = (target, mention.start, mention.end)
            if key in captured:
                continue
            captured.add(key)
            yield Citation(passage.source.path, passage.source.extent, target, mention.phrase,
                           excerpt(passage.text, mention.start, mention.end), "plain text", context, mention.relation)


def territories(extent: str) -> set[str]:
    tokens = set(extent.upper().replace(".", "").split("+"))
    if "UK" in tokens:
        return {"E", "W", "S", "NI"}
    return tokens & {"E", "W", "S", "NI"}


def lookup(target: str, source_extent: str, documents: dict[str, Document], index: LexIndex) -> Check:
    act = act_of(target)
    if target == act:
        return Check("outside_provision_scope")
    if act in documents:
        document = documents[act]
        for parent in lineage(target):
            provisions = document.targets.get(parent, [])
            actual_extents = sorted({p.extent for p in provisions if p.extent})
            extent = " | ".join(actual_extents)
            source_territories = territories(source_extent)
            matching = [
                p for p in provisions
                if not source_territories or not territories(p.extent)
                or source_territories & territories(p.extent)
            ]
            if provisions and not matching:
                return Check("extent_dependent", parent, extent=extent)
            statuses = {p.status for p in matching}
            if statuses == {"omitted"}:
                return Check("omission_in_clml", parent, extent=extent)
            if parent == target and provisions:
                return Check("present_in_clml" if statuses == {"present"} else "version_dependent",
                             parent, extent=extent)
        if document.targets and document.edition == "revised":
            return Check("absent_from_clml", target)
    for parent in lineage(target):
        if parent in index.stubs:
            return Check("omission_in_index", parent)
        if effects := index.effects.get(parent):
            effect = sorted(effects, key=lambda row: (row.affecting_act, row.provision, row.kind))[0]
            return Check("omission_effect_in_index", parent, effect.affecting_provision or effect.affecting_act)
    if target in index.inventory.get(act, ()):
        return Check("present_in_index", target)
    if act in index.inventory and len(target.split("/")) == len(act.split("/")) + 2:
        return Check("absent_from_index", target)
    return Check("target_not_checked")


FLAGS = {
    "omission_in_clml", "absent_from_clml", "omission_in_index",
    "omission_effect_in_index", "absent_from_index",
}


def source_document(sources, act, snapshot) -> Document | None:
    try:
        capture = sources.document(act, snapshot)
    except (FileNotFoundError, HTTPError, ET.ParseError, ValueError):
        return None
    return read_document(capture, snapshot)


def create_sample(path, populations, flagged_sources, snapshot):
    rng = random.Random(20261206)
    picked = []
    for year in YEARS:
        pool = sorted(
            key for key in populations if act_of(key).split("/")[1] == str(year)
            and key not in flagged_sources and "/section/" in key
        )
        for provision in rng.sample(pool, min(5, len(pool))):
            blocks, found = populations[provision]
            picked.append({"source": provision, "url": f"{TNA}/{provision}/{snapshot}",
                           "blocks": blocks, "extracted_targets": sorted(found)})
    path.write_text(json.dumps(picked, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def top_provision(path: str) -> str:
    act = act_of(path)
    return "/".join(path.split("/")[:len(act.split("/")) + 2])


def write_json(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def run(cache: Path, snapshot: date, output: Path, download_targets: bool) -> None:
    sources = OfficialSources(cache / "official", offline=True)
    catalogue = sources.catalogue()
    directory = lex_directory(cache, snapshot)
    index = LexIndex(directory)
    for act, title in catalogue.items():
        index.titles.by_title.setdefault(title_key(title), set()).add(act)

    documents = {}
    coverage = {str(year): Counter() for year in YEARS}
    citations = []
    populations = {}
    for act in sorted(catalogue):
        year = act.split("/")[1]
        counters = coverage[year]
        counters["listed_acts"] += 1
        document = source_document(sources, act, str(snapshot))
        if document is not None and document.targets:
            documents[act] = document
            passages = document.passages
            counters["clml_acts"] += 1
            counters[f"clml_edition_{document.edition or 'unknown'}"] += 1
            top = {top_provision(item) for item in document.targets if item.split("/")[3] in {"section", "schedule"}}
            counters["clml_top_level_provisions"] += len(top)
            for passage in passages:
                provision = top_provision(passage.source.path)
                texts, targets = populations.setdefault(provision, ([], set()))
                texts.append(plain(passage.text))
        else:
            passages = list(index.text({act}, int(year)))
            if passages:
                counters["lex_fallback_acts"] += 1
                counters["lex_fallback_top_level_provisions"] += len(passages)
            else:
                counters["missing_acts"] += 1
        counters["passages"] += len(passages)
        counters["source_provisions_with_text"] += len({top_provision(passage.source.path) for passage in passages})
        extracted = list(extract_citations(act, passages, index.titles, document))
        citations.extend(extracted)
        for citation in extracted:
            if citation.target and top_provision(citation.source) in populations:
                populations[top_provision(citation.source)][1].add(citation.target)

    target_acts = {act_of(row.target) for row in citations if row.target}
    target_years = {index.years[act] for act in target_acts - documents.keys() if index.years.get(act)}
    if download_targets:
        fetch_lex(cache, snapshot, target_years | set(YEARS))
    for act in sorted(target_acts - documents.keys()):
        # A reviewed external Act may already have a complete official capture.
        if document := source_document(sources, act, str(snapshot)):
            documents[act] = document
    index.load_targets(target_acts - documents.keys())

    output.mkdir(parents=True, exist_ok=True)
    flags: dict[str, dict[str, str]] = {}
    resolutions: dict[tuple[str, str], Check] = {}
    for citation in citations:
        act = act_of(citation.source)
        counts = coverage[act.split("/")[1]]
        counts["references"] += 1
        counts["plain_text_refs" if citation.extraction == "plain text" else "tagged_refs"] += 1
        target = citation.target
        if target is None:
            counts["unresolved_reference"] += 1
            continue
        resolution_key = (target, citation.extent)
        if resolution_key not in resolutions:
            resolutions[resolution_key] = lookup(target, citation.extent, documents, index)
        outcome = resolutions[resolution_key]
        counts[outcome.outcome] += 1
        if outcome.outcome not in FLAGS:
            continue
        key = (citation.source, target, citation.passage)
        finding = sha256("\0".join(key).encode()).hexdigest()[:14]
        source_document_ref = documents.get(act)
        target_document_ref = documents.get(act_of(target))
        row = {
            "id": finding,
            "source": citation.source,
            "source_url": f"{TNA}/{citation.source}/{snapshot}",
            "source_data": "CLML" if source_document_ref else "Lex",
            "extent": citation.extent,
            "target": target,
            "target_url": f"{TNA}/{target}/{snapshot}",
            "reference": citation.reference,
            "passage": citation.passage,
            "extraction": citation.extraction,
            "context": citation.context,
            "owner": citation.owner,
            "flag": outcome.outcome,
            "target_evidence": outcome.evidence,
            "target_extent": outcome.extent,
            "target_xml": target_document_ref.capture.url if target_document_ref else "",
            "amending_provision": f"{TNA}/{outcome.authority}" if outcome.authority else "",
        }
        flags.setdefault(finding, row)
    fields = [
        "id", "source", "source_url", "source_data", "extent", "target", "target_url",
        "reference", "passage", "extraction", "context", "owner", "flag", "target_evidence",
        "target_extent", "target_xml",
        "amending_provision",
    ]
    with (output / "candidates.csv").open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields, lineterminator="\n")
        writer.writeheader()
        writer.writerows(sorted(flags.values(), key=lambda row: (row["flag"], row["source"], row["target"])))
    totals = sum(coverage.values(), Counter())
    write_json(output / "coverage.json", {
        "snapshot": str(snapshot), "by_year": coverage, "totals": totals,
        "unique_flagged_passages_and_targets": len(flags),
        "unique_flags_by_type": Counter(row["flag"] for row in flags.values()),
        "distinct_extracted_target_ids": len({target for target, _ in resolutions}),
        "distinct_evaluated_target_ids": len({
            target for (target, _), check in resolutions.items()
            if check.outcome not in {"outside_provision_scope", "target_not_checked"}
        }),
        "older_target_partitions_loaded": sorted(index.partitions - set(YEARS)),
        "target_years_needed": sorted(target_years),
    })
    create_sample(output / "sample.json", populations,
                  {top_provision(row["source"]) for row in flags.values()}, snapshot)
    manifest = lex_manifest(cache, snapshot)
    lex_sources = {}
    for item in lex_files(manifest, index.partitions):
        file = directory / item["name"]
        if file.is_file():
            with file.open("rb") as stream:
                lex_sources[lex_url(manifest, item)] = sha256_file(stream)
    write_json(output / "sources.json", {"lex": lex_sources, "legislation_gov_uk": sources.used})
    print(json.dumps(totals, sort_keys=True))


def sha256_file(stream) -> str:
    digest = sha256()
    while chunk := stream.read(1024 * 1024):
        digest.update(chunk)
    return digest.hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--snapshot", type=date.fromisoformat, default=SNAPSHOT)
    parser.add_argument("--output", type=Path, default=Path("results") / str(SNAPSHOT))
    parser.add_argument("--download-targets", action="store_true", help="Fetch referenced years from the Lex archive.")
    args = parser.parse_args()
    run(args.cache, args.snapshot, args.output, args.download_targets)


if __name__ == "__main__":
    main()
