"""Capture official EU publication metadata for the screened Lex identifiers."""

import argparse
import csv
import gzip
import io
import json
import re
import time
from datetime import UTC, datetime
from hashlib import sha256
from itertools import batched
from pathlib import Path
from tempfile import NamedTemporaryFile
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen

import duckdb

from .bulk import json_file
from .primary_scope import DEFAULT_RUN
from .sources import CACHE

ENDPOINT = "https://publications.europa.eu/webapi/rdf/sparql"
CELLAR = "http://publications.europa.eu/resource/cellar/"
CDM = "http://publications.europa.eu/ontology/cdm#"
SERIES = {"eur": "R", "eudn": "D", "eudr": "L"}
WORK = CACHE / "eu-cellar"
FIELDS = ("id", "work", "p", "o", "axiom", "kind", "comment")
CELEX = re.compile(r"3[0-9]{4}[RDL][0-9]{4,}")
ANNOTATION = "http://publications.europa.eu/ontology/annotation#"
PROPERTIES = (
    "resource_legal_id_celex", "work_date_document", "work_has_resource-type",
    "resource_legal_date_entry-into-force", "resource_legal_date_end-of-validity",
    "resource_legal_date_notification", "resource_legal_date_publication", "resource_legal_in-force",
    "resource_legal_addressee_agent", "resource_legal_eli",
)


def celex_candidate(item):
    match = re.fullmatch(r"(eur|eudn|eudr)/([0-9]{4})/([0-9]+)", item)
    if match is None:
        raise ValueError(f"No CELEX number pattern for {item!r}")
    return f"3{match[2]}{SERIES[match[1]]}{int(match[3]):04}"


def lex_inventory(database):
    with duckdb.connect(str(database), read_only=True) as db:
        rows = db.execute("""
            select act, enacted::varchar, title, edition
            from catalogue
            where series in ('eur', 'eudn', 'eudr')
            order by act
        """).fetchall()
    if not rows or len({row[0] for row in rows}) != len(rows):
        raise ValueError("The Lex inventory is empty or has repeated identifiers")
    return [{"item": act, "lex_document_day": enacted, "lex_title": title, "lex_edition": edition,
             "celex": celex_candidate(act)} for act, enacted, title, edition in rows]


def query_for(identifiers):
    if not identifiers or any(not CELEX.fullmatch(item) for item in identifiers):
        raise ValueError("Invalid CELEX query identifiers")
    values = " ".join(f'"{item}"^^xsd:string' for item in identifiers)
    predicates = " ".join(f"cdm:{name}" for name in PROPERTIES)
    return f"""PREFIX cdm: <{CDM}>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX note: <{ANNOTATION}>
SELECT DISTINCT ?id ?work ?p ?o ?axiom ?kind ?comment WHERE {{
  VALUES ?id {{ {values} }}
  ?work cdm:resource_legal_id_celex ?id .
  {{
    VALUES ?p {{ {predicates} }}
    ?work ?p ?o .
    OPTIONAL {{
      ?axiom owl:annotatedSource ?work ; owl:annotatedProperty ?p ; owl:annotatedTarget ?o .
      OPTIONAL {{ ?axiom note:type_of_date ?kind }}
      OPTIONAL {{ ?axiom note:comment_on_date ?comment }}
    }}
  }} UNION {{
    ?expression cdm:expression_belongs_to_work ?work ;
        cdm:expression_uses_language <http://publications.europa.eu/resource/authority/language/ENG> ;
        cdm:expression_title ?o .
    BIND(cdm:expression_title AS ?p)
  }}
}}
ORDER BY ?id ?work ?p ?o ?kind ?comment
LIMIT 10000
"""


def csv_rows(data, identifiers):
    reader = csv.DictReader(io.StringIO(data.decode("utf-8-sig"), newline=""))
    allowed = set(identifiers)
    if tuple(reader.fieldnames or ()) != FIELDS:
        raise ValueError("The Cellar response is missing its expected CSV headers")
    rows = list(reader)
    if len(rows) >= 10000:
        raise ValueError("Cellar returned a capped batch")
    for row in rows:
        if (row["id"] not in allowed or not row["work"].startswith(CELLAR)
                or not row["p"].startswith(CDM) or None in row or None in row.values()):
            raise ValueError(f"Unexpected Cellar record: {row}")
    return rows


def request_batch(query):
    request = Request(ENDPOINT, data=urlencode({"query": query, "format": "text/csv"}).encode("ascii"),
                      headers={"Accept": "text/csv", "User-Agent": "UK-Legislation-Lean-Audit/0.1"})
    for attempt in range(3):
        try:
            with urlopen(request, timeout=40) as response:
                if response.headers.get("X-SQL-State") or response.headers.get("X-SPARQL-MaxRows"):
                    raise ValueError("Cellar reported a partial query response")
                return response.read()
        except HTTPError as error:
            if error.code not in (429, 500, 502, 503, 504) or attempt == 2:
                raise
            retry = error.headers.get("Retry-After", "")
            time.sleep(int(retry) if retry.isdigit() else 5 * (attempt + 1))
        except (URLError, TimeoutError):
            if attempt == 2:
                raise
            time.sleep(5 * (attempt + 1))
    raise RuntimeError("Cellar retry loop did not return a response")


def collect(rows, work, batch_size):
    work.mkdir(parents=True, exist_ok=True)
    captures = []
    identifiers = sorted({row["celex"] for row in rows})
    for index, batch in enumerate(batched(identifiers, batch_size), 1):
        query = query_for(batch)
        query_id = sha256(query.encode()).hexdigest()
        payload = work / f"{query_id}.csv.gz"
        receipt_path = work / f"{query_id}.json"
        if payload.is_file() and receipt_path.is_file():
            saved = json.loads(receipt_path.read_text())
            data = gzip.decompress(payload.read_bytes())
            if saved["sha256"] != sha256(data).hexdigest() or saved["identifiers"] != list(batch):
                raise ValueError(f"Cellar capture differs from its receipt: {payload}")
        else:
            data = request_batch(query)
            csv_rows(data, batch)
            saved = {"identifiers": list(batch), "query_sha256": query_id, "sha256": sha256(data).hexdigest(),
                     "captured_at": datetime.now(UTC).isoformat(timespec="seconds")}
            with NamedTemporaryFile(dir=work, delete=False) as temp:
                temp.write(gzip.compress(data, mtime=0))
            Path(temp.name).replace(payload)
            json_file(receipt_path, saved)
            time.sleep(0.65)
        captures.append(saved)
        if index % 10 == 0 or index * batch_size >= len(identifiers):
            print(f"Captured queries for {min(index * batch_size, len(identifiers)):,} of {len(identifiers):,} CELEX candidates",
                  flush=True)
    json_file(work / "batches.json", {"endpoint": ENDPOINT, "requests": captures})


def read_batches(path, work):
    manifest = json.loads(path.read_text())
    if manifest["endpoint"] != ENDPOINT:
        raise ValueError("Expected the Publications Office Cellar endpoint")
    requested = set()
    for saved in manifest["requests"]:
        identifiers = saved["identifiers"]
        query_id = sha256(query_for(identifiers).encode()).hexdigest()
        if query_id != saved["query_sha256"] or requested.intersection(identifiers):
            raise ValueError("Unexpected Cellar query receipt")
        requested.update(identifiers)
        data = gzip.decompress((work / f"{query_id}.csv.gz").read_bytes())
        if sha256(data).hexdigest() != saved["sha256"]:
            raise ValueError(f"Cellar response hash differs for {query_id}")
        yield saved, csv_rows(data, identifiers)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--db", type=Path, default=DEFAULT_RUN / "corpus.duckdb")
    parser.add_argument("--out", type=Path, default=WORK)
    parser.add_argument("--batch-size", type=int, default=120)
    parser.add_argument("--item", action="append", default=[])
    args = parser.parse_args()
    if not 1 <= args.batch_size <= 120:
        parser.error("Provide a batch size of 1–120")
    inventory = lex_inventory(args.db)
    if args.item:
        inventory = [row for row in inventory if row["item"] in args.item]
        if {row["item"] for row in inventory} != set(args.item):
            parser.error("Some identifiers are absent from the EU-origin Lex inventory")
    collect(inventory, args.out, args.batch_size)


if __name__ == "__main__":
    main()
