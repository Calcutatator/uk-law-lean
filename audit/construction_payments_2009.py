"""Reconcile enacted construction payment amendments with their receiving sections and Lean cases."""

import argparse
import hashlib
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from . import late_timing_2009 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, read
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

OUTPUT = ROOT / "construction-payments"
CASES = Path("audit/ConstructionPaymentCases.lean")
MODEL = Path("UKLaw/Legislation/ConstructionPayments2009.lean")
STARTS = timing.OUTPUT / "coverage.json"
FILES = (CASES, MODEL, STARTS, timing.MODEL, Path("audit/construction_payments_2009.py"), Path("audit/late_timing_2009.py"),
         Path("audit/sources.py"), Path("UKLaw/Core.lean"))
AMENDER = "ukpga/2009/20"
RECEIVER = "ukpga/1996/53"
MAPPING = {
    "110-1A": (142, "p12102"), "110-1B": (142, "p12105"), "110-1C": (142, "p12106"), "110-1D": (142, "p12110"),
    "110A": (143, "p12119"), "110B": (143, "p12137"), "111": (144, "p12152"),
}
FIRST = "2011-11-01"


def normalized(element):
    return re.sub(r"\s+", "", text(element).replace("’", "'"))


def received(doc, ref, expected_id):
    label = ref.split("-")[-1]
    result = timing.element(doc, expected_id)
    parent = timing.element(doc, "section-110") if "-" in ref else doc.root
    number = result.find(LEG + "Pnumber")
    require(result in parent.iter() and number is not None and text(number) == label
            and result.tag == LEG + ("P2" if "-" in ref else "P1"), f"Wrong receiving label {ref}")
    return result


def verify(sources):
    starting = read(STARTS)
    require(starting["as_of"] == str(AS_OF) and starting["orders"] == timing.appointments(sources)
            and all(digest(Path(p)) == v for p, v in starting["inputs"].items()), "Review commencement inputs")
    original = sources.document(AMENDER, "enacted")
    require(original.digest == starting["acts"][AMENDER]["original"]["sha256"], "Unexpected amending text")
    targets = {day: sources.document(RECEIVER, day) for day in (FIRST, str(AS_OF))}
    amendments = {}
    for ref, (section, source_id) in MAPPING.items():
        src = timing.element(original, source_id)
        block = timing.element(original, "section-" + str(section))
        require(any(src in b.iter() for b in block.iter(LEG + "BlockAmendment")), f"Misplaced insertion {ref}")
        identifiers = {}
        for day, doc in targets.items():
            address = "section-" + ref + ("n1" if ref == "111" and day != FIRST else "")
            target = received(doc, ref, address)
            require(normalized(src) == normalized(target) != "", f"Different payment text at {ref} in {day}")
            identifiers[day] = address
        amendments[ref] = {"section": section, "source_id": source_id, "receivers": identifiers,
                           "normalized_sha256": hashlib.sha256(normalized(src).encode()).hexdigest()}
    exclusions = [text(received(doc, "116", "section-116")) for doc in targets.values()]
    require(exclusions[0] == exclusions[1] and all(t in exclusions[0] for t in
            ("immediately after that date", "Christmas Day", "Good Friday", "bank holiday", "shall be excluded")),
            "Check reckoning of time")
    count = len(re.findall(r"^example :", CASES.read_text(), re.MULTILINE))
    require(count == 32, "Review the worked examples")
    return {"as_of": str(AS_OF), "insertions": amendments, "clock": exclusions[0], "cases": count,
            "sources": dict(sorted(sources.used.items())), "inputs": {str(p): digest(p) for p in FILES}}


REPORT = """# Payment notices under construction contracts

The [Lean model](../../../../UKLaw/Legislation/ConstructionPayments2009.lean) checks selected rules from
[sections 142–144 of the 2009 Act](https://www.legislation.gov.uk/ukpga/2009/20/part/8/enacted).
All seven inserted passages match their receiving text on [1 November 2011](https://www.legislation.gov.uk/ukpga/1996/53/part/II/2011-11-01)
and [11 December 2026](https://www.legislation.gov.uk/ukpga/1996/53/part/II/2026-12-11) after removing whitespace
and standardising apostrophes. The [reader](../../../../audit/construction_payments_2009.py) checks the source
amendment block, receiving element and displayed number. The XML identifier for section 111 changed from
section-111 to section-111n1. Matching the older identifier alone would miss the later rule.
An edition match does not establish that the text was unchanged on every intermediate date.

## A missed notice changes the deadline

Suppose an eligible contract on the [England and Wales route](../late-timing/REPORT.md) was made on
1 October 2011. Assume no excluded days in the interval, valid service and sufficient calculations.
The [examples](../../../../audit/ConstructionPaymentCases.lean) use pence and January 2024 dates.

| Event | Consequence in the model |
| --- | --- |
| Payment due on 3 January | A notice deadline of 8 January meets the five-day test. |
| The payer misses that deadline | The payee can use the default route if no qualifying earlier notification controls. |
| The payee gives a valid £800 notice on 11 January | A three-day delay moves the final payment date from 19 to 22 January. |
| A valid notice to pay £550 is served on 15 January | With seven days agreed and £50 already paid, £500 remains due. |
| The same notice is served on 16 January instead | It is late. The balance under the original notification is £750. |
| An adjudicator awards £650 on 20 January in the timely £550 case | The additional £100 is due by 27 January if the alternative final date is 22 January. |

Changing the facts can change the route. An earlier qualifying application on 6 January prevents a second
default notice. A stated sum of zero can be effective. A missing calculation basis fails the contents check.
The Scottish appointment for the notice rules was later, so a Scottish contract entered on 1 October 2011
fails the relevant temporal test. The tests also distinguish the separate statutory insolvency exception.

## Scope of the checks

* [Section 110](https://www.legislation.gov.uk/ukpga/1996/53/section/110/2011-11-01) tests specified defects
  in payment mechanisms. Other adequacy requirements and the separate pay-when-paid rule remain open.
* [Section 110A](https://www.legislation.gov.uk/ukpga/1996/53/section/110A/2011-11-01) and
  [section 110B](https://www.legislation.gov.uk/ukpga/1996/53/section/110B/2011-11-01)
  require findings about contract terms, notice history, service and contents. A contract requiring
  substitution by the Scheme needs separate Scheme terms. Each absent notice is assumed to be a known absence.
* [Section 111](https://www.legislation.gov.uk/ukpga/1996/53/section/111/2011-11-01) supplies the interim balance,
  pay-less rules, insolvency exception and two adjudication routes. The model assumes a single relevant notice of
  each type, a genuine proposal to pay less where applicable and established insolvency and adjudication facts.
  No final valuation or enforceability ruling follows. Each procedural calculation is conditional on its own premises.
* [Section 116](https://www.legislation.gov.uk/ukpga/1996/53/section/116/2011-11-01) excludes Christmas Day,
  Good Friday and applicable bank holidays. A supplied calendar determines exclusions. The calculations
  count from the day after the relevant date and backwards from the day before the final payment date
  for a notice to pay less. They assume the same exclusions in measuring and applying postponement.
  Missing calendar evidence or exceeding a bounded search leaves the result open.

[Source and proof hashes](coverage.json). Replay all 32 cases from the cache and compare the files using

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.construction_payments_2009 --expect results/2026-12-11/primary-2009/construction-payments
~~~
"""


def run(output=OUTPUT, expected=None, online=False):
    data = verify(OfficialSources(CACHE / "official", offline=not online, timeout=60))
    subprocess.run(["lake", "build", "UKLaw.Legislation.ConstructionPayments2009"], check=True)
    subprocess.run(["lake", "env", "lean", str(CASES)], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        (work / "REPORT.md").write_text(REPORT)
        json_file(work / "coverage.json", data | {"report_sha256": digest(work / "REPORT.md")})
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.collect and args.expect:
        parser.error("Replay only reads cached sources")
    print(run(args.output, args.expect, args.collect)["cases"])
