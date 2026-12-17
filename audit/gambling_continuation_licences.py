"""Verify continuation licensing and annual fee rules after three 2014 amendments."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import ACT, AMENDMENT, changes
from .sources import CACHE, META, TNA, OfficialSources

TRANSITION = "uksi/2014/1641"
ISLE_OF_MAN = "uksi/2014/1675"
APPLICATION = "uksi/2014/2665"
OUTPUT = Path("results/2026-12-11/primary-2014/gambling-continuation-licences")
MODEL = Path("UKLaw/Legislation/GamblingContinuationLicences.lean")
PRINT = WORK / "2014/uksi-2014-1641.pdf"
PRINT_URL = f"{TNA}/{TRANSITION}/pdfs/uksi_20141641_en.pdf"
OCTOBER_RULES = {"article/3/1", "article/5/1/c", "article/5/6", "article/6/1/c", "article/6/2/b",
                 "article/6/3/b", "article/6/5/b", "article/7/1/b"}
SEPTEMBER_RULES = {"article/5/3/b", "article/5/4", "article/5/5", "article/6/4", "article/6/5/a"}
RULES = {
    "article/1": ("it comes into force on",),
    "article/2/1/c": ("immediately prior to making an advance application",),
    "article/2/1/d": ("the Island of Alderney, Tasmania, and Antigua and Barbuda",),
    "article/3/1": ("has not finally determined an advance application by", "must, where the condition in paragraph (2) is satisfied"),
    "article/3/2": ("on or before", "on the date of application", "the law about gambling of a relevant state"),
    "article/3/2/b": ("a holding company or wholly-owned subsidiary", "section 1159 of the Companies Act 2006"),
    "article/3/3": ("in the Commission’s view", "provided in Great Britain", "on the date of application"),
    "article/4/3": ("cease to have effect on the earlier of the date",),
    "article/4/3/a": ("the Commission finally determines the advance application",),
    "article/4/3/b": ("section 113, 114, 115, 118 or 119 of the 2005 Act",),
    "article/5/6": ("grants the advance application (whether in whole or in part)", "before 1st November in each year thereafter"),
    "article/6/3/b": ("for the remote operating licence as varied", "before 1st November in each year thereafter"),
    "article/6/5/b": ("for the remote operating licence held", "before 1st November in each year thereafter"),
    "article/7/3": ("before the first anniversary of the date of grant of the application", "same date in each year thereafter"),
}


def signed_wording(note, expected):
    require(note == {"url": PRINT_URL, "sha256": digest(PRINT)}, "The signed original does not match the capture")
    page = plain(subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "1", str(PRINT), "-"], text=True))
    require("2014 No. 1641" in page and f"(c) {expected} (d)" in page, "The printed licence definition differs")
    require(expected.count("“") == 1 and expected.count("”") == 2, "The quote imbalance differs")
    return {"clause": f"{TRANSITION}/article/2/1/c", "text": expected, "page": 1,
            "opening_quotes": expected.count("“"), "closing_quotes": expected.count("”")}


def dated_words(sources, item, version, capture):
    source = sources.document(item, version)
    require(reference(source) == capture[f"{item}@{version}"], f"The source capture differs at {source.url}")
    return source


def authority_edits(sources, text):
    isle = dated_words(sources, ISLE_OF_MAN, "made", text)
    cutoff = dated_words(sources, APPLICATION, "made", text)
    for instrument in (isle, cutoff):
        require(ACT in enabling_sources(instrument)[1], f"The amendment cites another enabling Act at {instrument.url}")
    isle_words = checked(isle, ISLE_OF_MAN, {
        "article/1": ("comes into force",), "article/2": ("article 2(1)(d)", "after “Gibraltar,” insert “the Isle of Man,”"),
    })
    cutoff_words = checked(cutoff, APPLICATION, {
        "article/1": ("comes into force",), "article/2": ("In article 3(2)", "substitute"),
    })
    governs = dated_words(sources, AMENDMENT, "made", text)
    substitutions = checked(governs, AMENDMENT, {
        "article/3": ("Wherever it appears in articles 3, 5, 6 and 7",),
        "article/3/a": ("for “1st October” substitute “1st November”",),
        "article/3/b": ("for “30th September” substitute “31st October”",),
    })
    return {ISLE_OF_MAN: isle_words, APPLICATION: cutoff_words, AMENDMENT: substitutions}


def check_recorded_changes(sources, feeds, edits, start):
    required = {TRANSITION, APPLICATION, ISLE_OF_MAN}
    require(feeds.keys() == required, "A complete search for the transitional instrument and both separate amendments is required")
    rows = {item: changes(sources, f, item) for item, f in feeds.items()}
    expected = {("art. 2(1)(d)", ISLE_OF_MAN, "art. 2", start, "words inserted"),
                ("art. 3(2)", APPLICATION, "art. 2", edits["application_extension_in_force"], "words substituted")}
    expected.update((f"art. {n}", AMENDMENT, f"art. 3({p})", edits["appointment_amendment_day"], "words substituted")
                    for n, p in ((3, "a"), (5, "a"), (5, "b"), (6, "a"), (6, "b"), (7, "a")))
    expected.update((f"art. {n}", TRANSITION, "art. 1", start, "coming into force") for n in range(1, 8))
    recorded = {(r["affected_label"], r["affecting_act"], r["affecting_label"], stage["day"], r["type"])
                for r in rows[TRANSITION] for stage in r["stages"]}
    require(len(rows[TRANSITION]) == len(expected) and recorded == expected, "The transitional order's effects changed")
    require(all(r["type"] == "coming into force" and r["affecting_act"] == item
                for item in (APPLICATION, ISLE_OF_MAN) for r in rows[item]), "The original amendments have later changes")
    return rows


def evidence(capture):
    require(capture["audit_day"] == str(AS_OF), "The continuation licence audit has a different cutoff")
    sources = OfficialSources(CACHE / "official", offline=True)
    text = capture["text"]
    original = dated_words(sources, TRANSITION, "made", text)
    first_revision = dated_words(sources, TRANSITION, "2014-11-01", text)
    current = dated_words(sources, TRANSITION, str(AS_OF), text)
    keys = RULES.keys() | OCTOBER_RULES | SEPTEMBER_RULES
    former = checked(original, TRANSITION, dict.fromkeys(sorted(keys), ()))
    wording = checked(current, TRANSITION, {p: RULES.get(p, ()) for p in sorted(keys)})
    require(wording == checked(first_revision, TRANSITION, dict.fromkeys(sorted(keys), ())),
            "The transitional wording differs between the two dated editions")
    amendments = authority_edits(sources, text)
    old_application, new_application = printed_date(amendments[APPLICATION]["article/2"])
    extension_date, = printed_date(amendments[APPLICATION]["article/1"])
    original_cutoff, = printed_date(former["article/3/2"])
    cutoff, = printed_date(wording["article/3/2"])
    start, = printed_date(former["article/1"])
    original_determination, = printed_date(former["article/3/1"])
    determination, = printed_date(wording["article/3/1"])
    annual_fee, = printed_date(wording["article/5/6"])
    require(old_application == original_cutoff and new_application == cutoff == extension_date
            and original_cutoff < original_determination < cutoff < determination, "The application amendment dates differ")
    require(printed_date(amendments[ISLE_OF_MAN]["article/1"]) == (start,), "Isle of Man addition has a different start")
    shifted = {p: former[p].replace("1st October", "1st November") for p in OCTOBER_RULES}
    shifted.update({p: former[p].replace("30th September", "31st October") for p in SEPTEMBER_RULES})
    shifted["article/3/2"] = former["article/3/2"].replace("16th September 2014", "23rd October 2014")
    shifted["article/2/1/d"] = former["article/2/1/d"].replace("Gibraltar,", "Gibraltar, the Isle of Man,")
    require({**former, **shifted} == wording, "The amendments do not reproduce the dated wording")
    authority = sources.document(AMENDMENT, "made")
    amendment_made, = [node.get("Date") for node in authority.root.iter(META + "Made")]
    dates = {"transition_start": start, "original_application_cutoff": original_cutoff, "extension": cutoff,
             "determination_cutoff": determination, "original_determination_cutoff": original_determination,
             "first_annual_cutoff": annual_fee, "application_extension_in_force": extension_date,
             "appointment_amendment_day": amendment_made}
    defect = signed_wording(capture["print"], wording["article/2/1/c"])
    return {"audit_day": str(AS_OF), "dates": dates, "wording": wording, "amendments": amendments,
            "effects": check_recorded_changes(sources, capture["changes"], dates, start),
            "printed_defect": defect, "official_hashes": sources.used, "model_sha256": digest(MODEL),
            "printed_source": capture["print"]}


def proof_source(result):
    dates = result["dates"]
    text = json.dumps(result["printed_defect"]["text"], ensure_ascii=False)
    return f"""import UKLaw.Legislation.GamblingContinuationLicences

open UKLaw Std.Time UKLaw.Legislation.GamblingContinuationLicences

example : transitionOrderStart = {day_term(dates['transition_start'])} ∧
    originalApplicationCutoff = {day_term(dates['original_application_cutoff'])} ∧
    extendedApplicationCutoff = {day_term(dates['extension'])} ∧
    determinationCutoff = {day_term(dates['determination_cutoff'])} ∧
    firstRecurringFeeCutoff = {day_term(dates['first_annual_cutoff'])} := by decide +kernel

private def timely : ApplicationEvidence :=
  ⟨.established, some extendedApplicationCutoff, .established, .established, .established, .ruledOut⟩

example : continuationLicenceRequired timely = .established ∧
    continuationLicenceRequired {{ timely with appliedOn := some (extendedApplicationCutoff.addDays 1) }} = .ruledOut ∧
    continuationLicenceRequired {{ timely with finallyDeterminedByAppointmentCutoff := .established }} = .ruledOut ∧
    continuationLicenceRequired {{ timely with qualifyingProviderRelationship := .unverified }} = .unverified ∧
    isRelevantState .isleOfMan = true := by decide +kernel

example : annualFeeMustBePaidBefore .afterNewLicenceUnderArticle5 2026 .established =
      .established (PlainDate.ofYearMonthDayClip 2026 11 1) ∧
    annualFeeMustBePaidBefore .afterRefusalOfVariationUnderArticle6 2026 .established =
      .established (PlainDate.ofYearMonthDayClip 2026 11 1) ∧
    annualFeeMustBePaidBefore .variationWithoutContinuationLicenceUnderArticle7 2026 .established =
      .needsEvidence .anniversaryDate := by decide +kernel

private def existingLicenceWording : String := {text}

theorem existingLicenceDefinitionHasAnExtraClosingQuote :
    existingLicenceWording.toList.count '“' = 1 ∧ existingLicenceWording.toList.count '”' = 2 := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(json.loads(args.capture.read_bytes()))
    args.output.mkdir(exist_ok=True, parents=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.GamblingContinuationLicences"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The continuation licence replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Verified the continuation licence amendment chain, recurring fee date and signed punctuation defect.")


if __name__ == "__main__":
    main()
