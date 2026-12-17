"""Check the 2014 remote gambling rules and the amended commencement dates."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

from .bulk_inputs import digest
from .clml import plain
from .collect_effects import collect_feed
from .commencement_catalogue import enabling_sources
from .instrument_dates import calendar_day
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources

ACT = "ukpga/2014/17"
GAMBLING = "ukpga/2005/19"
FIRST = "uksi/2014/2444"
AMENDMENT = "uksi/2014/2646"
SECOND = "uksi/2017/20"
OUTPUT = Path("results/2026-12-11/primary-2014/remote-gambling")
MODEL = Path("UKLaw/Legislation/RemoteGambling2014.lean")
PASSAGES = {
    "section/1/1": ("In section 33 of the Gambling Act 2005", "after subsection (3) insert"),
    "section/1/2": ("In section 36 of that Act", "for subsection (3) substitute"),
    "section/1/3": ("section 26B of the Betting and Gaming Duties Act 1981", "omit paragraph (a)"),
    "section/1/4": ("make provision about the making, consideration and determination of advance applications",),
    "section/1/5": ("for the variation of, a remote operating licence", "in anticipation of the coming into force"),
    "section/2/1": ("bookmakers by whom the levy", "required to hold a remote operating licence"),
    "section/2/3": ("No regulations may be made", "approved by a resolution of each House of Parliament"),
    "section/3/1": ("Section 331 of the Gambling Act 2005", "is repealed"),
    "section/3/2": ("In consequence of the provision made by subsection (1)",),
    "section/4/1": ("Section 333 of the Gambling Act 2005",),
    "section/4/3": ("For subsection (9)(b) substitute",),
    "section/5/1": ("A person who advertises unlicensed remote gambling commits an offence.",),
    "section/5/2/a": ("wholly or partly in Northern Ireland",),
    "section/5/2/b": ("otherwise than by way of remote communication",),
    "section/5/3": ("applies to advertising by way of remote communication only if",),
    "section/5/3/a": ("providing information by whatever means", "intended to come to the attention of", "Northern Ireland"),
    "section/5/3/b": ("sending a communication intended to come to the attention", "Northern Ireland"),
    "section/5/3/c": ("making data available with a view to its being accessed", "Northern Ireland"),
    "section/5/3/d": ("making data available in circumstances such that it is likely to be accessed", "Northern Ireland"),
    "section/5/4": ("liable on summary conviction",),
    "section/5/4/a": ("imprisonment for a term not exceeding 6 months",),
    "section/5/4/b": ("a fine not exceeding level 5 on the standard scale",),
    "section/5/4/c": ("both.",),
    "section/5/5": ("not provided in reliance on a licence issued under Part 5", "does not include a lottery"),
    "section/5/6": ("have the same meanings in this section as in that Act",),
    "section/6/1": ("Section 3(1) and this section extend to England and Wales, Scotland and Northern Ireland.",),
    "section/6/2": ("Section 5 extends to Northern Ireland only.",),
    "section/6/3": ("The other provisions of this Act extend to England and Wales and Scotland only.",),
    "section/6/4": ("Section 1(4) to (7) and this section come into force on the day on which this Act is passed.",),
    "section/6/5": ("such day as the Secretary of State may by order made by statutory instrument appoint",),
    "section/6/6": ("consequential, transitory, transitional or saving provision",),
}
PROVISIONS = {
    "licensingAmendments": "section 1(1) to (3)", "advanceApplications": "section 1(4) to (7)",
    "levyRegulationPower": "section 2", "repealForeignAdvertising": "section 3(1)",
    "consequentialAdvertisingEdits": "section 3(2)", "greatBritainRemoteAdvertising": "section 4",
    "northernIrelandAdvertising": "section 5", "finalProvisions": "section 6",
}


def changes(sources, feed, item):
    require(feed["complete"] and feed["path"] == f"/changes/affected/{item}/data.feed",
            f"Expected a complete changes feed for {item}")
    size = int(parse_qs(urlsplit(feed["pages"][0]["url"]).query)["results-count"][0])
    checked_feed = collect_feed(sources, feed["path"], size,
                                atom_and_effect_identity=feed.get("entry_identity") == "atom_id_and_official_effect_uri")
    require(checked_feed == feed, f"The official changes feed differs at {item}")
    rows = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    require(all(row["affected_act"] == item for row in rows), f"Changed instrument identity for {item}")
    return rows


def order_readings(sources, capture):
    first, amendment, second = [sources.document(item, "made") for item in (FIRST, AMENDMENT, SECOND)]
    for item, doc in ((FIRST, first), (AMENDMENT, amendment), (SECOND, second)):
        require(reference(doc) == capture["text"][item] and ACT in enabling_sources(doc)[1],
                f"Different identity or enabling Act at {item}")
    appointments = checked(first, FIRST, {
        "article/1/2": ("Section C of Annex I", "Directive 2004/39/EC"),
        "article/2": ("is the day appointed for the coming into force",),
        "article/2/a": ("section 1(1) to (3)", "except in relation to remote gambling"),
        "article/2/a/i": ("which is or relates to a MiFID financial instrument",),
        "article/2/a/ii": ("which relates to a factor to which a MiFID financial instrument relates",),
        "article/2/b": ("section 3 (repeal of the offence",),
        "article/2/c": ("section 4 (advertising of gambling",),
        "article/2/d": ("section 5 (offence of advertising", "Northern Ireland"),
    })
    changes_to_first = checked(amendment, AMENDMENT, {
        "article/2": ("In article 2 of the Gambling (Licensing and Advertising) Act 2014 (Commencement No.1) Order 2014",),
        "article/3": ("Wherever it appears in articles 3, 5, 6 and 7", "(Transitional Provisions) Order 2014"),
        "article/3/a": ("for “1st October” substitute “1st November”",),
        "article/3/b": ("for “30th September” substitute “31st October”",),
    })
    dates = re.search(r"for “(?P<old>[^”]+)” substitute “(?P<new>[^”]+)”\.$", changes_to_first["article/2"])
    require(dates is not None, "Missing the express replacement of the first appointment date")
    former, = printed_date(appointments["article/2"])
    require(calendar_day(f'{dates["old"]} {former[:4]}') == former, "The amendment identifies a different date")
    revised = calendar_day(f'{dates["new"]} {former[:4]}')
    amendment_day, = [node.get("Date") for node in amendment.root.iter(META + "Made")]
    require(amendment_day < former < revised <= str(AS_OF), "The appointment change requires a different sequence")
    latter = checked(second, SECOND, {"article/2": ("coming into force of section 2 of the Gambling",)})
    levy, = printed_date(latter["article/2"])
    return {"first": appointments, "amendment": changes_to_first, "second": latter,
            "first_printed": former, "amendment_made": amendment_day, "first_revised": revised, "levy": levy}


def original_gb_edits(original):
    blocks = [plain(" ".join(node.itertext())) for node in original.root.iter(LEG + "BlockAmendment")]
    require(len(blocks) == 3 and "Section 36(3A) limits the application of this section" in blocks[0]
            and all(piece in blocks[1] for piece in (
                "at least one piece of remote gambling equipment used", "no such equipment is situated in Great Britain",
                "the facilities are used there", "knows or should know", "being used, or are likely to be used"))
            and all(piece in blocks[2] for piece in (
                "equipment to be used", "or will be situated in Great Britain", "or will be capable of being used there")),
            "The territorial amendments inserted into the 2005 Act require review")
    return blocks


def dated_gb_clauses(sources, capture):
    clauses = {
        36: {"section/36/3/a": ("remote gambling equipment used", "situated in Great Britain"),
             "section/36/3/b": ("no such equipment is situated in Great Britain but the facilities are used there",),
             "section/36/3A": ("knows or should know", "being used, or are likely to be used, in Great Britain")},
        333: {"section/333/9/b/i": ("equipment to be used", "is or will be situated in Great Britain"),
              "section/333/9/b/ii": ("no such equipment is or will be situated in Great Britain", "capable of being used there")},
    }
    result = {}
    for section, checks in clauses.items():
        item = f"{GAMBLING}/section/{section}"
        dated = sources.document(item, str(AS_OF))
        require(reference(dated) == capture["text"][item], f"The dated 2005 Act edition differs at {item}")
        result.update(checked(dated, GAMBLING, checks))
    return result


def evidence(capture):
    require(capture["audit_day"] == str(AS_OF), "The remote gambling snapshot has a different date")
    sources = OfficialSources(CACHE / "official", offline=True)
    original = sources.document(ACT, "enacted")
    revised = sources.document(ACT, str(AS_OF))
    require(reference(original) == capture["text"]["original"] and reference(revised) == capture["text"][ACT],
            "The source versions of the Gambling Act differ")
    original_text = checked(original, ACT, PASSAGES)
    require(original_text == checked(revised, ACT, PASSAGES), "The 2014 Act's reviewed clauses changed by the audit day")
    orders = order_readings(sources, capture)
    feed_rows = {item: changes(sources, feed, item) for item, feed in capture["changes"].items()}
    require(set(feed_rows) == {ACT, FIRST, AMENDMENT, SECOND}, "Changes feeds are needed for the Act and the three orders")
    act_rows = feed_rows[ACT]
    starts = {r["affected_label"]: (r["affecting_act"], r["affecting_label"],
                                    [(s["day"], s["qualification"]) for s in r["stages"]])
              for r in act_rows if r["type"] == "coming into force"}
    require(len(act_rows) == 6 and starts == {
        "s. 1(1)-(3)": (FIRST, "art. 2(a)", [(orders["first_revised"], "qualified")]),
        **{f"s. {n}": (FIRST, f"art. 2({letter})", [(orders["first_revised"], "whole")])
           for n, letter in ((3, "b"), (4, "c"), (5, "d"))},
        "s. 2": (SECOND, "art. 2", [(orders["levy"], "whole")]),
    }, "The publisher's Act commencement records require review")
    change, = (r for r in act_rows if r["type"] == "amendment to earlier commencing SI 2014/2444 art. 2")
    require(change["affecting_act"] == AMENDMENT and change["affecting_label"] == "art. 2",
            "The Act's amendment record points to a different authority")
    edited, = (r for r in feed_rows[FIRST] if r["type"] != "coming into force" or r["affecting_act"] != FIRST)
    require(edited["affecting_act"] == AMENDMENT and edited["affecting_label"] == "art. 2"
            and [s["day"] for s in edited["stages"]] == [orders["amendment_made"]]
            and all(r["type"] == "coming into force" and r["affecting_act"] == order
                    for order in (AMENDMENT, SECOND) for r in feed_rows[order]), "Later changes to the orders require review")
    assent = read_assent(original)["day"]
    require(assent < orders["amendment_made"] < orders["first_revised"], "The direct and appointed stages are out of sequence")
    extent = {name: {"citation": citation, "territories": (
        ["northernIreland"] if name == "northernIrelandAdvertising" else
        ["england", "wales", "scotland", "northernIreland"] if name in {"repealForeignAdvertising", "finalProvisions"}
        else ["england", "wales", "scotland"])} for name, citation in PROVISIONS.items()}
    return {"audit_day": str(AS_OF), "assent": assent, "act_clauses": original_text,
            "territorial_extent": extent, "gb_enacted_amendments": original_gb_edits(original),
            "gb_wording_on_audit_day": dated_gb_clauses(sources, capture),
            "orders": orders, "effects": feed_rows, "official_hashes": sources.used,
            "model_sha256": digest(MODEL), "appointment_amendment_model_sha256":
            digest(Path("UKLaw/Interpretation/AppointmentAmendment.lean"))}


def proof_source(result):
    orders = result["orders"]
    dates = (("royalAssent", result["assent"]), ("firstPrintedAppointment", orders["first_printed"]),
             ("appointmentAmended", orders["amendment_made"]), ("revisedAppointment", orders["first_revised"]),
             ("levyAppointment", orders["levy"]))
    facts = " ∧\n    ".join(f"{name} = {day_term(day)}" for name, day in dates)
    scopes = ",\n  ".join(f"(.{name}, [{', '.join('.' + t for t in entry['territories'])}])"
                            for name, entry in result["territorial_extent"].items())
    return f"""import UKLaw.Legislation.RemoteGambling2014

open Std.Time UKLaw UKLaw.Legislation.RemoteGambling2014
open UKLaw.Interpretation.AppointedCommencement (Territory)

example : {facts} := by decide +kernel

def sourceExtent : List (Provision × List Territory) := [
  {scopes}
]

example : sourceExtent.all (fun (p, listed) =>
    ([.england, .wales, .scotland, .northernIreland] : List Territory).all (fun t => extent p t == listed.contains t)) =
    true := by decide +kernel

private def ordinary : FinancialInstrumentEvidence := ⟨.ruledOut, .ruledOut⟩
private def financial : FinancialInstrumentEvidence := ⟨.ruledOut, .established⟩
private def unlicensed : AdvertisingFacts :=
  ⟨.established, .established, .ruledOut, .ruledOut, .remote ⟨.ruledOut, .ruledOut, .ruledOut, .established⟩⟩

example : appointedDay .advanceApplications .england ordinary = .established royalAssent ∧
    appointedDay .levyRegulationPower .wales ordinary = .established levyAppointment ∧
    appointedDay .licensingAmendments .scotland ordinary = .established revisedAppointment ∧
    appointedDay .licensingAmendments .scotland financial = .needsEvidence .appointment ∧
    appointedDay .northernIrelandAdvertising .scotland ordinary = .outsideRule ∧
    appointedDay .northernIrelandAdvertising .northernIreland ordinary = .established revisedAppointment := by decide +kernel

example : northernIrelandOffence firstPrintedAppointment unlicensed = .ruledOut ∧
    northernIrelandOffence revisedAppointment unlicensed = .established ∧
    northernIrelandOffence revisedAppointment
      {{ unlicensed with facilitiesProvidedInRelianceOnPart5Licence := .unverified }} = .unverified ∧
    northernIrelandOffence revisedAppointment {{ unlicensed with channel := .otherThanRemote .ruledOut }} = .ruledOut ∧
    section5SummaryPenalty = ⟨6, 5, true⟩ := by decide +kernel

example : remoteFacilitiesTerritorialGate .ruledOut .established .ruledOut = .ruledOut ∧
    remoteFacilitiesTerritorialGate .ruledOut .established .established = .established ∧
    remoteFacilitiesTerritorialGate .established .ruledOut .ruledOut = .established ∧
    remoteAdvertisingConnection .ruledOut .established = .established := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(json.loads(args.capture.read_bytes()))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.RemoteGambling2014"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The remote gambling replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Checked the amended gambling commencement, territorial extent, and Northern Ireland offence.")


if __name__ == "__main__":
    main()
