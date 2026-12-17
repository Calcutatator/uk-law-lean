"""Reconcile both 2011 inventories with the dated English texts and the separate Welsh evidence."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_editions as comparison
from . import annual_timing_2011 as timing
from . import welsh_addresses_2011 as bilingual
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication
from .provision_versions import edition
from .recovered_appointments import require
from .sources import CACHE, OfficialSources, xml_url

OUTPUT = timing.ROOT / "editions"
INPUT = WORK / "2011"
TIMING = timing.ROOT / "primary-timing/coverage.json"
BILINGUAL = bilingual.OUTPUT / "coverage.json"
FILES = (Path("audit/editions_2011.py"), Path("audit/annual_editions.py"), Path("audit/provision_versions.py"),
         Path("audit/welsh_addresses_2011.py"), BILINGUAL, TIMING)


def dates(source, ordinary, measures):
    if source.is_file():
        by_act = timing.read(source)["by_act"]
        require(by_act.keys() == ordinary.keys() | measures.keys(), "Different annual roster")
        return by_act
    preliminary = timing.read(source / "sources.json")
    require(preliminary["acts"].keys() == ordinary.keys() and preliminary["year"] == 2011
            and preliminary["audit_date"] == str(AS_OF), "Wrong year or roster")
    retries = {}
    for filename in ("dated-recovered.json", "dated-rechecked.json"):
        recovered = source / filename
        if not recovered.is_file():
            continue
        for key, record in timing.read(recovered).items():
            require(key in ordinary and record["url"] == xml_url(key, str(AS_OF)),
                    f"Wrong recovery record at {key}")
            if record.get("sha256"):
                require(key not in retries or record == retries[key], f"Conflicting retries at {key}")
                retries[key] = record
    selected = {}
    for key, row in preliminary["acts"].items():
        doc = row.get("dated", {})
        if doc.get("error") and key in retries and retries[key].get("sha256"):
            doc = retries[key]
        require(doc.get("sha256") or doc.get("error", "").startswith("HTTP Error 404"),
                f"Unresolved capture problem at {key}")
        selected[key] = doc
    return selected | {key: v["dated"] for key, v in measures.items()}


def check_pair(sources, owner, original, dated, counts):
    require(dated["url"] == xml_url(owner, str(AS_OF)), f"Wrong selector at {owner}")
    old = publication(pinned(sources, original), owner, False).keys()
    require(old and all(p.startswith(owner + "/") for p in old), f"Invalid original at {owner}")
    if "sha256" in dated:
        version = pinned(sources, dated)
        meta = edition(version.root)
        require(meta and meta["act"] == owner and meta["scope"] == "whole" and meta["language"] == "en"
                and meta["edition_selector"] == str(AS_OF), f"Invalid dated text at {owner}")
        new = publication(version, owner, True).keys()
        require(all(p.startswith(owner + "/") for p in new), f"Wrong path at {owner}")
        ref = {"url": version.url, "sha256": version.digest, "edition": meta}
    else:
        require(dated.get("error", "").startswith("HTTP Error 404"), f"Unverified absence at {owner}")
        new, ref = None, dated
    result = comparison.compare(old, new)
    if counts:
        require(new is not None and all(result[phase] == counts[phase][owner]["counts"]["en"]
                                       for phase in ("original", "dated")), "Welsh cross-check differs")
    return ref, result


def verify(source, work):
    sources = OfficialSources(CACHE / "official", offline=True)
    regular, _, measures, _ = timing.inventory(sources)
    roster = timing.read(TIMING)["acts"]
    refs = dates(source, regular, measures)
    bilingual_views = timing.read(BILINGUAL)["views"]
    require(refs.keys() == roster.keys() and len(roster) == 80, "Different primary timing roster")
    entries, counts, totals = {}, {}, Counter()
    for owner in roster:
        is_measure = owner in measures
        original = (measures if is_measure else regular)[owner]["original"]
        require(original == roster[owner]["original"], f"Different enactment at {owner}")
        entries[owner], counts[owner] = check_pair(sources, owner, original, refs[owner],
                                                   bilingual_views if is_measure else None)
        totals.update(counts[owner])
    path = work / "EditionCoverage.lean"
    path.write_text(comparison.proof(counts, totals))
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
    return {"as_of": str(AS_OF), "language_for_totals": "en", "by_act": entries, "address_counts": counts,
            "totals": dict(totals), "in_force_denominator": None, "proof_sha256": digest(path),
            "without_dated": [k for k, v in entries.items() if not v.get("sha256")],
            "sources": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in sorted(timing.DEPENDENCIES | set(FILES))}}


def run(source, output, expected=None):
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
