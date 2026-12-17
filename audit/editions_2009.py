"""Reconcile 2009 primary editions at both normalized and source-identifier level."""

import argparse
import hashlib
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_editions as annual
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .clml_bulk import DC, DCT, XML_LANG
from .primary_cohort_sources import WORK, manifest_write
from .primary_commencement import AS_OF
from .primary_span import read
from .provision_versions import edition
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources, identifier, xml_url

ROOT = Path(f"results/{AS_OF}/primary-2009")
OUTPUT = ROOT / "editions"
INPUT = WORK / "2009/dated-captures.json"
INTAKE = ROOT / "originals/sources.json"
ROSTER = ROOT / "originals/coverage.json"
FILES = (INTAKE, ROSTER, *map(Path, ("audit/editions_2009.py", "audit/annual_editions.py",
         "audit/provision_assessment.py", "audit/provision_versions.py", "audit/sources.py",
         "audit/originals_2009.py", "audit/clml.py", "audit/clml_bulk.py", "audit/primary_span.py")))


def collect(destination):
    destination.parent.mkdir(exist_ok=True, parents=True)
    sources = OfficialSources(CACHE / "official", timeout=120)
    refs = {}
    for owner in sorted(read(INTAKE)["originals"]):
        refs[owner] = {}
        selectors = {"dated": str(AS_OF)}
        if owner.startswith("mwa/"):
            selectors["dated_cy"] = f"{AS_OF}/welsh"
        for field, version in selectors.items():
            doc = sources.document(owner, version)
            refs[owner][field] = {"url": doc.url, "sha256": doc.digest}
    manifest_write(destination, {"as_of": str(AS_OF), "year": 2009, "editions": refs})


def fingerprint(paths):
    return hashlib.sha256("".join(p + "\n" for p in sorted(paths)).encode()).hexdigest()


def index_summary(owner, index):
    require(index and all(path.startswith(owner + "/") and entries for path, entries in index.items()),
            "Empty or foreign address")
    links = Counter(r["uri"] for entries in index.values() for r in entries if r["uri"])
    require(all(identifier(uri).startswith(owner + "/") for uri in links), f"Foreign identifier at {owner}")
    extras = {path: [r["uri"] for r in rows] for path, rows in index.items()
              if len(rows) != 1 or not rows[0]["uri"]}
    variants = sum(len(rows) for rows in index.values())
    return {"paths": len(index), "addresses_sha256": fingerprint(index), "variants": variants,
            "source_ids": len(links), "identifiers_sha256": fingerprint(links),
            "without_id": variants - links.total(), "repeated_ids": links.total() - len(links),
            "extra_variants": variants - len(index), "multiple_or_unidentified": extras}


def bilingual(left, right):
    common = left.keys() & right.keys()

    def flags(rows):
        return sorted([list(e["readings"]) for e in rows])

    changes = {p: {"en": flags(left[p]), "cy": flags(right[p])} for p in sorted(common)
               if flags(left[p]) != flags(right[p])}
    return {"shared": len(common), "only_en": sorted(left.keys() - common),
            "only_cy": sorted(right.keys() - common), "shared_sha256": fingerprint(common),
            "different_publication_flags": changes}


def check_identity(info, url, owner, lang, languages):
    require(info and info["act"] == owner and info["edition_selector"] == str(AS_OF)
            and info["scope"] == "whole" and info["extent_selector"] == ""
            and info["self_uri"].replace("http:", "https:", 1) == url
            and info["document_uri"].replace("http:", "https:", 1) == url.removesuffix("/data.xml")
            and all(value == lang for value in languages if value)
            and (info["language"] == lang or
                 (owner == "ukla/2009/1" and lang == "en" and info["language"] == ""
                  and info.get("language_witness") == "Broads Authority Act 2009")),
            f"Different dated edition at {owner}")


def checked_edition(sources, owner, ref, lang):
    selector = str(AS_OF) + ("/welsh" if lang == "cy" else "")
    require(ref["url"] == xml_url(owner, selector), "Wrong dated selector")
    doc = audit.pinned(sources, ref)
    info = edition(doc.root)
    # This local Act lacks language metadata in both editions. Preserve
    # the empty field and check the English title and a specific witness.
    if info and owner == "ukla/2009/1" and lang == "en" and info["language"] == "":
        title, = doc.root.iter(DC + "title")
        long_title, = doc.root.iter(LEG + "LongTitle")
        require(title.text == "Broads Authority Act 2009" and long_title.text ==
                "An Act to confer further powers on the Broads Authority; to make other provisions as to that "
                "Authority; and for related purposes.", "Check the untagged local Act")
        info["language_witness"] = title.text
    languages = [doc.root.get(XML_LANG), *(node.text for ns in (DC, DCT)
                                          for node in doc.root.iter(ns + "language"))]
    check_identity(info, ref["url"], owner, lang, languages)
    return info, audit.publication(doc, owner, True)


def compare_one(owner, primary, row, refs, sources):
    require(primary["original"] == row["original"], "Original capture changed")
    old = audit.publication(audit.pinned(sources, primary["original"]), owner, False)
    first = index_summary(owner, old)
    require(first["paths"] == row["address_count"] and first["addresses_sha256"] == row["address_sha256"]
            and first["source_ids"] == row["source_identifier_count"], f"Different original at {owner}")
    metadata = {"original": first}
    bilingual_act = owner.startswith("mwa/")
    require(set(refs) == ({"dated", "dated_cy"} if bilingual_act else {"dated"})
            and all(set(ref) == {"url", "sha256"} for ref in refs.values()), "Missing or unexpected edition")
    info, new = checked_edition(sources, owner, refs["dated"], "en")
    metadata.update(dated=index_summary(owner, new), edition=info)
    if bilingual_act:
        old_cy = audit.publication(audit.pinned(sources, primary["original_cy"]), owner, False)
        info_cy, new_cy = checked_edition(sources, owner, refs["dated_cy"], "cy")
        require(old.keys() == old_cy.keys() and
                fingerprint(old_cy) == row["welsh"]["editions"]["original_cy"]["address_sha256"],
                "Different original counterparts")
        metadata.update(edition_cy=info_cy, original_cy=index_summary(owner, old_cy),
                        dated_cy=index_summary(owner, new_cy),
                        original_pair=bilingual(old, old_cy), dated_pair=bilingual(new, new_cy))
    counts = annual.compare(old.keys(), new.keys())

    # Distinguish shared normalized paths from a shared full source URI.
    def uris(rows):
        return {r["uri"] for r in rows if r["uri"]}

    old_ids, new_ids = ({r["uri"] for rows in idx.values() for r in rows if r["uri"]} for idx in (old, new))
    metadata["identifier_counts"] = annual.compare(old_ids, new_ids)
    changed = sorted(p for p in old.keys() & new.keys() if uris(old[p]) != uris(new[p]))
    metadata["different_identifiers"] = {"count": len(changed), "paths_sha256": fingerprint(changed),
                                         "examples": changed[:3]}
    return metadata, counts


def proof(counts, totals, details, id_totals):
    ids = {owner: row["identifier_counts"] for owner, row in details.items()}
    lines = [annual.proof(counts, totals),
             annual.proof(ids, id_totals).replace("UKLaw.AnnualEditions", "UKLaw.IdentifierEditions2009"),
             "namespace UKLaw.EditionIdentity2009", ""]
    for owner, row in details.items():
        lines.append("-- " + owner)
        changed = row["different_identifiers"]["count"]
        lines.append(f'example : {changed} ≤ {counts[owner]["shared"]} := by decide +kernel')
        for key in ("original", "dated", "original_cy", "dated_cy"):
            if key not in row:
                continue
            v = row[key]
            lines.append(f'example : {v["paths"]} + {v["extra_variants"]} = {v["variants"]} ∧ '
                         f'{v["source_ids"]} + {v["without_id"]} + {v["repeated_ids"]} = {v["variants"]} '
                         ':= by decide +kernel')
        if "dated_pair" in row:
            pair = row["dated_pair"]
            lines.append(f'example : {pair["shared"]} + {len(pair["only_en"])} = {row["dated"]["paths"]} ∧ '
                         f'{pair["shared"]} + {len(pair["only_cy"])} = {row["dated_cy"]["paths"]} ∧ '
                         f'{len(pair["different_publication_flags"])} ≤ {pair["shared"]} := by decide +kernel')
    lines += ["", "end UKLaw.EditionIdentity2009", ""]
    return "\n".join(lines)


def verify(captures, work):
    sources = OfficialSources(CACHE / "official", offline=True)
    originals, roster = read(INTAKE)["originals"], read(ROSTER)
    refs = captures["editions"]
    require(roster["source_sha256"] == digest(INTAKE) and
            roster["acts"].keys() == originals.keys() == refs.keys() and len(refs) == 56 and
            captures["year"] == roster["year"] == 2009 and captures["as_of"] == roster["as_of"] == str(AS_OF),
            "Annual roster or date mismatch")
    details, counts, totals, dates = {}, {}, Counter(), {}
    for owner in sorted(refs):
        details[owner], counts[owner] = compare_one(owner, originals[owner], roster["acts"][owner], refs[owner], sources)
        dates[owner] = dict(refs[owner]["dated"])
        dates[owner]["edition"] = details[owner]["edition"]
        totals.update(counts[owner])
    pairs = [r["dated_pair"] for r in details.values() if "dated_pair" in r]
    require(len(pairs) == 5 and totals["original"] == roster["original_english_addresses"], "Review cohort totals")
    id_totals = Counter()
    for row in details.values():
        id_totals.update(row["identifier_counts"])
    require(len(sources.used) == 122 and totals["no_comparison"] == 0, "Incomplete edition coverage")
    path = work / "EditionCoverage.lean"
    path.write_text(proof(counts, totals, details, id_totals), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
    return {"as_of": str(AS_OF), "year": 2009, "by_act": dates, "address_counts": counts,
            "totals": dict(totals), "language_for_totals": "en", "in_force_denominator": None,
            "identifier_totals": dict(id_totals),
            "shared_with_different_identifiers": sum(r["different_identifiers"]["count"] for r in details.values()),
            "without_dated": [k for k in dates if "sha256" not in dates[k]], "editions": refs,
            "bilingual_dated": {"shared": sum(p["shared"] for p in pairs),
                **{k: sum(len(p[k]) for p in pairs) for k in ("only_en", "only_cy", "different_publication_flags")}},
            "details": details, "sources": dict(sorted(sources.used.items())), "proof_sha256": digest(path),
            "dependencies": {str(p): digest(p) for p in FILES}}


def run(source=INPUT, output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = verify(read(source), work)
        json_file(work / "dated-sources.json", result)
        for file in work.iterdir():
            if expected:
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        if output != expected:
            output.mkdir(exist_ok=True)
            for file in work.iterdir():
                file.replace(output / file.name)
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=INPUT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--collect", action="store_true", help="Refresh missing official files and create the intake")
    args = parser.parse_args()
    if args.collect:
        if args.expect or args.source != INPUT:
            parser.error("--collect uses a separate intake file and cannot run during strict replay")
        collect(INPUT)
    print(run(args.source, args.output, args.expect)["totals"])
