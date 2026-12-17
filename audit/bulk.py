"""Screen the complete public bulk text corpus, with edition-aware supplements."""

import argparse
import json
from concurrent.futures import ProcessPoolExecutor, as_completed
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

import duckdb

from .bulk_inputs import (
    ACT,
    EDITION_SUFFIX,
    LEX_HEADING,
    STUB,
    TOP,
    lex_inputs,
    stage_graph,
    stage_live_lex,
    stage_mirror,
)
from .bulk_text import load_titles, screen_partition
from .lawcodex import stage_lawcodex
from .sources import CACHE, SNAPSHOT


def json_file(path: Path, payload) -> None:
    path.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def records(con, sql, parameters=None) -> list[dict]:
    result = con.execute(sql, parameters)
    names = [col[0] for col in result.description]
    return [dict(zip(names, row, strict=True)) for row in result.fetchall()]


def run_stage(
    cache: Path, output: Path, snapshot: date, archive: Path | None, graph: Path | None, live_lex: Path | None,
    lawcodex: Path | None = None,
) -> None:
    output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="stage-", dir=output) as temp:
        scratch = Path(temp)
        database = scratch / "corpus.duckdb"
        with duckdb.connect(str(database), config={"threads": 6, "memory_limit": "7GB"}) as con:
            con.execute("set enable_progress_bar=false")
            sources = lex_inputs(con, cache, snapshot)
            print("Lex manifest files and row counts verified", flush=True)
            if live_lex:
                sources.update(stage_live_lex(con, live_lex))
                print("Live Lex gap years staged", flush=True)
            if archive:
                sources.update(stage_mirror(con, archive, scratch))
                print("Independent CLML-derived mirror staged", flush=True)
            if graph:
                sources.update(stage_graph(con, graph, scratch))
                print("Historical Lex Graph supplement staged", flush=True)
            if lawcodex:
                sources.update(stage_lawcodex(con, lawcodex, scratch))
                print("LawCodex primary-legislation editions staged", flush=True)
            prepare(con, scratch)
            con.execute("checkpoint")
        # Publish one coherent stage and invalidate results of any previous stage.
        (output / "scan-coverage.json").unlink(missing_ok=True)
        (output / "proof-coverage.json").unlink(missing_ok=True)
        (output / "stage-sources.json").unlink(missing_ok=True)
        for path in (output / "shards").glob("*/*.parquet"):
            path.unlink()
        for path in (scratch / "shards").glob("*/*.parquet"):
            target = output / "shards" / path.parent.name / path.name
            target.parent.mkdir(parents=True, exist_ok=True)
            path.replace(target)
        for name in ("corpus.duckdb", "titles.csv", "text-coverage.json"):
            (scratch / name).replace(output / name)
        json_file(output / "stage-sources.json", {"lex_snapshot": str(snapshot), **sources})


def prepare(con: duckdb.DuckDBPyConnection, scratch: Path) -> None:
    con.execute(f"""
        create temp table source_units as
        select act, path, origin, year_token,
               regexp_replace(coalesce(text, ''), '{LEX_HEADING.pattern}', '') as body
        from units;
        drop table units;
        create macro placeholder(value) as
            regexp_full_match(trim(value), '{STUB}') and regexp_matches(value, '[.…·]');
        create macro supported_top(value) as
            regexp_extract(value, '^({ACT}{TOP})(?:/|$)', 1);
        create macro scope_name(value) as
            regexp_extract(value, '^{ACT}/([a-z]+)(?:/|$)', 1);
        create table inventory as
        select path, act, case when bool_and(placeholder(body)) then 2 else 1 end as status
        from source_units
        where path = supported_top(path) and path <> ''
        group by path, act;
        create table scopes as
        select distinct act, scope_name(path) as kind
        from inventory;
    """)
    # Each document can have duplicate text rows or multiple text versions in a bulk source.
    con.execute("""
        create temp table screened as
        select distinct u.act, u.path, u.origin, u.body, c.enacted,
               case when u.origin = 'mirror' then null else c.catalogue_year end as catalogue_year,
               u.year_token
        from source_units u left join catalogue c using(act)
        where length(trim(u.body)) >= 3 and not placeholder(u.body)
    """)
    all_types = records(con, """
        with totals as (
            select series, count(*) as catalogue_items from catalogue group by 1
        ), scanned as (
            select split_part(act,'/',1) as series, count(distinct act) as items_with_text,
                   count(*) as units, count(distinct act) filter (origin in ('lex','lex_ocr')) as lex_items,
                   count(distinct act) filter (origin = 'mirror') as mirror_items,
                   count(distinct act) filter (origin = 'graph') as graph_items,
                   count(distinct act) filter (origin in ('lex_live','lex_live_ocr')) as live_items,
                   count(*) filter (origin in ('lex_ocr','lex_live_ocr')) as labelled_ocr_units
            from screened where act <> '' group by 1
        )
        select coalesce(t.series, s.series) as series, coalesce(catalogue_items, 0) as catalogue_items,
               coalesce(items_with_text, 0) as items_with_text, coalesce(units, 0) as units,
               coalesce(lex_items, 0) as lex_items, coalesce(mirror_items, 0) as mirror_items,
               coalesce(graph_items, 0) as graph_items, coalesce(live_items, 0) as live_items,
               coalesce(labelled_ocr_units, 0) as labelled_ocr_units
        from totals t full join scanned s using(series) order by 1
    """)
    by_era = records(con, """
        select split_part(act, '/', 1) as series, origin,
               case when regexp_full_match(year_token, '[0-9]{4}') and try_cast(year_token as bigint) between 1000 and 2026
                    then (year_token::bigint // 10) * 10 end as decade,
               count(distinct act) as items_with_text, count(*) as units
        from screened where act <> '' group by all order by 1, 2, 3
    """)
    gaps = records(con, """
        select catalogue_year as year, count(*) as catalogue_items, count(s.act) as items_with_text,
               count(*) filter (s.origin='mirror') as mirror_items,
               count(*) filter (s.origin='graph') as graph_items,
               count(*) filter (s.origin in ('lex_live','lex_live_ocr')) as live_items
        from catalogue c left join (
            select act, min(origin) as origin from screened group by 1
        ) s using(act)
        where c.series not in ('eudn','eur','eudr') and catalogue_year in (1996,2000,2001,2002,2003,2004)
        group by 1 order by 1
    """)
    stats = records(con, """
        select count(*) as raw_lex_section_rows,
               count(*) filter (is_act(canonical(legislation_id))) as canonical_lex_section_rows
        from legislation_section
    """)[0]
    stats.update(records(con, """
        select count(*) as raw_lex_metadata_rows,
               count(*) filter (is_act(canonical(id))) as canonical_lex_metadata_rows from legislation
    """)[0])
    stats.update(records(con, "select count(*) as indexed_top_level_uris from inventory")[0])
    unlinked = records(con, """
        select origin, count(distinct path) as source_labels, count(*) as units
        from screened where act = '' group by 1 order by 1
    """)
    json_file(scratch / "text-coverage.json", {
        "by_series": all_types, "by_decade": by_era, "lex_year_gaps": gaps, "unlinked_text": unlinked, **stats,
    })
    con.execute("""
        copy (select act, title from catalogue where trim(coalesce(title,'')) <> '' order by act)
        to ? (format csv, header false)
    """, [str(scratch / "titles.csv")])
    con.execute("""
        copy (select act, path, body as text, origin, enacted,
                     hash(case when act = '' then path else act end) % 40 as shard from screened)
        to ? (format parquet, partition_by (shard), compression zstd)
    """, [str(scratch / "shards")])


def run_scan(output: Path, jobs: int) -> None:
    if not (output / "stage-sources.json").is_file():
        raise ValueError(f"No completed stage at {output}. Run audit.bulk stage.")
    shards = sorted(path for path in (output / "shards").glob("shard=*") if any(path.glob("*.parquet")))
    counts = [0, 0, 0]
    (output / "scan-coverage.json").unlink(missing_ok=True)
    (output / "proof-coverage.json").unlink(missing_ok=True)
    with TemporaryDirectory(prefix="scan-", dir=output) as temp:
        scratch = Path(temp)
        with ProcessPoolExecutor(max_workers=jobs, initializer=load_titles, initargs=(output / "titles.csv",)) as pool:
            tasks = [pool.submit(screen_partition, shard, scratch, num) for num, shard in enumerate(shards)]
            for idx, future in enumerate(as_completed(tasks), 1):
                counts = [total + value for total, value in zip(counts, future.result(), strict=True)]
                if idx % 5 == 0 or idx == len(tasks):
                    print(f"{idx}/{len(tasks)} partitions screened, {counts[0]:,} text units", flush=True)
        with duckdb.connect(str(output / "corpus.duckdb"), config={"threads": min(jobs, 8)}) as con:
            con.execute("set enable_progress_bar=false")
            results = join_results(con, scratch, counts)
        json_file(output / "scan-coverage.json", results)


def join_results(con: duckdb.DuckDBPyConnection, scratch: Path, counts: list[int]) -> dict:
    with con.cursor() as transaction:
        transaction.execute("begin")
        result = materialize(transaction, scratch, counts)
        transaction.execute("commit")
    return result


def materialize(con: duckdb.DuckDBPyConnection, scratch: Path, counts: list[int]) -> dict:
    con.execute("""
        create or replace table references_raw (
            source varchar, act varchar, origin varchar, target varchar, relation varchar,
            context varchar, phrase varchar, excerpt varchar
        );
        create or replace table anomalies (
            source varchar, act varchar, origin varchar, kind varchar, context varchar,
            token varchar, detail varchar, other varchar, excerpt varchar
        );
    """)
    for table, pattern in (("references_raw", "references-*.csv"), ("anomalies", "anomalies-*.csv")):
        paths = [str(path) for path in sorted(scratch.glob(pattern)) if path.stat().st_size]
        if paths:
            con.execute(f"""
                insert into {table}
                select * from read_csv(?, header=false, delim=',', quote='"', escape='"',
                                       all_varchar=true, allow_quoted_nulls=false, max_line_size=67108864)
            """, [paths])
    if con.execute("select (select count(*) from references_raw), (select count(*) from anomalies)").fetchone() != tuple(counts[1:]):
        raise ValueError("Text scanner counts differ from the imported CSV totals")
    con.execute(f"""
        create or replace view references_model as
        select * replace (regexp_replace(target, '{EDITION_SUFFIX}', '') as target)
        from references_raw;
    """)
    con.execute("""
        create or replace table targets as
        select target, parent_act(target) as act, supported_top(target) as ancestor, scope_name(target) as kind,
               count(*) as occurrences
        from references_model where target is not null group by 1;
        create or replace table outcomes as
        select t.*,
               case when i.status = 2 or p.status = 2 then 'placeholder'
                    when i.status = 1 or t.target = c.act then 'indexed'
                    when p.status = 1 then 'nested_unchecked'
                    when s.act is not null and t.ancestor <> '' then 'absent_in_index'
                    else 'no_index_for_kind' end as outcome
        from targets t
        left join inventory i on i.path = t.target
        left join inventory p on p.path = nullif(t.ancestor, t.target)
        left join catalogue c on c.act = t.target
        left join scopes s on s.act = t.act and s.kind = t.kind;
        create or replace table removal_effects as
        select canonical(changed_provision_url) as target, lower(type_of_effect) as effect,
               canonical(affecting_url) as affecting_act, canonical(affecting_provision_url) as affecting_provision,
               min(changed_provision) as description
        from amendment where lower(type_of_effect) in ('repealed','omitted','revoked')
            and canonical(affecting_url) <> '' and canonical(changed_provision_url) <> ''
        group by 1,2,3,4;
    """)
    cross = records(con, """
        select outcome, count(*) as targets, sum(occurrences) as occurrences
        from outcomes group by 1 order by 1
    """)
    return {
        "screened_text_units": counts[0],
        "reference_occurrences": counts[1],
        "unresolved_occurrences": counts[1] - sum(row["occurrences"] for row in cross),
        "classified_targets": cross,
        "reference_breakdown": records(con, """
            select split_part(r.act,'/',1) as series, origin,
                   case when relation = 'markdown_link' then 'markdown_link' else 'plain_text' end as method,
                   coalesce(outcome, 'unresolved') as outcome, count(*) as occurrences
            from references_model r left join outcomes o using(target)
            group by all order by 1,2,3,4
        """),
        "anomaly_breakdown": records(con, """
            select split_part(act,'/',1) as series, origin, kind, count(*) as occurrences
            from anomalies group by all order by 1,2,3
        """),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("step", choices=("stage", "scan"))
    parser.add_argument("--cache", type=Path, default=CACHE)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--snapshot", type=date.fromisoformat, default=SNAPSHOT)
    parser.add_argument("--mirror", type=Path)
    parser.add_argument("--graph", type=Path)
    parser.add_argument("--live-lex", type=Path)
    parser.add_argument("--lawcodex", type=Path, help="Pinned LawCodex/gb archive for additional editions.")
    parser.add_argument("--jobs", type=int, default=6)
    options = parser.parse_args()
    output = options.output or options.cache / f"uk-bulk-{options.snapshot}"
    if options.step == "stage":
        run_stage(options.cache.resolve(), output, options.snapshot, options.mirror, options.graph, options.live_lex,
                  options.lawcodex)
    else:
        run_scan(output, options.jobs)


if __name__ == "__main__":
    main()
