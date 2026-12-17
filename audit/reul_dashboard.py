"""Reconcile June 2026 assimilated-law records with scoped source evidence."""

import argparse
import csv
import gzip
import json
import subprocess
import unicodedata
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from io import StringIO
from itertools import batched
from pathlib import Path
from urllib.request import urlopen

from .bulk import json_file
from .clml import omitted_stub, plain
from .primary_scope import write_rows
from .reul_audit import AS_OF, RESULT, plate_text
from .sources import ATOM, CACHE, LEG, OPEN_SEARCH, TNA, OfficialSources, identifier

DASHBOARD = (
    "https://assets.publishing.service.gov.uk/media/6a55eabd1228eb26a4cab8d9/"
    "reul_dashboard_update_december_2025_June_2026.csv"
)
DASHBOARD_SHA256 = "a096295ed29e8b5609243ca98fc50f1efc375813008f2f293b10a88d76fb6b0f"
PUBLISHED = {"Unchanged": 4221, "Amended": 929, "Repealed": 1634, "Replaced": 62, "Expired": 75}
PUBLISHED_REPORT = (
    "https://assets.publishing.service.gov.uk/media/6a54b938c3d64d94cacab81a/"
    "assimilated_law_parliamentary_report_december_2025_to_june_2026.pdf#page=13"
)
FINANCIAL_NOTE = "Repealed subject to commencement by the Financial Services and Markets Act 2023."
FSMA = "ukpga/2023/29"
APPOINTMENTS = f"{TNA}/uksi/data.feed?title=Financial+Services+and+Markets+Act+2023+%28Commencement&results-count=100"
APPOINTMENTS_SHA256 = "f99e355a90616789433f65e5ada3a782f9d7b7621dcd0f9ee85387a56cd665f2"
DERIVATIVES = "uksi/2019/335"
ORDER = "uksi/2026/1266"
MODEL = Path("UKLaw/Legislation/AssimilatedLawCatalogue.lean")


def title_key(text):
    return plain(unicodedata.normalize("NFKC", text)).casefold().rstrip(".")


def read_dashboard(file: Path, download: bool) -> list[dict]:
    if file.exists():
        payload = file.read_bytes()
    elif download:
        with urlopen(DASHBOARD, timeout=30) as reply:
            payload = reply.read()
    else:
        raise FileNotFoundError(f"Dashboard CSV absent from cache at {file}")
    if sha256(payload).hexdigest() != DASHBOARD_SHA256:
        raise ValueError(f"CSV checksum differs from the pinned June 2026 dashboard: {DASHBOARD}")
    if not file.exists():
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_bytes(payload)

    rows = []
    with StringIO(payload.decode("cp1252"), newline="") as stream:
        for line, row in enumerate(csv.DictReader(stream), 1):
            name, status = row["REUL Name"], row["REUL status"]
            if not name or status not in PUBLISHED or None in row:
                raise ValueError(f"Unexpected dashboard entry at data row {line}")
            note = row["Changes to REUL - details "]
            rows.append({
                "row": line, "title": name, "status": status, "department": row["New Lead Dept "],
                "territory": row["Territorial Application of REUL"], "recorded_change": row["Amended/Repeal/Replaced"],
                "change_note": note, "new_legislation": row["New legislation"],
                "financial_commencement_note": note.strip().startswith(FINANCIAL_NOTE),
            })
    if Counter(row["status"] for row in rows) != PUBLISHED:
        raise ValueError("Dashboard status count differs from the Parliamentary report")
    return rows


def crosswalk(rows, path: Path) -> list[dict]:
    by_title = defaultdict(list)
    for row in rows:
        by_title[title_key(row["title"])].append(row["row"])
    with gzip.open(path, "rt", encoding="utf-8") as source:
        return [
            {"schedule_row": row["row"], "title": row["title"], "item": row["item"],
             "dashboard_rows": by_title.get(title_key(row["title"]), [])}
            for row in map(json.loads, source)
        ]


def named_appointment_sources(sources):
    feed = sources.read(APPOINTMENTS)
    if feed.digest != APPOINTMENTS_SHA256:
        raise ValueError("The captured commencement title catalogue differs from its receipt")
    entries = feed.root.findall(ATOM + "entry")
    if len(entries) != 17 or len(entries) != int(feed.root.findtext(OPEN_SEARCH + "totalResults", "-1")):
        raise ValueError("Commencement title catalogue is incomplete")
    results = []
    for entry in entries:
        item = identifier(entry.findtext(ATOM + "id", ""))
        cap = sources.document(item, "made")
        results.append({
            "item": item, "title": entry.findtext(ATOM + "title"), "url": cap.url, "sha256": cap.digest,
        })
    if len({row["item"] for row in results}) != len(results):
        raise ValueError("Duplicate appointment in the captured title results")
    return results


def derivatives_appointment(rows, sources):
    parts = sources.document(f"{FSMA}/schedule/1", str(AS_OF))
    subordinate = next(node for node in parts.root.iter(LEG + "Part") if node.get("id") == "schedule-1-part-2")
    citations = [
        node for node in subordinate.iter(LEG + "Citation") if identifier(node.get("URI", "")) == DERIVATIVES
    ]
    if len(citations) != 1:
        raise ValueError("Expected one printed S.I. 2019/335 citation in FSMA Schedule 1 Part 2")
    appointment = sources.document(ORDER, "made")
    scope = plate_text(appointment, "regulation-2-b")
    title = scope.partition("the revocation of Part 5 of the ")[2].removesuffix(".")
    labelled_rows = [row for row in rows if title_key(row["title"]) == title_key(title)]
    if len(labelled_rows) != 1 or not labelled_rows[0]["financial_commencement_note"]:
        raise ValueError("Unable to match the appointment instrument to the dashboard title")

    section_one = sources.document(f"{FSMA}/section/1", str(AS_OF))
    required = [
        (appointment, "regulation-2", "come into force on 1st January 2027"),
        (appointment, "regulation-2-a", "section 1(1)"),
        (appointment, "regulation-2-a", "so far as it relates to the provision in paragraph (b)"),
        (appointment, "regulation-2-b", "in Part 2 (subordinate legislation) of Schedule 1"),
        (section_one, "section-1-1", "legislation referred to in Schedule 1"),
        (section_one, "section-1-4", "continued effect of any amendments"),
        (sources.document(f"{FSMA}/section/86", str(AS_OF)), "section-86-3", "as the Treasury may by regulations appoint"),
    ]
    for capture, address, phrase in required:
        if phrase not in plate_text(capture, address):
            raise ValueError(f"Appointment reading differs at {capture.url} {address}")
    editions = []
    for day in (str(AS_OF), "2027-01-01"):
        capture = sources.document(f"{DERIVATIVES}/part/5", day)
        regulations = [
            node.get("id") for part in capture.root.iter(LEG + "Part") if part.get("id") == "part-5"
            for node in part.iter(LEG + "P1") if not omitted_stub(node)
        ]
        if regulations != [f"regulation-{n}" for n in range(79, 85)]:
            raise ValueError(f"Part 5 evidence differs at {capture.url}")
        editions.append({"edition_requested": day, "published_text": regulations, "url": capture.url})
    return {
        "dashboard_row": labelled_rows[0]["row"], "item": DERIVATIVES, "appointment": ORDER,
        "provision": "regulation/2", "extent_of_revocation": "part/5", "appointed_day": "2027-01-01",
        "scope_wording": scope, "published_editions": editions,
    }


def prove_rows(rows, work: Path, jobs: int) -> list[dict]:
    work.mkdir(parents=True, exist_ok=True)
    batches = []
    for i, batch in enumerate(batched(rows, 128), 1):
        path = work / f"Catalogue{i:02}.lean"
        data = ",\n".join(
            f"  ⟨.{row['status'].lower()}, {str(row['financial_commencement_note']).lower()}⟩" for row in batch
        )
        counts = Counter(row["status"] for row in batch)
        notes = Counter(row["status"] for row in batch if row["financial_commencement_note"])
        trials = []
        for status in PUBLISHED:
            label = f".{status.lower()}"
            trials.extend((f"labelCount {label} rows = {counts[status]}",
                           f"financialNoteCount {label} rows = {notes[status]}"))
        path.write_text(
            "import UKLaw.Legislation.AssimilatedLawCatalogue\nopen UKLaw.AssimilatedLawCatalogue\n\n"
            f"private def rows : List CatalogueRow := [\n{data}\n]\n\n"
            + "theorem countsAgree :\n  " + " ∧\n  ".join(trials) + " := by decide +kernel\n",
            encoding="utf-8",
        )
        batches.append((path, len(batch), counts, notes))

    def check(info):
        path, count, labels, notes = info
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "sha256": sha256(path.read_bytes()).hexdigest(), "rows": count,
                "label_counts": {s: labels[s] for s in PUBLISHED}, "financial_notes": {s: notes[s] for s in PUBLISHED}}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(check, batches))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--csv", type=Path, default=CACHE / "reul-dashboard/final.csv")
    parser.add_argument("--work", type=Path, default=CACHE / "reul-dashboard/proof")
    parser.add_argument("--output", type=Path, default=RESULT / "dashboard")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    rows = read_dashboard(args.csv, args.download)
    links = crosswalk(rows, RESULT / "schedule-ledger.jsonl.gz")
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    catalogue = named_appointment_sources(sources)
    case = derivatives_appointment(rows, sources)
    proofs = prove_rows(rows, args.work, args.jobs)
    args.output.mkdir(parents=True, exist_ok=True)
    write_rows(args.output / "dashboard-ledger.jsonl.gz", rows)
    write_rows(args.output / "schedule-crosswalk.jsonl.gz", links)
    json_file(args.output / "coverage.json", {
        "dashboard": {"url": DASHBOARD, "sha256": DASHBOARD_SHA256, "as_of": "2026-06-23",
                      "report": PUBLISHED_REPORT, "rows": len(rows), "labels": PUBLISHED,
                      "financial_notes": {s: sum(batch["financial_notes"][s] for batch in proofs) for s in PUBLISHED}},
        "schedule_title_matches": {
            "schedule_rows": len(links), "unique": sum(len(row["dashboard_rows"]) == 1 for row in links),
            "multiple": sum(len(row["dashboard_rows"]) > 1 for row in links),
            "no_match": sum(not row["dashboard_rows"] for row in links),
        },
        "case": case, "official_sources": sources.used, "named_appointments": catalogue,
        "model_sha256": sha256(MODEL.read_bytes()).hexdigest(), "proof_batches": proofs,
    })
    print(f"Checked {len(rows):,} dashboard rows in Lean across {len(proofs)} batches.")


if __name__ == "__main__":
    main()
