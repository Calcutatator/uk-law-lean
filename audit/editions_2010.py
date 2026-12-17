"""Compare 2010 originals with 11 December 2026 XML, preserving unpaired local Acts."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_editions as comparison
from . import originals_2010 as inventory
from . import welsh_addresses_2010 as bilingual
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2011 import check_pair
from .originals_2010 import AS_OF, ROOT, WORK, read
from .recovered_appointments import require
from .sources import CACHE, TNA, OfficialSources, identifier, xml_url

INPUT = WORK / "2010"
OUTPUT = ROOT / "editions"
BILINGUAL = bilingual.OUTPUT / "coverage.json"
FILES = set(bilingual.DEPENDENCIES) | set(map(Path, (
    "audit/editions_2010.py", "audit/editions_2011.py", "audit/annual_editions.py",
    "audit/provision_versions.py", "audit/provision_assessment.py",
))) | {BILINGUAL}


def dates(source, ordinary, measures):
    if source.is_file():
        saved = read(source)
        require(saved["year"] == 2010 and saved["as_of"] == str(AS_OF), "Wrong comparison date")
        by_act = saved["by_act"]
        require(by_act.keys() == ordinary.keys() | measures.keys(), "Different annual roster")
        return by_act
    raw = read(source / "sources.json")
    require(raw["year"] == 2010 and raw["audit_date"] == str(AS_OF) and raw["acts"].keys() == ordinary.keys()
            and raw["catalogue_sha256"] == digest(inventory.CATALOGUE), "Wrong capture roster")
    for owner, original in ordinary.items():
        require(all(raw["acts"][owner].get(k) == v for k, v in original.items()), f"Original changed at {owner}")
    return {k: v["dated"] for k, v in (raw["acts"] | measures).items()}


def local_fallback(sources, owner, ref):
    require(owner.startswith("ukla/") and ref.get("error", "").startswith("HTTP Error 404")
            and ref["url"] == xml_url(owner, str(AS_OF)), f"Review unavailable dated text at {owner}")
    # Recheck the version actually returned by the unqualified selector.
    doc = sources.read(f"{TNA}/{owner}/data.xml")
    require(identifier(doc.root.get("DocumentURI", "")) == owner + "/enacted" and
            identifier(doc.root.get("IdURI", "")) == owner, f"Review alternative edition at {owner}")
    return {"url": doc.url, "sha256": doc.digest, "edition": "enacted"}


def verify(source, work):
    sources = OfficialSources(CACHE / "official", offline=True)
    require(all(digest(p) == s for p, s in bilingual.PINS.items()), "Review original intake")
    captures = read(inventory.OUTPUT / "sources.json")
    roster = read(inventory.OUTPUT / "coverage.json")["acts"]
    ordinary, measures = captures["acts"], captures["measures"]
    refs = dates(source, ordinary, measures)
    with TemporaryDirectory(dir=work) as temp:
        views = bilingual.run(Path(temp), bilingual.OUTPUT)["views"]
    require(refs.keys() == roster.keys() and len(roster) == 91, "Incomplete annual registration set")
    entries, counts, totals, fallback = {}, {}, Counter(), {}
    for owner, original in roster.items():
        ref = refs[owner]
        if owner in measures:
            capture = measures[owner]["dated"]
            require({k: ref[k] for k in capture} == capture, f"Measure dated source changed at {owner}")
        if "sha256" not in ref:
            fallback[owner] = local_fallback(sources, owner, ref)
        entries[owner], counts[owner] = check_pair(sources, owner, original["original"], ref,
                                                   views if owner in measures else None)
        require(counts[owner]["original"] == original["address_count"], f"Different original count at {owner}")
        totals.update(counts[owner])
    path = work / "EditionCoverage.lean"
    path.write_text(comparison.proof(counts, totals))
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
    return {"year": 2010, "as_of": str(AS_OF), "language_for_totals": "en", "by_act": entries,
            "address_counts": counts, "totals": dict(totals), "in_force_denominator": None,
            "without_dated": sorted(fallback), "unqualified_sources": fallback, "proof_sha256": digest(path),
            "sources": dict(sorted(sources.used.items())), "dependencies": {str(p): digest(p) for p in sorted(FILES)}}


def run(source=INPUT, output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = verify(source, work)
        json_file(work / "dated-sources.json", result)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Publication comparison differs")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=INPUT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.source, args.output, args.expect)["totals"])
