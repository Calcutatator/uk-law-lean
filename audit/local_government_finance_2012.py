"""Verify default commencement and the section 13 exception in the 2012 LGFA."""

import argparse
import json
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import primary_lifecycle as life
from .bulk_inputs import digest
from .collect_effects import collect_feed
from .commencement_catalogue import source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, OfficialSources, identifier, xml_url

ACT = "ukpga/2012/17"
INTERPRETATION = "ukpga/1978/30"
TARGET = "ukpga/1992/14"
ASSENT = "2012-10-31"
EXCEPTION = ACT + "/section/13"
ROOT = Path("results/2026-12-11/primary-2012")
OUTPUT = ROOT / "local-government-finance"
PIN = "af376c48c9a508fc7eedb4a09e3244cca3400374552cc11559f6d5db6c922b07"
POWER = "This section comes into force on such day as the Secretary of State may by order made by statutory instrument appoint."
FINANCIAL = {"1/6": 5, "2/2": 18, "3/13": 16, "4/4": 2, "5/3": 146, "6/4": 2, "7/5": 4}
ADDITIONAL = {
    "9/2": ("review", "within three years after this Act comes into effect"),
    "10/4": ("billing authority in England", "no later than 31 January 2013", "year beginning with 1 April 2013"),
    "10/5": ("amend subsection (4)", "different date or a later financial year"),
    "11/3": ("Regulations may be made", "financial year beginning with or after 1 April 2013"),
    "12/15": ("A determination may be made", "financial year beginning with or after 1 April 2013"),
    "13/2": (POWER,),
    "20/1": ("transitory or transitional provision, or savings", "coming into force"),
}


def timing(original):
    """Check all commencement language outside text inserted in other Acts."""
    require(original.url == xml_url(ACT, "enacted") and original.digest == PIN
            and life.read_assent(original)["day"] == ASSENT, "Recheck the original LGFA")
    words = source_words(original, ACT)
    dated = {p for p, values in words.items() if re.search(
        r"\b(?:commence\w*|into (?:force|effect|operation)|appoint\w*|2013)\b", " ".join(values), re.IGNORECASE)}
    require(dated == {"section/" + p for p in (*FINANCIAL, *ADDITIONAL) if p != "10/5"},
            "Recheck timing language")
    specs = {"section/" + p: ("financial year beginning with 1 April 2013 and subsequent financial years",)
             for p in FINANCIAL}
    specs.update({"section/" + p: conditions for p, conditions in ADDITIONAL.items()})
    specs.update({"section/19": ("12 months beginning with 1 April",),
                  "section/22/1": ("England and Wales only",), "section/22/2": ("Section 17", "Scotland"),
                  "section/22/3": ("Sections 18 and 20", "Northern Ireland")})
    return checked(original, ACT, specs)


def default_text(sources, defaults):
    clause, url = defaults["parliamentAct"]
    require((clause, url) == (INTERPRETATION + "/section/4/b", xml_url(INTERPRETATION + "/section/4", str(AS_OF))),
            "Wrong Interpretation Act basis")
    historical = sources.document(INTERPRETATION, ASSENT)
    terms = checked(historical, INTERPRETATION, {
        "section/4": ("An Act or provision of an Act",),
        "section/4/b": ("where no provision is made", "at the beginning of the day", "receives the Royal Assent"),
        "section/13": ("unless the contrary intention appears", "necessary or expedient"),
        "section/13/a": ("bringing the Act or any provision of the Act into force",),
        "section/22/1": ("any Act passed after the commencement of this Act",),
        "section/26": ("1st January 1979",),
    })
    require(terms["section/4/b"] == " ".join(source_words(sources.read(url), INTERPRETATION)["section/4/b"]),
            "Default rule changed")
    return terms


def verify_edition(doc, assent_day=False):
    sections = {p.get("id"): n for n in doc.root.iter(LEG + "P1group") for p in n.findall(LEG + "P1")
                if p.get("id", "").startswith("section-")}
    require(set(sections) == {f"section-{n}" for n in range(1, 23)}, "Unexpected section inventory")
    for path, group in sections.items():
        if path == "section-13":
            require(group.get("Status") == "Prospective" and not group.get("RestrictStartDate"),
                    "Review section 13 appointment")
        else:
            require(group.get("RestrictStartDate") == ASSENT and not group.get("Status"), f"Review {path}")
    if assent_day:
        schedules = {n.get("id"): n.get("RestrictStartDate") for n in doc.root.iter(LEG + "Schedule") if n.get("id")}
        require(schedules == {f"schedule-{n}": ASSENT for n in range(1, 5)}, "Check the original schedule dates")
    require(source_words(doc, ACT)["section/13/2"] == (POWER,), "Changed section 13 power")


def defaults(owner, original, index, sources, defaults) -> tuple[life.SourceRule, ...]:
    """The assent start is scoped to the Act except the entirety of s 13."""
    if owner != ACT:
        return ()
    timing(original)
    default_text(sources, defaults)
    verify_edition(sources.document(owner, ASSENT), assent_day=True)
    verify_edition(sources.document(owner, str(AS_OF)))
    require(tuple(index.paths) == tuple(provisions(original).paths), "Different LGFA provision index")
    clause, url = defaults["parliamentAct"]
    authority = Authority(clause, ASSENT, (owner,), (EXCEPTION,), None, "whole")
    excluded = {p for p in index.paths if not life.scope_covers(authority, f"{owner}/{p}", "england")}
    require(excluded == {"section/13", "section/13/1", "section/13/2"}, "Wrong default scope")
    return (life.SourceRule(authority, "statutoryDefaultExceptSection13", url),)


def prospective(target, changes):
    """Match the two proposed changes by effect identity and source, not title."""
    expected = {("s. 6(2)(e)", "word omitted"), ("s. 6(2)(ea)", "inserted")}
    require({(r["affected_label"], r["type"]) for r in changes} == expected and len(changes) == 2,
            "Check the proposed changes to section 6")
    effects = {n.get("EffectId"): n for n in target.root.iter(META + "UnappliedEffect")
               if identifier(n.get("AffectingURI", "")) == ACT}
    require({r["id"] for r in changes} == effects.keys() and len(effects) == 2, "Unapplied effects changed")
    result = []
    for row in changes:
        stage, = row["stages"]
        authority, = row["commencement_authority_refs"]
        event = effects[row["id"]]
        date, = event.iter(META + "InForce")
        ref, = event.find(META + "CommencementAuthority")
        require(row["affected_act"] == TARGET and row["affecting_path"] == EXCEPTION + "/1"
                and authority["path"] == EXCEPTION + "/2" == identifier(ref.get("URI"))
                and stage["result"] == "undatedProspective" and date.get("Prospective") == "true"
                and date.get("Applied") == "false" and not date.get("Date")
                and event.get("AffectedProvisions") == row["affected_label"] and event.get("Type") == row["type"],
                "Review prospective status")
        result.append({"id": row["id"], "target": row["affected_label"], "type": row["type"],
                       "authority": authority["path"], "stage": stage["result"]})
    rendered = source_words(target, TARGET)
    require("section/6/2/ea" not in rendered and " ".join(rendered["section/6/2/e"]).endswith("; or"),
            "The target provision now contains a different hierarchy")
    return result


def outgoing(sources):
    feed = collect_feed(sources, f"/changes/affecting/{ACT}/data.feed", atom_and_effect_identity=True)
    records = complete_changes(sources, feed)
    counts, pending = Counter(), []
    require(len(records) == len({row["id"] for row in records}) == 243, "Outgoing change inventory differs")
    for row in records:
        require(row["affecting_act"] == ACT, "Different affecting Act")
        if row["affecting_path"] == EXCEPTION + "/1":
            pending.append(row)
            continue
        stage, = row["stages"]
        require(stage["day"] == ASSENT and not stage["prospective"], "Review the recorded start")
        fields = stage["attributes"]
        if stage["qualification"] == "whole":
            counts["whole"] += 1
        else:
            require(fields["Qualification"] == "with effect in accordance with", "Review the qualification")
            counts[fields["OtherQualification"]] += 1
    expected = {f"s. {k.replace('/', '(')})": n for k, n in FINANCIAL.items()}
    require(counts == {"whole": 48, **expected}, "Unexpected financial year references")
    target = sources.document(TARGET + "/section/6", str(AS_OF))
    return {"feed": feed, "assent_day": dict(counts), "prospective": prospective(target, pending),
            "target": reference(target)}


def incoming(sources):
    feed = feed_for(sources, ACT)
    row, = complete_changes(sources, feed)
    live, = (s for s in row["stages"] if s["day"])
    require(row["type"] == "repealed" and row["affected_label"] == "Sch. 3 para. 31" and
            row["affecting_act"] == "ukpga/2014/2" and row["affecting_label"] == "Sch. 1 Pt. 2" and
            live["day"] == "2015-04-01" and [r["path"] for r in live["commencing_refs"]] == ["uksi/2015/841/article/3/a"]
            and live["commencing_savings"], "Check the incoming effects")
    later = sources.document("ukpga/2014/2", "enacted")
    part, = (n for n in later.root.iter(LEG + "Part") if n.get("id") == "schedule-1-part-2")
    rows = [[text(c) for c in r] for r in part.iter() if r.tag.endswith("}tr")]
    require(["Local Government Finance Act 2012 (c.17)", "In Schedule 3, paragraph 31."] in rows,
            "Wrong repeal table")
    checked(later, "ukpga/2014/2", {"section/1/3": ("Schedule 1", "has effect"),
                                     "section/49/1": ("the Secretary of State may by order appoint",)})
    item = "uksi/2015/841"
    made = sources.document(item, "made")
    checked(made, item, {"article/3": ("1st April 2015", "subject to the transitional, transitory and saving provisions"),
                         "article/3/a": ("section 1 and Schedule 1",)})
    controls = feed_for(sources, item)
    effects = complete_changes(sources, controls)
    require(all(e["type"] == "coming into force" or e["affected_label"] in
                {"art. 2", "art. 4", "art. 6(3)", "art. 7", "Sch. para. 1(2)", "Sch. para. 1(3)",
                 "Sch. para. 4(2)", "Sch. para. 11(1)"} for e in effects), "Check the appointing provision")
    return {"feed": feed, "effect_id": row["id"], "repealing_act": reference(later), "order": reference(made),
            "day": live["day"], "order_changes": controls, "saving_scope": "unresolved"}


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    original = sources.document(ACT, "enacted")
    index = provisions(original)
    basis = life.legal_defaults(sources)
    rule, = defaults(ACT, original, index, sources, basis)
    current = sources.document(ACT, str(AS_OF))
    for capture, recorded in (
        (original, json.loads((ROOT / "primary-sources.json").read_bytes())["acts"][ACT]["original"]),
        (current, json.loads((ROOT / "dated-sources.json").read_bytes())["by_act"][ACT]),
    ):
        require(pinned(sources, recorded).digest == capture.digest and recorded["url"] == capture.url,
                "Act edition differs from annual inventory")
    section = sources.document(EXCEPTION, str(AS_OF))
    group, = section.root.iter(LEG + "P1group")
    require(group.get("Status") == "Prospective" and "mortgagee in possession" in text(group) and
            "billing authority in England" in text(group), "Review prospective mortgagee provision")
    return {"as_of": str(AS_OF), "act": ACT, "original": reference(original), "audit_edition": reference(current),
            "at_assent": reference(sources.document(ACT, ASSENT)), "section_13": reference(section),
            "default": asdict(rule), "default_text": default_text(sources, basis),
            "interpretation": reference(sources.document(INTERPRETATION, ASSENT)),
            "current_default": reference(sources.read(rule.source)), "timing": timing(original),
            "outgoing": outgoing(sources), "incoming": incoming(sources),
            "enacted_addresses": len(index.paths), "excluded": [p for p in index.paths if p.startswith("section/13")],
            "reader_sha256": digest(Path("audit/local_government_finance_2012.py"))}


def proof(data):
    rule = data["default"]["authority"]
    day = day_term(rule["day"])
    rows = ["import UKLaw.Interpretation.PrimaryCommencement", "import UKLaw.Interpretation.AppointedCommencement",
            "", "open Std.Time UKLaw.Interpretation UKLaw.Interpretation.AppointedCommencement", "",
            f"private def assent : PlainDate := {day}",
            "private def scope : Provisions := ⟨" + json.dumps(rule["included"]) + ", " + json.dumps(rule["excluded"]) + "⟩",
            "example : commencementFor .parliamentAct .established (some assent) .noProvision =",
            "    .established (.beginningOfDay assent) := by decide +kernel",
            "example : PrimaryCommencement.readTiming .parliamentAct assent .commencement .byAppointment =",
            "    .delegatedAppointment := by decide +kernel",
            f'example : scope.coverage "{ACT}" = .part := by decide +kernel']
    for label, count in (("section", 22), ("schedule", 4)):
        for n in range(1, count + 1):
            path = f"{ACT}/{label}/{n}"
            expected = "outside" if path == EXCEPTION else "entire"
            rows.append(f'example : scope.coverage "{path}" = .{expected} := by decide +kernel')
    for child in ("1", "2"):
        rows.append(f'example : scope.coverage "{EXCEPTION}/{child}" = .outside := by decide +kernel')
    counts = data["outgoing"]["assent_day"]
    restricted = " + ".join(str(n) for k, n in counts.items() if k != "whole")
    rows.append(f"example : {restricted} = 193 ∧ 193 + {counts['whole']} + 2 = 243 := by decide +kernel")
    return "\n".join(rows) + "\n"


def report():
    return f"""# Local Government Finance Act 2012

**Sections 1–12, 14–22 and Schedules 1–4 began at the start of 31 October 2012.** [Interpretation Act 1978 section 4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2012-10-31) supplies the Royal Assent date where a provision has no commencement rule. The [assent-day edition](https://www.legislation.gov.uk/ukpga/2012/17/2012-10-31) corroborates those 21 sections and four schedules. [Section 22](https://www.legislation.gov.uk/ukpga/2012/17/section/22/enacted) gives England and Wales as the general extent. Section 17 also extends to Scotland and sections 18 and 20 extend across the UK.

**Section 13 remains outside that default.** [Section 13(2)](https://www.legislation.gov.uk/ukpga/2012/17/section/13/{AS_OF}) requires an order for the section as a whole. The publisher marks it prospective. Both proposed changes to [the 1992 Act, section 6(2)](https://www.legislation.gov.uk/ukpga/1992/14/section/6/{AS_OF}) are recorded as prospective, undated and unapplied. The target still contains the conjunction after paragraph (e) and has no paragraph (ea). The proposed mortgagee rule concerns dwellings in England. No appointed day was established. [Interpretation Act section 13](https://www.legislation.gov.uk/ukpga/1978/30/section/13/2012-10-31) permits some preparatory steps without establishing that the substantive amendment has commenced.

## Application and later changes

Of [243 published effects made by the Act](https://www.legislation.gov.uk/changes/affecting/ukpga/2012/17), 241 carry the assent date. Of these, 193 refer to financial-year conditions in sections 1–7. They concern 2013–14 onwards. [Section 10(4)–(5)](https://www.legislation.gov.uk/ukpga/2012/17/section/10/enacted) sets an initial scheme deadline of 31 January 2013 and allows amendment. Sections 11 and 12 limit the financial years for regulations and determinations. The review period in section 9(2) is a separate duty.

The one recorded later change affecting this Act concerns [Schedule 3 paragraph 31](https://www.legislation.gov.uk/ukpga/2012/17/schedule/3/paragraph/31/{AS_OF}). [The 2014 repeal table](https://www.legislation.gov.uk/ukpga/2014/2/schedule/1/part/2/enacted) and [the appointing order](https://www.legislation.gov.uk/uksi/2015/841/article/3/made) support 1 April 2015, subject to transitional provisions and savings. The model leaves individual saved cases open.

The [reader](../../../../audit/local_government_finance_2012.py) verifies the statutory words, dates and [source receipts](sources.json). [Lean](Checked.lean) checks the default and delegation rules, every section and schedule boundary and the effect totals. This is a historical commencement assessment.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.local_government_finance_2012 --expect {OUTPUT}/sources.json --output .audit-cache/local-government-finance-replay
```
"""


def run(output, expect=None):
    data = evidence()
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="finance-", dir=output.parent) as temp:
        path = Path(temp)
        lean = path / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        summary = path / "REPORT.md"
        summary.write_text(report(), encoding="utf-8")
        data["proof_sha256"] = digest(lean)
        data["report_sha256"] = digest(summary)
        receipt = path / "sources.json"
        receipt.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        if expect is not None:
            require(receipt.read_bytes() == expect.read_bytes(), "Local finance evidence changed")
            for file in (lean, summary):
                require(file.read_bytes() == (expect.parent / file.name).read_bytes(), f"Review {file.name}")
        output.mkdir(exist_ok=True, parents=True)
        for file in (receipt, lean, summary):
            file.replace(output / file.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    run(args.output, args.expect)
    print("Verified 21 sections, four schedules and the prospective section 13 exception.")


if __name__ == "__main__":
    main()
