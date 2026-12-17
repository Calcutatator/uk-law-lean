"""Reconcile 2009 commencement records, their instruments, revocations and other appointed days."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import effects_in_entry
from .commencement_catalogue import enabling_sources, parent_title
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .effects_2009 import OUTPUT as EFFECTS
from .effects_2009 import stage_counts
from .primary_cohort_sources import collect_feed, feed_for
from .provision_assessment import json_lines
from .provision_commencement import day_term, prove_stages
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources

OUTPUT = ROOT / "appointments"
MODEL = Path("UKLaw/Legislation/AppointmentChanges2009.lean")
CONTROLS = EFFECTS / "coverage.json"
LEDGER = EFFECTS / "changes.jsonl.gz"
FILES = (CONTROLS, LEDGER, ROSTER, MODEL, *map(Path, ("audit/appointments_2009.py", "audit/effects_2009.py",
         "audit/collect_effects.py", "audit/commencement_catalogue.py", "audit/provision_commencement.py",
         "audit/primary_cohort_sources.py", "audit/remote_gambling_2014.py", "audit/sources.py",
         "UKLaw/Interpretation/EventCommencement.lean", "UKLaw/Interpretation/ProvisionCommencement.lean")))
OTHER = {"Appointed Day(s)", "Commencement Order"}
CHURCH = "ukci/2012/1"
WITHDRAWN = {
    "uksi/2010/921": ("uksi/2010/1640", "Order", "2010-06-22"),
    "uksi/2010/1151": ("uksi/2010/1702", "art. 3", "2010-06-28"),
}


def targets():
    receipt = read(CONTROLS)
    require(receipt["as_of"] == str(AS_OF) and receipt["year"] == 2009
            and receipt["outputs"][LEDGER.name] == digest(LEDGER), "Different primary changes")
    inv = receipt["inventory"]
    linked = defaultdict(list)
    with gzip.open(LEDGER) as stream:
        for record in map(json.loads, stream):
            row = record["record"]
            if record["classification"] in ("secondaryCandidate", "changeToEarlierAppointment") or row["type"] in OTHER:
                linked[row["affecting_act"]].append(row)
    starts = Counter({k: sum(r["type"] == "coming into force" for r in rows) for k, rows in linked.items()})
    require(+starts == inv["candidate_effect_counts"] and len(+starts) == 181 and starts.total() == 4348,
            "Different commencement authorities")
    groups = Counter(r["type"] for rows in linked.values() for r in rows)
    require(len(linked) == 214 and len(linked[CHURCH]) == 1 and groups.total() == 4404
            and groups["Commencement Order"] == 39 and groups["Appointed Day(s)"] == 5,
            "Check other appointed days or amendment directions")
    return dict(sorted(linked.items())), inv["earlier_appointment_changes"]


NO_URI = {"uksi/2011/3019": {
    "key-671546f97c1264ba45ca8e5fd9ef0c8f", "key-376dbb1d651ac582783b6c432575519d",
    "key-51dd1b86276ae2b90d5e87e5964bcae1", "key-7ced1295a2dcc16ad2bb141575aef83b",
}}


def check_history(sources, item, feed, history):
    require(len(history) == feed["unique_entries"] == feed["total_reported"], f"Different feed size {item}")
    missing = {r["id"] for r in history if not r["attributes"].get("URI")}
    require(missing == NO_URI.get(item, set()), f"Unreviewed missing effect URI in {item}")
    if not missing:
        require(feed.get("entry_identity") == "atom_id_and_official_effect_uri", f"Check identity for {item}")
        return
    entries = [e for page in feed["pages"] for e in sources.read(page["url"]).root.findall(ATOM + "entry")]
    require(len(entries) == len(history), "Different atom counts")
    for entry, r in zip(entries, history, strict=True):
        effect, = effects_in_entry(entry)
        require(effect.get("EffectId") == r["id"] and r["id"] in entry.findtext(ATOM + "id", "").split("/"),
                "Check the effect key against its unique Atom entry")


def check_unique(rows, expected):
    ids = {r["id"] for r in rows}
    uris = [r["attributes"]["URI"] for r in rows if r["attributes"].get("URI")]
    require(len(rows) == len(ids) == expected and all(ids) and len(uris) == len(set(uris))
            and all(r["affecting_act"] for r in rows), "Missing or duplicate incoming change identity")


def order_record(sources, item, links):
    original = sources.document(item, "made")
    preamble, citations = enabling_sources(original)
    made, = [e.get("Date") for e in original.root.iter(META + "Made")]
    body = text(next(original.root.iter(LEG + "Body")))
    require(made and preamble and body and all(x["affecting_act"] == item for x in links),
            f"Review the operative text of {item}")
    feed = feed_for(sources, item)
    if not feed["complete"] and not feed["access_blocked"] and feed["error"].startswith("FileNotFoundError:"):
        feed = collect_feed(sources, f"/changes/affected/{item}/data.feed", 50, atom_and_effect_identity=True)
    require(feed["complete"] and not feed["access_blocked"], f"Missing history for {item}")
    history = changes(sources, feed, item)
    check_history(sources, item, feed, history)
    ids = {x.get("id") for x in original.root.iter() if x.get("id")}
    evidence = []
    for row in links:
        refs = [ref["attributes"].get("Ref") for ref in row["affecting_refs"]]
        evidence.append({"id": row["id"], "target": row["affected_act"], "type": row["type"],
                         "label": row["affecting_label"], "refs": refs,
                         "exact_xml_ids": bool(refs) and all(ref in ids for ref in refs),
                         "cites_target_in_preamble": row["affected_act"] in citations})
    nonself = [r for r in history if r["type"] != "coming into force" or r["affecting_act"] != item]
    return {"title": parent_title(original), "url": original.url, "sha256": original.digest,
            "made": made, "preamble": preamble, "citations": citations, "links": evidence, "history": feed,
            "incoming": len(history), "external_or_non_start": len(nonself)}, history


def crosswalk(revisions, histories):
    result = []
    for row in revisions:
        numbers = re.findall(r"\b(?:19|20)\d{2}/\d+", row["type"])
        require(len(numbers) == 1, "Ambiguous earlier instrument")
        key = "uksi/" + numbers[0]
        matching = [r for r in histories[key] if r["affecting_act"] == row["affecting_act"]]
        require(matching, f"No corresponding changes to {key} from {row['affecting_act']}")
        result.append({"primary_effect": row["id"], "original_act": row["affected_act"], "earlier": key,
                       "amender": row["affecting_act"], "type": row["type"],
                       "related_incoming_effects": [r["id"] for r in matching]})
    require(len(result) == len({row["primary_effect"] for row in result}) == 12, "Unreconciled amendments")
    return result


def reviewed_revocation(key, incoming):
    amender, label, expected = WITHDRAWN[key]
    r, = [r for r in incoming if r["type"] == "revoked" and r["affecting_act"] == amender]
    stage, = r["stages"]
    require(r["affected_act"] == key and r["affected_label"] == label
            and r["affecting_path"] == amender + "/article/2"
            and r["affected_path"] == (None if label == "Order" else key + "/article/3")
            and stage["qualification"] == "whole" and stage["result"] == "recordedWholeByDay"
            and not stage["additional_scope"] and stage["day"] == expected, "Review scope and day of revocation")
    return expected


def stopped(key, rows, end):
    selected = []
    for row in rows:
        if row["type"] != "coming into force":
            continue
        if key == "uksi/2010/1151" and row["affecting_path"] != key + "/article/3":
            continue
        stage, = row["stages"]
        require(row["affecting_act"] == key and stage["day"] == "2010-07-01" > end, "Appointment chronology changed")
        if key == "uksi/2010/1151":
            require(row["affected_path"] == "ukpga/2009/22/section/155", "Unexpected education appointment")
        else:
            require(key == "uksi/2010/921" and row["affected_act"] == "ukpga/2009/8", "Unexpected Savings appointment")
        selected.append({"id": row["id"], "target": row["affected_label"], "order": key,
                         "appointed": stage["day"], "withdrawn": end})
    require(len(selected) == (28 if key.endswith("/921") else 1), f"Check withdrawn appointments of {key}")
    return selected


def training_omissions(links, history):
    key, amender, end, start = "uksi/2010/303", "uksi/2011/882", "2011-03-21", "2011-04-06"
    edits = [r for r in history if r["affecting_act"] == amender]
    require(len(edits) == 2 and {(r["affected_path"], r["affecting_path"]) for r in edits} == {
        (key + "/article/7", amender + "/article/2/a"), (key + "/schedule/6", amender + "/article/2/b")},
        "Check both article and schedule omissions")
    for edit in edits:
        stage, = edit["stages"]
        require(edit["type"] == "omitted" and stage["qualification"] == "whole" and stage["day"] == end
                and not stage["additional_scope"] and stage["result"] == "recordedWholeByDay",
                "Check the effective scope of the omissions")
    proposed = [r for r in links if r["affecting_label"] == "art. 7 Sch. 6"]
    require(len(proposed) == 17 and {r["affected_label"] for r in proposed} ==
            {"s. 40", *(f"Sch. 1 para. {p}" for p in range(1, 17))}, "Check the training extension")
    for r in proposed:
        require(r["affecting_act"] == key and r["affected_act"] == "ukpga/2009/22" and r["type"] == "coming into force"
                and [s["day"] for s in r["stages"]] == [start], "Review the proposed small employer stage")
    return [{"id": r["id"], "target": r["affected_label"], "order": key, "appointed": start, "withdrawn": end}
            for r in proposed]


def review(sources, linked, histories):
    def wording(k, label, fragments, version="made"):
        doc = sources.document(k, version)
        node, = [e for e in doc.root.iter() if e.get("id") == label]
        words = text(node)
        require(all(p in words for p in fragments), f"Review {k} {label}")
        return words

    clauses = {
        "saving": wording("uksi/2010/921", "article-2", ["1st July 2010", "1st March 2011", "all purposes"]),
        "saving_revocation": wording("uksi/2010/1640", "article-2",
                                     ["Saving Gateway Accounts Act 2009 (Commencement No. 2) Order 2010 is revoked"]),
        "education": wording("uksi/2010/1151", "article-3", ["Section 155", "1st July 2010"]),
        "education_revocation": wording("uksi/2010/1702", "article-2", ["Article 3 of the Apprenticeships",
                                                                       "1st July 2010) is revoked"]),
        "training": wording("uksi/2010/303", "article-7", ["6th April 2011", "Schedule 6"]),
        "training_targets": wording("uksi/2010/303", "schedule-6", ["Section 40", "Schedule 1", "not already in force"]),
        "training_omission": wording("uksi/2011/882", "article-2", ["omit article 7", "omit Schedule 6"]),
        "ofqual": wording("ukpga/2009/22", "section-155", ["Ofqual must keep under review", "by the Secretary of State",
                           "only if", "relative performance of schools", "necessary or expedient"], "enacted"),
        "rates": wording("nia/2009/8", "section-6-5", ["Until such day", "Article 26(2A)", "capital value list"], "enacted"),
        "rates_exception": wording("nia/2009/8", "section-19-2", ["section 6(5) and (6)"], "enacted"),
        "rates_end": wording("nisr/2011/377", "article-2", ["1st November 2011", "purposes of section 6(5)"]),
    }
    require(not any(histories[k] for k in ("uksi/2010/1640", "uksi/2010/1702", "uksi/2011/882", "nisr/2011/377")),
            "Check later effects on the four controls")
    prospective = sources.document("ukpga/2009/22", str(AS_OF))
    require(any(e.get("Status") == "Prospective" and any(n.get("id") == "section-155" for n in e.iter())
                for e in prospective.root.iter()), "Check the prospective marker at section 155")
    rates, = linked["nisr/2011/377"]
    require(rates["type"] == "Appointed Day(s)" and rates["affected_path"] == "nia/2009/8/section/6/5"
            and rates["stages"][0]["day"] == "2011-11-01" and rates["stages"][0]["result"] == "recordedWholeByDay"
            and read(ROSTER)["acts"]["nia/2009/8"]["day"] == "2009-11-03", "Review the interim rates power")
    earlier = [r for k in WITHDRAWN for r in stopped(k, linked[k], reviewed_revocation(k, histories[k]))]
    return {"clauses": clauses, "rates_entry": rates["id"],
            "withdrawn": earlier + training_omissions(linked["uksi/2010/303"], histories["uksi/2010/303"])}


def inspect(sources, linked, online=False):
    orders, histories = {}, {}
    for key, rows in linked.items():
        if key == CHURCH:
            continue
        orders[key], histories[key] = order_record(sources, key, rows)
        if online:
            print(key, len(histories[key]), flush=True)
    return orders, histories


def proof(result):
    lines = ["import UKLaw.Legislation.AppointmentChanges2009", "open Std.Time UKLaw.Legislation.AppointmentChanges2009",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             f"private def snapshot : PlainDate := {day_term(str(AS_OF))}", "",
             "private def cases : List (Order × Nat × PlainDate × PlainDate) := ["]
    entries = []
    for row in result["review"]["withdrawn"]:
        ref = {"uksi/2010/1151": ".education, 3", "uksi/2010/303": ".training, 7",
               "uksi/2010/921": ".savingGateway, 2"}[row["order"]]
        entries.append(f"  ({ref}, {day_term(row['appointed'])}, {day_term(row['withdrawn'])})")
    lines += [",\n".join(entries), "]", "example : cases.length = 46 := by decide +kernel",
              "example : cases.all (fun (o,a,start,stop) =>",
              "  decide (withdrawn o a = some stop ∧ outcome o a start snapshot = some .revokedBeforeStart)) =",
              "  true := by decide +kernel",
              "example : outcome .savingGateway 2 march snapshot = some .revokedBeforeStart := by decide +kernel",
              "example : outcome .education 2 july snapshot = none := by decide +kernel",
              f"example : capitalListExtension {day_term('2011-11-01')} .established = .ruledOut := by decide +kernel",
              "example : reviewDuty .unverified ⟨.established,.established,.established,.established⟩ =",
              "  .unverified := by decide +kernel"]
    orders = result["orders"].values()
    for values, total in (([len(o["links"]) for o in orders], 4403),
                          ([o["incoming"] for o in orders], result["changes"]),
                          ([len(o["history"]["pages"]) for o in orders], result["pages"]),
                          (list(result["stages"].values()), sum(b["stages"] for b in result["proofs"]))):
        terms = ", ".join(map(str, values))
        lines.append(f"example : ([{terms}] : List Nat).sum = {total} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(result):
    rows = result["orders"]
    count = sum(r["external_or_non_start"] > 0 for r in rows.values())
    amendments = []
    for r in result["amendments"]:
        old, change = r["earlier"], r["amender"]
        amendments.append(f"| {r['original_act']} | [{old}]({TNA}/{old}/made) | [{change}]({TNA}/{change}/made) | "
                          f"{len(r['related_incoming_effects'])} |")
    return f"""# Orders affecting commencement of the 2009 legislation

**213 secondary instruments** have an original XML text and a complete search for published changes.
The [ledger](changes.jsonl.gz) contains {result['changes']:,} changes from {result['pages']} feed pages.
For {count} instruments, at least one entry is something other than the instrument bringing itself into force.
A recorded change requires checking the affected words, scope and day.
Four entries in the [S.I. 2011/3019 history](https://www.legislation.gov.uk/changes/affected/uksi/2011/3019/data.feed?results-count=100)
lack an effect URI. The review matches their official effect keys to the unique Atom entries and preserves the missing fields.

The [primary ledger](../effects/REPORT.md) names 181 instruments in 4,348 commencement records.
Twelve further records amend or revoke earlier appointments. Eight of their source instruments are additional.
A search of 39 “Commencement Order” and five “Appointed Day(s)” entries added a further 24 instruments
in the four secondary series and [one Church instrument](https://www.legislation.gov.uk/ukci/2012/1/made/data.xml).
The latter is reserved to the [Church study](../church-appointments/REPORT.md).
The [receipt](coverage.json) stores every link, edition and source hash. Of the 4,403 links to secondary
instruments, {result['id_matches']:,} have an exact match for every supplied reference identifier in the original XML
and {result['citation_matches']:,} cite the target in the tagged preamble or associated footnotes.
Missing tags and references to other enabling legislation require interpretation.

## Four reasons to check the operative text

* [Saving Gateway Accounts](https://www.legislation.gov.uk/uksi/2010/921/article/2/made) has 28 entries for
  1 July 2010. The order also names 1 March 2011 for general operation of section 2(1).
  [S.I. 2010/1640](https://www.legislation.gov.uk/uksi/2010/1640/article/2/made) revoked the entire order
  on 22 June 2010, before either day. A separate earlier order is unaffected by this revocation.
* [Ofqual’s duty](https://www.legislation.gov.uk/ukpga/2009/22/section/155/2026-12-11) to review school
  performance valuation systems was appointed for [1 July 2010](https://www.legislation.gov.uk/uksi/2010/1151/article/3/made).
  [S.I. 2010/1702](https://www.legislation.gov.uk/uksi/2010/1702/article/2/made) revoked only article 3
  on 28 June 2010. The dated XML has a prospective marker. The enacted duty requires the relevant system
  and purpose. Its text cannot prove it was operative. No conclusion about a different appointment follows.
* [Study and training](../education-appointments/REPORT.md) has 17 entries for an expansion to smaller employers
  on 6 April 2011. [S.I. 2011/882](https://www.legislation.gov.uk/uksi/2011/882/article/2/made) removed both
  article 7 and Schedule 6 of the earlier order on 21 March. The earlier stage in article 4 remains separate.
* [Rates (Amendment) Act (NI) 2009 s.6(5)](https://www.legislation.gov.uk/nia/2009/8/section/6/enacted)
  had already started on 3 November 2009 under the [default and exception](../ni-timing/REPORT.md).
  The day appointed by [S.R. 2011/377](https://www.legislation.gov.uk/nisr/2011/377/article/2/made),
  1 November 2011, **ends** an interim extension to properties on the capital value list.
  The feed reports a whole dated stage. Its direction is supplied by the statutory word “Until”.
  The underlying power has its own conditions.

These 46 withdrawn commencement records and one end date qualify the published evidence. They add
no wording defects. The model assumes the published dates of withdrawal and no overriding saving for these
appointments. It checks each change independently of any later withdrawal of a different article.

## Earlier appointment changes matched in both directions

| Primary target | Earlier order | Changing order | Entries on earlier order from that source |
| --- | --- | --- | ---: |
{chr(10).join(amendments)}

The match uses both instrument identities. A source may affect several provisions, so this is not a one-to-one
matching of individual amendments. [The reader](../../../../audit/appointments_2009.py) checks identities,
operative text for the four examples and all reported stage results.
[Lean model](../../../../UKLaw/Legislation/AppointmentChanges2009.lean) · [Examples and totals](Checked.lean) ·
[Stage proofs](proofs/Stages0000.lean). Broader appointment scope, later savings and current force are separate questions.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.appointments_2009 --expect {OUTPUT} --output .audit-cache/replay-2009-orders
~~~
"""


def run(output=OUTPUT, expected=None, online=False, jobs=3):
    output.parent.mkdir(exist_ok=True, parents=True)
    sources = OfficialSources(CACHE / "official", offline=not online, timeout=65)
    linked, revisions = targets()
    orders, histories = inspect(sources, linked, online)
    amendments = crosswalk(revisions, histories)
    readings = review(sources, linked, histories)
    rows = [r for changeset in histories.values() for r in changeset]
    check_unique(rows, sum(o["history"]["total_reported"] for o in orders.values()))
    evidence = [link for o in orders.values() for link in o["links"]]
    require(len(orders) == 213 and len({r["id"] for r in evidence}) == len(evidence) == 4403, "Missing links")
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "changes.jsonl.gz") as emit:
            for row in rows:
                emit(row)
        result = {"as_of": str(AS_OF), "year": 2009, "in_force_denominator": None,
                  "changes": len(rows), "stages": stage_counts(rows), "orders": orders,
                  "pages": sum(len(o["history"]["pages"]) for o in orders.values()),
                  "id_matches": sum(r["exact_xml_ids"] for r in evidence),
                  "citation_matches": sum(r["cites_target_in_preamble"] for r in evidence),
                  "amendments": amendments, "church_study": linked[CHURCH], "review": readings,
                  "sources": dict(sorted(sources.used.items())), "inputs": {str(p): digest(p) for p in FILES},
                  "proofs": prove_stages(rows, AS_OF, work / "proofs", jobs)}
        (work / "Checked.lean").write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {k: digest(work / k) for k in ("changes.jsonl.gz", "REPORT.md", "Checked.lean")}
        json_file(work / "coverage.json", result)
        paths = sorted(p.relative_to(work) for p in work.rglob("*") if p.is_file())
        if expected:
            require(paths == sorted(p.relative_to(expected) for p in expected.rglob("*") if p.is_file()),
                    "Instrument evidence set differs")
            for p in paths:
                require(digest(expected / p) == digest(work / p), f"Different {p}")
        if expected is None or expected.resolve() != output.resolve():
            for p in paths:
                (output / p).parent.mkdir(exist_ok=True, parents=True)
                (work / p).replace(output / p)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--jobs", type=int, default=3)
    args = parser.parse_args()
    if args.collect and args.expect:
        parser.error("Replay only reads cached sources")
    records = run(args.output, args.expect, args.collect, args.jobs)
    print(len(records["orders"]), records["changes"], records["stages"])
