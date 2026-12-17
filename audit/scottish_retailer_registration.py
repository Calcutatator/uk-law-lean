"""Verify the Scottish retailer registration appointments and savings against XML."""

import argparse
import json
import re
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .entry_and_tribunal import checked
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import atomic_label_path, day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ORDER = "ssi/2026/210"
ACT = "ukpga/2026/18"
RECEIVING = "asp/2010/3"
SOURCE = Path("UKLaw/Legislation/ScottishRetailerRegistration.lean")
OUTPUT = Path("results/2026-12-11/provision-assessment/scottish-registration-source-receipt.json")


def replay() -> dict:
    sources = OfficialSources(CACHE / "official", offline=True)
    _, act = checked(sources, ACT, ACT, str(AS_OF), {
        "section/175/7/b": ("section 69 and Schedule 9", "in Scotland"),
        "schedule/9/paragraph/15": ("In section 20 (offences relating to the register)",),
        "schedule/9/paragraph/15/a": ("in subsection (1), for “tobacco or vaping product” substitute “registrable”",),
        "schedule/9/paragraph/15/c": ("in subsection (4) omit",),
    })
    _, order = checked(sources, ORDER, ORDER, "made", {
        "regulation/2/1": ("Except as provided by paragraph (2), section 69 and schedule 9",
                           "immediately after the coming into force of section 68 and schedule 8"),
        "regulation/2/2": ("Paragraph 15(a), (b) and (d) of schedule 9",),
        "regulation/3/1": ("made, but not determined, before", "is to be treated as an application"),
        "regulation/3/2": ("order made under section 15 of the 2010 Act before", "has effect in respect of a person"),
        "regulation/3/3": ("is to be read as including", "a “tobacco and vaping product banning order”"),
        "regulation/3/4": ("section 16(2) of the 2010 Act continues to have effect", "paragraph 11 of schedule 9"),
        "regulation/3/5": ("Section 19 (display of notices) of the 2010 Act continues to have effect",
                           "paragraph 14 of schedule 9"),
        "regulation/3/6": ("definition of “tobacco or vaping product business”", "continues to have effect"),
        "regulation/3/6/a": ("for the purpose of section 20(1)",),
        "regulation/3/6/b": ("insofar as necessary to give effect to paragraphs (2) to (5)",),
        "regulation/3/7": ("Paragraph (6)(a) applies until",),
    })
    _, receiving = checked(sources, f"{RECEIVING}/section/20", RECEIVING, str(AS_OF), {
        "section/20/1": ("An unregistered person who carries on a tobacco or vaping product business commits an offence",),
    })
    october, = printed_date(order["regulation/2/1"])
    april, = printed_date(order["regulation/2/2"])
    require(all(printed_date(order[f"regulation/3/{para}"]) == (october,) for para in (1, 2))
            and printed_date(order["regulation/3/7"]) == (april,), "The saving dates differ from the appointments")
    reference_labels = [re.match(r"section [0-9]+(?:\([0-9a-z]+\))*", order[f"regulation/3/3/{letter}"])
                        for letter in "abcdefgh"]
    require(all(reference_labels), "The list of saved references needs review")
    locations = [atomic_label_path(RECEIVING, label[0]).removeprefix(RECEIVING + "/") for label in reference_labels]
    source = SOURCE.read_text(encoding="utf-8")
    references = source.split("def referencesIncludingLegacyOrders : List String :=", 1)[1].split("inductive", 1)[0]
    delayed = source.split("def delayedProvisions : List String :=", 1)[1].split("def", 1)[0]
    require(re.findall(r'"([^"]+)"', references) == locations, "Lean's list of legacy references differs")
    require(re.findall(r'"([^"]+)"', delayed) == [f"schedule/9/paragraph/15/{letter}" for letter in "abd"],
            "The Lean appointments differ from the named subparagraphs")
    for name, day in (("registrationStart", october), ("delayedStart", april)):
        require(f"def {name} : PlainDate := {day_term(day)}" in source, f"Lean constant differs for {name}")
    return {"as_of": str(AS_OF), "sources": sources.used, "order_clauses": order,
            "act_clauses": {p: text for p, text in act.items()
                            if p == "section/175/7/b" or p.startswith("schedule/9/paragraph/15")},
            "receiving_section_20_1": receiving["section/20/1"], "lean_sha256": digest(SOURCE)}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = replay()
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "Scottish registration source receipt differs")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    json_file(args.output, result)
    print("Checked the Scottish retailer registration appointments and savings")


if __name__ == "__main__":
    main()
