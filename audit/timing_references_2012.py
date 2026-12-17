"""Resolve specific cross-Act references without turning them into whole-Act starts."""

import subprocess

from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, effect_evidence
from .primary_lifecycle import read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import LEG

MODEL = "UKLaw.Legislation.TimingReferences2012"


def notes(doc, phrase):
    return [t for n in doc.root.iter(LEG + "Commentary") if phrase in (t := plain(" ".join(n.itertext())))]


def external(sources):
    controls = {}
    days = {}

    def order(item, parent, power, empty=True):
        doc = sources.document(item, "made")
        preamble, acts = enabling_sources(doc)
        require(parent in acts and power in preamble, f"Unexpected enabling power at {item}")
        control = feed_for(sources, item)
        require(control["complete"] and (not empty or control["unique_entries"] == 0),
                f"Check later order changes at {item}")
        controls[item] = control
        return source_words(doc, item)

    for edition in ("enacted", str(AS_OF)):
        limitation = source_words(sources.document("ukpga/1980/58", edition), "ukpga/1980/58")
        require("section/38/1" in limitation and limitation["section/41/2"] ==
                ("This Act, except section 35, shall come into force on 1st May 1981.",), "Check the limitation date")
    days["limitation"], = printed_date(limitation["section/41/2"][0])

    pensions = "nia/2008/13"
    original = sources.document(pensions, "enacted")
    text = source_words(original, pensions)
    require("section/78" in text and "any other provision of this Act so far as it confers any power" in
            text["section/118/2/j"][0] and "by order by the Department" in text["section/118/1"][0],
            "Recheck the earlier pensions power")
    days["pensions_assent"] = read_assent(original)["day"]
    appointment = order("nisr/2010/50", pensions, "118(1)")["article/2/2"][0]
    require("Section 78" in appointment and "in so far as it is not already in operation" in appointment,
            "Check the pensions remainder")
    days["pensions_remainder"], = printed_date(appointment)
    pension_note, = notes(sources.document(pensions, str(AS_OF)), "S. 78 wholly in operation at 5.7.2010")
    require("Royal Assent" in pension_note and "2010/50" in pension_note, "Check the section 78 annotation")

    power = "ukpga/2009/10"
    finance = sources.document(power, str(AS_OF))
    text = source_words(finance, power)
    require("Sections 101 to 103" in text["section/104/3"][0]
            and "generally or only for specified purposes" in text["section/104/4/a"][0]
            and "different days for different provisions" in text["section/104/4/b"][0],
            "Review the Treasury's appointment power")
    general = order("uksi/2011/2401", power, "104(3)")
    specific = order("uksi/2013/67", power, "104(3)")
    general_text = general["article/2/1"][0]
    specific_text = specific["article/2"][0]
    require("section 103 of the Finance Act 2009 comes into force generally" in general_text
            and "Income Tax Self Assessment" in general["article/2/2"][0]
            and "sections 101 and 102 of the Finance Act 2009" in specific_text
            and "103" not in specific_text and "for the purposes of machine games duty" in specific_text,
            "Review the two different scopes")
    days["interest_rate"], = printed_date(general_text)
    days["machine_games"], = printed_date(specific_text)
    duty = "ukpga/2012/14"
    trigger, = source_words(sources.document(duty, "enacted"), duty)["schedule/24/paragraph/28/1"]
    require("if an order is made under section 104(3)" in trigger and "sections 101 to 103" in trigger
            and source_words(sources.document(duty, str(AS_OF)), duty)["schedule/24/paragraph/28/1"] == (trigger,),
            "Review the conditional wording")

    protection = "ukpga/2012/9"
    original_order = order("uksi/2013/1814", protection, "120(1)")
    require(original_order["article/2/a"] == ("sections 1 to 12;",), "Check the section 1 appointment")
    days["commencement_day"], = printed_date(original_order["article/2"][0])
    protection_note, = notes(sources.document(protection, str(AS_OF)), "S. 1 in force at 31.10.2013 by S.I. 2013/1814")
    require("2013/1813" in protection_note, "Check the saving")
    saving = "uksi/2013/1813"
    changes = feed_for(sources, saving)
    require(changes["complete"] and changes["unique_entries"] == 20
            and source_words(sources.document(saving, "made"), saving)["article/2/a"] == ("sections 1 to 12;",),
            "Check the saving and later changes")
    controls[saving] = changes
    return {"days": days, "orders": controls, "pension_annotation": pension_note,
            "definition_annotation": protection_note, "saving_application": "reserved",
            "tax_condition": {"words": trigger, "general": general_text, "specific": specific_text,
                              "legally_satisfied": None}}


def church(sources):
    parent, item = "ukcm/2012/1", "ukci/2013/1"
    instrument = sources.document(item, "made")
    preamble, _ = enabling_sources(instrument)
    words, = source_words(instrument, item)["section/2"]
    require("The Archbishops of Canterbury and York" in preamble and "section 3(2)" in preamble and
            "section 1 of the Church of England Marriage (Amendment) Measure 2012" in words, "Different Church appointment")
    day, = printed_date(words)
    row, = effect_evidence(sources, feed_for(sources, parent))
    stage, = row["stages"]
    require((row["affected_label"], row["affecting_act"], row["affecting_label"], stage["day"]) ==
            ("s. 1", item, "art. 2", day), "Review the appointed day for the Marriage Measure")
    require(row["attributes"]["AffectedExtent"] == "E" and stage["qualification"] == "whole"
            and not stage["additional_scope"], "Check the reported scope of the Marriage Measure")
    return {"item": item, "day": day, "published_day": stage["day"], "power": preamble, "words": words, "effect": row["attributes"]["URI"],
            "later_changes_verified": False, "search": "/changes/affected/ukci/2013/1/data.feed",
            "observed_search_response": "HTTP 404", "search_replayed": False}


def check(evidence, work):
    from .bulk_inputs import digest

    dates = {key: day_term(v) for key, v in evidence["days"].items()}
    output = work / "CrossReferences.lean"
    source = f"""import {MODEL}
import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Legislation.TimingReferences2012 UKLaw.Interpretation.PrimaryCommencement

open UKLaw.Interpretation.ProvisionAssessment

private def clause := "ukci/2013/1/section/2"
private def authority : StartAuthority :=
  ⟨clause, {day_term(evidence['church']['day'])}, ⟨["ukcm/2012/1/section/1"], []⟩, none, .whole⟩
private def record (path : String) : RecordedStart :=
  ⟨some path, some clause, some {day_term(evidence['church']['published_day'])}, some [.england], .whole⟩

example : reconcileStart (record "ukcm/2012/1/section/1") [authority] = .wholeStartAgrees ∧
    reconcileStart (record "ukcm/2012/1/section/2") [authority] = .scopeUnresolved := by decide +kernel

example : generalRate.day = {dates['interest_rate']} ∧ dutySpecific.day = {dates['machine_games']} ∧
    generalRate.sections = [103] ∧ dutySpecific.sections = [101, 102] := by decide +kernel

example : pensionsDay .established = some {dates['pensions_assent']} ∧
    pensionsDay .ruledOut = some {dates['pensions_remainder']} ∧
    pensionsDay .unverified = none := by decide +kernel
"""
    output.write_text(source)
    subprocess.run(["lake", "build", MODEL], check=True)
    subprocess.run(["lake", "env", "lean", str(output)], check=True)
    return {"file": output.name, "sha256": digest(output), "checks": 3}
