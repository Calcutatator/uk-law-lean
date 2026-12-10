"""Verify the citation tags in the complete dated CLML documents already captured."""

import argparse
import csv
import json
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.parse import urlsplit

import duckdb

from .bulk import json_file, records
from .bulk_inputs import ACT_ID, structural_id
from .bulk_proofs import run_proofs
from .clml import Document, plain, read_document
from .index import act_of, lineage
from .scan import context_for, excerpt
from .sources import CACHE, SNAPSHOT, OfficialSources

ROOT = Path(__file__).resolve().parents[1]


def load_documents(sources: OfficialSources, manifest: Path, snapshot: str) -> dict[str, Document]:
    original = json.loads(manifest.read_text(encoding="utf-8"))["legislation_gov_uk"]
    documents = {}
    for url, expected_digest in original.items():
        path, marker, _ = urlsplit(url).path.strip("/").rpartition(f"/{snapshot}/data.xml")
        if not marker or ACT_ID.fullmatch(path) is None:
            continue
        capture = sources.document(path, snapshot)
        if capture.digest != expected_digest:
            raise ValueError(f"Cached official record differs from the earlier audit receipt: {capture.url}")
        documents[path] = read_document(capture, snapshot, include_act_citations=True)
    if not documents:
        raise ValueError("The manifest did not supply any full dated CLML documents")
    return documents


def run_tagged(cache: Path, manifest: Path, output: Path, snapshot: str, jobs: int) -> None:
    sources = OfficialSources(cache / "official")
    documents = load_documents(sources, manifest, snapshot)
    output.mkdir(parents=True, exist_ok=True)
    (output / "scan-coverage.json").unlink(missing_ok=True)
    (output / "proof-coverage.json").unlink(missing_ok=True)
    with TemporaryDirectory(prefix="tagged-", dir=output) as temp:
        scratch = Path(temp)
        with duckdb.connect(str(scratch / "corpus.duckdb"), config={"threads": 2}) as con:
            verdicts = populate(con, documents, scratch)
        (scratch / "corpus.duckdb").replace(output / "corpus.duckdb")
        (scratch / "tagged-leads.csv").replace(output / "tagged-leads.csv")
    json_file(output / "scan-coverage.json", {
        "snapshot": snapshot,
        "complete_dated_clml_documents": len(documents),
        "full_document_sources": sources.used,
        **verdicts,
    })
    run_proofs(output, jobs, packed=False)


def populate(con: duckdb.DuckDBPyConnection, documents: dict[str, Document], scratch: Path) -> dict:
    con.execute("""
        create table inventory(path varchar, status int);
        create table catalogue(act varchar);
        create table scopes(act varchar, kind varchar);
        create table outcomes(target varchar, act varchar, ancestor varchar, kind varchar,
                              occurrences bigint, outcome varchar);
    """)
    con.executemany("insert into catalogue values (?)", [(act,) for act in sorted(documents)])
    con.executemany("insert into scopes values (?, 'clml')", [(act,) for act in sorted(documents)])
    inventory = {key: 2 if all(x.status == "omitted" for x in variants) else 1
                 for doc in documents.values() for key, variants in doc.targets.items()}
    with (scratch / "inventory.csv").open("w", newline="", encoding="utf-8") as handle:
        csv.writer(handle).writerows(sorted(inventory.items()))
    con.execute("copy inventory from ? (format csv, header false)", [str(scratch / "inventory.csv")])

    counts: Counter[tuple[str, str, str, str]] = Counter()
    evidence: Counter[tuple[str, str]] = Counter()
    unresolved = 0
    with (scratch / "tagged-leads.csv").open("w", newline="", encoding="utf-8") as handle:
        writer = csv.writer(handle, lineterminator="\n")
        writer.writerow(("citation", "target", "published_words", "context", "outcome", "snippet"))
        for doc in documents.values():
            for passage in doc.passages:
                context = context_for(f"{passage.heading} {passage.text}")
                for link in passage.links:
                    endpoints = (doc.link_target(link.target), link.end_target)
                    for target in dict.fromkeys(endpoints):
                        if target == "":
                            continue
                        if target is None:
                            unresolved += 1
                            evidence[context, "unresolved"] += 1
                            continue
                        target = structural_id(target)
                        act = act_of(target)
                        outcome, ancestor = verdict(target, act, documents, inventory)
                        counts[target, act, ancestor, outcome] += 1
                        evidence[context, outcome] += 1
                        if outcome in {"placeholder", "absent_in_index"}:
                            writer.writerow((passage.source.path, target, plain(passage.text[link.start:link.end]),
                                             context, outcome, excerpt(passage.text, link.start, link.end)))
    con.executemany("insert into outcomes values (?, ?, ?, 'clml', ?, ?)",
                    [(target, act, ancestor, count, outcome)
                     for (target, act, ancestor, outcome), count in sorted(counts.items())])
    return {
        "reference_occurrences": sum(counts.values()) + unresolved,
        "unresolved_occurrences": unresolved,
        "classified_targets": records(con, """
            select outcome, count(*) as targets, sum(occurrences) as occurrences
            from outcomes group by 1 order by 1
        """),
        "context_breakdown": [{"context": context, "outcome": outcome, "occurrences": count}
                              for (context, outcome), count in sorted(evidence.items())],
    }


def verdict(target: str, act: str, documents: dict[str, Document], inventory: dict[str, int]) -> tuple[str, str]:
    if act not in documents:
        return "no_index_for_kind", ""
    for parent in lineage(target):
        if inventory.get(parent) == 2:
            return "placeholder", parent
    if target == act or inventory.get(target) == 1:
        return "indexed", target
    return "absent_in_index", target


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--manifest", type=Path, default=ROOT / f"results/{SNAPSHOT}/sources.json")
    parser.add_argument("--output", type=Path, default=CACHE / f"uk-bulk-{SNAPSHOT}" / "tagged")
    parser.add_argument("--snapshot", default=str(SNAPSHOT))
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    run_tagged(args.cache, args.manifest, args.output, args.snapshot, args.jobs)


if __name__ == "__main__":
    main()
