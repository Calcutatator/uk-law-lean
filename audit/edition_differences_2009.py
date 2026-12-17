"""Reconcile 2009 otherCharacters comparisons without relaxing the original screen."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .continuity_blocks_2010 import QUOTES, diagnosis, document_index, side
from .editions_2009 import AS_OF, ROOT, read
from .local_act_prints import download_pdf
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

A, B, N, T = "asp/2009/7", "asp/2009/2", "nia/2009/9", "asp/2004/4"
DAY = "2010-11-14"
OUTPUT = ROOT / "edition-differences"
WORK = CACHE / "primary-cohorts/2009/edition-differences"
BASE = ROOT / "territory-review"
INPUT = BASE / "comparisons.jsonl.gz"
EFFECTS = ROOT / "effects/coverage.json"
PDF = WORK / "asp_20090007_en.pdf"
PRINT_SHA = "f74356d6b2dafc5ccbed8de99aa940b91d44ccf198ec2fcbc59f057896eae718"
LEAVES = {
    "1/2": (1, "section-1-3-a"),
    "1/7/b/ii": (2, "section-18-3-e"),
    "1/8/b/i": (3, "section-19-5-b-i"),
    "1/9/c/i": (4, "schedule-2-paragraph-6-1"),
    "1/9/c/ii": (4, None),
    "1/9/d/i": (5, "schedule-2-paragraph-7-1"),
    "1/9/d/iii": (5, None),
    "2/d": (5, "section-15-1"),
    "5/a": (6, "section-29-3"),
    "6/a": (6, "section-1-3-a"),
}
AMOUNTS = ["6,100,000", "100", "800,000", "22,000,000"]


def compact(text):
    return "".join(text.translate(QUOTES).split())


def words(node):
    return " ".join(" ".join(node.itertext()).split())


def element(doc, key):
    (node,) = [x for x in doc.root.iter() if x.get("id") == key]
    return node


def passage(r, indices):
    p = r["path"]
    sides = [side(index, p, "http://www.legislation.gov.uk/id/" + p) for index in indices]
    require(
        sides[0][0] == r["original"]
        and sides[1][0] == r["dated"]
        and diagnosis(sides[0][1], sides[1][1]) == "otherCharacters",
        p,
    )
    if len(sides) == 3:
        require(sides[1][0]["text_runs_sha256"] == sides[2][0]["text_runs_sha256"], "Recheck appointment-day text")
    return [" ".join("".join(e[1] for e in content if e[0] == "text").split()) for _, content, _ in sides[:2]]


def printing(sources, docs):
    url = f"{TNA}/{A}/pdfs/{PDF.name}"
    resources = sources.read(f"{TNA}/{A}/resources")
    content = element(resources, "content")
    require(
        [x.get("href") for x in content.iter() if x.get("href", "").endswith(".pdf")]
        == [url.removeprefix(TNA), f"/{A}/pdfs/aspen_20090007_en.pdf"]
        and "Correction slips if issued will be listed separately" in words(content)
        and all(
            not list(d.root.iter(META + "CorrectionSlip"))
            and url in [x.get("URI", "").replace("http:", "https:") for x in d.root.iter(META + "Alternative")]
            for d in docs
        ),
        "Check corrections",
    )
    if not sources.offline:
        download_pdf(url, PDF, sources)
    require(digest(PDF) == PRINT_SHA, "Review original print")
    pages = subprocess.check_output(["pdftotext", "-layout", str(PDF), "-"], text=True, timeout=60).split("\f")
    return pages, {
        "url": url,
        "sha256": PRINT_SHA,
        "resources": reference(resources),
        "listed_correction_slips": 0,
    }


def target_record(target, k, where, original):
    ref = k.split("/")
    clause = ref[0] + "".join(f"({v})" for v in ref[1:])
    (note,) = [
        n
        for n in target.root.iter(LEG + "Commentary")
        if "inserted (14.11.2010)" in words(n)
        and f"(asp 7) , ss. {clause} , 26(3) ; S.S.I. 2010/277 , art. 2" in words(n)
    ]
    (mark,) = [n for n in element(target, where).iter() if n.get("CommentaryRef") == note.get("id")]
    quoted = original.split("insert “", 1)[1].rsplit("”", 1)[0]
    phrase = quoted.strip(", ")
    require(phrase == words(mark) and (phrase == quoted or k == "1/7/b/ii"), k)
    return {
        "id": where,
        "tag": mark.tag.removeprefix(LEG),
        "quoted": quoted,
        "text": phrase,
        "annotation": words(note),
        "ref": note.get("id"),
    }


def leaf(k, old, new, pages, target):
    page, where = LEAVES[k]
    label = k.split("/")[-1]
    a, b = map(compact, (old, new))
    if where:
        require(a.count("insert") == 1 and a.replace("insert", "substitute") == b, k)
    else:
        require(
            b.count('"') - a.count('"') == 2
            and b.replace('"thethings', "thethings").replace('occur.",', "occur.,") == a,
            k,
        )
    printed = (a if where else b).removeprefix(label)
    require(compact(pages[page + 1]).count(f"({label})" + printed) == 1, "Review print " + k)
    result = {
        "kind": "operator" if where else "quotation",
        "original": old,
        "dated": new,
        "printed_page": page,
        "pdf_page": page + 2,
    }
    if where:
        result["target"] = target_record(target, k, where, old)
        require(
            result["target"]["tag"] == ("Substitution" if k in ("1/2", "2/d") else "Addition"),
            "Check XML amendment tag",
        )
    return result


def inherited(old, new, desc):
    left = compact(old)
    for row in desc:
        source = compact(row["original"])
        require(source in left, "Missing child passage")
        left = left.replace(source, compact(row["dated"]), 1)
    require(desc and left == compact(new), "Additional difference at ancestor")


def budget(old, new, indices):
    cells = []
    for index in indices:
        (node,) = index[0][B + "/schedule/4"]
        amounts = [x for x in node.iter() if x.tag.endswith("}td") and words(x).startswith("Overall amount:")]
        require([words(x) for x in amounts] == ["Overall amount: £" + n for n in AMOUNTS], "Changed total")
        cells.append([x.get("colspan") for x in amounts])
    require(cells == [["1"] * 4, ["2"] * 4], "Check budget spans")
    header = "TypeofaccruingresourcesPurpose"
    value = compact(old)
    for n in AMOUNTS:
        money = "Overallamount:£" + n
        value = value.replace(header + money, money + header, 1)
    require(value == compact(new), "Additional budget difference")
    return {"kind": "tableOrder", "amounts_gbp": AMOUNTS, "colspans": cells}


def northern(old, new, indices):
    path = N + "/section/3/3"
    (ordered,) = indices[0][0][path][0].iter(LEG + "OrderedList")
    paras = list(indices[1][0][path][0].iter(LEG + "P3"))
    labels = [words(x.find(LEG + "Pnumber")) for x in paras]
    require(
        ordered.get("Type") == "alpha" and ordered.get("Decoration") == "parens" and labels == ["a", "b"],
        "Check definition labels",
    )
    left = compact(old)
    for label, item in zip(labels, ordered.iter(LEG + "ListItem"), strict=True):
        text = compact(words(item))
        left = left.replace(text, label + text, 1)
    require(left == compact(new), "Additional NI difference")
    return {"kind": "definitionLabels", "labels": labels}


def controls(sources, docs):
    feed = read(EFFECTS)["feeds"][A]
    records = changes(sources, feed, A)
    (other,) = [r for r in records if r["type"] != "coming into force"]
    require(
        feed["complete"]
        and len(records) == 26
        and other["affected_label"] == "s. 9"
        and other["affecting_act"] == "uksi/2010/2279",
        "Review incoming changes",
    )
    annotations = [words(x) for x in docs[1].root.iter(LEG + "Commentary") if x.get("Type") == "F"]
    require(len(annotations) == 1 and "Words in s. 9 substituted" in annotations[0], "Review textual annotations")
    power = words(element(docs[0], "section-26-3"))
    require("Scottish Ministers may by order appoint" in power, "Check power")
    orders = {}
    for k, phrases in [
        ("ssi/2010/129", ["2nd April 2010", "section 1(5)", "section 12", "section 16", "section 20"]),
        (
            "ssi/2010/277",
            [
                "so far as not already in force",
                "14th November 2010",
                "does not apply to section 23",
                "Section 18(2)",
            ],
        ),
    ]:
        doc = sources.document(k, "made")
        body = words(next(doc.root.iter(LEG + "Body")))
        changes_feed = feed_for(sources, k)
        require(
            all(t in body for t in phrases) and changes_feed["complete"] and not changes(sources, changes_feed, k),
            k,
        )
        orders[k] = {**reference(doc), "body": body, "effects": changes_feed}
    return {
        "power": power,
        "orders": orders,
        "effects": feed,
        "sole_noncommencement": other["id"],
        "annotations": annotations,
    }


def verify(sources):
    require(digest(INPUT) == read(BASE / "coverage.json")["outputs"][INPUT.name], "Changed comparisons")
    with gzip.open(INPUT, "rt") as stream:
        rows = [r for r in map(json.loads, stream) if r["diagnostic"] == "otherCharacters"]
    require(Counter(r["act"] for r in rows) == {A: 21, B: 1, N: 2}, "Review inventory")
    docs = {k: [sources.document(k, "enacted"), sources.document(k, str(AS_OF))] for k in (A, B, N)}
    docs[A].append(sources.document(A, DAY))
    target = sources.document(T, DAY)
    indices = {k: [document_index(d.root) for d in pair] for k, pair in docs.items()}
    pages, printing_info = printing(sources, docs[A])
    texts = {r["path"]: passage(r, indices[r["act"]]) for r in rows}
    items = {}
    for key in LEAVES:
        p = f"{A}/section/{key}"
        items[p] = leaf(key, *texts[p], pages, target)
        if items[p]["kind"] == "quotation":
            require(
                all(
                    len(list(index[0][p][0].iter(LEG + kind))) == 1
                    for index, kind in zip(indices[A][:2], ("BlockAmendment", "InlineAmendment"), strict=True)
                ),
                "Check quotation markup",
            )
    for p, pair in texts.items():
        if p in items:
            continue
        if p == B + "/schedule/4":
            items[p] = budget(*pair, indices[B])
        elif p in (N + "/section/3", N + "/section/3/3"):
            items[p] = northern(*pair, indices[N])
        else:
            keys = [k for k in items if k.startswith(p + "/") and items[k]["kind"] in ("operator", "quotation")]
            inherited(*pair, [items[k] for k in keys])
            items[p] = {"kind": "ancestor", "children": keys}
    require(len(items) == 24, "Duplicate address")
    return {
        "as_of": str(AS_OF),
        "inputs": {
            str(p): digest(p)
            for p in (
                INPUT,
                EFFECTS,
                Path("audit/edition_differences_2009.py"),
                Path("audit/continuity_blocks_2010.py"),
            )
        },
        "editions": {k: [reference(doc) for doc in pair] for k, pair in docs.items()},
        "target": reference(target),
        "print": printing_info,
        "controls": controls(sources, docs[A]),
        "items": items,
        "counts": dict(Counter(r["kind"] for r in items.values())),
        "ledger_rows_changed": 0,
    }


def run(output=OUTPUT, expected=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download, timeout=30))
    with TemporaryDirectory() as tmp:
        file = Path(tmp) / "sources.json"
        json_file(file, data)
        if expected:
            prior = expected / file.name if expected.is_dir() else expected
            require(file.read_bytes() == prior.read_bytes(), "Evidence changed")
        if not expected or output != OUTPUT:
            output.mkdir(parents=True, exist_ok=True)
            (output / file.name).write_bytes(file.read_bytes())
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    result = run(args.output, args.expect, args.download)
    print(result["counts"])
