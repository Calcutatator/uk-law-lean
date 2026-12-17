"""Reconcile primary legislation identifiers and check their commencement rules in Lean."""

import argparse
import csv
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict, dataclass
from datetime import date
from itertools import batched
from pathlib import Path

import duckdb

from .bulk_inputs import ACT_ID, canonical, digest, structural_id
from .clml import plain
from .semantic_sources import DATE_WORDS, MONTHS
from .sources import CACHE, LEG, META, TNA, OfficialSources

PRIMARY = frozenset({
    "aep", "aip", "anaw", "aosp", "apgb", "apni", "asc", "asp", "gbla", "gbppa",
    "mnia", "mwa", "nia", "ukcm", "ukla", "ukpga", "ukppa",
})
FIRST_YEAR = {"ukla": 1801, "ukpga": 1801, "ukppa": 1801, "asp": 1999, "ukcm": 1919,
              "apni": 1921, "nia": 1998, "mwa": 2007, "anaw": 2011, "asc": 2020}
DEFAULT_RUN = CACHE / "uk-verification-2026-12-11"
RESULTS = Path("results/2026-12-11")
RULE_SOURCES = tuple(Path(path) for path in (
    "ScopeAudit.lean", "UKLaw/Core.lean", "UKLaw/SourceDates.lean",
    "UKLaw/Interpretation/Commencement.lean", "UKLaw/Interpretation/Scope.lean",
    "UKLaw/Interpretation/PrimaryInventory.lean", "audit/primary_scope.py",
))
DEFAULT_MANIFESTS = [
    Path("results/2026-12-06/sources.json"),
    Path("results/2026-12-10/official-sources.json"),
    RESULTS / "dated-sources.json",
    RESULTS / "official-sources.json",
    RESULTS / "model-review/official-sources.json",
    Path("research/semantic-source-receipts.json"),
]
ROUTE_CODES = {
    "interpretation_act_1978_section_4", "interpretation_act_1978_section_23b", "scottish_act_2010",
    "scottish_order_1999", "welsh_act_2019", "northern_ireland_act_1954",
}
UNRESOLVED = {"requires_assent_date", "requires_identity", "requires_maker", "outside_model"}
REGNAL_SERIES = frozenset({"ukpga", "ukla", "ukppa", "ukcm"})
YEAR_CITATION_SERIES = frozenset({"ukpga", "ukla", "ukppa", "asp", "anaw", "asc"})
MAKERS = {"-": "unverified", "general_synod": "generalSynod", "church_assembly": "churchAssembly"}
CALENDAR = re.compile(r"[0-9]{4}-[0-9]{2}-[0-9]{2}")
ASSENT_DATE_WORDS = re.compile(
    r"\b(?:received (?:the )?Royal Assent|Royal Assent (?:was )?(?:given|received|signified))\s+"
    r"(?:on\s+)?" + DATE_WORDS.pattern, re.I,
)
PASSAGE_OR_ASSENT_WORDS = re.compile(r"\b(?:Bill|Royal Assent|passed by)\b", re.I)
SYNOD = re.compile(r"^a measure passed by (?:the )?general synod\b", re.I)
ASSEMBLY = re.compile(r"^a measure passed by (?:the )?(?:national assembly of the church of england|church assembly)\b", re.I)


@dataclass(frozen=True)
class XMLDate:
    url: str
    sha256: str
    metadata_dates: tuple[str, ...]
    printed_dates: tuple[str, ...]
    church_maker: str = "-"


@dataclass(frozen=True)
class LexDate:
    value: str
    year: int | None
    provenance: str


@dataclass(frozen=True)
class Assent:
    value: str = "-"
    basis: str = "missing"
    issues: tuple[str, ...] = ()


def primary_id(value: str) -> bool:
    return value.split("/", 1)[0] in PRIMARY and ACT_ID.fullmatch(value) is not None


def proper_date(value: str) -> date | None:
    try:
        return date.fromisoformat(value) if CALENDAR.fullmatch(value) else None
    except ValueError:
        return None


def calendar_id_year(act: str) -> int | None:
    parts = act.split("/")
    return int(parts[1]) if len(parts) == 3 and re.fullmatch(r"[0-9]{4}", parts[1]) else None


def scope_evidence(act: str, assent: Assent, has_official_identity: bool,
                   identity_flags: set[str], as_of: date) -> tuple[bool, str, str]:
    series = act.split("/", 1)[0]
    year = calendar_id_year(act)
    historical_year_alias = year is not None and year < 1963 and series in REGNAL_SERIES
    confirmed = has_official_identity or not (identity_flags or historical_year_alias)
    if not confirmed:
        return False, "-", "identity_unresolved"
    if assent.value != "-":
        return True, assent.value, "assent_date"
    if year and 1963 <= year <= as_of.year and series in YEAR_CITATION_SERIES:
        return True, str(year), "identifier_year"
    return True, "-", "assent_date_missing"


def date_is_plausible(act: str, value: str, as_of: date) -> bool:
    parsed = proper_date(value)
    year = calendar_id_year(act)
    return (parsed is not None and parsed <= as_of
            and parsed.year >= FIRST_YEAR.get(act.split("/", 1)[0], 1)
            and (year is None or parsed.year == year))


def reconcile(act: str, lex: list[LexDate], xml: list[XMLDate], as_of: date) -> Assent:
    metadata = {value for row in xml for value in row.metadata_dates}
    print_dates = {value for row in xml for value in row.printed_dates}
    lex_dates = {row.value for row in lex if row.value}
    issues: set[str] = set()
    if len(lex_dates) > 1:
        issues.add("lex_dates_disagree")
    if any(not date_is_plausible(act, value, as_of) for value in lex_dates):
        issues.add("implausible_lex_date")
    if any(row.year not in (None, 1900) and (value := proper_date(row.value)) is not None
           and value.year != row.year for row in lex):
        issues.add("lex_year_disagrees_with_date")
    if any(not date_is_plausible(act, value, as_of) for value in metadata | print_dates):
        issues.add("implausible_official_date")
    if len(metadata | print_dates) > 1:
        issues.add("official_dates_disagree")
    if (metadata or print_dates) and lex_dates and (metadata | print_dates) != lex_dates:
        issues.add("official_and_lex_dates_differ")
    if metadata or print_dates:
        # A disagreement in the publication remains visible and awaits adjudication
        # against the original print or another record of Royal Assent.
        if len(metadata | print_dates) != 1 or "implausible_official_date" in issues:
            return Assent(basis="official_conflict", issues=tuple(sorted(issues)))
        basis = ("official_metadata_and_preliminaries" if metadata and print_dates else
                 "official_metadata" if metadata else "official_preliminaries")
        return Assent(next(iter(metadata | print_dates)), basis, tuple(sorted(issues)))
    if len(lex_dates) == 1 and not issues:
        basis = "lex_ocr_metadata" if all(row.provenance == "llm_ocr" for row in lex if row.value) else "lex_metadata"
        return Assent(next(iter(lex_dates)), basis)
    return Assent(basis="lex_conflict" if lex_dates else "missing", issues=tuple(sorted(issues)))


def official_manifest_urls(paths: list[Path]) -> dict[str, str]:
    merged = {}
    for path in paths:
        data = json.loads(path.read_bytes())
        entries = (
            {entry["url"]: entry["sha256"] for entry in data["official_xml"]}
            if "official_xml" in data else data.get("legislation_gov_uk", data)
        )
        for url, checksum in entries.items():
            loc = canonical(url)
            owner = re.match(r"[a-z]+/", loc)
            if (not url.startswith(TNA + "/") or not loc.endswith("/data.xml")
                    or not owner or owner[0][:-1] not in PRIMARY):
                continue
            if url in merged and merged[url] != checksum:
                raise ValueError(f"Different receipts for {url}")
            merged[url] = checksum
    return merged


def printed_date(value: str) -> tuple[str, ...]:
    # Scottish preliminaries can state both the parliamentary vote and Royal Assent.
    # If there is a narrative label, only a date explicitly attached to assent qualifies.
    matches = (ASSENT_DATE_WORDS if PASSAGE_OR_ASSENT_WORDS.search(value) else DATE_WORDS).findall(value)
    found = set()
    for d, m, y in matches:
        try:
            found.add(date(int(y), MONTHS.index(m.capitalize()) + 1, int(d)).isoformat())
        except ValueError:
            continue
    return tuple(sorted(found))


def evidence_from_xml(src: OfficialSources, urls: dict[str, str], as_of: date
                      ) -> tuple[dict[str, list[XMLDate]], dict[str, str]]:
    observations: dict[str, list[XMLDate]] = defaultdict(list)
    names = {}
    for url, expected in sorted(urls.items()):
        capture = src.read(url)
        if capture.digest != expected:
            raise ValueError(f"Cached XML differs from its receipt for {url}")
        root = capture.root
        act = canonical(root.get("IdURI", ""))
        item = canonical(url).removesuffix("/data.xml")
        if (root.tag != LEG + "Legislation" or not primary_id(act)
                or not (item == act or item.startswith(act + "/"))):
            continue
        # Ignore future text views and metadata on related or quoted legislation.
        if any((value := proper_date(part)) is not None and value > as_of for part in item.split("/")):
            continue
        metadata = root.find(f"./{META}Metadata/{META}PrimaryMetadata")
        prelims = root.find(f"./{LEG}Primary/{LEG}PrimaryPrelims")
        if metadata is None:
            continue
        dates = tuple(node.attrib["Date"] for node in metadata.findall(META + "EnactmentDate")
                      if node.get("Date"))
        title = next((node.text for node in root.find(META + "Metadata")
                      if node.tag.endswith("}title") and node.text), "")
        if title:
            names.setdefault(act, title)
        assent = prelims.find(LEG + "DateOfEnactment") if prelims is not None else None
        long_title = prelims.find(LEG + "LongTitle") if prelims is not None else None
        printed = printed_date(plain("".join(assent.itertext()))) if assent is not None else ()
        wording = plain("".join(long_title.itertext())) if long_title is not None else ""
        maker = "general_synod" if SYNOD.search(wording) else "church_assembly" if ASSEMBLY.search(wording) else "-"
        observations[act].append(XMLDate(url, capture.digest, dates, printed, maker))
    return observations, names


def load_inventory(conn) -> tuple[dict, dict[str, list[LexDate]], dict[str, set[str]], list[dict]]:
    catalogue = {
        act: {"title": title or "", "catalogue_date_hint": enacted.isoformat() if enacted else "",
              "indexed_divisions": provisions, "catalogue_present": in_catalogue}
        for act, title, enacted, provisions, in_catalogue in conn.execute("""
            with indexed as (
                select act, count(*) as provisions from inventory group by act
            )
            select coalesce(c.act, i.act), c.title, c.enacted, coalesce(i.provisions, 0), c.act is not null
            from catalogue c full join indexed i using (act)
            where split_part(coalesce(c.act, i.act), '/', 1) in (select * from unnest(?))
        """, [sorted(PRIMARY)]).fetchall() if primary_id(act)
    }
    lex: dict[str, list[LexDate]] = defaultdict(list)
    identity: dict[str, set[str]] = defaultdict(set)
    unlinked = []
    for original_id, uri, kind, value, year, origin, title in conn.execute("""
        select id, uri, type, enactment_date, year, provenance_source, title from legislation
        where type in (select * from unnest(?))
        order by type, id, uri, enactment_date, title
    """, [sorted(PRIMARY)]).fetchall():
        act = canonical(original_id or "")
        published = structural_id(canonical(uri or "").removesuffix("/welsh"))
        reason = (
            "identifier_format" if not primary_id(act) else
            "series_disagrees" if kind != act.split("/", 1)[0] else
            "identity_disagrees" if published != act else ""
        )
        if reason:
            unlinked.append({"id": original_id, "uri": uri, "series": kind, "date": value,
                             "catalogue_year": year, "source": origin, "title": title, "reason": reason})
            if primary_id(act):
                identity[act].add(reason)
            continue
        catalogue.setdefault(act, {"title": title or "", "catalogue_date_hint": "",
                                   "indexed_divisions": 0, "catalogue_present": False})
        lex[act].append(LexDate(value or "", year, origin or "unspecified"))
    return catalogue, lex, identity, unlinked


def run_lean(rows: list[dict], binary: Path) -> None:
    expected = [row["act"] for row in rows]
    data = "".join(f'{row["act"]}\t{int(row["identity_usable"])}\t'
                   f'{row["route_time_input"]}\t{row["church_maker"]}\n' for row in rows)
    result = subprocess.run([str(binary.resolve())], input=data, text=True, capture_output=True, check=True)
    values = [line.split("\t") for line in result.stdout.splitlines()]
    if any(len(line) != 2 for line in values) or [line[0] for line in values] != expected:
        raise ValueError("Lean output identifiers differ from the input ledger")
    for row, (_, outcome) in zip(rows, values, strict=True):
        if outcome not in ROUTE_CODES | UNRESOLVED:
            raise ValueError(f"Unexpected primary route {outcome!r} for {row['act']}")
        row["route"] = outcome


def prove(rows: list[dict], directory: Path, jobs: int) -> list[dict]:
    directory.mkdir(parents=True, exist_ok=True)
    batches = []
    for batch_id, batch in enumerate(batched(rows, 192)):
        tuples = []
        for row in batch:
            iso = row["route_time_input"]
            if iso == "-":
                moment = ".unverified"
            elif len(iso) == 4:
                moment = f".withinYear {iso}"
            else:
                year, month, day = map(int, iso.split("-"))
                moment = f".day ⟨{year}, {month}, {day}, by decide +kernel⟩"
            tuples.append(
                f'  ("{row["act"]}", {str(row["identity_usable"]).lower()}, {moment}, '
                f'.{MAKERS[row["church_maker"]]}, "{row["route"]}")'
            )
        path = directory / f"Routes{batch_id:04}.lean"
        path.write_text(
            "import UKLaw.Interpretation.PrimaryInventory\n\n"
            "open UKLaw.Interpretation.Scope UKLaw.Interpretation.PrimaryInventory\n"
            "set_option maxHeartbeats 0\nset_option maxRecDepth 8192\n\n"
            "private def rows : List (String × Bool × LegislativeMoment × ChurchMaker × String) := [\n"
            + ",\n".join(tuples) + "\n]\n\n"
            "theorem routesAgree : rows.all (fun (id, identity, assent, maker, expected) =>\n"
            "    routeName (registeredRoute id identity assent maker) == expected) = true := by\n"
            "  decide +kernel\n",
            encoding="utf-8",
        )
        batches.append((path, batch))

    def check(info: tuple[Path, tuple[dict, ...]]) -> dict:
        path, batch = info
        result = subprocess.run(["lake", "env", "lean", str(path)], text=True, capture_output=True)
        if result.returncode:
            raise RuntimeError(f"{path.name} failed:\n{result.stdout}\n{result.stderr}")
        return {"file": path.name, "sha256": digest(path), "rows": len(batch),
                "first": batch[0]["act"], "last": batch[-1]["act"]}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(check, batches))


def write_rows(path: Path, rows: list[dict]) -> None:
    with path.open("wb") as target, gzip.GzipFile(filename="", fileobj=target, mode="wb", mtime=0) as zipped:
        for row in rows:
            zipped.write((json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n").encode())


def audit(args: argparse.Namespace) -> dict:
    with duckdb.connect(str(args.run / "corpus.duckdb"), read_only=True) as conn:
        catalogue, lex, identity, unlinked = load_inventory(conn)
    src = OfficialSources(args.official_cache, offline=True)
    official, names = evidence_from_xml(src, official_manifest_urls(args.manifests), args.as_of)
    rows = []
    for act in sorted(set(catalogue) | set(official)):
        entry = catalogue.get(act, {"title": "", "indexed_divisions": 0, "catalogue_date_hint": "",
                                    "catalogue_present": False})
        evidence = official.get(act, [])
        assent = reconcile(act, lex.get(act, []), evidence, args.as_of)
        makers = {row.church_maker for row in evidence} - {"-"}
        issues = set(assent.issues) | identity.get(act, set())
        usable, route_time, input_basis = scope_evidence(act, assent, bool(evidence), identity.get(act, set()), args.as_of)
        if len(makers) > 1:
            issues.add("church_makers_disagree")
        rows.append({
            "act": act, **entry, "title": names.get(act, entry["title"]), "series": act.split("/")[0],
            "assent_date": assent.value, "date_basis": assent.basis, "issues": sorted(issues),
            "identity_usable": usable, "route_time_input": route_time, "route_time_basis": input_basis,
            "church_maker": next(iter(makers)) if len(makers) == 1 else "-",
            "lex_dates": [asdict(row) for row in sorted(set(lex.get(act, [])), key=lambda r: (r.value, r.year or 0, r.provenance))],
            "official_evidence": [asdict(row) for row in evidence],
        })
    run_lean(rows, args.binary)
    args.output.mkdir(parents=True, exist_ok=True)
    proofs = prove(rows, args.work / "lean", args.jobs)
    if sum(info["rows"] for info in proofs) != len(rows):
        raise ValueError("Proof batches do not cover the decision ledger")
    write_rows(args.output / "decisions.jsonl.gz", rows)
    write_rows(args.output / "unlinked-lex.jsonl.gz", unlinked)
    with (args.output / "date-issues.csv").open("w", encoding="utf-8", newline="") as out:
        fields = ["act", "title", "route", "date_basis", "assent_date", "issues", "lex_dates",
                  "official_metadata", "official_preliminaries"]
        writer = csv.DictWriter(out, fields)
        writer.writeheader()
        for row in rows:
            flags = [issue for issue in row["issues"] if "date" in issue or "year" in issue]
            if not flags:
                continue
            xml = row["official_evidence"]
            writer.writerow({
                **{field: row[field] for field in fields[:5]},
                "issues": "; ".join(flags),
                "lex_dates": "; ".join(sorted({entry["value"] for entry in row["lex_dates"]} - {""})),
                "official_metadata": "; ".join(sorted({v for entry in xml for v in entry["metadata_dates"]})),
                "official_preliminaries": "; ".join(sorted({v for entry in xml for v in entry["printed_dates"]})),
            })
    files = ("decisions.jsonl.gz", "unlinked-lex.jsonl.gz", "date-issues.csv")
    def count(field: str) -> dict:
        return dict(sorted(Counter(row[field] for row in rows).items()))
    outcome_by_series = defaultdict(Counter)
    for row in rows:
        outcome_by_series[row["series"]][row["route"]] += 1
    return {
        "audit_date": args.as_of.isoformat(), "primary_identifier_candidates": len(rows),
        "scope_classified": sum(row["route"] in ROUTE_CODES for row in rows),
        "scope_classified_with_official_dates": sum(row["route"] in ROUTE_CODES and
                                                   row["date_basis"].startswith("official_") and
                                                   row["assent_date"] != "-" for row in rows),
        "identifiers_with_official_evidence": sum(bool(row["official_evidence"]) for row in rows),
        "distinct_official_captures_used": len({e["url"] for row in rows for e in row["official_evidence"]}),
        "unlinked_primary_lex_records": len(unlinked),
        "unlinked_by_reason": dict(sorted(Counter(row["reason"] for row in unlinked).items())),
        "route_counts": count("route"), "date_basis_counts": count("date_basis"),
        "route_time_input_basis_counts": count("route_time_basis"),
        "issues": dict(sorted(Counter(issue for row in rows for issue in row["issues"]).items())),
        "route_counts_by_series": {k: dict(sorted(v.items())) for k, v in sorted(outcome_by_series.items())},
        "rows_checked_in_lean": len(rows), "kernel_proofs": proofs,
        "lean_toolchain": Path("lean-toolchain").read_text().strip(),
        "rule_sources_sha256": {str(path): digest(path) for path in RULE_SOURCES},
        "inventory_database_sha256": digest(args.run / "corpus.duckdb"),
        "stage_receipt_sha256": digest(args.run / "stage-sources.json"),
        "official_manifests_sha256": {str(p): digest(p) for p in args.manifests},
        "results_sha256": {name: digest(args.output / name) for name in files},
        "all_uk_provisions_in_force": None, "determines_actual_commencement": False,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", type=Path, default=DEFAULT_RUN)
    parser.add_argument("--output", type=Path, default=RESULTS / "primary-scope")
    parser.add_argument("--work", type=Path, default=DEFAULT_RUN / "primary-scope")
    parser.add_argument("--official-cache", type=Path, default=CACHE / "official")
    parser.add_argument("--manifest", type=Path, dest="manifests", action="append")
    parser.add_argument("--as-of", type=date.fromisoformat, default=date(2026, 12, 11))
    parser.add_argument("--binary", type=Path, default=Path(".lake/build/bin/scopeAudit"))
    parser.add_argument("--jobs", type=int, default=6)
    args = parser.parse_args()
    args.manifests = args.manifests or DEFAULT_MANIFESTS
    result = audit(args)
    (args.output / "coverage.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(f'{result["scope_classified"]:,}/{result["primary_identifier_candidates"]:,} '
          f'primary identifier routes classified, {len(result["kernel_proofs"])} Lean proof batches passed.')


if __name__ == "__main__":
    main()
