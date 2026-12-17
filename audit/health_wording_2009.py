"""Read-only comparison of Health Act 2009 appointments, bilingual print and index references."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, read
from .local_act_prints import download_pdf
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = ROOT / "health-wording"
WORK = CACHE / "primary-cohorts/2009/health-wording"
EFFECTS = ROOT / "effects/coverage.json"
DATED = ROOT / "editions/dated-sources.json"
A, E, W, U, V = "ukpga/2009/21", "uksi/2010/30", "wsi/2010/930", "uksi/2012/1902", "wsi/2012/1288"
FILES = {
    A: ("ukpga_20090021_en.pdf", "01076ab8da421f8c56a4383f1c48a91703f35dafca5fc19ddf58a5c9dc3602cc"),
    E: ("uksi_20100030_en.pdf", "8b4113dd1a8e96def52810df17a911619ad7cfc67ccc892275349bb524f972c0"),
    W: ("wsi_20100930_mi.pdf", "24c1cbf4569faae33e13baad3995d4037283499f364735f9c2aabab976d9ce6c"),
    U: ("uksi_20121902_en.pdf", "be07aabb7cb33c5049b841228214b77ef08a9484bfdfddd220d13ef4135574cb"),
    V: ("wsi_20121288_mi.pdf", "642ced33fc51c0a02371d403701ab3ffe11fadae6a77d65bd085dc9e5c328675"),
}
TARGET = "they relate to amendments of the National Health Service (Wales) Act 2006"
EXCLUSION = "paragraphs 18 and 19 of Schedule 3 except in so far as " + TARGET
WELSH = "paragraffau 18 ac 19 o Atodlen 3 ac eithrio i'r graddau y maent yn ymwneud â diwygiadau i Ddeddf y Gwasanaeth Iechyd Gwladol (Cymru) 2006"
GLITCH = "section 38 (repeals and revocations), in so far at is relates to the repeals mentioned in paragraph (f)"
# Act, language, XML id, PDF page, identifying words in both sources, initial print label.
CHECKS = (
    (A, "en", "section-40-2-a", 41, "section 19 and Schedule 3, so far as " + TARGET, "(a) "),
    (
        A,
        "en",
        "schedule-3-paragraph-18-1-b",
        55,
        "functions exercisable by the Welsh Ministers under the National Health Service (Wales) Act 2006",
        "(b) ",
    ),
    (
        A,
        "en",
        "schedule-3-paragraph-19",
        55,
        "The amendments made by this Schedule apply in relation to a person appointed at any time",
        "19 ",
    ),
    (E, "en", "article-2-e", 2, EXCLUSION, "(e) "),
    (W, "en", "article-2-b", 2, EXCLUSION, "(b) "),
    (W, "cy", "article-2-b", 2, WELSH, "(b) "),
    (U, "en", "article-2-e", 1, GLITCH, "(e) "),
    (
        U,
        "en",
        "article-2-f",
        1,
        "the entries in Schedule 6 (repeals and revocations) that relate to the National Health Service Act 2006",
        "(f) ",
    ),
    (V, "en", "article-1-3", 5, "the shop which used neither for the serving of customers", ""),
    (V, "cy", "article-1-3", 4, "siop nad yw'n cael ei defnyddio ar gyfer gwasanaethu cwsmeriaid", ""),
    (V, "en", "article-2-1", 5, "1 June 2012", "2.—(1) "),
    (V, "cy", "article-2-1", 5, "1 Mehefin 2012", "2.—(1) "),
    (V, "en", "article-2-2", 5, "3 December 2012", "(2) "),
    (V, "cy", "article-2-2", 5, "3 Rhagfyr 2012", "(2) "),
    (V, "en", "article-2-3", 6, "6 April 2015", "(3) "),
    (V, "cy", "article-2-3", 6, "6 Ebrill 2015", "(3) "),
)


def words(node):
    return " ".join(" ".join(node.itertext()).split())


def element(doc, key):
    (node,) = [x for x in doc.root.iter() if x.get("id") == key]
    return node


def extract(path, page, side):
    box = (
        []
        if side == "full"
        else ["-r", "72", "-x", "0" if side == "left" else "297", "-y", "0", "-W", "297", "-H", "842"]
    )
    raw = subprocess.check_output(
        ["pdftotext", "-layout", "-f", str(page), "-l", str(page), *box, str(path), "-"], text=True, timeout=30
    )
    return " ".join(raw.split())


def compare(xml, printed, label, phrase):
    require(phrase in xml and printed.count(label + phrase) == 1, "Review print and XML for " + phrase)


def review_index(rows, dated, docs):
    evidence = []
    for r in rows:
        if (
            r["affecting_act"] != V
            or r["type"] != "coming into force"
            or not any(x["day"] == "2015-04-06" for x in r["stages"])
        ):
            continue
        (link,) = r["affecting_refs"]
        cited = link["path"]
        require(cited.startswith(V + "/article/3/"), "Review feed citation")
        actual = cited.replace("/article/3/", "/article/2/3/")
        key = actual.removeprefix(V + "/").replace("/", "-")
        evidence.append(
            {
                "id": r["id"],
                "affected": r["affected_label"],
                "cited": cited,
                "label": r["affecting_label"],
                "printed_address": actual,
                "xml": {lang: words(element(docs[V, lang], key)) for lang in ("en", "cy")},
            }
        )
    notes = [
        words(x)
        for x in dated.root.iter(LEG + "Commentary")
        if x.get("Type") == "I" and "2012/1288" in words(x) and "6.4.2015" in words(x)
    ]
    require(
        len(evidence) == 7 and Counter(r["label"] for r in evidence) == Counter(t.split(", ")[-1] for t in notes),
        "Check seven editorial citations",
    )
    return {"references": evidence, "dated_notes": notes}


def verify(sources):
    docs = {}
    prints = {}
    controls = {}
    for k, (filename, sha) in FILES.items():
        url = f"{TNA}/{k}/pdfs/{filename}"
        for lang in ("en", "cy") if k in (W, V) else ("en",):
            version = "enacted" if k == A else "made/welsh" if lang == "cy" else "made"
            d = docs[k, lang] = sources.document(k, version)
            (metadata,) = [
                x for x in d.root.iter(META + "Alternative") if x.get("URI", "").replace("http:", "https:") == url
            ]
            require(
                not list(d.root.iter(META + "CorrectionSlip"))
                and d.root.get("{http://www.w3.org/XML/1998/namespace}lang", "en") == lang,
                k,
            )
            if k == V:
                require(
                    not any(x.get("id") == "article-3" for x in d.root.iter())
                    and element(d, "article-2-3").tag == LEG + "P2",
                    k,
                )
        local = WORK / filename
        if not sources.offline:
            download_pdf(url, local, sources)
        require(digest(local) == sha, "Changed print " + url)
        prints[k] = {
            "url": url,
            "sha256": sha,
            "bytes": local.stat().st_size,
            "metadata_bytes": metadata.get("Size"),
        }
        if k in (W, U, V):
            resources = sources.read(f"{TNA}/{k}/resources")
            content = element(resources, "content")
            require(
                [x.get("href") for x in content.iter() if x.get("href", "").endswith(".pdf")]
                == [url.removeprefix(TNA)]
                and "Correction slips if issued will be listed separately" in words(content),
                k,
            )
            feed = feed_for(sources, k)
            require(feed["complete"] and not changes(sources, feed, k), k)
            controls[k] = {
                "resources": reference(resources),
                "listed_correction_slips": 0,
                "incoming_effects": feed,
            }
    dated = sources.document(A, str(AS_OF))
    require(reference(dated).items() <= read(DATED)["by_act"][A].items(), "Changed edition")
    matches = []
    pages = {}
    for k, lang, key, page, phrase, label in CHECKS:
        side = ("left" if lang == "cy" else "right") if k in (W, V) else "full"
        if (k, page, side) not in pages:
            pages[k, page, side] = extract(WORK / FILES[k][0], page, side)
        compare(words(element(docs[k, lang], key)), pages[k, page, side], label, phrase)
        if k == A:
            require(phrase in words(element(dated, key)), key)
        matches.append(
            {
                "item": k,
                "language": lang,
                "xml_id": key,
                "phrase": phrase,
                "label": label,
                "pdf_page": page,
                "printed_page": page - 3 if k == A else page if page != 1 else None,
                "column": side,
            }
        )
    context = {}
    for k, lang, day, power in [
        (W, "en", "1 April 2010", "40(2)(a)"),
        (W, "cy", "1 Ebrill 2010", "40(2)(a)"),
        (E, "en", "19th January 2010", "40(1)"),
        (U, "en", "1st September 2012", "40(1)"),
    ]:
        d = docs[k, lang]
        pre = words(next(d.root.iter(LEG + "SecondaryPreamble")))
        require(
            power in pre and (k != W or "40(13)" in pre) and words(element(d, "article-2")).startswith("2 " + day),
            k,
        )
        context[k + " " + lang] = {"preamble": pre, "article_2_date": day}
    context["enabling_sections"] = {
        key: words(element(docs[A, "en"], key))
        for key in ("section-40-1", "section-40-2", "section-40-13", "section-19", "section-38")
    }
    context["article_2"] = {
        k + " " + lang: words(element(doc, "article-2")) for (k, lang), doc in docs.items() if k in (W, E, U)
    }
    notes = [words(x) for x in dated.root.iter(LEG + "Commentary") if x.get("Type") == "I"]
    context["dated_annotations"] = [
        t
        for t in notes
        if any(
            t.startswith(s)
            for s in ("Sch. 3 para. 18 in force", "Sch. 3 para. 19 in force", "S. 38 in force", "Sch. 6 in force")
        )
        and any(s in t for s in ("2010/30 ,", "2010/930 ,", "2012/1902 ,"))
    ]
    require(
        len(context["dated_annotations"]) == 6
        and all("for specified purposes" in t for t in context["dated_annotations"]),
        "Qualification changed",
    )
    rows = changes(sources, read(EFFECTS)["feeds"][A], A)
    return {
        "as_of": str(AS_OF),
        "editions": {k + " " + lang: reference(d) for (k, lang), d in docs.items()},
        "dated": reference(dated),
        "prints": prints,
        "controls": controls,
        "matches": matches,
        "context": context,
        "article_numbering": review_index(rows, dated, docs),
        "inputs": {str(p): digest(p) for p in (EFFECTS, DATED, Path("audit/health_wording_2009.py"))},
        "legal_effect_decided": False,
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
    print(
        f"{len(result['matches'])} print matches, {len(result['article_numbering']['references'])} index mismatches"
    )
