"""Inventory local legislation.gov.uk CLML and effects exports before an audit."""

import argparse
import json
import re
from collections import Counter
from collections.abc import Iterator
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from typing import IO, TextIO
from urllib.parse import unquote
from xml.etree import ElementTree as ET
from zipfile import ZipFile

from .bulk_inputs import ACT_ID, canonical, structural_id
from .clml import DOCUMENT_PARTS, operative_roots, plain
from .sources import ATOM, LEG, META, OPEN_SEARCH

DC = "{http://purl.org/dc/elements/1.1/}"
DCT = "{http://purl.org/dc/terms/}"
XML_LANG = "{http://www.w3.org/XML/1998/namespace}lang"
EFFECT_TAGS = {f"{META}Effect", f"{META}UnappliedEffect"}
ORIGINAL = {"enacted", "made", "adopted", "created"}
WHOLE_SCOPES = {"whole", "whole_from_structure"}
COUNTRY = r"(?:england|wales|scotland|ni)"
EXTENT = re.compile(rf"=?{COUNTRY}(?:\+{COUNTRY})*")
TREATY = re.compile(r"eut/[a-z][a-z0-9-]*")


class HashedInput:
    def __init__(self, stream: IO[bytes]):
        self.stream = stream
        self.hash = sha256()
        self.size = 0

    def read(self, size: int = -1, /) -> bytes:
        data = self.stream.read(size)
        self.hash.update(data)
        self.size += len(data)
        return data

    def finish(self) -> dict:
        while self.read(1024 * 1024):
            pass
        return {"sha256": self.hash.hexdigest(), "bytes": self.size}


def files(source: Path) -> Iterator[tuple[str, int | None, IO[bytes]]]:
    paths = sorted(path for path in source.rglob("*") if path.is_file()) if source.is_dir() else [source]
    for path in paths:
        label = path.relative_to(source).as_posix() if source.is_dir() else path.name
        if path.suffix.lower() == ".zip":
            with ZipFile(path) as archive:
                for index, member in enumerate(archive.infolist()):
                    if not member.is_dir():
                        with archive.open(member) as stream:
                            yield f"{label}!{member.filename}", index, stream
        else:
            with path.open("rb") as stream:
                yield label, None, stream


def view(uri: str) -> tuple[str, str, str]:
    path = canonical(uri).removesuffix("/data.xml").removesuffix("/welsh")
    base = structural_id(path.removesuffix("/created"))
    edition = path.removeprefix(base).strip("/")
    parent, _, suffix = base.rpartition("/")
    extent = unquote(suffix)
    return (parent, edition, extent) if EXTENT.fullmatch(extent) else (base, edition, "")


def item_id(path: str) -> bool:
    return bool(ACT_ID.fullmatch(path) or TREATY.fullmatch(path))


def document_record(root: ET.Element, as_of: date) -> dict:
    metadata = root.find(f"{META}Metadata")
    if metadata is None:
        metadata = ET.Element(f"{META}Metadata")
    link = metadata.find(f"{ATOM}link[@rel='self']")
    self_uri = link.get("href", "") if link is not None else ""

    id_uri = root.get("IdURI", "")
    act = canonical(id_uri)
    document_uri = root.get("DocumentURI", "")
    self_path, self_selector, self_extent = view(self_uri)
    document_path, document_selector, document_extent = view(document_uri)
    identity_source = "IdURI" if item_id(act) else ""
    if not id_uri and item_id(document_path) and (self_path == document_path or self_path.startswith(document_path + "/")):
        act = document_path
        identity_source = "DocumentURI and Atom self"
    edition = metadata.find(f".//{META}DocumentStatus")
    publication_status = edition.get("Value", "") if edition is not None else ""
    selector = self_selector if self_path else document_selector
    body = [node for node in operative_roots(root) if len(node) or (node.text or "").strip()]
    prelims = any(node.find(DOCUMENT_PARTS[node.tag]) is not None for node in root if node.tag in DOCUMENT_PARTS)
    pdfs = [node.get("href", "") for node in metadata.findall(f"{ATOM}link[@type='application/pdf']")]

    if not identity_source:
        scope = "identity_mismatch" if self_path and document_path and self_path != document_path else "unidentified"
        act = ""
    elif self_path.startswith(act + "/"):
        scope = "fragment"
    elif (self_path and self_path != act) or (document_path and document_path != act):
        scope = "identity_mismatch"
    elif body and self_path == act:
        scope = "whole"
    elif body and prelims:
        scope = "whole_from_structure"
    elif body:
        scope = "unconfirmed_text_scope"
    else:
        scope = "pdf_link_only" if pdfs else "no_supported_body"

    if self_path and document_path and self_selector != document_selector:
        edition_kind = "uri_edition_mismatch"
    elif selector in ORIGINAL:
        edition_kind = "original"
    elif selector == "prospective":
        edition_kind = "prospective"
    elif self_path and selector == str(as_of):
        edition_kind = "audit_date_uri"
    elif selector and selector[0].isdigit():
        edition_kind = "other_dated_uri"
    else:
        edition_kind = publication_status or "unspecified"

    return {
        "kind": "clml", "act": act, "id_uri": id_uri, "document_uri": document_uri, "self_uri": self_uri,
        "identity_source": identity_source,
        "metadata_identifier": metadata.findtext(f"{DC}identifier", ""),
        "scope": scope, "title": metadata.findtext(f"{DC}title", ""),
        "language": root.get(XML_LANG) or metadata.findtext(f"{DC}language", "")
        or metadata.findtext(f"{DCT}language", ""),
        "edition_kind": edition_kind, "edition_selector": selector, "publication_status": publication_status,
        "extent_selector": self_extent or document_extent,
        "edition_valid": [node.text for node in metadata.findall(f"{DCT}valid")],
        "modified": metadata.findtext(f"{DC}modified", ""), "number_of_provisions": root.get("NumberOfProvisions"),
        "root_attributes": dict(root.attrib),
        "body_attributes": [{"tag": node.tag, "attributes": dict(node.attrib)} for node in body],
        "editorial_status_markers": dict(Counter(node.attrib["Status"] for part in body for node in part.iter()
                                                 if "Status" in node.attrib)),
        "pdf_links": pdfs,
    }


def json_line(stream: TextIO, row: dict) -> None:
    stream.write(json.dumps(row, ensure_ascii=False) + "\n")


def read_xml(stream: HashedInput, source: dict, effects: TextIO, catalogue: TextIO, as_of: date) -> dict:
    effects_start, catalogue_start = effects.tell(), catalogue.tell()
    tree = ET.iterparse(stream, events=("start", "end"))
    stack: list[ET.Element] = []
    root = None
    effect_count = catalogue_count = 0
    try:
        for event, node in tree:
            if event == "start":
                stack.append(node)
                continue
            stack.pop()
            if not stack:
                root = node
            if node.tag in EFFECT_TAGS:
                effect_count += 1
                json_line(effects, {
                    **source, "entry": effect_count, "tag": node.tag, "attributes": dict(node.attrib),
                    "in_force_dates": [dict(n.attrib) for n in node.iter(f"{META}InForce")],
                    "xml": ET.tostring(node, encoding="unicode"),
                })
                if stack:
                    stack[-1].remove(node)
            if node.tag == f"{ATOM}entry" and len(stack) == 1 and stack[0].tag == f"{ATOM}feed":
                uri = node.findtext(f"{ATOM}id", "")
                act, selector, extent = view(uri)
                if item_id(act):
                    catalogue_count += 1
                    json_line(catalogue, {**source, "act": act, "uri": uri, "edition_selector": selector,
                                          "extent_selector": extent,
                                          "title": plain(node.findtext(f"{ATOM}title", ""))})
                stack[0].remove(node)
    except ET.ParseError as error:
        effects.seek(effects_start)
        effects.truncate()
        catalogue.seek(catalogue_start)
        catalogue.truncate()
        return {"kind": "invalid_xml", "error": str(error)}

    assert root is not None  # The XML parser rejects an empty document.
    details = {"effects_entries": effect_count, "catalogue_entries": catalogue_count}
    if root.tag == f"{LEG}Legislation":
        return {**details, **document_record(root, as_of)}
    if root.tag == f"{ATOM}feed":
        next_link = root.find(f"{ATOM}link[@rel='next']")
        return {**details, "kind": "atom_feed", "uri": root.findtext(f"{ATOM}id", ""),
                "feed_total_results": root.findtext(f"{OPEN_SEARCH}totalResults", ""),
                "next": next_link.get("href", "") if next_link is not None else ""}
    return {**details, "kind": "effects_xml" if effect_count else "other_xml", "root": root.tag}


def preflight(inputs: list[Path], output: Path, as_of: date) -> dict:
    if output.exists():
        raise FileExistsError(f"Intake output already exists: {output}")
    if any(path.is_dir() and output.resolve().is_relative_to(path.resolve()) for path in inputs):
        raise ValueError("Place intake output outside the input directories")
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="clml-intake-", dir=output.parent) as temp:
        staged = Path(temp) / "result"
        staged.mkdir()
        kinds: Counter[str] = Counter()
        scopes: Counter[str] = Counter()
        editions: Counter[str] = Counter()
        series: Counter[str] = Counter()
        whole_acts: set[str] = set()
        dated_acts: set[str] = set()
        effect_rows = catalogue_rows = 0
        with (
            (staged / "files.jsonl").open("w", encoding="utf-8") as inventory,
            (staged / "effects.jsonl").open("w", encoding="utf-8") as effects,
            (staged / "catalogue.jsonl").open("w+", encoding="utf-8") as catalogue,
        ):
            for path in inputs:
                for label, archive_index, stream in files(path):
                    source = {"input": str(path), "member": label, "archive_index": archive_index}
                    reader = HashedInput(stream)
                    record: dict = {"kind": "other_file"}
                    if Path(label).suffix.lower() in {".xml", ".feed"}:
                        record = read_xml(reader, source, effects, catalogue, as_of)
                    elif Path(label).suffix.lower() == ".pdf":
                        record = {"kind": "pdf_file"}
                    json_line(inventory, {**source, **record, **reader.finish()})
                    kinds[record["kind"]] += 1
                    effect_rows += record.get("effects_entries", 0)
                    catalogue_rows += record.get("catalogue_entries", 0)
                    if record["kind"] == "clml":
                        scopes[record["scope"]] += 1
                        editions[record["edition_kind"]] += 1
                        if record["scope"] in WHOLE_SCOPES:
                            whole_acts.add(record["act"])
                        if record["scope"] == "whole" and record["edition_kind"] == "audit_date_uri":
                            dated_acts.add(record["act"])
            catalogue.seek(0)
            catalogue_acts = {json.loads(line)["act"] for line in catalogue}
        series.update(act.split("/", 1)[0] for act in whole_acts)
        summary = {"as_of": str(as_of), "files": sum(kinds.values()), "file_kinds": dict(kinds),
                   "clml_scopes": dict(scopes), "clml_editions": dict(editions),
                   "items_with_whole_clml_by_series": dict(series),
                   "items_with_whole_clml": len(whole_acts), "items_with_audit_date_uri": len(dated_acts),
                   "effects_records": effect_rows, "catalogue_records": catalogue_rows,
                   "observed_catalogue_items": len(catalogue_acts),
                   "observed_catalogue_items_with_whole_clml": len(catalogue_acts & whole_acts),
                   "observed_catalogue_items_without_whole_clml": len(catalogue_acts - whole_acts),
                   "in_force_denominator": None}
        (staged / "intake.json").write_text(json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf-8")
        staged.rename(output)
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("inputs", type=Path, nargs="+", help="local ZIP archives, directories, or source files")
    parser.add_argument("--as-of", type=date.fromisoformat, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    summary = preflight(args.inputs, args.output, args.as_of)
    print(json.dumps(summary, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
