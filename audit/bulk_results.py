"""Export an evidence trail and review queues from the checked corpus."""

import argparse
import json
from pathlib import Path
from shutil import copyfile
from typing import Any

import duckdb

from .bulk import json_file, records
from .bulk_inputs import digest
from .sources import CACHE, SNAPSHOT

ROOT = Path(__file__).resolve().parents[1]


def register(con: duckdb.DuckDBPyConnection) -> None:
    con.execute("""
        create temp table effects_by_target as
        select target, count(*) as effect_count,
               arg_max(affecting_provision, (affecting_act, affecting_provision))
                   filter (affecting_provision <> '') as example_effect
        from removal_effects group by target;
        create temp view candidates as
        select r.source, r.act, c.title, r.origin, r.target, r.relation, r.context, o.outcome,
               split_part(r.act,'/',1) as series, try_cast(split_part(r.act,'/',2) as bigint) as year,
               e.example_effect as exact_removal_lead, p.example_effect as parent_removal_lead,
               r.phrase, r.excerpt
        from references_model r join outcomes o using(target)
        left join catalogue c on r.act = c.act
        left join effects_by_target e on e.target = r.target
        left join effects_by_target p on p.target = nullif(o.ancestor, o.target)
        where o.outcome in ('absent_in_index','placeholder')
           or (r.context = 'ordinary' and (e.target is not null or p.target is not null));
    """)


def export(con: duckdb.DuckDBPyConnection, run: Path, output: Path) -> dict:
    register(con)
    con.execute("""
        copy (
            select distinct * from candidates
            order by series, source, target, relation, context, phrase, excerpt
        ) to ? (format csv, header true, compression gzip)
    """, [str(run / "reference-candidates.csv.gz")])
    con.execute("""
        copy (
            select distinct * from anomalies
            order by kind, act, source, origin, context, token, detail, other, excerpt
        ) to ? (format csv, header true, compression gzip)
    """, [str(run / "text-candidates.csv.gz")])
    con.execute("""
        copy (
            with eligible as (
                select distinct * from candidates
                where context = 'ordinary' and year between 1990 and 2026
                  and series in ('ukpga','uksi','asp','ssi','asc','anaw','mwa','wsi','nia','nisi','nisr')
                  and origin not in ('lex_ocr','lex_live_ocr')
            ), ranked as (
                select *, row_number() over (
                    partition by series, outcome
                    order by (exact_removal_lead is null), (relation = 'unqualified'),
                             (origin = 'graph'), year desc nulls last,
                             md5(concat_ws(' ', source, target, phrase, excerpt)), source, target, phrase
                ) as rank
                from eligible
            )
            select * from ranked where rank <= 12 order by series, outcome, rank
        ) to ? (format csv, header true)
    """, [str(output / "reference-review-queue.csv")])
    con.execute("""
        copy (
            with eligible as (
                select distinct * from anomalies where act <> '' and not starts_with(act, 'eu')
            ), ranked as (
                select *,
                    row_number() over (
                        partition by split_part(act,'/',1), kind
                        order by (context <> 'ordinary'), (origin in ('lex_ocr','lex_live_ocr','graph')),
                                 md5(concat_ws(' ', source, token, excerpt)), source, token
                    ) as rank
                from eligible
            )
            select * from ranked
            where rank <= 10 or (kind = 'impossible_date' and origin in ('lex', 'lex_live'))
            order by kind, act, rank
        ) to ? (format csv, header true)
    """, [str(output / "text-review-queue.csv")])
    return {
        "reference_candidate_occurrences": records(con, """
            select outcome, context, count(*) as occurrences
            from candidates group by 1,2 order by 1,2
        """),
        "domestic_catalogue_date_coverage": records(con, """
            select count(*) as items, count(enacted) as items_with_recorded_enactment_date
            from catalogue where series not in ('eur','eudr','eudn')
        """)[0],
        "raw_removal_effect_records": records(con, "select count(*) as records from removal_effects")[0]["records"],
    }


def run_export(run: Path, output: Path) -> None:
    coverage: dict[str, Any] = {}
    for kind in ("text", "scan", "proof"):
        coverage[kind] = json.loads((run / f"{kind}-coverage.json").read_bytes())
    tagged = run / "tagged"
    coverage["tagged"] = json.loads((tagged / "scan-coverage.json").read_bytes())
    coverage["tagged"]["kernel_check"] = json.loads((tagged / "proof-coverage.json").read_bytes())
    for location, check in ((run, coverage["proof"]), (tagged, coverage["tagged"]["kernel_check"])):
        if digest(location / "scan-coverage.json") != check.get("scan_sha256"):
            raise ValueError(f"Proof receipt does not match the scan for {location}")
        source = location / "stage-sources.json"
        if source.exists() and digest(source) != check.get("inputs_sha256"):
            raise ValueError(f"Proof receipt does not match the staged inputs for {location}")
    output.mkdir(parents=True, exist_ok=True)
    with duckdb.connect(str(run / "corpus.duckdb"), read_only=True, config={"threads": 6}) as con:
        con.execute("set enable_progress_bar=false")
        coverage["review_register"] = export(con, run, output)
        coverage["matched_catalogue_by_series"] = records(con, """
            with scanned as (
                select distinct act, split_part(act,'/',1) as series
                from read_parquet(?) where act <> ''
            )
            select s.series, count(c.act) as matching_catalogue_ids,
                   count(*) filter (c.act is null) as additional_text_ids
            from scanned s left join catalogue c using(act) group by 1 order by 1
        """, [str(run / "shards" / "*/*.parquet")])
    json_file(output / "coverage.json", coverage)
    copyfile(run / "stage-sources.json", output / "bulk-sources.json")
    copyfile(tagged / "tagged-leads.csv", output / "tagged-leads.csv")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", type=Path, default=CACHE / f"uk-bulk-{SNAPSHOT}")
    parser.add_argument("--output", type=Path, default=ROOT / "results/2026-12-10")
    args = parser.parse_args()
    run_export(args.run, args.output)


if __name__ == "__main__":
    main()
