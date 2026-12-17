"""Original start boundaries in the three 2010 Finance Acts."""

import argparse
import json
import subprocess
from collections import Counter
from copy import deepcopy
from datetime import time
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010
from .annual_timing_2010 import premium_tax
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF, Rule, expected_day, read_assent
from .provision_assessment import TERRITORIES, pinned, publication, within
from .provision_commencement import day_term
from .provision_versions import index_variants, read_in
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources, identifier, xml_url

OUTPUT = originals_2010.ROOT / "finance-timing"
ORIGINALS = originals_2010.OUTPUT
TIMING = originals_2010.ROOT / "primary-timing/coverage.json"
SUBSET = "99cea9a17cc8a1570ff47defa8ed9470483f001ac419f77ec600cbb7e0e6f45c"
PINS = {
    ORIGINALS / "sources.json": "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2",
    ORIGINALS / "coverage.json": "a7495cf8a802ffc53c1f047df647f3c9943b7c0626678918b6e2b4cdcd9a17d8",
}
DEPENDENCIES = set(originals_2010.DEPENDENCIES) | set(PINS) | set(map(Path, (
    "audit/finance_timing_2010.py", "audit/annual_timing_2010.py", "audit/primary_cohort.py",
    "audit/commencement_catalogue.py", "audit/clml_bulk.py", "audit/provision_versions.py",
    "UKLaw/Legislation/FinanceTiming2010.lean", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Core.lean",
)))
APRIL, JULY, DECEMBER = OWNERS = tuple(f"ukpga/2010/{n}" for n in (13, 31, 33))
HISTORIC = {
    APRIL: "d1ebec487ab84cd230fbabfe0abb27f09f4bee9391b1a4cd764a619ec76bb4dd",
    JULY: "4b6155d1101cefed76db24928a645dbcff43273663acbb3ee05183b14a03bd73",
    DECEMBER: "3e45b7525c65abbd0808f5042a88ab96b0d087480d49232a1dcc7d1a75713a8f",
}
RATE_EDITION_PINS = (
    "3e5250f380d5976d1e0defaf0edd1980c1c2ff6bef10c184f4aa96eb15f1e6c4",
    "cfe7e670ddab0d4070bbae1a4e8f2193d82fbef53afce8e32f2c48ebf8a26ab8",
    "e27f590f4b41075a88bf2f211aa6b88dfe2139795d63884c2058099776befe89",
    "f2f1c5f32a4bfe6023e0595bd6211aeec47637e87e1bc599ff346fee7a5ffd7b",
    "e9512d250b465cfe25e68f83811a201e2876470c69fe6afb09a6e8ce03274b55",
    "1921d8d10c3c0254081374ed030495f9563378722c33f8b3527b54f0211428ca",
)
DEFAULT = "ukpga/1978/30/section/4/b"
VAT = "schedule/8/paragraph/3"
# Subject of the clause, never an instruction to propagate the clock to the parent.
EFFECTS = {
    APRIL: {
        "section/9/7": ("alcoholFirst", "Amendments by (2) to (4) and (6)"),
        "section/9/8": ("alcoholSecond", "Amendments by (5)"),
        "section/10/2": ("tobacco", "Amendment by (1) at 6 pm"),
        "section/12/12": ("fuel", "Amendments by section 12"),
        "section/33/4": ("remittance", "Amendments by section 33"),
        "section/39/3/a": ("options", "Amendments by section 39, subject to the separate grant rule"),
        "schedule/6/paragraph/33/1": ("charityPartOne", "Part 1, subject to the definitions exception in (2)"),
        "schedule/6/paragraph/35": ("charityPartThree", "Amendments by Part 3"),
        "schedule/12/paragraph/15/2": ("incomeParagraph6", "Amendment by paragraph 6 and related part of paragraph 1"),
        "schedule/12/paragraph/15/4": ("repealsParagraph14", "Repeals by paragraph 14"),
    },
    JULY: {},
    DECEMBER: {
        "section/23/2": ("cigarettes", "Amendments by section 23"),
        "schedule/8/paragraph/1/8": ("vatSpecified", "Amendments by (2), (4) and (7), with separate VAT filter"),
        "schedule/14/paragraph/1/4": ("asbestosSettlements", "Amendments by paragraph 1"),
        "schedule/14/paragraph/2/4": ("asbestosSettlements", "Amendments by paragraph 2"),
    },
}


def subset(annual):
    require(annual["year"] == 2010 and annual["as_of"] == str(AS_OF), "Wrong timing edition")
    rows = {owner: deepcopy(annual["acts"][owner]) for owner in OWNERS}
    for row in rows.values():
        for reading in row["readings"]:
            reading.pop("proof_file", None)
            reading.pop("check_number", None)
    data = {"acts": rows, "premium_tax": annual["references"]["premium_tax"]}
    stamp = sha256(json.dumps(data, sort_keys=True, separators=(",", ":"), ensure_ascii=False).encode()).hexdigest()
    require(stamp == SUBSET, "Finance timing evidence changed")
    return data


def authorities(sources, rows, urls):
    def get(owner, selector, sha):
        doc = pinned(sources, {"url": xml_url(owner, selector), "sha256": sha})
        urls.add(doc.url)
        return doc

    act = "ukpga/1978/30"
    earlier = get(act + "/section/4", "2010-01-21", "303827535257165acf2cb3cfdf96c55b5797635d402e53140ddbe069b6c43560")
    full = get(act, "2010-04-08", "f751f2544ac563753954b6b54b183beb181f01b88984c8ddf7357d0a91be57ed")
    laws = source_words(full, act)
    require(source_words(earlier, act)["section/4/b"] == laws["section/4/b"] ==
            ("where no provision is made for its coming into force, at the beginning of the day on which the Act receives the Royal Assent.",)
            and "any Act passed after" in laws["section/22/1"][0] and "1st January 1979" in laws["section/26"][0],
            "Review the statutory default")
    for row in rows.values():
        require(row["default_source"] == [DEFAULT, earlier.url] and row["default_scope"] == ["residueOnly"]
                and full.root.attrib["RestrictStartDate"] <= row["day"] < full.root.attrib["RestrictEndDate"],
                "Review default edition or scope")
    order = get("uksi/2011/662", "made", "ff0eb59259e12c2e7ac73829481bf23e91d415bcb46c2cc53e77ec39910d4ec6")
    made, = order.root.iter(META + "Made")
    intro, owners = enabling_sources(order)
    wording, = source_words(order, "uksi/2011/662")["article/2"]
    require(owners == [DECEMBER] and "paragraph 8 of Schedule 2" in intro and made.get("Date") == "2011-03-07"
            and wording == "The day appointed as the commencement day for the purposes of paragraphs 6 and 7 "
            "of Schedule 2 to the Finance (No. 3) Act 2010 is 6th April 2011.", "Review application date")
    return {"authority": "uksi/2011/662/article/2", "made": made.get("Date"), "text": wording,
            "application_day": "2011-04-06", "enabling": DECEMBER + "/schedule/2/paragraph/8/1"}


def review_clauses(owner, doc, words, row):
    outcomes, effects = {}, []
    for r in row["readings"]:
        path = r["clause"]
        require(path not in outcomes and (path is None or row["authority_text"][path] == words[path])
                and list(expected_day(row["maker"], row["day"], Rule(**r["rule"]))) == r["outcome"],
                f"Check timing at {owner}/{path}")
        outcomes[path] = r["outcome"]
        if path in EFFECTS[owner]:
            name, subject = EFFECTS[owner][path]
            _, role, day = r["outcome"]
            require(role in ("commencement", "deemedCommencement"), "An application date is not a start")
            effects.append({"name": name, "clause": owner + "/" + path, "subject": subject, "day": day,
                            "time": row.get("express_times", {}).get(path, "00:00:00"), "role": role})
    require(outcomes[None] == ["dated", "commencement", row["day"]] and not row["unparsed"]
            and set(EFFECTS[owner]) <= outcomes.keys(), "Review residue or effects")
    guards = {}
    if owner == APRIL:
        require(row["express_times"] == {"section/10/2": "18:00:00"} and "at 6 pm" in words["section/10/2"],
                "Check the tobacco duty instant")
        for number, (lo, hi) in enumerate(((1, 7), (8, 29), (30, 32), (33, 35)), 1):
            part, = doc.root.findall(f".//*[@id='schedule-6-part-{number}']")
            require([e.get("id") for e in part.iter(LEG + "P1") if e.get("id", "").startswith("schedule-6-")]
                    == [f"schedule-6-paragraph-{p}" for p in range(lo, hi + 1)], "Review charity Part bounds")
        guards = {
            "section/39/3": "amendments made by this section", "section/39/4/a": "ending with 23 September 2010",
            "section/39/8": "include new share options", "section/59/4/c": "section 58(2) to (5)",
            "section/59/5": "2012-13 and subsequent tax years",
            "schedule/6/paragraph/29/1": "may by order", "schedule/6/paragraph/33/2": "another definition applies",
            "schedule/6/paragraph/34/1": "paragraph 23(6)", "schedule/17/paragraph/11/2": "different purposes",
        }
    elif owner == DECEMBER:
        guards = {
            "section/25/1": "Schedule 9", "section/29/1": "Schedule 13",
            "schedule/2/paragraph/6/1": "accounting periods ending on or after",
            "schedule/2/paragraph/6/2/a": "issued before the commencement day",
            "schedule/2/paragraph/6/2/b": "investment of protected money",
            "schedule/2/paragraph/6/3/b": "money derived from the investment",
            "schedule/2/paragraph/7/4": "shares issued at any time",
            VAT + "/3": "predecessors incurred VAT before 1 January 2011",
            VAT + "/4": "for purposes other than those of that person’s business",
            "schedule/8/paragraph/4/6": "always had effect",
        }
        require(words[VAT + "/2"] == "This paragraph comes into force on 1 January 2011."
                and outcomes[VAT + "/2"] == ["dated", "commencement", "2011-01-01"], "Review VAT scope")
    for path, phrase in guards.items():
        require(phrase in words[path], f"Review qualification at {owner}/{path}")
    return {"narrow_effects": effects, "conditions": {p: words[p] for p in guards},
            "order_clauses": [p for p, o in outcomes.items() if o == ["delegatedAppointment"]],
            "applications": {p: o[2] for p, o in outcomes.items() if o[:2] == ["dated", "temporalApplication"]}}


def scope(owner, day, paths):
    # Enumerate each mixed root and its separately reviewed children. Parent
    # authority never descends from a mixed root, even to an unlisted child.
    rules = {
        APRIL: [
            ("section", 70, {9, 10, 12, 33, 39, 58}), ("schedule", 20, {6, 10, 12, 17}),
            ("section/9", 8, {2, 3, 4, 5, 6}), ("section/10", 2, {1}), ("section/12", 12, set(range(1, 12))),
            ("section/33", 4, {1, 2, 3}), ("section/39", 9, {1, 2}), ("section/58", 20, {2, 3, 4, 5}),
            ("schedule/6/paragraph", 35, set(range(1, 33)) - {29}),
            ("schedule/12/paragraph", 15, {1, 6, 14}), ("schedule/17/paragraph", 11, set(range(1, 11))),
        ],
        JULY: [("section", 11, set()), ("schedule", 5, set())],
        DECEMBER: [
            ("section", 33, {23}), ("schedule", 14, {2, 8, 9, 10, 11, 13, 14}),
            ("schedule/2/paragraph", 8, {6, 7}), ("schedule/8/paragraph", 4, {1, 3, 4}),
            ("schedule/8/paragraph/1", 9, {2, 4, 7}), ("schedule/14/paragraph", 3, {1, 2}),
            ("schedule/14/paragraph/1", 4, {2, 3}), ("schedule/14/paragraph/2", 4, {2, 3}),
        ],
    }
    domain, residue = [], []
    for parent, high, excluded in rules[owner]:
        series = [f"{parent}/{n}" for n in range(1, high + 1)]
        require(set(series) == {p for p in paths if p.rpartition("/")[0] == parent},
                f"Unreviewed source numbering at {owner}/{parent}")
        domain.extend(series)
        residue.extend(p for i, p in enumerate(series, 1) if i not in excluded)
    entries = [{"clause": DEFAULT, "day": day, "roots": residue, "basis": "statutoryDefault"}]
    if owner == DECEMBER:
        entries.append({"clause": owner + "/" + VAT + "/2", "day": "2011-01-01",
                        "roots": [VAT], "basis": "enactedClause"})
    bound = set()
    for entry in entries:
        for root in entry["roots"]:
            targets = {p for p in paths if within(root, p)}
            require(root in targets and not targets.intersection(bound), f"Missing or overlapping scope at {root}")
            bound.update(targets)
    return {"bindings": entries, "domain": domain, "original_addresses": len(paths), "addresses_bound": len(bound),
            "addresses_withheld": len(paths - bound), "withheld": sorted(paths - bound)}


def diagnostic(owner, day, doc, paths, row):
    records, _ = index_variants(doc.root, owner, "")
    states = {}
    for path, _, _, variants, _ in records:
        status, = {read_in(variants, day, t) for t in TERRITORIES}
        states[path.removeprefix(owner + "/")] = status
    extra = sorted(states.keys() - paths)
    require(not paths - states.keys() and extra == (["schedule/10/paragraph/2/2A"] if owner == DECEMBER else []),
            "Review assent-day addresses")
    withheld = set(row["withheld"])
    omitted = sorted(p for p in paths if states[p] == "omissionShown")
    require(omitted == ([f"section/58/{n}" for n in range(2, 6)] if owner == APRIL else [])
            and set(omitted) <= withheld, "Review omission in assent-day edition")
    container, = doc.root.iter(LEG + "Schedules")
    schedules = {e.get("id").replace("-", "/"): e.get("RestrictStartDate")
                 for e in container.iter(LEG + "Schedule") if e.get("id", "").startswith("schedule-")}
    if owner == APRIL:
        require(container.get("RestrictStartDate") == "2011-07-19"
                and sum(d == day for d in schedules.values()) == 18, "Review schedule metadata")
    starts = {p: entry["day"] for entry in row["bindings"] for p in entry["roots"]}
    for p in paths - withheld:
        if owner == APRIL and p.startswith("schedule/"):
            require(states[p] == "outsideEditionDates", "Unexpected schedule status")
        else:
            require(states[p] == "displayedWording", f"Review assent-day evidence at {owner}/{p}")
    check = {"url": doc.url, "original_states": dict(sorted(Counter(states[p] for p in paths).items())),
             "omissions": omitted, "additional_addresses": extra,
             "schedules_container_start": container.get("RestrictStartDate"), "schedule_starts": schedules}
    if owner == DECEMBER:
        para, = doc.root.findall(".//*[@id='schedule-8-paragraph-3']")
        require(para.get("RestrictStartDate") == day < starts[VAT], "Review VAT metadata")
        check["vat_paragraph"] = {"path": VAT, "restrict_start": day, "explicit_start": starts[VAT]}
    return check


def verify(sources):
    require(all(digest(p) == sha for p, sha in PINS.items()), "Review original 2010 intake")
    captures = originals_2010.read(ORIGINALS / "sources.json")["acts"]
    originals = originals_2010.read(ORIGINALS / "coverage.json")["acts"]
    timing = subset(originals_2010.read(TIMING))
    urls, results = set(), {}
    order = authorities(sources, timing["acts"], urls)
    for owner in OWNERS:
        row, capture, original = timing["acts"][owner], captures[owner]["original"], originals[owner]
        day = row["day"]
        doc = pinned(sources, capture)
        historic = pinned(sources, {"url": xml_url(owner, day), "sha256": HISTORIC[owner]})
        urls.update((doc.url, historic.url))
        originals_2010.identity(doc, owner, "enacted", original["title"])
        originals_2010.identity(historic, owner, day, original["title"])
        require(row["act"] == owner and row["maker"] == "parliamentAct" and row["event"] == "royalAssent"
                and row["original"] == original["original"] == capture and day == original["day"]
                and read_assent(doc) == {"day": day, "printed_dates": (day,)}, "Check the original and assent")
        words = authority_passages(doc, owner)[0]
        locations = publication(doc, owner, False)
        require(len(locations) == original["address_count"] and all(
            path.startswith(owner + "/") and len(v) == 1 and identifier(v[0]["uri"]) == path
            for path, v in locations.items()), "Ambiguous original address")
        paths = {p.removeprefix(owner + "/") for p in locations}
        review = review_clauses(owner, doc, words, row)
        result = {"title": original["title"], "assent": day, **scope(owner, day, paths), **review}
        result["assent_edition"] = diagnostic(owner, day, historic, paths, result)
        results[owner] = result
        if owner == JULY:
            insurance = premium_tax(sources, words, day)
            require(insurance == timing["premium_tax"], "Check the deemed premium receipt rule")
            refs = [entry[k] for _, entry in sorted(insurance["versions"].items()) for k in ("rate_source", "repeal_source")]
            require(tuple(sources.used[u] for u in refs) == RATE_EDITION_PINS, "Check premium tax source editions")
            urls.update(refs)
    totals = {k: sum(row[k] for row in results.values())
              for k in ("original_addresses", "addresses_bound", "addresses_withheld")}
    totals.update(roots=sum(len(b["roots"]) for row in results.values() for b in row["bindings"]),
                  bindings=sum(len(row["bindings"]) for row in results.values()),
                  narrow_effects=sum(len(row["narrow_effects"]) for row in results.values()),
                  order_clauses=sum(len(row["order_clauses"]) for row in results.values()))
    return {"year": 2010, "as_of": str(AS_OF), "finance_timing_sha256": SUBSET, "acts": results,
            "premium_tax": timing["premium_tax"], "appointment": order, "totals": totals,
            "sources": {u: sources.used[u] for u in sorted(urls)},
            "dependencies": {str(p): digest(p) for p in sorted(DEPENDENCIES)}, "in_force_denominator": None}


def bindings(owner, evidence=None):
    if evidence is None:
        evidence = verify(OfficialSources(CACHE / "official", offline=True))
    return deepcopy(evidence["acts"][owner]["bindings"])


def lean_root(path):
    match path.split("/"):
        case ["section", n]:
            return f".sec {int(n)}"
        case ["section", n, sub]:
            return f".sub {int(n)} {int(sub)}"
        case ["schedule", n]:
            return f".sch {int(n)}"
        case ["schedule", n, "paragraph", p]:
            return f".para {int(n)} {int(p)}"
        case ["schedule", n, "paragraph", p, i]:
            return f".limb {int(n)} {int(p)} {int(i)}"
        case _:
            raise ValueError(f"Unknown scope at {path}")


def proof(data):
    lines = ["import UKLaw.Legislation.FinanceTiming2010", "", "open UKLaw UKLaw.Legislation.FinanceTiming2010",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    for owner, name in zip(OWNERS, ("april", "july", "december"), strict=True):
        row = data["acts"][owner]
        lines.append("-- " + owner)
        check(f"assent .{name} = {day_term(row['assent'])}")
        bound = {p: b for b in row["bindings"] for p in b["roots"]}
        for index in range(0, len(row["domain"]), 12):
            tests = []
            for root in row["domain"][index:index+12]:
                suffix = lean_root(root)
                basis, result = "withheld", "none"
                if root in bound:
                    basis = bound[root]["basis"]
                    result = f"some (.beginningOfDay {day_term(bound[root]['day'])})"
                tests.append(f"basis .{name} ({suffix}) = .{basis}")
                tests.append(f"wholeStart .{name} ({suffix}) = {result}")
            check("\n  " + " ∧\n  ".join(tests))
        for effect in row["narrow_effects"]:
            lines.append("-- " + effect["clause"])
            t = time.fromisoformat(effect["time"])
            seconds = t.hour * 3600 + t.minute * 60 + t.second
            check(f"Effect.act .{effect['name']} = .{name} ∧ "
                  f"Effect.boundary .{effect['name']} = ⟨{day_term(effect['day'])}, {seconds}⟩")
    tobacco, = [e for e in data["acts"][APRIL]["narrow_effects"] if e["name"] == "tobacco"]
    day = day_term(tobacco["day"])
    for sec, answer in ((64799, "false"), (64800, "true")):
        check(f"boundaryReached .tobacco (.beginningOfDay (assent .april)) ⟨{day}, {sec}⟩ = {answer}")
    check("boundaryReached .tobacco (Effect.boundary .tobacco) (Effect.boundary .tobacco) = false")
    check("charityDefinitionBarrier .established .ruledOut = .established")
    check("charityDefinitionBarrier .established .unverified = .unverified")
    check("charityDefinitionBarrier .established .established = .ruledOut")
    check(f"assent .july = {day_term(data['premium_tax']['amendment_start'])}")
    check("premiumFilter none = .unverified")
    check(f"premiumFilter (some {day_term('2011-01-03')}) = .ruledOut")
    check(f"premiumFilter (some {day_term(data['premium_tax']['premiums_from'])}) = .established")
    check("vatExclusion .ruledOut .unverified = .unverified")
    check("vatExclusion .ruledOut .established = .established")
    check("commencementDay = " + day_term(data["appointment"]["application_day"]))
    check("investmentFilter (some commencementDay) (some commencementDay) .ruledOut = .established")
    check("investmentFilter (some commencementDay) (some commencementDay) .unverified = .unverified")
    check(f"investmentFilter (some commencementDay) (some {day_term('2011-04-05')}) .ruledOut = .ruledOut")
    check("investmentFilter none (some commencementDay) .ruledOut = .unverified")
    totals = data["totals"]
    for field in ("addresses_bound", "addresses_withheld", "original_addresses"):
        check(" + ".join(str(data["acts"][k][field]) for k in OWNERS) + " = " + str(totals[field]))
    check(f'{totals["addresses_bound"]} + {totals["addresses_withheld"]} = {totals["original_addresses"]}')
    return "\n".join(lines) + "\n"


def report(data):
    lines = []
    for owner, row in data["acts"].items():
        roots = sum(len(b["roots"]) for b in row["bindings"])
        lines.append(f"| [{row['title']}](https://www.legislation.gov.uk/{owner}/enacted) | {row['assent']} "
                     f"| {roots} | {row['addresses_bound']} | {row['addresses_withheld']} |")
    table = "\n".join(lines)
    t = data["totals"]
    return f"""# Original commencement in the three 2010 Finance Acts

The review binds **{t['addresses_bound']:,} of {t['original_addresses']:,} original XML addresses** under
{t['roots']} complete section, subsection, schedule or paragraph roots. It leaves {t['addresses_withheld']}
addresses unresolved for whole-provision dating. They include mixed parents, parts with special
timing, and provisions requiring order evidence. These figures measure historical coverage only.

| Act | Royal Assent | Roots | Addresses bound | Withheld |
|---|---|---:|---:|---:|
{table}

The ordinary rule in [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2010-04-08)
gives the start of assent day where no other commencement is provided. The reader checks that
edition against ss.22 and 26 and the earlier extract used by the annual timing study.
It applies the rule to the original provision, preserving distinct dates for its amendments,
transactions and savings. Schedule paths are independent of their introducing sections.

## April Act

* [Sections 9–12](https://www.legislation.gov.uk/ukpga/2010/13/section/9/enacted) split alcohol duty
  amendments between 29 March and 30 June. Section 10(2) deems the tobacco duty amendment
  to start at **6 pm on 24 March**, and section 12(12) dates fuel duty amendments to 1 April.
  Lean tests one second before and at the tobacco threshold. A retrospective boundary cannot
  establish that Parliament enacted the provision before assent. Section 33(4) dates its amendments
  to 6 April. Section 35(2) requires a Treasury order for Schedule 10.
* [Section 39](https://www.legislation.gov.uk/ukpga/2010/13/section/39/enacted) starts its amendments
  on 24 September and applies them to options granted from then. Subsections (4)–(8) contain
  distinct rules for the transitional period from 24 March to 23 September and for exchanges.
* [Schedule 6](https://www.legislation.gov.uk/ukpga/2010/13/schedule/6/enacted) deems Part 1 and
  the amendments in Part 3 to start on 6 April. An existing definition can block the new charity
  definitions under paragraph 33(2). Paragraph 34 splits gift aid from other purposes and
  reserves other Part 2 amendments to Treasury orders. Paragraph 29 is a separate order power.
* [Schedule 12 paragraph 15](https://www.legislation.gov.uk/ukpga/2010/13/schedule/12/paragraph/15/enacted)
  reaches back to 1 April 2009 for paragraph 6 and the related part of paragraph 1, and 1 April
  2010 for paragraph 14 repeals. Schedule 17 paragraph 11 reserves amendments to order.
  Provisions saying an amendment always had effect, including ss.45(3), 58(19) and 65(2),
  receive no invented historical effect date.

## July Act

[Section 4](https://www.legislation.gov.uk/ukpga/2010/31/section/4/enacted) links the repeal of
Finance Act 1999 s.125 to the insurance premium tax amendments. The ordinary start is 27 July.
The published [rate provision](https://www.legislation.gov.uk/ukpga/1994/9/section/51/2010-07-27)
and [repealed section](https://www.legislation.gov.uk/ukpga/1999/16/section/125/2010-07-27)
corroborate that reading across six captures. Section 4(2) tests when a qualifying premium is
statutorily regarded as received, with a threshold of **4 January 2011**. The model requires
that input and leaves it unknown in the absence of evidence.

## December Act

* [Schedule 2 paragraphs 6–8](https://www.legislation.gov.uk/ukpga/2010/33/schedule/2/enacted)
  use 6 April 2011 under [S.I. 2011/662 article 2](https://www.legislation.gov.uk/uksi/2011/662/article/2/made).
  This is an application date. Lean tests paragraph 6 for the specified amendments, assuming
  company-held shares or securities, a period end, the issue date and evidence of protected
  funds including reinvestment. Paragraph 7 varies the test by amendment. Neither paragraph
  is exported as a start on the appointed day.
* Section 23 dates its amendments to 1 January 2011. Sections 25–27 defer Schedules 9–11
  to orders and section 29 defers Schedule 13 amendments. The powers do not date their subjects.
  Schedule 14 paragraphs 1 and 2 deem the amendments for asbestos compensation settlements to start on 6 April 2006.
* [Schedule 8](https://www.legislation.gov.uk/ukpga/2010/33/schedule/8/enacted) paragraph 1(8)
  covers the amendments by (2), (4) and (7). Only paragraph 3 expressly starts as a whole
  on **1 January 2011**. VAT incurred earlier by the person or a predecessor triggers the
  exclusion in (3). Sub-paragraph (4) separately limits business-purpose treatment of later VAT
  and remains outside the exclusion test. Paragraph 4(6) gives no finite historical start.

## Checks and limitations

The assent-day XML is a diagnostic. In [chapter 13](https://www.legislation.gov.uk/ukpga/2010/13/2010-04-08)
the schedules container starts in July 2011 even though 18 individual schedules show assent day.
The text also shows s.58(2)–(5) omitted. Section 59(4)(c) names those provisions and (5) specifies
2012–13 and later tax years. The model withholds those subsections. In
[chapter 33](https://www.legislation.gov.uk/ukpga/2010/33/schedule/8/paragraph/3/2010-12-16)
the XML labels Schedule 8 paragraph 3 with 16 December, earlier than its explicit start.
The reader records both dates and follows the enacted clause. No legislative error is inferred.

The [receipt](coverage.json) pins {len(data['sources'])} official XML captures and the relevant
subset of [annual timing](../primary-timing/coverage.json). It includes {t['narrow_effects']}
clause-specific boundaries in addition to the complete roots. The [Lean checks](Checked.lean)
test every selected root and withheld parent in the reviewed domain, the clocks, and examples
with missing premises. The reader supplies the mapping from text to these rules. Counts use
distinct original addresses, including their original descendants. No later insertion inherits
a binding. This is a historical study with no finding of current force or individual tax liability.
Reproduce all three files offline with `python -m audit.finance_timing_2010 --expect`
using the captured cache and Lean.
"""


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.FinanceTiming2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        data["proof_sha256"] = digest(lean)
        json_file(work / "coverage.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        if expected:
            for path in work.iterdir():
                require((expected / path.name).read_bytes() == path.read_bytes(), f"Changed evidence at {path.name}")
        if expected != output:
            output.mkdir(exist_ok=True, parents=True)
            for path in work.iterdir():
                (output / path.name).write_bytes(path.read_bytes())
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
