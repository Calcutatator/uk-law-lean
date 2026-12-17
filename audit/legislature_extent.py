"""Close extent questions that the limits on a devolved legislature answer."""
import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import order_clauses as oc
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

tp = oc.tp
BASE = oc.BASE
OUTPUT = oc.ROOT / "legislature-extent"
SELF = Path("audit/legislature_extent.py")
LEDGER = "resolutions.jsonl.gz"
OPEN = "extentUnresolved"
WELSH_CHANGE = "2018-04-01"  # Wales Act 2017 replaced section 108 of the 2006 Act with section 108A
# Legislature: (territories its enactments can reach, the provision that sets the limit, its words).
LIMITS = {
    "asp": ({"scotland"}, "ukpga/1998/46/section/29/2/a",
            "it would form part of the law of a country or territory other than Scotland"),
    "nia": ({"northernIreland"}, "ukpga/1998/47/section/6/2/a",
            "it would form part of the law of a country or territory other than Northern Ireland"),
    "mwa": ({"england", "wales"}, "ukpga/2006/32/section/94/6/b", "it extends otherwise than only to England and Wales"),
    "anaw": ({"england", "wales"}, "ukpga/2006/32/section/108/6/b", "it extends otherwise than only to England and Wales"),
    "asc": ({"england", "wales"}, "ukpga/2006/32/section/108A/2/a", "it extends otherwise than only to England and Wales"),
}


def basis(kind, assent):
    if kind in ("anaw", "asc"):
        return LIMITS["asc" if assent >= WELSH_CHANGE else "anaw"][1]
    return LIMITS[kind][1]


def derive():
    files = {str(SELF): digest(SELF)}
    for name in ("coverage.json", "profiles.json.gz"):
        files[str(BASE / name)] = digest(BASE / name)
    base = tp.span.read(BASE / "coverage.json")
    require(base["outputs"]["profiles.json.gz"] == files[str(BASE / "profiles.json.gz")], "Base profiles changed")
    with gzip.open(BASE / "profiles.json.gz") as stream:
        data = json.load(stream)
    sources, assents, enacted, records, left = OfficialSources(CACHE / "official", offline=True), {}, {}, [], Counter()
    for path, idx in sorted(map(tuple, data["rows"])):
        kind = path.split("/")[0]
        for territory, cell in zip(tp.TERRITORIES, data["profiles"][idx], strict=True):
            result = data["results"][cell]
            if result[0] != OPEN:
                continue
            if kind not in LIMITS or territory in LIMITS[kind][0] or result[1:3] != ["", "startNeedsReview"] or result[4] != "annual":
                left[kind] += 1
                continue
            act = "/".join(path.split("/")[:3])
            if act not in assents:
                statute = oc.Act(act, sources.document(act, "enacted"))
                require(statute.assent, f"No date of enactment for {act}")
                assents[act], enacted[act] = statute.assent, statute.digest
            records.append({"act": act, "basis": basis(kind, assents[act]), "path": path, "prior": [OPEN],
                            "start": [tp.OUTSIDE], "territory": territory})
    by_act = Counter(r["act"] for r in records)
    inv = {"as_of": tp.DAY, "in_force_denominator": None, "resolved": len(records),
           "addresses": len({r["path"] for r in records}), "counts": {tp.OUTSIDE: len(records)},
           "territories": dict(Counter(r["territory"] for r in records)),
           "by_basis": dict(sorted(Counter(r["basis"] for r in records).items())),
           "by_act": dict(sorted(by_act.items())), "left_open": dict(sorted(left.items())),
           "enacted": dict(sorted(enacted.items())), "dependencies": dict(sorted(files.items()))}
    return records, inv


def report(inv):
    rows = "\n".join(f"| [{b}](https://www.legislation.gov.uk/{b.rsplit('/section/', 1)[0]}/section/"
                     f"{b.rsplit('/section/', 1)[1].split('/')[0]}) | “{next(w for _, c, w in LIMITS.values() if c == b)}” | {n:,} |"
                     for b, n in inv["by_basis"].items())
    return f"""# Extent questions answered by the limits on the devolved legislatures

[Resolutions](resolutions.jsonl.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean) · [Reader](../../../audit/legislature_extent.py)

The annual review left the territorial extent of some provisions open because the published edition carried no usable extent label. For **{inv['resolved']:,}** pairs at {inv['addresses']:,} addresses of {len(inv['by_act']):,} Acts and Measures the question is whether an enactment of the Scottish Parliament, the Northern Ireland Assembly or the Welsh legislature extends to another part of the United Kingdom. The statute that sets up each legislature answers it: a provision is outside competence, and so not law, if

| Limit | Words | Pairs |
| --- | --- | ---: |
{rows}

Each pair is therefore recorded as outside the provision's extent. Acts of the Welsh legislature that received Royal Assent before 1 April 2018 are tested against section 108 of the Government of Wales Act 2006 as enacted, later ones against section 108A. Nothing is decided here about England for Welsh enactments, which extend to England and Wales as one jurisdiction, or about any Act of Parliament or Church Measure.
"""


def proof(inv):
    t, acts = inv["territories"], list(inv["by_act"].values())
    lines = ["/-! Counts for extent questions answered by the limits on the devolved legislatures. -/",
             "example : " + " + ".join(str(t.get(k, 0)) for k in tp.TERRITORIES) + f" = {inv['resolved']} := by decide +kernel",
             "example : " + " + ".join(map(str, inv["by_basis"].values())) + f" = {inv['resolved']} := by decide +kernel"]
    for i in range(0, len(acts), 40):
        lines.append(f"def acts{i // 40} : Nat := " + " + ".join(map(str, acts[i:i + 40])))
    lines.append("example : " + " + ".join(f"acts{i // 40}" for i in range(0, len(acts), 40))
                 + f" = {inv['resolved']} := by decide +kernel")
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        records, inv = derive()
        with gzip.GzipFile(work / LEDGER, "wb", mtime=0) as stream:
            for record in records:
                stream.write((json.dumps(record, sort_keys=True, separators=(",", ":")) + "\n").encode())
        (work / "Checked.lean").write_text(proof(inv))
        (work / "REPORT.md").write_text(report(inv))
        subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", str(work / "Checked.lean")], check=True)
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    inv = run(args.output, args.expect)
    print(inv["resolved"], inv["by_basis"], inv["left_open"])
