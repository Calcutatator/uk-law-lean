"""Assemble the statutory text and inventory from pinned bulk sources."""

import csv
import json
import re
import tarfile
from datetime import date
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile

import duckdb

from .sources import lex_directory, lex_manifest, lex_url

DOMESTIC = frozenset(["aep", "aip", "anaw", "aosp", "apgb", "apni", "asc", "asp", "gbla", "gbppa", "mnia", "mwa", "nia", "nisi", "nisr", "nisro", "ssi", "ukci", "ukcm", "ukla", "ukmd", "ukmo", "ukpga", "ukppa", "uksi", "uksro", "wsi"])
EU_ORIGIN = frozenset({"eur", "eudn", "eudr"})
SERIES = DOMESTIC | EU_ORIGIN
REGNAL = r"[A-Za-z][A-Za-z0-9._-]*(?:(?:&|%26)[A-Za-z0-9._-]+)*"
ACT = rf"(?:aosp/\d{{4}}/Sess[A-Za-z0-9._-]+/\d+|(?:{'|'.join(sorted(SERIES))})/(?:\d+/|{REGNAL}/(?:\d[A-Za-z0-9._-]*/)?)\d+)"
ACT_ID = re.compile(ACT)
URL_HOST = r"^https?://(?:www\.)?legislation\.gov\.uk/(?:id/)?"
OFFICIAL_PATH = re.compile(URL_HOST + r"([^?#]+)", re.IGNORECASE)
TOP = r"/(?:section|article|regulation|rule|schedule|part|chapter|annex)(?:/(?:\d[A-Za-z0-9.-]*|[IVXLCM]+))?"
STUB = r"[ \t\r\n.…·]+"
LEX_HEADING = re.compile(r"^Section [^\n]*\n")
MIRROR_REVISION = "aaf22ec8518256cffb72bf0116d185746f0f1634"
MIRROR_URL = f"https://codeload.github.com/legalize-dev/legalize-uk/tar.gz/{MIRROR_REVISION}"
MIRROR_SHA256 = "b97cf8b01bd2c1ea0412530da0c6040038b68f5592abe3481e8abcc2abbb8f23"
GRAPH_REVISION = "1b7e68e4837906f4c61844f0fb9983033c1bb400"
GRAPH_URL = f"https://huggingface.co/datasets/i-dot-ai/lex-graph/resolve/{GRAPH_REVISION}/core.zip"
GRAPH_SHA256 = "4cbbc417250a1ce307f165bce889ff77da692691d96ebc8f7e4e1d817d9e5eac"
EDITION_SUFFIX = r"/(?:enacted|made|adopted|prospective|revised|\d{4}-\d{2}-\d{2})$"
MIRROR_FIELD = re.compile(r'^([a-z_]+): ("(?:\\.|[^"\n])*")\s*$', re.MULTILINE)
MIRROR_NUMBER = re.compile(r"^#{5,6}\s+(?:\*\*)?\(?([A-Za-z]*\d+[A-Za-z]*)\)?(?:\*\*)?\s*$")
MIRROR_SCHEDULE = re.compile(r"^#{2,5}\s+(?:the )?schedule(?:\s+(\d+[A-Z]*))?(?:\s+.*)?$", re.IGNORECASE)
MIRROR_END = re.compile(r"^#{2,5}\s+(?:signed|explanatory note|footnotes|annotations)\s*$", re.IGNORECASE)


def canonical(url: str) -> str:
    match = OFFICIAL_PATH.match(url)
    return match[1].rstrip("/") if match else ""


def structural_id(path: str) -> str:
    return re.sub(EDITION_SUFFIX, "", path)


def digest(path: Path) -> str:
    with path.open("rb") as stream:
        result = sha256()
        while chunk := stream.read(1024 * 1024):
            result.update(chunk)
    return result.hexdigest()


def lex_inputs(con: duckdb.DuckDBPyConnection, cache: Path, snapshot: date) -> dict:
    location = lex_directory(cache, snapshot)
    manifest = lex_manifest(cache, snapshot)
    source_files = {}
    for collection in ("legislation", "legislation_section", "amendment"):
        files = manifest["collections"][collection]["files"]
        paths = []
        for item in sorted(files, key=lambda row: row["name"]):
            path = location / item["name"]
            if not path.is_file() or path.stat().st_size != item["bytes"]:
                raise ValueError(f"Missing or incomplete Lex file {path}. Run audit.sources lex --all-years.")
            paths.append(str(path))
            source_files[lex_url(manifest, item)] = digest(path)
        con.read_parquet(paths, union_by_name=True).create_view(collection)
        rows = con.execute(f"select count(*) from {collection}").fetchone()
        if rows != (manifest["collections"][collection]["total_records"],):
            raise ValueError(f"Lex row count differs from the manifest for {collection}: {rows}")

    con.execute(f"""
        create macro canonical(value) as
            case when regexp_matches(value, '{URL_HOST}', 'i')
            then rtrim(regexp_replace(regexp_replace(value, '{URL_HOST}', '', 'i'), '[?#].*$', ''), '/')
            else '' end;
        create macro is_act(value) as regexp_full_match(value, '{ACT}');
        create macro parent_act(value) as regexp_extract(value, '^({ACT})(?:/|$)', 1);
    """)
    con.execute("""
        create table catalogue as
        select act, split_part(act,'/',1) as series, min(year) as catalogue_year,
               min(try_cast(enactment_date as date)) as enacted, min(title) as title,
               string_agg(distinct status, ',' order by status) as edition
        from (select canonical(id) as act, * from legislation)
        where is_act(act) group by act;
        create temp table units as
        select case when is_act(act) then act else '' end as act,
               case when not is_act(act) then coalesce(legislation_id, id, '')
                    when starts_with(path, act || '/') then path else act end as path,
               text, case
                   when not is_act(act) and provenance_source = 'llm_ocr' then 'unlinked_lex_ocr'
                   when not is_act(act) then 'unlinked_lex'
                   when provenance_source = 'llm_ocr' then 'lex_ocr'
                   else 'lex' end as origin,
               split_part(act, '/', 2) as year_token
        from (select canonical(coalesce(legislation_id, '')) as act, canonical(id) as path, * from legislation_section);
    """)
    return {"lex_manifest_sha256": digest(location / "manifest.json"), "lex_files_sha256": source_files,
            "lex_export_generated_at": manifest["generated_at"]}


def mirror_fields(header: str) -> dict[str, str]:
    fields = {}
    for key, value in MIRROR_FIELD.findall(header):
        try:
            fields[key] = json.loads(value)
        except json.JSONDecodeError:
            continue
    return fields


def mirror_units(act: str, text: str, root_kind: str):
    """Keep numbered body units and whole schedules; keep opaque text at its root."""
    location = act
    schedule = False
    lines: list[str] = []
    for line in text.splitlines():
        number = MIRROR_NUMBER.fullmatch(line)
        heading = MIRROR_SCHEDULE.fullmatch(line)
        if MIRROR_END.fullmatch(line):
            break
        if heading or (number and not schedule):
            if any(part.strip() for part in lines):
                yield location, "\n".join(lines)
            lines = []
            if heading:
                schedule = True
                location = act + "/schedule" + (f"/{heading[1]}" if heading[1] else "")
            elif number and root_kind:
                location = f"{act}/{root_kind}/{number[1].upper()}"
            continue
        lines.append(line)
    if any(part.strip() for part in lines):
        yield location, "\n".join(lines)


def stage_mirror(con: duckdb.DuckDBPyConnection, archive: Path, scratch: Path) -> dict:
    seen = {act for (act,) in con.execute("""
        select distinct act from units where length(trim(coalesce(text, ''))) >= 12
    """).fetchall()}
    titles_path = scratch / "mirror_docs.csv"
    text_path = scratch / "mirror_units.jsonl"
    with (
        tarfile.open(archive, "r|gz") as members,
        titles_path.open("w", newline="", encoding="utf-8") as titles_file,
        text_path.open("w", newline="", encoding="utf-8") as text_file,
    ):
        titles = csv.writer(titles_file)
        for member in members:
            if not member.isfile() or not member.name.endswith(".md") or not 0 < member.size <= 64 * 1024**2:
                continue
            entry = members.extractfile(member)
            if entry is None:
                continue
            header_start = entry.readline()
            if header_start.rstrip() != b"---":
                continue
            header = []
            for line in entry:
                if line.rstrip() == b"---":
                    break
                header.append(line.decode("utf-8", errors="replace"))
            fields = mirror_fields("".join(header))
            act = canonical(fields.get("source", ""))
            if ACT_ID.fullmatch(act) is None or act in seen or fields.get("language") == "cy":
                continue
            body = entry.read().decode("utf-8", errors="replace")
            if not body.strip():
                continue
            title = fields.get("title", "")
            edition = fields.get("document_status", "")
            year_token = act.split("/")[1]
            made = fields.get("publication_date", "")
            titles.writerow((act, title, year_token, made, edition))
            if fields.get("document_category") == "primary":
                kind = "section"
            else:
                # The converter renders all numbering as headings without the CLML kind.
                # Keep the item text without inferring regulation, article or rule URIs.
                kind = ""
            for path, content in mirror_units(act, body, kind):
                row = {"act": act, "path": path, "text": content, "year_token": year_token}
                text_file.write(json.dumps(row, ensure_ascii=False) + "\n")
            seen.add(act)
    con.execute("""
        insert into catalogue
        select column0, split_part(column0,'/',1), try_cast(column2 as bigint),
               try_cast(column3 as date), column1, column4
        from read_csv(?, header=false, delim=',', quote='"', escape='"', auto_detect=false, columns={
            'column0':'VARCHAR','column1':'VARCHAR','column2':'VARCHAR','column3':'VARCHAR','column4':'VARCHAR'
        }) as m where not exists (select 1 from catalogue c where c.act = m.column0)
    """, [str(titles_path)])
    if text_path.stat().st_size:
        con.execute("""
            insert into units select act, path, text, 'mirror', year_token
            from read_json(?, format='newline_delimited', maximum_object_size=67108864,
                           columns={'act':'VARCHAR','path':'VARCHAR','text':'VARCHAR','year_token':'VARCHAR'})
        """, [str(text_path)])
    checksum = digest(archive)
    if checksum == MIRROR_SHA256:
        return {"legalize_revision": MIRROR_REVISION, "legalize_url": MIRROR_URL, "legalize_sha256": checksum}
    return {"local_mirror_archive": archive.name, "legalize_sha256": checksum}


def stage_live_lex(con: duckdb.DuckDBPyConnection, directory: Path) -> dict:
    manifest_path = directory / "manifest.json"
    manifest = json.loads(manifest_path.read_bytes())
    paths = []
    expected = 0
    for year, stats in sorted(manifest["years"].items()):
        path = directory / f"{year}.jsonl.gz"
        if digest(path) != stats["sha256"]:
            raise ValueError(f"Live Lex file does not match the saved receipt: {path}")
        paths.append(str(path))
        expected += stats["records"]
    con.execute(r"""
        create temp table live_sections as
        select canonical(coalesce(legislation_id, '')) as act, canonical(id) as path,
               legislation_id, id, text, provenance_source, legislation_year,
               try_cast(regexp_extract(filename, '([0-9]{4})\.jsonl\.gz$', 1) as bigint) as requested_year
        from read_json(?, format='newline_delimited', columns={
            'legislation_id':'VARCHAR', 'id':'VARCHAR', 'text':'VARCHAR', 'provenance_source':'VARCHAR',
            'legislation_year':'BIGINT'
        }, filename=true)
    """, [paths])
    if con.execute("select count(*) from live_sections").fetchone() != (expected,):
        raise ValueError("Live Lex row count differs from the saved receipt")
    con.execute("""
        insert into units
        select case when is_act(act) then act else '' end,
               case when not is_act(act) then coalesce(legislation_id, id, '')
                    when starts_with(path, act || '/') then path else act end,
               text,
               case when not is_act(act) and provenance_source = 'llm_ocr' then 'unlinked_lex_live_ocr'
                    when not is_act(act) then 'unlinked_lex_live'
                    when provenance_source = 'llm_ocr' then 'lex_live_ocr'
                    else 'lex_live' end,
               split_part(act,'/',2)
        from live_sections where legislation_year = requested_year;
        drop table live_sections;
    """)
    return {"lex_live_receipt_sha256": digest(manifest_path), "lex_live": manifest}


def stage_graph(con: duckdb.DuckDBPyConnection, archive: Path, scratch: Path) -> dict:
    # Copy with a fixed output name. The archive's member names never touch the filesystem.
    graph_nodes = scratch / "graph_nodes.tsv"
    with ZipFile(archive) as zipped, zipped.open("core/nodes.tsv") as source, graph_nodes.open("wb") as target:
        while chunk := source.read(1024 * 1024):
            target.write(chunk)
    con.execute("""
        create temp table graph as
        select canonical(id) as path, type, text, label, legislation_title
        from read_csv(?, delim='\t', header=true, all_varchar=true, max_line_size=67108864)
        where type in ('legislation','section','schedule') and canonical(id) <> '';
    """, [str(graph_nodes)])
    con.execute("""
        create temp table available as
        select distinct parent_act(path) as act from graph g
        where parent_act(path) <> '' and not exists (
            select 1 from units u where u.act = parent_act(g.path) and length(trim(coalesce(u.text,''))) >= 12
        );
        insert into catalogue
        select path, split_part(path,'/',1), try_cast(split_part(path,'/',2) as bigint),
               null, min(legislation_title), null
        from graph g where type = 'legislation' and is_act(path)
            and not exists (select 1 from catalogue c where c.act = g.path)
        group by path;
        insert into units
        select a.act, g.path, g.text, 'graph', split_part(a.act,'/',2)
        from graph g join available a on a.act = parent_act(g.path)
        where g.type in ('section','schedule') and length(trim(g.text)) >= 12 and trim(g.text) <> trim(g.label);
        drop table graph;
        drop table available;
    """)
    graph_nodes.unlink()
    checksum = digest(archive)
    if checksum == GRAPH_SHA256:
        return {"lex_graph_revision": GRAPH_REVISION, "lex_graph_url": GRAPH_URL, "lex_graph_sha256": checksum}
    return {"local_graph_archive": archive.name, "lex_graph_sha256": checksum}
