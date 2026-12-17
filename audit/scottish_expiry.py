"""Verify the Scottish championship and building-safety levy expiry sources."""

import argparse
import json
import re
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML, plain
from .commencement_catalogue import enabling_sources
from .entry_and_tribunal import checked
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import PRIMARY_RECEIPT, raw_effects
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, META, OfficialSources

CHAMPIONSHIP = "asp/2026/4"
LEVY = "asp/2026/14"
CHAMPIONSHIP_ORDER = "ssi/2026/257"
LEVY_ORDER = "ssi/2026/324"
MODEL = Path("UKLaw/Legislation/ScottishExpirySources.lean")
OUTPUT = PRIMARY_RECEIPT.parent.parent / "primary-lifecycle/scottish-expiry-sources.json"
SCHEDULE_COLUMNS = (
    ("Section 1", "Meaning of key terms", ""),
    ("Sections 2 to 5", "Ticket touting", ""),
    ("Sections 17 to 32", "Enforcement powers", "For the purpose of enforcing sections 2 to 5 of the Act"),
    ("Sections 33 and 34", "Enforcement of offences", "For the purpose of enforcing offences under sections 2 to 5 of the Act"),
    ("Schedule 1", "Touting offence: exceptions for providers of information society services etc.", ""),
)


def enacted_and_dated(sources, item, clauses):
    original, words = checked(sources, item, item, "enacted", clauses)
    _, dated = checked(sources, item, item, str(AS_OF), clauses)
    resolved = {p: words[p] for p in clauses}
    require(all(dated[p] == wording for p, wording in resolved.items()), f"Governing clauses changed for {item}")
    return original, resolved


def capture_championship(sources):
    original, act = enacted_and_dated(sources, CHAMPIONSHIP, {
        "section/1/1": ("the “Championship period” means the period specified in regulations made by the Scottish Ministers",),
        "section/35/1": ("as soon as reasonably practicable after the end of the Championship period",),
        "section/35/1/a": ("undertake a review of the operation and effectiveness of the Act",),
        "section/35/1/b": ("prepare a report on that review",),
        "section/35/2": ("When undertaking a review under subsection (1)(a)", "must consult"),
        "section/35/2/a": ("the chief constable of the Police Service of Scotland",),
        "section/35/2/b": ("Glasgow City Council",),
        "section/35/2/c": ("any other person the Scottish Ministers consider appropriate",),
        "section/35/3": ("must lay the report", "before the Scottish Parliament and publish the report"),
        "section/35/3/a": ("as soon as reasonably practicable after the report is prepared",),
        "section/35/3/b": ("no later than",),
        "section/39/1": ("This section and sections 36 to 38, 40 and 41 come into force on the day after Royal Assent",),
        "section/39/2": ("The other provisions of this Act come into force on such day as the Scottish Ministers",),
        "section/40/1": ("This Act ceases to have effect on",),
        "section/40/2": ("If the duties under section 35 are not carried out by",
                         "the duties continue to apply", "until the earlier of"),
        "section/40/2/a": ("the end of the day on which the report is published",),
        "section/40/2/b": (),
    })
    order, appointments = checked(sources, CHAMPIONSHIP_ORDER, CHAMPIONSHIP_ORDER, "made", {
        "regulation/2/1": ("Subject to paragraph (2)", "the day appointed", "specified in column 1 of the schedule"),
        "regulation/2/2": ("Where a purpose is specified in column 3", "only for that purpose"),
    })
    _, parents = enabling_sources(order)
    require(CHAMPIONSHIP in parents, "The order preamble does not identify the Championship Act")
    rows = tuple(tuple(plain("".join(cell.itertext())) for cell in row) for row in order.root.iter(HTML + "tr"))
    require(rows[1:] == SCHEDULE_COLUMNS and rows[0][2] == "Column 3 Purpose", "The appointment table changed")
    appointed, = printed_date(appointments["regulation/2/1"])
    sunset, = printed_date(act["section/40/1"])
    cap, = printed_date(act["section/40/2/b"])
    require(printed_date(act["section/40/2"]) == (sunset,) and printed_date(act["section/35/3/b"]) == (cap,),
            "The repeal and reporting clock boundaries differ")
    index = provisions(original)
    authority = {"url": order.url, "sha256": order.digest, "day": appointed, "clause": CHAMPIONSHIP_ORDER + "/regulation/2/1",
                 "table": [{"citation": citation, "scope": index.resolve(citation), "purpose": purpose}
                           for citation, _, purpose in rows[1:]]}
    return {"assent": read_assent(original)["day"], "repeal_day": sunset, "report_deadline": cap,
            "act_clauses": act, "order_clauses": {p: appointments[p] for p in ("regulation/2/1", "regulation/2/2")},
            "appointment": authority}


def capture_levy(sources):
    original, act = enacted_and_dated(sources, LEVY, {
        "section/1/1": ("A tax is to be charged on certain building control events", "see section 10(1)"),
        "section/10/1": ("The amount of levy payable",),
        "section/10/3": ("“financial year” means a period of",),
        "section/49/1": ("affirmative procedure", "sections 6(1), 9(2)", "53(2)"),
        "section/52/1": ("sections 49, 50, 51 and 54", "day after Royal Assent"),
        "section/52/2": ("such day as the Scottish Ministers may by regulations appoint",),
        "section/53/1": ("This Act expires at the end of the period of", "the day on which this section comes into force"),
        "section/53/2": ("the Scottish Ministers may by regulations extend the period",),
        "section/53/3": ("At the same time as laying a draft Scottish statutory instrument",
                         "a statement of their reasons why it is necessary to extend the operation of this Act"),
        "section/53/4": ("may modify any enactment (including this Act)",),
    })
    order, text = checked(sources, LEVY_ORDER, LEVY_ORDER, "made", {
        "regulation/2": ("the day appointed for the coming into force", "following provisions"),
        "regulation/2/c": ("section 9 (charging and rate of levy)",),
        "regulation/2/d": ("section 10(3) and (4)",),
    })
    _, parents = enabling_sources(order)
    require(LEVY in parents, "The first levy order cites a different enabling Act")
    ordered = {p: text[p] for p in text if p.startswith("regulation/2/")}
    require(len(ordered) == 15 and not any(re.match("section (?:1|53)\\b", words) for words in ordered.values()),
            "The first levy appointment requires scope review")
    section18 = "asp/2010/10/section/18"
    _, savings = checked(sources, section18, "asp/2010/10", str(AS_OF), {
        "section/18/1": ("Sections 15 to 17 apply to the expiry of a temporary Act of the Scottish Parliament",
                         "as if the temporary Act were repealed"),
    })
    term = re.search(r"period of (\d+) years beginning with", act["section/53/1"])
    require(term is not None, "The levy expiry period is not expressed as a number of years")
    day, = printed_date(text["regulation/2"])
    return {"assent": read_assent(original)["day"], "first_appointment_day": day, "term_years": int(term[1]),
            "act_clauses": act, "first_appointment": {"url": order.url, "sha256": order.digest, "provisions": ordered},
            "default_savings": savings["section/18/1"]}


def feed_check(sources, targets):
    ledger = json.loads(PRIMARY_RECEIPT.read_bytes())
    feeds = {f["path"]: f for f in [*ledger["feed_intake"], *ledger["feed_recoveries"]]}
    results = {}
    for owner, labels in targets.items():
        feed = feeds[f"/changes/affected/{owner}/data.feed"]
        rows = []
        for page, offset, _, e in raw_effects(sources, feed):
            if e.get("AffectedProvisions") in labels:
                rows.append({"location": [page, offset], "effect": dict(e.attrib),
                             "stages": [dict(node.attrib) for node in e.iter(META + "InForce")]})
        results[owner] = rows
    return results


def evidence(sources):
    championship = capture_championship(sources)
    levy = capture_levy(sources)
    feeds = feed_check(sources, {CHAMPIONSHIP: {"s. 35", "Act"}, LEVY: {"s. 1", "s. 10", "s. 53"}})
    expiry, = [r for r in feeds[CHAMPIONSHIP] if r["effect"]["Type"] == "ceases to have effect"]
    require(expiry["effect"]["AffectingProvisions"] == "s. 40(1)" and
            [s.get("Date") for s in expiry["stages"]] == [championship["repeal_day"]],
            "Championship whole-Act repeal date differs from the feed")
    awaiting = [r for r in [*feeds[CHAMPIONSHIP], *feeds[LEVY]] if r["effect"]["Type"] == "coming into force"]
    require(len(awaiting) == 4 and all(len(r["stages"]) == 1 and r["stages"][0].get("Prospective") == "true"
            and not r["stages"][0].get("Date") for r in awaiting),
            "An additional appointment requires review")
    namespace = "UKLaw.Legislation.ScottishExpirySources"
    dates = {"championshipAssent": championship["assent"], "championshipFirstOrder": championship["appointment"]["day"],
             "championshipRepealDay": championship["repeal_day"], "championshipReportDeadline": championship["report_deadline"],
             "levyAssent": levy["assent"], "levyFirstOrder": levy["first_appointment_day"]}
    lean = (f"import UKLaw.Core\n\nnamespace {namespace}\n\nopen Std.Time\n\n"
            + "".join(f"def {name} : PlainDate := {day_term(day)}\n" for name, day in dates.items())
            + f"def levyTermYears : Nat := {levy['term_years']}\n"
            + f"def reviewDay : PlainDate := {day_term(str(AS_OF))}\n\nend {namespace}\n")
    require(MODEL.read_text(encoding="utf-8") == lean, "The Lean date constants differ from the sources")
    return {"as_of": str(AS_OF), "championship": championship, "levy": levy, "official_xml": sources.used,
            "effects": feeds, "lean_sha256": {p: digest(MODEL.with_name(p)) for p in
                                           (MODEL.name, "ChampionshipExpiry.lean", "BuildingSafetyLevyExpiry.lean")}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    result = json.loads(json.dumps(evidence(OfficialSources(CACHE / "official", offline=True))))
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "Scottish expiry evidence differs")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    json_file(args.output, result)
    print("Checked the championship and building-safety levy expiry rules")


if __name__ == "__main__":
    main()
