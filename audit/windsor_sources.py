"""Read Windsor Framework annexes and collect their EU amendment leads."""

import argparse
import csv
import gzip
import io
import re
import time
from collections import defaultdict
from hashlib import sha256
from itertools import batched
from urllib.parse import unquote
from xml.etree import ElementTree as ET

from .bulk import json_file
from .clml import plain
from .eu_cellar import CDM, ENDPOINT, request_batch
from .sources import CACHE

WORK = CACHE / "windsor"
XHTML = "{http://www.w3.org/1999/xhtml}"
CONSOLIDATION = "02020W/TXT — EN — 03.02.2026"
CONSOLIDATED_CELEX = "02020W%2FTXT-20260203"
CONSOLIDATED_URL = f"https://publications.europa.eu/resource/celex/{CONSOLIDATED_CELEX}"
ANNEX_HEADER = re.compile(r"ANNEX ([1-7])")
HEADING = re.compile(r"^([0-9]+(?:\.[0-9]+)*)\.?\s+")
ACT_NUMBER = re.compile(
    r"(?P<form>Regulation|Directive|Decision)\b(?:\s*\([^)]+\))?\s+"
    r"(?P<number_prefix>No\.?\s+)?(?P<first>\d{1,5})/(?P<second>\d{1,5})(?:/[A-Z]+)?\b",
    re.IGNORECASE,
)
SCOPE_WORDING = re.compile(
    r"^(?:Articles?|Parts?|Chapters?|Sections?|Titles?)\s+.+?\s+of\s+"
    r"|\b(?:with the exception of|insofar as|in so far as)\b", re.IGNORECASE,
)
SERIES = {"regulation": "R", "directive": "L", "decision": "D"}
STATE_AID_DECISIONS = {
    "#E0525": ("32012D0021", "Commission Decision of 20 December 2011", "OJ L 7, 11.1.2012, p. 3"),
    "#E0554": ("32010D0787", "Council Decision of 10 December 2010", "OJ L 336, 21.12.2010, p. 24"),
}
SUPPORTING_ACTS = {"32009R1186", "32019R1020", "32019R2124", "32024R1689", "32024R3015", "32026R2108"}
EDGES = ("resource_legal_amends_resource_legal", "resource_legal_repeals_resource_legal",
         "resource_legal_implicitly_repeals_resource_legal", "resource_legal_corrects_resource_legal",
         "resource_legal_based_on_resource_legal")
EDGE_FIELDS = ("base", "relation", "successor", "adopted", "issuePublication", "actPublication")


def words(node):
    return plain("".join(node.itertext()))


def resource_id(node):
    uri = node.get("href", "")
    return unquote(uri.rsplit("/celex/", 1)[-1]) if "/celex/" in uri else ""


def annex_container(path):
    root = ET.parse(path).getroot()
    if not any(words(node).startswith(CONSOLIDATION) for node in root.iter(XHTML + "title")) and not any(
        words(node).startswith(CONSOLIDATION) for node in root.iter(XHTML + "p") if node.get("class") == "reference"
    ):
        raise ValueError(f"{path}: wrong consolidation date or identifier")
    [container] = [node for node in root.iter(XHTML + "div") if node.get("class") == "eli-container"
                   and any(child.tag == XHTML + "p" and words(child) == "ANNEX 2" for child in node)]
    return list(container)


def article_passages(nodes):
    end = next(position for position, node in enumerate(nodes) if words(node) == "ANNEX 1")
    articles = [(position, int(match[1])) for position, node in enumerate(nodes[:end])
                if node.get("class") == "title-article-norm"
                if (match := re.fullmatch(r"Article ([0-9]+)", words(node)))]
    if [number for _, number in articles] != list(range(1, 20)):
        raise ValueError("The Framework article sequence differs from the consolidation")
    return {str(number): [words(node) for node in nodes[position:finish] if node.get("class") != "modref"]
            for (position, number), (finish, _) in zip(articles, [*articles[1:], (end, None)], strict=True)}


def printed_celex(text):
    if text.startswith(("Obligations stemming from", "Restrictive measures", "Commission notice",
                        "Commission Notice", "Commission communication", "Commission Communication",
                        "Communication ", "Community guidelines", "European Union guidelines", "Guidelines ", "Notice ")):
        return ""
    if not (match := ACT_NUMBER.search(text)):
        return ""
    front = text[:match.start()].casefold()
    if match["number_prefix"] or (len(match["second"]) == 4 and len(match["first"]) < 4):
        serial, year = match["first"], match["second"]
    else:
        year, serial = match["first"], match["second"]
    if len(year) not in (2, 4):
        return ""
    full_year = int(year) if len(year) == 4 else int(year) + (1900 if int(year) >= 52 else 2000)
    if not 1952 <= full_year <= 2026:
        return ""
    kind = "F" if "framework" in front and match["form"].lower() == "decision" else SERIES[match["form"].lower()]
    return f"3{full_year}{kind}{int(serial):04}"


def entry_kind(text, celex):
    if celex:
        return "namedAct"
    if text.startswith(("Article ", "Articles ")) and "TFEU" in text:
        return "treatyProvision"
    if text.startswith(("Obligations stemming from", "Restrictive measures")):
        return "sourceClass"
    if re.match(r"^(?:(?:Commission|European Union|Community) )?(?:communication|notice|guidelines|framework)\b",
                text, re.IGNORECASE):
        return "guidanceOrNotice"
    return "identityNeedsReview"


def annex_rows(nodes):
    inside = False
    heading, anchor = "", "12020W/TXT"
    annex, ordinal = 0, 0
    rows = []
    heading_notes = defaultdict(list)
    headings = defaultdict(dict)
    for node in nodes:
        label = words(node)
        if (match := ANNEX_HEADER.fullmatch(label)) and node.tag == XHTML + "p":
            annex, heading, ordinal = int(match[1]), "", 0
            inside = 1 <= annex <= 5
            continue
        if not inside:
            continue
        classes = node.get("class", "")
        if classes.startswith("title-gr-seq-level-") and (match := HEADING.match(label)):
            heading, ordinal = match[1], 0
            headings[str(annex)][heading] = {"wording": label, "location": node.get("id", "")}
        elif classes == "modref":
            references = [rid for a in node.iter(XHTML + "a") if (rid := resource_id(a))]
            if references:
                [anchor] = references
        elif classes == "grid-container grid-list":
            ordinal += 1
            first, *notes = list(node[1])
            title = words(first)
            refs = [a.get("href", "") for a in first.iter(XHTML + "a") if a.get("href", "").startswith("#E")]
            celex = printed_celex(title)
            for ref in refs:
                decision = STATE_AID_DECISIONS.get(ref)
                if decision and annex == 5 and title.startswith(decision[1]):
                    celex = decision[0]
            conditions = [words(p) for p in notes if p.get("class") != "modref" and words(p)]
            scoped_list = bool(conditions or SCOPE_WORDING.search(title))
            rows.append({"annex": annex, "heading": heading, "indent": ordinal, "wording": title, "celex": celex,
                         "kind": entry_kind(title, celex), "direct_scope_qualification": scoped_list,
                         "entry_notes": conditions, "footnote_ids": refs, "consolidation_authority": anchor})
        elif classes == "norm" and label:
            heading_notes[(annex, heading)].append(label)
    for row in rows:
        row["heading_notes"] = list(heading_notes[(row["annex"], "")])
        if row["heading"]:
            row["heading_notes"] += heading_notes[(row["annex"], row["heading"])]
    return rows, headings


def edge_query(identifiers):
    if not identifiers or any(not re.fullmatch(r"3\d{4}[RDLF]\d{4,5}", ident) for ident in identifiers):
        raise ValueError("Invalid annex act identifiers")
    values = " ".join(f'"{item}"^^xsd:string' for item in identifiers)
    predicates = " ".join(f"cdm:{name}" for name in EDGES)
    return f"""PREFIX cdm: <{CDM}>
PREFIX xsd: <http://www.w3.org/2001/XMLSchema#>
SELECT DISTINCT ?base ?relation ?successor ?adopted ?issuePublication ?actPublication WHERE {{
  VALUES ?base {{ {values} }}
  VALUES ?relation {{ {predicates} }}
  ?prior cdm:resource_legal_id_celex ?base .
  ?later cdm:resource_legal_id_celex ?successor ; ?relation ?prior .
  OPTIONAL {{ ?later cdm:work_date_document ?adopted }}
  OPTIONAL {{
    ?later cdm:resource_legal_published_in_official-journal ?issue .
    ?issue cdm:work_date_document ?issuePublication .
  }}
  OPTIONAL {{ ?later cdm:official-journal-act_date_publication ?actPublication }}
}}
ORDER BY ?base ?relation ?successor ?issuePublication ?actPublication ?adopted
LIMIT 10000
"""


def collect_edges(identifiers, work):
    work.mkdir(parents=True, exist_ok=True)
    receipts = []
    for batch in batched(sorted(identifiers), 60):
        query = edge_query(batch)
        query_hash = sha256(query.encode()).hexdigest()
        source = work / f"{query_hash}.csv.gz"
        if source.is_file():
            data = gzip.decompress(source.read_bytes())
        else:
            data = request_batch(query)
            source.write_bytes(gzip.compress(data, mtime=0))
            time.sleep(0.7)
        count = len(edge_rows(data, batch))
        receipts.append({"identifiers": list(batch), "query_sha256": query_hash, "sha256": sha256(data).hexdigest(),
                         "rows": count, "size": len(data)})
        print(f"{len(receipts)} requests, {sum(prior['rows'] for prior in receipts)} Office links", flush=True)
    json_file(work / "sources.json", {"endpoint": ENDPOINT, "requests": receipts})


def edge_rows(data, identifiers):
    reader = csv.DictReader(io.StringIO(data.decode("utf-8-sig"), newline=""))
    allowed = set(identifiers)
    if tuple(reader.fieldnames or ()) != EDGE_FIELDS:
        raise ValueError("Unexpected Cellar relation CSV")
    rows = list(reader)
    if len(rows) >= 10000 or any(row["base"] not in allowed or row["relation"].removeprefix(CDM) not in EDGES
                                or not row["successor"] for row in rows):
        raise ValueError("Capped or unrelated Cellar relation result")
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect-edges", action="store_true")
    args = parser.parse_args()
    source = WORK / "consolidated.html"
    nodes = annex_container(source)
    rows, _ = annex_rows(nodes)
    json_file(WORK / "consolidation-annexes.json", {"source": CONSOLIDATED_URL, "sha256": sha256(source.read_bytes()).hexdigest(),
                                                 "rows": rows})
    print(f"{len(rows)} annex rows with {sum(bool(r['celex']) for r in rows)} named act entries", flush=True)
    if args.collect_edges:
        identifiers = {row["celex"] for row in rows if row["celex"]} | SUPPORTING_ACTS
        collect_edges(identifiers, WORK / "edges")


if __name__ == "__main__":
    main()
