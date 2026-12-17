"""Reconcile the security, investigatory powers and online safety reviews with the territory decisions."""
import argparse
import json
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from . import territory_extensions as ext
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require

tp = ext.tp
SELF = Path("audit/territory_reviews.py")
PRIOR = ext.FOLLOWING
BATCH = ext.Batch(PRIOR.output, ext.ROOT / "territory-reviews", Path("audit/territory_reviews.json"), {
    "powers": ("primary-2016/investigatory-powers", "Investigatory Powers Act 2016", ("ukpga/2016/25",)),
    "security": ("primary-2023/national-security", "National Security Act 2023", ("ukpga/2023/32",)),
    "safety": ("primary-2023/online-safety", "Online Safety Act 2023", ("ukpga/2023/50",)),
}, "after the investigatory powers, national security and online safety reviews")
OUTPUT = BATCH.output
READER = "The [reader](../../../audit/territory_extensions.py) requires"
COMMAND = f"python -m audit.territory_extensions --expect {OUTPUT}"


def build():
    inv, data, grouped = ext.build(BATCH)
    require(str(SELF) not in inv["dependencies"], "Repeated reader hash")
    inv["dependencies"][str(SELF)] = digest(SELF)
    return inv, data, grouped


def render(blob):
    """Label every earlier study as well as the three new ones."""
    template = tp.render(blob)
    marker = '  annual:["Annual review"'
    require(template.count(marker) == 1, "Review lookup template")
    studies = {**ext.STUDIES, **PRIOR.studies, **BATCH.studies}
    require(len(studies) == len(ext.STUDIES) + len(PRIOR.studies) + len(BATCH.studies), "Repeated study code")
    added = "".join(f'  {k}:{json.dumps([name, folder])},\n' for k, (folder, name, _) in studies.items())
    return template.replace(marker, added + marker)


def report(inv):
    text = ext.report(inv, BATCH)
    require(text.count(READER) == 1 and text.count(COMMAND) == 1, "Review report template")
    return (text.replace(READER, "The [batch reader](../../../audit/territory_reviews.py) reuses the "
                                 "[earlier reconciliation](../../../audit/territory_extensions.py). It requires")
            .replace(COMMAND, f"python -m audit.territory_reviews --expect {OUTPUT}"))


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv, data, grouped = build()
        blob = tp.packed(data)
        (work / "profiles.json.gz").write_bytes(blob)
        (work / "index.html").write_text(render(blob))
        (work / "Checked.lean").write_text(ext.proof(inv, grouped))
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
    print(run(args.output, args.expect)["totals"])
