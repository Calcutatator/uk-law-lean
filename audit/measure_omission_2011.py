"""Reconcile Education (Wales) Measure ss 26–30 across the E+W extent and Wales application marker."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import measure_scope_2011 as measures
from .annual_timing_2011 import ROOT, read
from .bulk import json_file
from .bulk_inputs import digest
from .primary_2024_events import complete_changes
from .primary_cohort import authority_passages, enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import TERRITORIES, geography
from .provision_commencement import day_term
from .provision_versions import index_variants, read_in
from .recovered_appointments import provisions, require
from .sources import CACHE, META, OfficialSources

OUTPUT = ROOT / "measure-omission"
ANNUAL = ROOT / "provision-assessment"
MEASURE, ACT, ORDER, EARLIER = "mwa/2011/7", "anaw/2013/1", "wsi/2013/1800", "wsi/2013/1000"
START, BEFORE, END = "2011-07-10", "2013-09-30", "2013-10-01"
EFFECT = "key-4b2985482d92645b77f7735ad9e9c7f9"
ROOTS = [f"{MEASURE}/section/{n}" for n in range(26, 31)]
FIELDS = ("AffectedExtent", "AffectedEffectsExtent", "AffectingEffectsExtent")
FILES = (*measures.DEPENDENCIES, Path("audit/measure_omission_2011.py"), Path("audit/primary_2024_events.py"),
         Path("UKLaw/Interpretation/Periods.lean"), Path("UKLaw/Core.lean"), ANNUAL / "coverage.json")


def target(path):
    return any(path == r or path.startswith(r + "/") for r in ROOTS)


def check_editions(sources):
    original = sources.document(MEASURE, "enacted")
    dated = sources.document(MEASURE, str(AS_OF))
    review = measures.checked(measures.TIMING)["acts"][MEASURE]
    start, = measures.direct(MEASURE, review, original, dated, provisions(original), sources)
    require(start.authority.day == START and start.authority.clause == MEASURE + "/section/33/1"
            and start.authority.included[:5] == tuple(ROOTS) and not start.authority.excluded
            and review["day"] == "2011-05-10", "Different original start")
    paths = None
    for suffix in ("", "/welsh"):
        original = sources.document(MEASURE, "enacted" + suffix)
        words = authority_passages(original, MEASURE)[0]
        require(words["section/33/1/a"] == ("adrannau 26 i 32;" if suffix else "sections 26 to 32;"),
                "Check the bilingual commencement range")
        variants = index_variants(original.root, MEASURE, "")[0]
        addresses = sorted(p for p, *_ in variants if target(p))
        require(len(addresses) == len(set(addresses)) == 38 and (paths is None or paths == addresses),
                "Check original address set")
        paths = addresses
    for day, suffix in ((BEFORE, ""), (END, ""), (str(AS_OF), ""), (str(AS_OF), "/welsh")):
        doc = sources.document(MEASURE, day + suffix)
        variants = index_variants(doc.root, MEASURE, "")[0]
        entries = [(p, v) for p, _, _, v, _ in variants if target(p)]
        expect = "displayedWording" if day == BEFORE else "omissionShown"
        require(sorted(p for p, _ in entries) == (paths if day == BEFORE else ROOTS)
                and all(v.scope.extent == ("england", "wales")
                        and tuple(read_in(v, day, area) for area in TERRITORIES)
                        == (expect, expect, "outsideExtent", "outsideExtent") for _, v in entries),
                f"Check actual text and extent on {day}{suffix}")
    return paths


def check_powers(sources):
    act = sources.document(ACT, "enacted")
    words = authority_passages(act, ACT)[0]
    dated = authority_passages(sources.document(ACT, str(AS_OF)), ACT)[0]
    cy = authority_passages(sources.document(ACT, "enacted/welsh"), ACT)[0]
    para = "schedule/5/paragraph/29"
    require(read_assent(act)["day"] == "2013-03-04"
            and "day after the day" in words["section/100/1"] and "this section" in words["section/100/1"]
            and "Part 3 of Schedule 5" in words["section/100/3"]
            and "day appointed by the Welsh Ministers in an order" in words["section/100/4"]
            and "Weinidogion Cymru drwy orchymyn" in cy["section/100/4"]
            and "transitional or saving provision" in words["section/97/2/c"]
            and "darpariaethau arbed" in cy["section/97/2/c"]
            and "Schedule 5" in words["section/99"] and para in provisions(act).parts["schedule/5/part/2"]
            and "Education (Wales) Measure 2011" in words[para + "/1"]
            and "Mesur Addysg (Cymru) 2011" in cy[para + "/1"]
            and words[para + "/6"] == "Omit sections 26 to 30 (foundation schools)."
            and cy[para + "/6"] == "Hepgorer adrannau 26 i 30 (ysgolion sefydledig)."
            and all(words[k] == dated[k] for k in ("section/97/2/c", "section/99", "section/100/4",
                                                   para + "/1", para + "/6")), "Review the bilingual omission")
    gov = "ukpga/2006/32"
    terms = authority_passages(sources.document(gov, "2013-03-04"), gov)[0]
    ia = "ukpga/1978/30"
    general = authority_passages(sources.document(ia, END), ia)[0]
    require("otherwise than in relation to Wales" in terms["section/108/4/b"]
            and "incidental to, or consequential" in terms["section/108/5/b"]
            and "only to England and Wales" in terms["section/108/6/b"]
            and "equal standing" in terms["section/156/1"]
            and "Measure or Act" in general["section/23B/1/a"]
            and "instrument made under" in general["section/23B/1/b"]
            and "beginning of that day" in general["section/4/a"]
            and "unless words are added reviving it" in general["section/15"]
            and "unless the contrary intention appears" in general["section/16/1"]
            and "previous operation" in general["section/16/1/b"]
            and "obligation or liability" in general["section/16/1/c"], "Check interpretive rules")


def check_orders(sources):
    for item, made in ((EARLIER, "2013-04-24"), (ORDER, "2013-07-16")):
        doc = sources.document(item, "made")
        preamble, acts = enabling_sources(doc)
        require(acts == [ACT] and "section 100" in preamble and "Welsh Ministers" in preamble
                and doc.root.find(".//" + META + "Made").get("Date") == made
                and not complete_changes(sources, feed_for(sources, item)), "Check appointment and later changes")
    earlier = source_words(sources.document(EARLIER, "made"), EARLIER)
    require("4 May 2013" in earlier["article/3"][0] and "section 97" in earlier["article/3/a"][0],
            "Check the residual start of the saving power")
    en = source_words(sources.document(ORDER, "made"), ORDER)
    welsh = sources.document(ORDER, "made/welsh")
    require("adran 100" in enabling_sources(welsh)[0], "Check Welsh preamble")
    cy = source_words(welsh, ORDER)
    terms = {
        "3": ("Subject to articles 4 and 5", "1 October 2013", "erthyglau 4 a 5", "1 Hydref 2013"),
        "3/i": ("section 99", "Part 2 of Schedule 5", "adran 99", "Ran 2 o Atodlen 5"),
        "3/j": ("Part 2 of Schedule 5.", "Rhan 2 o Atodlen 5."),
        "4": ("consequential repeals", "diddymiadau canlyniadol"),
        "4/a": ("28, 29, 31, 35", "Schedules 6 and 8", "proposals published", "28, 29, 31 a 35", "Atodlenni 6 ac 8"),
        "4/b": ("section 30", "notice served", "adran 30", "hysbysiad"),
        "4/c": ("section 32", "direction given", "adran 32", "gyfarwyddwyd"),
        "4/d": ("section 33", "28, 29, 31 or 35", "adran 33", "28, 29, 31 neu 35"),
        "5": ("section 21(1)", "section 78", "adran 21(1)", "adran 78"),
    }
    for key, fragments in terms.items():
        english, = en["article/" + key]
        cymraeg, = cy["section/" + key]
        require(all(fragment in english or fragment in cymraeg for fragment in fragments), f"Review article {key}")
        if key.startswith("4/"):
            require("before 1 October 2013" in english and "cyn 1 Hydref 2013" in cymraeg,
                    "Saving cutoff changed")


def check_effect(effect):
    attrs = effect["attributes"]
    require(effect["id"] == EFFECT and effect["affected_act"] == MEASURE and effect["affecting_act"] == ACT
            and effect["type"] == "omitted" and effect["affected_label"] == "s. 26-30"
            and effect["affecting_refs"][-1]["path"] == ACT + "/schedule/5/paragraph/29/6"
            and attrs["URI"] == "http://www.legislation.gov.uk/id/effect/" + EFFECT
            and all(attrs[key] == "E+W" for key in FIELDS) and attrs["AffectedTerritorialApplication"] == "W"
            and geography(attrs) == ("wales",) and geography({k: attrs[k] for k in FIELDS}) == ("england", "wales")
            and attrs["Applied"] == attrs["WelshApplied"] == "true", "Review omission scope")
    require([(s["day"], s["qualification"]) for s in effect["stages"]] == [("", "unspecified"), (END, "whole")]
            and [r["path"] for r in effect["stages"][1]["commencing_refs"]] == [ORDER + "/article/3/j"],
            "Review omission date and commencement authority")


def check_feeds(sources):
    entries = complete_changes(sources, feed_for(sources, ACT))
    expected = [("s. 100", ACT, "s. 100(1)", "2013-03-05", "whole"),
                ("s. 97", EARLIER, "art. 3(a)", "2013-05-04", "remainder"),
                ("s. 99", ORDER, "art. 3(i)", END, "qualified"),
                ("Sch. 5 para. 29", ORDER, "art. 3(j)", END, "whole")]
    for label, item, source, day, kind in expected:
        event, = [e for e in entries if e["affected_label"] == label and e["affecting_act"] == item
                  and e["affecting_label"] == source and e["type"] == "coming into force"]
        require([(s["day"], s["qualification"]) for s in event["stages"]] == [(day, kind)], "Order date differs")
    effect, = [e for e in complete_changes(sources, feed_for(sources, MEASURE)) if e["id"] == EFFECT]
    check_effect(effect)
    return effect


def ledger(name):
    with gzip.open(ANNUAL / name) as rows:
        for line in rows:
            if b"mwa/2011/7" in line:
                yield json.loads(line)


def check_pairs(pairs, paths, uri):
    found, result = set(), []
    for pub, life in pairs:
        key = path, area = life["path"], life["territory"]
        require(key not in found and (pub["path"], pub["territory"]) == key
                and pub["act"] == life["act"] == MEASURE and pub["in_original"], "Unpaired address")
        found.add(key)
        inside = area in ("england", "wales")
        require(life["start"] == (["wholeStarted", START] if inside else ["outsidePublishedExtent"])
                and life["primary_authority_indexes"] == ([0] if inside else []), "Review historical date")
        if not inside:
            continue
        flagged = area == "wales"
        expected = "laterEffectNeedsReview" if flagged else "startedWithNoApplicableEndingLocated"
        require(pub["later_effects"] == ([uri] if flagged else []) and not pub["unresolved_targets_in_act"]
                and life["reported_later_effects"] is flagged and life["ordinary"] == [expected]
                and pub["dated_wording"] == (["omissionShown"] if path in ROOTS else [])
                and pub["edition_reading"] == life["edition_reading"] == "other", "Baseline reading changed")
        if not flagged:
            result.append(path)
    require(found == {(p, t) for p in paths for t in TERRITORIES}, "Incomplete territorial ledger")
    return sorted(result)


def check_annual(effect, paths):
    annual = read(ANNUAL / "coverage.json")
    hashes = {n: digest(ANNUAL / n) for n in ("provisions.jsonl.gz", "lifecycle.jsonl.gz", "changes.jsonl.gz")}
    require(annual["as_of"] == str(AS_OF) and all(annual["ledger_hashes"][n] == v for n, v in hashes.items()),
            "Changed annual ledgers")
    record, = [r for r in annual["acts"] if r["act"] == MEASURE]
    start = record["direct_authorities"][0]["authority"]
    require(start["clause"] == MEASURE + "/section/33/1" and start["day"] == START and start["quality"] == "whole"
            and start["included"][:5] == ROOTS and not start["excluded"], "Changed original authority")
    change, = [r for r in ledger("changes.jsonl.gz") if r["record"]["id"] == EFFECT]
    require(change["record"] == effect and change["targets"] == ROOTS and change["review_at_snapshot"]
            and change["target_basis"] == "linkedRangeInStructuralOrder", "Different omission in annual assessment")

    def addressed(name):
        return (r for r in ledger(name) if r["act"] == MEASURE and target(r["path"]))

    pairs = zip(addressed("provisions.jsonl.gz"), addressed("lifecycle.jsonl.gz"), strict=True)
    return hashes, check_pairs(pairs, paths, effect["attributes"]["URI"])


def evidence(sources):
    paths = check_editions(sources)
    check_powers(sources)
    check_orders(sources)
    effect = check_feeds(sources)
    hashes, english = check_annual(effect, paths)
    require(english == paths, "Projection differs from original bilingual addresses")
    return {"as_of": str(AS_OF), "act": MEASURE, "approval": "2011-05-10", "start": START, "last_day": BEFORE,
            "first_omitted_day": END, "english_paths": english, "english_rows": len(english),
            "section_counts": dict(Counter(p.split("/")[4] for p in paths)),
            "extent": ["england", "wales"], "application_marker": ["wales"], "effect": effect,
            "classification": "omittedSubjectToSavings", "in_force_denominator": None,
            "annual_ledger_hashes": hashes, "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(row):
    paths = ",\n  ".join(json.dumps(p.split("/")[4:]) for p in row["english_paths"])
    return f"""import UKLaw.Interpretation.Periods
import UKLaw.Interpretation.ProvisionLifecycle

/-! Education (Wales) Measure 2011. The input is the list of original
addresses relative to mwa/2011/7/section. The rule concerns omission of
the source provision. It does not undo amendments to other enactments. -/
namespace UKLaw.EducationOmission2011
open Std.Time UKLaw.Interpretation.Periods UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def approval : PlainDate := {day_term(row["approval"])}
def firstDay := (lastDayBeginningWith approval 2).addDays 1
def omitted : PlainDate := {day_term(row["first_omitted_day"])}
def addresses : List (List String) := [
  {paths}]
def covered (path : List String) : Bool :=
  coversAddress [["26"], ["27"], ["28"], ["29"], ["30"]] [] path

inductive Area where
  | england | wales | scotland | northernIreland
  deriving DecidableEq, BEq

def inExtent (area : Area) := area == .england || area == .wales
def applicationMarker (area : Area) := area == .wales
def beforeOmission (path : List String) (area : Area) (day : PlainDate) : Bool :=
  covered path && inExtent area && decide (firstDay.toEpochDay.val ≤ day.toEpochDay.val ∧ day.toEpochDay.val < omitted.toEpochDay.val)

theorem noOrdinaryContinuation (p : List String) (a : Area) (d : PlainDate)
    (h : omitted.toEpochDay.val ≤ d.toEpochDay.val) : beforeOmission p a d = false := by
  simp [beforeOmission, Int.not_lt.mpr h]

example : addresses.length = 38 ∧ addresses.Nodup ∧ addresses.all covered = true ∧
    (addresses.filter (·.length == 1)).length = 5 ∧
    covered ["25"] = false ∧ covered ["260"] = false ∧ covered ["31"] = false ∧
    inExtent .england = true ∧ applicationMarker .england = false ∧
    inExtent .wales = true ∧ applicationMarker .wales = true ∧
    inExtent .scotland = false ∧ inExtent .northernIreland = false := by decide +kernel

example : firstDay = {day_term(row["start"])} ∧
    omitted.addDays (-1) = {day_term(row["last_day"])} ∧
    beforeOmission ["26","2","c"] .england (firstDay.addDays (-1)) = false ∧
    beforeOmission ["26","2","c"] .england firstDay = true ∧
    beforeOmission ["30"] .wales (omitted.addDays (-1)) = true ∧
    beforeOmission ["30"] .wales omitted = false := by decide +kernel

/-- Only the 1998 Act savings identified by WSI 2013/1800 art 4.
The date is publication, service or direction as appropriate.
Inputs presuppose the event and the relation to that matter are proved. -/
inductive Event where
  | publication (underSection : Nat)
  | noticeUnder30 | directionUnder32 | other
inductive Rule where
  | sectionOf1998 (n : Nat) | scheduleOf1998 (n : Nat) | measureSection (n : Nat)

def saved1998 (e : Event) (r : Rule) (day : PlainDate) : Bool :=
  decide (day.toEpochDay.val < omitted.toEpochDay.val) && match e, r with
    | .publication n, .sectionOf1998 m => [28, 29, 31, 35].contains n && [28, 29, 31, 35, 33].contains m
    | .publication n, .scheduleOf1998 m => [28, 29, 31, 35].contains n && [6, 8].contains m
    | .noticeUnder30, .sectionOf1998 30 | .directionUnder32, .sectionOf1998 32 => true
    | _, _ => false

theorem noBlanketMeasureSaving (e : Event) (n : Nat) (d : PlainDate) :
    saved1998 e (.measureSection n) d = false := by cases e <;> simp [saved1998]

theorem strictCutoff (e : Event) (r : Rule) (d : PlainDate) (h : omitted.toEpochDay.val ≤ d.toEpochDay.val) :
    saved1998 e r d = false := by simp [saved1998, Int.not_lt.mpr h]

example : saved1998 (.publication 28) (.scheduleOf1998 8) (omitted.addDays (-1)) = true ∧
    saved1998 (.publication 35) (.sectionOf1998 33) (omitted.addDays (-1)) = true ∧
    saved1998 (.publication 30) (.sectionOf1998 33) (omitted.addDays (-1)) = false ∧
    saved1998 .noticeUnder30 (.sectionOf1998 30) (omitted.addDays (-1)) = true ∧
    saved1998 .directionUnder32 (.sectionOf1998 32) (omitted.addDays (-1)) = true ∧
    saved1998 .noticeUnder30 (.sectionOf1998 30) omitted = false := by decide +kernel
end UKLaw.EducationOmission2011
"""


def report(row):
    return f"""# Education (Wales) Measure 2011, sections 26–30

**All {row["english_rows"]} England rows concern provisions omitted from 1 October 2013.**
The unit is an address paired with a territory. These are five sections and 33 nested
addresses, all affected by one legal change. The annual start dates stand. Treat these
rows as omitted subject to savings when evaluating ordinary operation.

## Authority and text

[Section 33(1)(a)](https://www.legislation.gov.uk/mwa/2011/7/section/33/enacted)
started sections 26–32 two months from approval on 10 May 2011. The first day was
10 July 2011. The [30 September 2013 edition](https://www.legislation.gov.uk/mwa/2011/7/2013-09-30)
shows all 38 addresses. The [1 October edition](https://www.legislation.gov.uk/mwa/2011/7/2013-10-01)
shows five omission markers and no descendants. The same holds in English and Welsh at {row["as_of"]}.

[School Standards and Organisation (Wales) Act 2013, Schedule 5 Part 2 paragraph 29(6)](https://www.legislation.gov.uk/anaw/2013/1/schedule/5/enacted)
omits the five sections. [Section 100(4)](https://www.legislation.gov.uk/anaw/2013/1/section/100/enacted)
authorised appointment. [WSI 2013/1800 article 3(i) and (j)](https://www.legislation.gov.uk/wsi/2013/1800/made)
commenced Part 2 and the corresponding part of section 99 on 1 October, subject to articles
4 and 5. The section 97 saving power had fully commenced under
[WSI 2013/1000 article 3(a)](https://www.legislation.gov.uk/wsi/2013/1000/made).
The recorded changes searches returned no subsequent effects on either order.

## Extent and application

The [official change](https://www.legislation.gov.uk/id/effect/{EFFECT})
records England and Wales extent and a Wales application marker. The annual filter
intersects those fields and retains the omission on all 38 Wales rows alone. This
explains the England discrepancy. The dated text shows no separate surviving English
version. Scotland and Northern Ireland are outside published extent. The application
marker alone cannot determine a particular school's legal position.
[Government of Wales Act 2006 sections 108(4)–(6) and 156](https://www.legislation.gov.uk/ukpga/2006/32/2013-03-04)
distinguish territorial concepts, allow for consequential provisions and give the
original English and Welsh texts equal standing. This review makes no competence ruling.

## What survives

[Article 4](https://www.legislation.gov.uk/wsi/2013/1800/article/4/made) preserves
specified School Standards and Framework Act 1998 rules for earlier matters.
For proposals published under sections 28, 29, 31 or 35 before 1 October 2013, those
sections, section 33 and Schedules 6 and 8 continue to apply. Sections 30 and 32
continue for notices served and directions given under the respective sections
before that date. Article 5 addresses a separate section 78 federated-school reference.
Neither supplies general continuation of the five Measure sections.

Under [Interpretation Act 1978 sections 4(a), 15, 16 and 23B](https://www.legislation.gov.uk/ukpga/1978/30/2013-10-01),
the appointed day begins at its start. Prior operation, accrued rights and liabilities
may survive subject to contrary intention. Omission does not by itself revive earlier
repealed law. This review leaves individual facts, separate instruments, the effect
of amendments already made to other Acts and earlier transitional cases open.

## Verification

Python checks the original and revised texts, statutory powers, change feeds and all
152 territorial pairs against the frozen annual files. Lean checks the 38 distinct
relative paths against the section range, the historical window and the article 4
event and date rules conditional on the encoded facts. Legal interpretation, text
extraction and ledger identity remain outside the kernel. No in-force percentage follows.

Offline replay uses
`python -m audit.measure_omission_2011 --output .audit-cache/measure-omission-replay --expect {OUTPUT}/coverage.json`.
"""


def run(output, expect=None, download=False):
    row = evidence(OfficialSources(CACHE / "official", offline=not download))
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(row))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(row))
        row.update(proof_sha256=digest(lean), report_sha256=digest(work / "REPORT.md"))
        json_file(work / "coverage.json", row)
        names = ("Checked.lean", "REPORT.md", "coverage.json")
        if expect:
            for name in names:
                ref = expect if name == "coverage.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different omission review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return row


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["english_rows"], "English rows reconciled")
