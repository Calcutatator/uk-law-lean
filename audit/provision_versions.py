"""Index dated CLML provision variants and check territorial readings in Lean."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict, dataclass, replace
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from xml.etree import ElementTree as ET

from .bulk import json_file
from .bulk_inputs import digest
from .clml import (CONTAINERS, DOCUMENT_PARTS, EXCLUDED, PROVISIONS, TEXT_PARTS,
                   official_path, omitted_stub, provision_location)
from .clml_bulk import WHOLE_SCOPES, document_record, view
from .provision_commencement import day_term
from .sources import CACHE, LEG

AS_OF = date(2026, 12, 11)
OUTPUT = Path("results/2026-12-11/provision-versions")
TERRITORIES = ("england", "wales", "scotland", "northernIreland")
EXTENT = dict(zip(("E", "W", "S", "N.I."), TERRITORIES, strict=True))
SELECTOR = {name: name for name in TERRITORIES[:-1]} | {"ni": "northernIreland"}
MARKER = {"Prospective": "prospective", "Repealed": "repealed", "Discarded": "discarded",
          "Superseded": "inactive", "Dead": "inactive"}
STRUCTURAL = PROVISIONS | CONTAINERS | TEXT_PARTS | {LEG + f"P{n}group" for n in range(1, 8)}
TRUE = {"true", "1"}
FALSE = {"false", "0"}
BATCH = 48


@dataclass(frozen=True)
class Scope:
    extent: tuple[str, ...] | None = None
    start: str = ""
    next_version: str = ""
    marker: str = "ordinary"
    suppressed: bool = False
    issues: tuple[str, ...] = ()


@dataclass(frozen=True)
class Variant:
    scope: Scope
    view_territories: tuple[str, ...]
    dotted_text: bool
    retained_repeal: bool


def iso_day(value: str) -> str:
    try:
        return value if date.fromisoformat(value).isoformat() == value else ""
    except ValueError:
        return ""


def restrict(parent: Scope, node: ET.Element) -> Scope:
    extent, start, end = parent.extent, parent.start, parent.next_version
    marker, suppressed = parent.marker, parent.suppressed
    issues = set(parent.issues)
    if raw := node.get("RestrictExtent"):
        parts = raw.split("+")
        if all(part in EXTENT for part in parts) and len(parts) == len(set(parts)):
            allowed = {EXTENT[part] for part in parts}
            extent = tuple(t for t in TERRITORIES if t in allowed and (extent is None or t in extent))
            if not extent:
                issues.add("conflicting_extents")
        else:
            issues.add("unrecognised_extent")

    raw_start, raw_end = node.get("RestrictStartDate", ""), node.get("RestrictEndDate", "")
    local_start, local_end = iso_day(raw_start), iso_day(raw_end)
    if local_start:
        start = max(start, local_start)
    elif raw_start:
        issues.add("invalid_start_day")
    if local_end:
        end = min(end, local_end) if end else local_end
    elif raw_end:
        issues.add("invalid_next_version_day")
    # A dated view may carry an older child under a later parent. Separate
    # edition windows can have an empty intersection without malformed dates.
    if local_start and local_end and local_start > local_end:
        issues.add("conflicting_edition_dates")

    if raw := node.get("Status"):
        stated = MARKER.get(raw, "unclear")
        marker = stated if marker in {"ordinary", stated} else "unclear"
    for attribute in ("Match", "MatchExtent"):
        if (value := node.get(attribute)) is not None:
            suppressed = suppressed or value in FALSE
            if value not in TRUE | FALSE:
                issues.add("unrecognised_match_flag")
    return Scope(extent, start, end, marker, suppressed, tuple(sorted(issues)))


def read_in(variant: Variant, day: str, country: str) -> str:
    scope = variant.scope
    if country not in variant.view_territories:
        return "outsideView"
    if scope.extent is None or scope.issues:
        return "requiresEvidence"
    if country not in scope.extent:
        return "outsideExtent"
    if (scope.start and day < scope.start) or (scope.next_version and day >= scope.next_version):
        return "outsideEditionDates"
    if scope.marker == "unclear":
        return "requiresEvidence"
    if scope.marker != "ordinary":
        return scope.marker
    if scope.suppressed:
        return "inactive"
    if variant.dotted_text:
        return "omissionShown"
    return "retainedWording" if variant.retained_repeal else "displayedWording"


def anchor(node: ET.Element) -> tuple[str, ...]:
    if path := official_path(node.get("IdURI", "")):
        return (path,)
    return tuple(path for child in node if child.tag in STRUCTURAL for path in anchor(child))


def retained_repeals(node: ET.Element):
    for child in node:
        if child.tag == LEG + "Repeal" and child.get("RetainText") in TRUE:
            yield child.get("Extent", ""), child.get("CommentaryRef", "")
        elif child.tag not in PROVISIONS | EXCLUDED:
            yield from retained_repeals(child)


def index_variants(root: ET.Element, act: str, selector: str):
    selected = (tuple(SELECTOR[name] for name in selector.lstrip("=").split("+"))
                if selector else TERRITORIES)
    versions = defaultdict(list)
    for version in root.findall(f"{LEG}Versions/{LEG}Version"):
        versions[version.get("id", "")].append(version)
    counts = Counter()

    def visit(node: ET.Element, parent: Scope, locator: str, branch: tuple[str, ...]):
        if node.tag in EXCLUDED:
            return
        scope = restrict(parent, node)
        path, child_locator, _ = provision_location(node, locator)
        genuine = not node.get("IdURI") or bool(official_path(node.get("IdURI", "")))
        alternates = []
        if node.tag in STRUCTURAL and (references := node.get("AltVersionRefs")):
            expected = anchor(node)
            for name in references.split():
                wrappers = versions.get(name, [])
                if (name not in branch and len(wrappers) == 1 and len(wrappers[0]) == 1
                        and expected and wrappers[0][0].tag == node.tag
                        and anchor(wrappers[0][0]) == expected):
                    alternates.append((name, wrappers[0]))
                    counts["resolved_alternate_references"] += 1
                else:
                    scope = replace(scope, issues=tuple(sorted(set(scope.issues) | {"unresolved_alternate"})))
                    counts["unresolved_alternate_references"] += 1

        if node.tag in PROVISIONS:
            resolved_path = child_locator or path
            if genuine and resolved_path.startswith(act + "/"):
                repeals = tuple(sorted(set(retained_repeals(node))))
                variant = Variant(scope, selected, omitted_stub(node), bool(repeals))
                yield resolved_path, node.get("IdURI", ""), branch, variant, repeals
            else:
                counts["unidentified_provision_elements"] += 1
        for child in node:
            yield from visit(child, scope, child_locator, branch)
        for name, wrapper in alternates:
            yield from visit(wrapper[0], restrict(parent, wrapper), locator, (*branch, name))

    root_scope = restrict(Scope(), root)
    entries = (entry for collection in root if collection.tag in DOCUMENT_PARTS
               for child in collection if child.tag in TEXT_PARTS
               for entry in visit(child, restrict(root_scope, collection), "", ()))
    return entries, counts


def edition(root: ET.Element) -> dict | None:
    if root.tag != LEG + "Legislation":
        return None
    record = document_record(root, AS_OF)
    day = iso_day(record["edition_selector"])
    if (not day or day > str(AS_OF) or record["publication_status"] != "revised"
            or record["scope"] not in WHOLE_SCOPES | {"fragment"}
            or record["edition_kind"] not in {"audit_date_uri", "other_dated_uri"}):
        return None
    self_path, self_day, self_extent = view(record["self_uri"])
    doc_path, doc_day, doc_extent = view(record["document_uri"])
    if (not self_path or not doc_path or self_day != day or doc_day != day or self_extent != doc_extent
            or doc_path not in {record["act"], self_path}):
        return None
    return {field: record[field] for field in ("act", "scope", "document_uri", "self_uri", "language",
                                               "extent_selector", "edition_selector")}


def lean_list(values: tuple[str, ...]) -> str:
    return "[" + ", ".join("." + item for item in values) + "]"


def lean_variant(variant: Variant) -> str:
    scope = variant.scope
    extent = "none" if scope.extent is None else f"(some {lean_list(scope.extent)})"
    start = f"(some {day_term(scope.start)})" if scope.start else "none"
    end = f"(some {day_term(scope.next_version)})" if scope.next_version else "none"
    flags = (scope.suppressed, variant.dotted_text, variant.retained_repeal, bool(scope.issues))
    terms = [extent, lean_list(variant.view_territories), start, end, f".{scope.marker}",
             *(str(flag).lower() for flag in flags)]
    return "⟨" + ", ".join(terms) + "⟩"


def proof_modules(cases, directory: Path) -> list[dict]:
    directory.mkdir()
    files = []
    for start in range(0, len(cases), BATCH):
        part = cases[start:start + BATCH]
        path = directory / f"Versions{start // BATCH:04d}.lean"
        lines = ["import UKLaw.Interpretation.ProvisionVersions", "open Std.Time",
                 "open UKLaw.Interpretation.ProvisionVersions", "set_option maxRecDepth 8192",
                 "set_option maxHeartbeats 0", "",
                 "private def cases : List (PlainDate × Variant × List Reading × Nat) := ["]
        lines.append(",\n".join(f"  ({day_term(day)}, {lean_variant(variant)}, {lean_list(reads)}, {count})"
                               for (day, variant, reads), count in part))
        variants = sum(count for _, count in part)
        lines += ["]", "", "theorem versionsChecked :",
                  "    cases.all (fun (day, variant, expected, _) => readings variant day == expected) = true ∧",
                  f"    (cases.map (fun (_, _, _, count) => count)).sum = {variants} := by decide +kernel", ""]
        path.write_text("\n".join(lines), encoding="utf-8")
        files.append((path, {"file": path.name, "sha256": digest(path), "cases": len(part), "variants": variants}))

    def check(file):
        path, receipt = file
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        return receipt

    with ThreadPoolExecutor(max_workers=4) as pool:
        return list(pool.map(check, files))


def reconcile(source_directory: Path, output: Path, expected: dict | None = None) -> dict:
    captures = ([(source_directory / source["file"], source["sha256"]) for source in expected["sources"]]
                if expected is not None else [(file, "") for file in sorted(source_directory.glob("*.xml"))])
    sources, cases = [], Counter()
    by_day, by_reading, findings = Counter(), Counter(), Counter()
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="versions-", dir=output.parent) as temp:
        work = Path(temp)
        ledger = work / "variants.jsonl.gz"
        with ledger.open("wb") as raw, gzip.GzipFile(filename="", fileobj=raw, mode="wb", mtime=0) as stream:
            for file, fingerprint in captures:
                data = file.read_bytes()
                root = ET.fromstring(data)
                book = edition(root)
                if book is None:
                    if fingerprint:
                        raise ValueError(f"Pinned source no longer identifies a dated revised edition: {file}")
                    continue
                book.update(file=file.name, sha256=sha256(data).hexdigest())
                if fingerprint and book["sha256"] != fingerprint:
                    raise ValueError(f"Dated CLML differs from its capture receipt: {file}")
                source = len(sources)
                sources.append(book)
                day = book["edition_selector"]
                entries, counts = index_variants(root, book["act"], book["extent_selector"])
                unique = set()
                for path, uri, branch, variant, repeals in entries:
                    key = (path, uri, branch, variant, repeals)
                    if key in unique:
                        counts["indistinguishable_variant_rows"] += 1
                    unique.add(key)
                    results = tuple(read_in(variant, day, country) for country in TERRITORIES)
                    cases[day, variant, results] += 1
                    by_day[day] += 1
                    by_reading.update(results)
                    line = {"source": source, "path": path, "id_uri": uri, "alternate": branch,
                            "variant": asdict(variant), "readings": results}
                    if repeals:
                        line["retained_repeals"] = [{"extent": extent, "commentary": commentary}
                                                     for extent, commentary in repeals]
                    stream.write((json.dumps(line, ensure_ascii=False, separators=(",", ":")) + "\n").encode())
                findings.update(counts)
                book["indexed_variants"] = len(unique) + counts["indistinguishable_variant_rows"]
                book["inventory_notes"] = dict(counts)
        if not cases:
            raise ValueError("No provision variants found in dated revised CLML")

        modules = proof_modules(list(cases.items()), work / "proofs")
        receipt = {"as_of": str(AS_OF), "sources": sources, "variants": sum(by_day.values()),
                   "variants_by_day": dict(sorted(by_day.items())), "readings": dict(sorted(by_reading.items())),
                   "territory_order": list(TERRITORIES), "inventory_notes": dict(findings), "proof_cases": len(cases),
                   "proof_modules": modules, "ledger_sha256": digest(ledger), "in_force_denominator": None}
        if expected is not None and receipt != expected:
            raise ValueError("Provision variant replay differs from the checked receipt")
        json_file(work / "coverage.json", receipt)
        output.mkdir(parents=True, exist_ok=True)
        (output / "proofs").mkdir(exist_ok=True)
        for module in modules:
            (work / "proofs" / module["file"]).replace(output / "proofs" / module["file"])
        ledger.replace(output / ledger.name)
        (work / "coverage.json").replace(output / "coverage.json")
    return receipt


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, default=CACHE / "official")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    expected = json.loads(args.expect.read_bytes()) if args.expect else None
    receipt = reconcile(args.cache, args.output, expected)
    print(f"Lean checked {receipt['proof_cases']} distinct readings across {receipt['variants']} provision variants",
          flush=True)


if __name__ == "__main__":
    main()
