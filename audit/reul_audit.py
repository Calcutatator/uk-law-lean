"""Check the section 1 sunset and S.I. 2023/1143 against official schedules."""

import argparse
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from itertools import batched
from pathlib import Path
from urllib.parse import urlsplit

from .bulk_inputs import digest
from .clml import plain
from .primary_scope import RESULTS, write_rows
from .provision_changes import load_changes
from .reul import schedule_rows
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

ACT = "ukpga/2023/28"
SI = "uksi/2023/1143"
ACT_SCHEDULE = f"{ACT}/schedule/1"
AS_OF = date(2026, 12, 11)
RESULT = RESULTS / "assimilated-law"
WORK = CACHE / "reul-2026-12-11"
MODEL = Path("UKLaw/Legislation/AssimilatedLaw.lean")
EDITIONS = ("enacted", "2024-01-01", str(AS_OF))
INPUTS = [(ACT_SCHEDULE, day) for day in EDITIONS] + [
    (SI, "made"), ("uksi/2023/1363", "made"), ("uksi/2024/714", "made"), ("uksi/2024/976", "made"),
    ("uksi/2023/1395", "made"), ("uksi/2020/1525", "made"), ("ukpga/2020/1/section/39", "enacted"),
    ("ukpga/2018/16/body", "2023-12-31"), ("ukpga/2018/16/body", str(AS_OF)),
    (ACT, "enacted"), (ACT, str(AS_OF)),
]


def read_documents(sources, receipts_file, pin=False):
    wanted = {xml_url(item, edition): (item, edition) for item, edition in INPUTS}
    aliases = {xml_url(SI, "made"): f"{TNA}/{SI}/data.xml"}
    receipts = {} if pin else {r["canonical_url"]: r for r in json.loads(receipts_file.read_bytes())}
    if not pin and set(receipts) != set(wanted):
        raise ValueError("Document receipt does not cover the expected editions")
    captures = {}
    for url, (item, edition) in wanted.items():
        source_url = aliases.get(url, url)
        capture = sources.read(source_url)
        self_links = [n.get("href", "") for n in capture.root.iter(ATOM + "link") if n.get("rel") == "self"]
        if (capture.root.tag != LEG + "Legislation" or len(self_links) != 1
                or urlsplit(self_links[0]).hostname != urlsplit(TNA).hostname
                or identifier(self_links[0]) != identifier(url)):
            raise ValueError(f"Unexpected edition from {source_url}: {self_links}")
        receipt = {"canonical_url": url, "source_url": source_url, "sha256": capture.digest}
        if not pin and receipt != receipts[url]:
            raise ValueError(f"Capture differs from receipt at {source_url}")
        receipts[url] = receipt
        captures[item, edition] = capture
    if pin:
        receipts_file.write_text(json.dumps(list(receipts.values()), indent=2) + "\n")
    return captures


def plate_text(capture, locator):
    parts = [n for n in capture.root.iter() if n.get("id") == locator]
    if len(parts) != 1:
        raise ValueError(f"Expected a single {locator} at {capture.url}")
    return plain(" ".join("".join(n.itertext()) for n in parts[0].iter(LEG + "Text")))


def confirm_cutoffs(captures):
    notices = [
        (SI, "regulation-2", "Regulation 4 and Schedule 1 come into force immediately before the end of 2023"),
        (SI, "regulation-3", "Part 3 of Schedule 1 extends to Northern Ireland only"),
        (SI, "regulation-4", "specified for the purposes of section 1(4)"),
        (SI, "regulation-5", "revoked to the extent specified"),
        ("uksi/2023/1363", "regulation-2", "comes into force immediately before the end of 2023"),
        ("uksi/2024/714", "regulation-2", "comes into force on 1st October 2024"),
        ("uksi/2024/976", "regulation-1", "on the day after these Regulations are made"),
        ("uksi/2024/976", "regulation-2", "Regulations 2024 (3) are revoked"),
    ]
    for item, locator, phrase in notices:
        text = plate_text(captures[item, "made"], locator)
        # Cross-references and footnote marks can interrupt printed phrases.
        if phrase not in text and phrase.replace(" (3)", "") not in text:
            raise ValueError(f"Timing or scope wording differs at {item} {locator}: {text}")
    dates = {item: [n.get("Date") for n in captures[item, "made"].root.iter(META + "Made")]
             for item in (SI, "uksi/2024/976")}
    if dates != {SI: ["2023-10-25"], "uksi/2024/976": ["2024-09-17"]}:
        raise ValueError(f"Making dates differ from model inputs: {dates}")
    return dates


def sunset_rows(rows, exceptions):
    by_id = {r["item"]: r for r in exceptions}
    listed = {r["item"] for r in rows}
    if len(by_id) != len(exceptions) or None in by_id or not by_id.keys() <= listed:
        raise ValueError("Disapplications could not be matched uniquely to instruments in the Act")
    for row in rows:
        item = row["item"]
        match = by_id.get(item)
        base = "revokedInPart" if row["scope"] else "revoked" if row["scope"] == [] else "needsScopeEvidence"
        if item is None:
            exception, gb, ni = "needsIdentity", "needsScopeEvidence", "needsScopeEvidence"
        elif match is None:
            exception, gb, ni = "unmatched", base, base
        elif match["part"].endswith("/3"):
            exception, gb, ni = "northernIrelandOnly", base, "disapplied"
        else:
            exception, gb, ni = "sameExtent", "disapplied", "disapplied"
        yield {**row, "exception": exception, "exception_source": match,
               "section_1": {"before": "beforeSunset", "GB": gb, "NI": ni}}


def lean_scope(paths):
    return ".unresolved" if paths is None else ".whole" if not paths else f".only {json.dumps(paths)}"


def proof_modules(rows, exceptions, work, jobs):
    work.mkdir(parents=True, exist_ok=True)
    entries = ",\n".join(
        f"  ({json.dumps(row['item'])}, .{'northernIrelandOnly' if row['part'].endswith('/3') else 'sameExtent'})"
        for row in exceptions
    )
    batch_files = []
    for n, batch in enumerate(batched(rows, 64), 1):
        path = work / f"Sunset{n:02}.lean"
        data = []
        for row in batch:
            item = f"some {json.dumps(row['item'])}" if row["item"] else "none"
            outcomes = row["section_1"]
            data.append(f"  ({lean_scope(row['scope'])}, {item}, .{outcomes['GB']}, .{outcomes['NI']})")
        path.write_text(
            "import UKLaw.Legislation.AssimilatedLaw\nopen UKLaw.AssimilatedLaw\n\n"
            "private def unit : UnitQuery := ⟨[], [], true⟩\n\n"
            "private def exceptions : List (String × SunsetException) := [\n"
            + entries + "\n]\n"
            "private def rows : List (Scope × Option String × ScheduledResult × ScheduledResult) := [\n"
            + ",\n".join(data) + "\n]\n\n"
            "theorem sunsetRowsAgree : rows.all (fun (scope, item, gb, ni) =>\n"
            "  let ex := sunsetExceptionFor exceptions item\n"
            "  sunsetUnderActAnd1143 .beforeEnd scope unit ex .greatBritain == .beforeSunset &&\n"
            "  sunsetUnderActAnd1143 .atEnd scope unit ex .greatBritain == gb &&\n"
            "  sunsetUnderActAnd1143 .atEnd scope unit ex .northernIreland == ni) = true := by\n"
            "  decide +kernel\n",
            encoding="utf-8",
        )
        batch_files.append((path, len(batch)))

    def check(info):
        path, count = info
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "sha256": digest(path), "rows": count}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(check, batch_files))


def reconcile_effects(rows, separate, sources, manifest):
    records, coverage = load_changes([manifest], sources, AS_OF)
    buckets = defaultdict(list)
    for r in records:
        owner = r["affecting_act"]
        section = r["affecting_label"]
        if ((owner == ACT and section.startswith("Sch. 1 Pt."))
                or (owner == SI and section.startswith("Sch. 2 Pt."))):
            buckets[owner, r["affected_act"]].append(r["id"])
    for rows_for_source, owner in ((rows, ACT), (separate, SI)):
        for r in rows_for_source:
            r["indexed_changes"] = sorted(set(buckets[owner, r["item"]]))
    return coverage


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, default=CACHE / "official")
    parser.add_argument("--work", type=Path, default=WORK)
    parser.add_argument("--output", type=Path, default=RESULT)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--pin", action="store_true", help="Record the hashes of the reviewed public XML inputs")
    parser.add_argument("--download", action="store_true", help="Fetch missing pinned public XML captures")
    args = parser.parse_args()
    sources = OfficialSources(args.cache, offline=not args.download)
    args.output.mkdir(parents=True, exist_ok=True)
    receipt = args.output / "source-receipts.json"
    captures = read_documents(sources, receipt, args.pin)
    dates = confirm_cutoffs(captures)
    editions = [schedule_rows(captures[ACT_SCHEDULE, edition], ACT_SCHEDULE) for edition in EDITIONS]
    if any([(r["part"], r["title"], r["extent"]) for r in edition] !=
           [(r["part"], r["title"], r["extent"]) for r in editions[0]] for edition in editions[1:]):
        raise ValueError("The printed Schedule 1 rows differ between editions")
    regulation = captures[SI, "made"]
    exceptions = schedule_rows(regulation, f"{SI}/schedule/1", regulatory=True)
    separate = schedule_rows(regulation, f"{SI}/schedule/2", regulatory=True)
    rows = list(sunset_rows(editions[0], exceptions))
    feed_file = args.output / "effects-sources.json"
    effects = reconcile_effects(rows, separate, sources, feed_file)
    proof_results = proof_modules(rows, exceptions, args.work / "lean", args.jobs)
    write_rows(args.output / "schedule-ledger.jsonl.gz", rows)
    write_rows(args.output / "regulation-5-ledger.jsonl.gz", separate)
    coverage = {
        "as_of": str(AS_OF), "act_rows": len(rows), "disapplications": len(exceptions),
        "separate_regulation_5_rows": len(separate),
        "regulation_5_rows_with_unparsed_scope": sum(r["scope"] is None for r in separate),
        "identities": Counter(r["identity"] for r in rows),
        "exception_types": Counter(r["exception"] for r in rows),
        "outcomes": {place: Counter(r["section_1"][place] for r in rows) for place in ("GB", "NI")},
        "making_dates_checked": dates, "changes_feed_coverage": effects,
        "proof_batches": proof_results, "model_sha256": digest(MODEL), "source_receipts_sha256": digest(receipt),
        "effects_sources_sha256": digest(feed_file), "lean_toolchain": Path("lean-toolchain").read_text().strip(),
        "ledger_sha256": {name: digest(args.output / name) for name in ("schedule-ledger.jsonl.gz", "regulation-5-ledger.jsonl.gz")},
    }
    (args.output / "coverage.json").write_text(json.dumps(coverage, indent=2, sort_keys=True) + "\n")
    print(json.dumps({k: coverage[k] for k in ("act_rows", "outcomes", "identities")}, sort_keys=True))


if __name__ == "__main__":
    main()
