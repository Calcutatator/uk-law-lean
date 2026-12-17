"""Reconcile the starts read from commencement instrument clauses with the reopened territory profiles."""
import argparse
import json
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from . import order_clauses
from . import territory_extensions as ext
from . import legislature_extent
from . import territory_reopenings as reopen
from . import unstarted_provisions
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require

tp = ext.tp
SELF = Path("audit/territory_orders.py")
CODE = "orders"
FOLDER = order_clauses.OUTPUT.name
PINS = Path("audit/territory_orders.json")


UNSTARTED = "unstarted"
WAITING = unstarted_provisions.OUTPUT.name


def owners(study=order_clauses):
    receipt = study.OUTPUT / "coverage.json"
    return tuple(json.loads(receipt.read_bytes())["by_act"]) if receipt.is_file() else ()


EXTENT = "legislature"
LATER = {
    UNSTARTED: (unstarted_provisions, "Provisions with no start day appointed"),
    EXTENT: (legislature_extent, "Limits on the devolved legislatures"),
}
BATCH = ext.Batch(reopen.OUTPUT, ext.ROOT / "territory-orders", PINS, {
    CODE: (FOLDER, "Commencement instrument clauses", owners()),
    # A later study joins the batch once its results are published.
    **{code: (study.OUTPUT.name, title, owners(study)) for code, (study, title) in LATER.items()
       if (study.OUTPUT / "coverage.json").is_file()},
}, "after reading commencement instrument clauses")
OUTPUT = BATCH.output
READER = "The [reader](../../../audit/territory_extensions.py) requires"
COMMAND = f"python -m audit.territory_extensions --expect {OUTPUT}"


def pin():
    PINS.write_text(json.dumps({reopen.OUTPUT.name: digest(reopen.OUTPUT / "coverage.json"),
                                **{folder: digest(ext.ROOT / folder / "coverage.json")
                                   for folder, *_ in BATCH.studies.values()}}, indent=2) + "\n")


def build():
    inv, data, grouped = ext.build(BATCH)
    require(str(SELF) not in inv["dependencies"], "Repeated reader hash")
    inv["dependencies"][str(SELF)] = digest(SELF)
    return inv, data, grouped


def render(blob):
    template = reopen.render(blob)
    marker = '  annual:["Annual review"'
    require(template.count(marker) == 1, "Review lookup template")
    added = "".join(f'  {code}:{json.dumps([title, folder])},\n' for code, (folder, title, _) in BATCH.studies.items())
    return template.replace(marker, added + marker)


def report(inv):
    text = ext.report(inv, BATCH)
    require(text.count(READER) == 1 and text.count(COMMAND) == 1, "Review report template")
    return (text.replace(READER, "The [batch reader](../../../audit/territory_orders.py) reuses the "
                                 "[earlier reconciliation](../../../audit/territory_extensions.py). It requires")
            .replace(COMMAND, f"python -m audit.territory_orders --expect {OUTPUT}"))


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
    parser.add_argument("--pin", action="store_true")
    args = parser.parse_args()
    if args.pin:
        pin()
    else:
        print(run(args.output, args.expect)["totals"])
