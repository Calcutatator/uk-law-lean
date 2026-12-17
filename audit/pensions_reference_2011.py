"""Pensions Act 2011 s 29(8). Distinguish an amendment's deemed day from the section's own start."""

import argparse
import subprocess
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2011/pensions")
OLD, NEW = "ukpga/2008/30", "ukpga/2011/19"
FIRST, SECOND = "uksi/2010/10", "uksi/2014/1683"


def read_days(earlier, amendment, original, appointment, commencement):
    power, = earlier["section/149/2/k"]
    require("any other provision of this Act so far as it confers any power" in power
            and earlier["section/149/2"] == ("Subsection (1) does not apply to—",)
            and "by order by the Secretary of State" in earlier["section/149/1"][0]
            and "different days for different purposes" in earlier["section/149/6"][0], "Check s 149")
    definition, = [v for v in earlier["section/99"] if v.startswith("“money purchase benefits”")]
    require(definition.endswith("and which are not average salary benefits;")
            and "definition of “money purchase benefits”" in amendment["section/29/3"][0]
            and "“which are not average salary benefits” substitute “which fall within section 99A”" in
            amendment["section/29/3"][0], "Check the substituted definition")
    trigger = ("The amendments made by subsections (3) and (4) are to be regarded "
               "as having come into force at the same time as section 99 of the Pensions Act 2008.")
    require(amendment["section/29/8"] == (trigger,)
            and amendment["section/29/7"][0].startswith("The amendments made by subsections (1) and (2)")
            and "by order by the Secretary of State" in amendment["section/38/4"][0]
            and "make transitional provision" in amendment["section/30/1"][0], "Check the deeming clause")
    require(appointment["article/2/c"] == ("section 99 (interpretation of part).",)
            and "Pensions Act 2008 come into force on" in appointment["article/2"][0]
            and "Section 29 of the Pensions Act 2011 (definition of money purchase benefits) comes into force on"
            in commencement["article/2"][0], "Check appointed provisions")
    remainder, = printed_date(appointment["article/2"][0])
    started, = printed_date(commencement["article/2"][0])
    other, = printed_date(amendment["section/29/7"][0])
    days = {"section99_power_scope": original, "section99_otherwise": remainder,
            "section29_actual": started, "section29_1_2_deemed": other, "section29_3_4_deemed": remainder}
    require((other, original, remainder, started) == ("1997-01-01", "2008-11-26", "2010-07-05", "2014-07-24"),
            "Unexpected reference chronology")
    return days


def evidence(offline=True):
    sources = OfficialSources(CACHE / "official", offline=offline)
    old, new = (sources.document(k, "enacted") for k in (OLD, NEW))
    earlier, amendment = source_words(old, OLD), source_words(new, NEW)
    insertion, = [n for n in new.root.iter(LEG + "P2") if n.get("id") == "section-29-4"]
    # Pin both exact texts reviewed as defining benefits without conferring a
    # power to make instruments. Other definitions in s 99 refer to regulations.
    definition, = [v for v in earlier["section/99"] if v.startswith("“money purchase benefits”")]
    reviewed = definition + "\n" + plain(" ".join(insertion.itertext()))
    require(sha256(reviewed.encode()).hexdigest() == "569b7f613409e5d5f0d08f5d87f26ce9ab6473ce1987768ce75e7c6698425da0",
            "Recheck non-power classification for the money purchase amendments")
    standard = "ukpga/1978/30"
    rule, = source_words(sources.document(standard, str(AS_OF)), standard)["section/4/b"]
    require("where no provision is made" in rule and "the day on which the Act receives the Royal Assent" in rule,
            "Check default")
    controls = {}
    instruments = {}
    for item, parent, power, made in ((FIRST, OLD, "149(1)", "2010-01-05"), (SECOND, NEW, "38(4)", "2014-06-30")):
        doc = sources.document(item, "made")
        require([e.get("Date") for e in doc.root.iter(META + "Made")] ==
                [e.get("Date") for e in doc.root.iter(LEG + "DateSigned")] == [made], f"Check making of {item}")
        preamble, acts = enabling_sources(doc)
        feed = feed_for(sources, item)
        require(parent in acts and power in preamble and preamble.startswith("The Secretary of State")
                and feed["complete"] and feed["unique_entries"] == 0, f"Review authority or later effects at {item}")
        controls[item] = feed
        instruments[item] = source_words(doc, item)
    days = read_days(earlier, amendment, read_assent(old)["day"], instruments[FIRST], instruments[SECOND])
    order = sources.document(SECOND, "made")
    note, = [plain(" ".join(n.itertext())) for n in order.root.iter(LEG + "ExplanatoryNotes")]
    require("inserts new section 99A" in note and "retrospective effect to 5th July 2010" in note,
            "Check the explanatory note")
    annotations = {}
    for section, text, part in (("99", "Words in s. 99 substituted", "3"), ("99A", "S. 99A inserted", "4")):
        dated = sources.document(f"{OLD}/section/{section}", str(AS_OF))
        notes = [plain(" ".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary")]
        entry, = [v for v in notes if v.startswith(text + " (retrospective to 5.7.2010)")]
        require(f"s. 29({part})(8)" in entry and "S.I. 2010/10" in entry and "art. 2(c)" in entry,
                "Different editorial corroboration")
        annotations[section] = entry
        if section == "99":
            split, = [v for v in notes if v.startswith("S. 99 wholly in force at 5.7.2010")]
            require("Royal Assent" in split and "149(2)(k)" in split and "otherwise in force" in split,
                    "Check earlier purpose")
            annotations["scope"] = split
    return {"days": days, "orders": controls, "annotations": annotations,
            "scope": "Non-power definition amendments only. Section 30 transitional application reserved.",
            "as_of": str(AS_OF), "official_source_hashes": sources.used}


def proof(days):
    d = {k: day_term(v) for k, v in days.items()}
    return f"""import UKLaw.Core

open Std.Time UKLaw

private def section99 (confersPower : Finding) : Option PlainDate :=
  match confersPower with
  | .established => some {d['section99_power_scope']}
  | .ruledOut => some {d['section99_otherwise']}
  | .unverified => none

private def actual : PlainDate := {d['section29_actual']}

/-- Subsections (7) and (8) attach to particular amendments. The substituted
    definition and its supplement do not themselves confer instrument powers.
    This supplies no decision about transitional regulations under s 30. -/
private def deemed (sub : Nat) : Option PlainDate :=
  match sub with
  | 1 | 2 => some {d['section29_1_2_deemed']}
  | 3 | 4 => section99 .ruledOut
  | _ => none

example : section99 .unverified = none ∧
    section99 .established ≠ section99 .ruledOut := by decide +kernel
example : [3, 4].map deemed = [some {d['section29_3_4_deemed']}, some {d['section29_3_4_deemed']}] ∧
    deemed 3 ≠ deemed 1 ∧ deemed 4 ≠ some actual ∧ deemed 8 = none := by decide +kernel
example : compare {d['section29_3_4_deemed']} actual = .lt := by decide +kernel
"""


def run(offline=True, expect=False):
    data = evidence(offline)
    with TemporaryDirectory() as temp:
        path = Path(temp)
        lean = path / "Checked.lean"
        lean.write_text(proof(data["days"]))
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        data["proof_sha256"] = digest(lean)
        data["reader_hashes"] = {name: digest(Path(name)) for name in (
            "audit/pensions_reference_2011.py", "audit/primary_cohort_sources.py", "audit/collect_effects.py",
            "audit/primary_scope.py", "audit/commencement_catalogue.py", "audit/primary_commencement.py",
            "audit/provision_commencement.py", "audit/sources.py", "audit/clml.py", "UKLaw/Core.lean")}
        json_file(path / "coverage.json", data)
        for name in ("Checked.lean", "coverage.json"):
            content = (path / name).read_bytes()
            if expect:
                require(content == (OUTPUT / name).read_bytes(), f"Pensions reference differs at {name}")
            else:
                OUTPUT.mkdir(parents=True, exist_ok=True)
                (OUTPUT / name).write_bytes(content)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", action="store_true")
    args = parser.parse_args()
    print(run(not args.collect, args.expect)["days"])
