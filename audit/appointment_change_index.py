"""Find amendments to the 2026 title cohort in the staged effects index."""

import argparse
import json
from collections import defaultdict

import duckdb

from .bulk import json_file
from .bulk_inputs import canonical, digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import OUTPUT
from .primary_scope import DEFAULT_RUN
from .published_inventory import AS_OF
from .recovered_appointments import OUTPUT as RECOVERED
from .recovered_appointments import require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier


def changes() -> dict:
    catalogue = RECOVERED / "candidate-inventory.json"
    cohort = {row["item"] for row in json.loads(catalogue.read_bytes())["items"]}
    affected = defaultdict(list)
    with duckdb.connect(str(DEFAULT_RUN / "corpus.duckdb"), read_only=True) as db:
        cursor = db.execute("""
            select changed_url, changed_provision, changed_provision_url, affecting_url,
                   affecting_provision, affecting_provision_url, type_of_effect
            from amendment
            where regexp_matches(changed_url, '(uksi|ssi|wsi|nisr)/2026/')
              and lower(trim(type_of_effect)) not in ('coming into force', 'commencement order')
        """)
        while rows := cursor.fetchmany(2048):
            for item, provision, provision_url, amendment, clause, clause_url, kind in rows:
                ident = canonical(item or "")
                if ident in cohort:
                    affected[ident].append({"provision": provision, "provision_url": provision_url,
                                            "effect": kind, "amendment": canonical(amendment or ""),
                                            "amending_clause": clause, "amending_clause_url": clause_url})
    rows = [{"item": item, "records": sorted(affected[item], key=lambda record: json.dumps(record, sort_keys=True))}
            for item in sorted(affected)]
    return {"candidate_inventory_sha256": digest(catalogue),
            "staged_source_receipt_sha256": digest(OUTPUT.parent / "bulk-sources.json"),
            "changed_orders": len(rows), "reported_changes": sum(len(r["records"]) for r in rows), "orders": rows}


def compare_official(staged: dict, staged_path) -> dict:
    source = OfficialSources(CACHE / "official", offline=True)
    checked = []
    for row in staged["orders"]:
        item = row["item"]
        feed = collect_feed(source, f"/changes/affected/{item}/data.feed")
        effects = []
        for source_page in feed["pages"]:
            capture = source.read(source_page["url"])
            for entry in capture.root.findall(ATOM + "entry"):
                for effect in effects_in_entry(entry):
                    kind = effect.get("Type", "")
                    if identifier(effect.get("AffectedURI", "")) != item or kind.lower() in {"coming into force", "commencement order"}:
                        continue
                    effects.append({"provision": effect.get("AffectedProvisions", ""), "effect": kind,
                                    "amendment": identifier(effect.get("AffectingURI", "")),
                                    "amending_clause": effect.get("AffectingProvisions", ""),
                                    "id": effect.get("EffectId", ""), "applied": effect.get("Applied", ""),
                                    "recorded_dates": [dict(stage.attrib) for stage in effect.iter(META + "InForce")]})
        def key(record):
            return (record["amendment"], record["amending_clause"], record["provision"], record["effect"])

        official_keys = {key(effect) for effect in effects}
        staged_keys = {key(effect) for effect in row["records"]}
        try:
            snapshot = source.document(item, AS_OF.isoformat())
        except (FileNotFoundError, ValueError):
            revised = None
        else:
            revised = {"url": snapshot.url, "sha256": snapshot.digest}
        checked.append({"item": item, "feed": feed, "edition": revised, "official_effects": effects,
                        "matched_staged_records": sum(key(r) in official_keys for r in row["records"]),
                        "unmatched_staged_records": [r for r in row["records"] if key(r) not in official_keys],
                        "additional_official_effects": [r for r in effects if key(r) not in staged_keys]})
    discrepancies = []
    for row in checked:
        candidate = [r for r in row["unmatched_staged_records"] if r["amendment"] == "ssi/2026/276"]
        if row["item"] != "uksi/2026/46" or not candidate:
            continue
        amending = source.document("ssi/2026/276", "made")
        path = "ssi/2026/276/schedule/2/paragraph/2/1"
        clause, = [e for e in amending.root.iter(LEG + "P2") if identifier(e.get("IdURI", "")) == path]
        references = {e.attrib["Ref"] for e in clause.iter(LEG + "FootnoteRef")}
        actual_targets = {identifier(c.get("URI", "")) for note in amending.root.iter(LEG + "Footnote")
                          if note.get("id") in references for c in note.iter(LEG + "Citation")}
        require(actual_targets == {"ssi/2026/46"}, "The published revocation no longer identifies the checked Scottish instrument")
        require("In the Police Service of Scotland (Vetting) Regulations 2026" in text(clause), "The revocation's instrument title changed")
        discrepancies.append({"staged_target": row["item"], "cited_target": next(iter(actual_targets)), "records": candidate,
                              "operative_clause": path, "wording": text(clause), "url": amending.url,
                              "sha256": amending.digest})
    return {"indexed_changes_sha256": digest(staged_path), "orders": checked,
            "wrong_instrument_records": sum(len(row["records"]) for row in discrepancies), "wrong_instrument_evidence": discrepancies,
            "complete_feeds": sum(row["feed"]["complete"] for row in checked),
            "dated_editions": sum(row["edition"] is not None for row in checked),
            "matched_staged_records": sum(row["matched_staged_records"] for row in checked),
            "additional_official_effects": sum(len(row["additional_official_effects"]) for row in checked)}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the index of reported changes")
    parser.add_argument("--compare-official", action="store_true", help="reconcile the staged rows with captured official effects")
    args = parser.parse_args()
    result = changes()
    path = OUTPUT / "indexed-changes.json"
    if args.write:
        OUTPUT.mkdir(parents=True, exist_ok=True)
        json_file(path, result)
    elif json.loads(path.read_bytes()) != result:
        raise ValueError("The staged effects index differs from the saved findings")
    print(f"Found {result['reported_changes']} reported changes to {result['changed_orders']} commencement instruments.")
    if args.compare_official:
        comparison = compare_official(result, path)
        saved = OUTPUT / "indexed-changes-official.json"
        if args.write:
            json_file(saved, comparison)
        elif json.loads(saved.read_bytes()) != comparison:
            raise ValueError("The official effects reconciliation differs from the saved findings")
        print(f"Matched {comparison['matched_staged_records']} staged records to official effects "
              f"in {comparison['complete_feeds']} complete feeds. "
              f"Verified {comparison['wrong_instrument_records']} records linked to the wrong instrument.")


if __name__ == "__main__":
    main()
