"""Check the enacted local penalty provisions and distinguish print from XML spacing."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from xml.etree import ElementTree

from .bulk_inputs import digest
from .clml import plain
from .local_act_prints import download_pdf
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .recovered_appointments import require
from .sources import CACHE, LEG, META, TNA, OfficialSources

ROOT = Path("results/2026-12-11/primary-2013")
OUTPUT = ROOT / "local-penalties"
MODEL = Path("UKLaw/Legislation/LocalPenalties2013.lean")
WORK = CACHE / "local-penalties-2013"
ACTS = {
    "ukla/2013/1": ("canterbury", 5, 12, 13),
    "ukla/2013/2": ("leeds", 5, 12, None),
    "ukla/2013/3": ("nottingham", 6, 13, None),
    "ukla/2013/4": ("reading", 7, 14, 15),
}
PRINTS = {"ukla/2013/1": (12, 8), "ukla/2013/4": (13, 9)}


def passages(item, title):
    city, offer, training, support = ACTS[item]
    notice, levels, reserve = offer + 1, offer + 2, offer + 3
    area = "borough" if city == "reading" else "city"
    tests = {
        "1": (f"This Act may be cited as the {title}.",),
        "2": ("authorised by the council in writing in compliance with section " + str(training),
              "under paragraph 10 of Schedule 4 to the 1982 Act", "aiding, abetting, counselling or procuring",
              "committed on or after the day on which this Act came into force"),
        "3": ("so long as any resolution by the council under section 3 of the 1982 Act remains in force",),
        f"{offer}/1": ("authorised officer", "finds a person who he has reason to believe has on that occasion",
                       f"in the {area}", "a relevant offence", "may give that person a notice",
                       "by payment of a fixed penalty"),
        f"{offer}/2": (f"Section {notice} shall apply",),
        f"{offer}/3": ("may not exercise", f"section {notice} shall have no effect until",
                       f"section {levels} have come into force for the first time in accordance with section {reserve}"),
        f"{notice}/1": (f"given under section {offer}", "in respect of a relevant offence"),
        f"{notice}/2": ("given a fixed penalty notice in respect of a relevant offence",),
        f"{notice}/2/a": ("no proceedings shall be instituted", "expiration of 14 days following the date"),
        f"{notice}/2/b": ("shall not be convicted", "pays the fixed penalty before the expiration"),
        f"{notice}/3": ("particulars of the circumstances", "reasonable information"),
        f"{notice}/3/a": ("the period during which", "proceedings will not be taken"),
        f"{notice}/3/b": ("the amount of the fixed penalty",),
        f"{notice}/3/c": ("the name of the person", "address at which"),
        f"{notice}/4": ("pre-paying and posting", "a letter containing the amount"),
        f"{notice}/5": ("would be delivered in the ordinary course of post",),
        f"{notice}/6/a": ("the council shall prescribe",),
        f"{notice}/6/b": ("substantially the same form", "section 88(5)"),
        f"{notice}/7": ("shall be paid to the council",),
        f"{levels}/1": ("duty of the council to set the levels", f"under section {notice}"),
        f"{levels}/4": (f"may only come into force in accordance with section {reserve}",),
        f"{levels}/5": (f"local newspaper circulating in the {area}", "publish the levels"),
        f"{reserve}/1": (f"under section {levels}(1)", "shall notify the Secretary of State"),
        f"{reserve}/2": ("shall not come into force until after the expiration",),
        f"{reserve}/2/a": ("one month beginning with the day on which the notification is given",),
        f"{reserve}/2/b": ("shorter period as the Secretary of State may allow",),
        f"{reserve}/3": ("before the expiration", "notice to the council", "are or may be excessive",
                         "to which he objects shall not come into force unless and until the objection has been withdrawn"),
        f"{reserve}/4": ("before the levels", "are excessive", "may make regulations"),
        f"{reserve}/5": ("must be no higher than those notified",),
        f"{reserve}/6": ("must not set any further", "12 months beginning with the day"),
        f"{reserve}/7/b": ("statutory instrument subject to annulment",),
        str(training) + ("/1" if support else ""): ("shall not authorise", "satisfied", "adequate training"),
    }
    if support:
        tests[f"{support}/1"] = ("designation applies paragraph 1 of Schedule 4", f"under section {offer}(1)",
                                 "within the area of the council")
        tests[f"{support}/2"] = ("Arelevant offence (within the meaning of this Act)",)
        tests[f"{support}/3"] = ("Police Reform Act 2002", "designation under section 38")
    if city == "reading":
        tests.update({
            "6/1/a": ("under the management and control of the council",),
            "6/1/b": ("a street",),
            "6/2": ("in a place designated", "importunes any person by touting"),
            "6/3": ("newspaper circulating in the borough", "by posting it", "objections", "not less than 28 days"),
            "6/4": ("After taking into consideration any objections", "by resolution", "places specified in the notice"),
            "6/5": ("notice given in the same manner", "not less than 28 days after the day"),
            "6/6": ("owner or occupier", "consent", "highway", "land fronting that part"),
            "9/3/b": ("offences under section 6",),
        })
    return {"section/" + key: fragments for key, fragments in tests.items()}


def scheme(item, words):
    city, offer, training, support = ACTS[item]
    power = words[f"section/{offer}/1"]
    for role in ("constable", "community support officer"):
        require((role in power) == bool(support), "Issuer list changed")
    if not support:
        require("an authorised officer finds" in power, "Unknown issuer")
    touting = "or an offence under section 6" in power
    require(touting == (city == "reading") and "offence under section 6" not in words["section/2"]
            and all("offence under section 6" not in words[f"section/{offer+1}/{n}"] for n in (1, 2)),
            "Check the distinction between offering and notice effects")
    days, = re.findall(r"expiration of (\d+) days following", words[f"section/{offer+1}/2/a"])
    months, = re.findall(r"period of (\d+) months beginning", words[f"section/{offer+3}/6"])
    return {"council": city, "sections": [offer, offer+1, offer+2, offer+3, training, support],
            "touting_offer": touting, "following_days": int(days), "further_setting_months": int(months)}


def spacing(glyphs):
    words = [x for x in ElementTree.fromstring(glyphs).iter() if x.tag.endswith("}word") or x.tag == "word"]
    offset, = (i for i in range(len(words) - 5)
               if [w.text for w in words[i:i+6]] == ["A", "relevant", "offence", "(within", "the", "meaning"])
    first, second, third = words[offset:offset+3]
    gap = round(float(second.get("xMin")) - float(first.get("xMax")), 3)
    next_gap = round(float(third.get("xMin")) - float(second.get("xMax")), 3)
    require(first.get("yMin") == second.get("yMin") == third.get("yMin")
            and 0 < next_gap * 0.8 <= gap <= next_gap * 1.2, "Check print spacing visually")
    return [gap, next_gap]


def print_discrepancy(item, capture, download):
    section = ACTS[item][-1]
    pdf_page, printed = PRINTS[item]
    filename = f"ukla_2013000{item[-1]}_en.pdf"
    url = f"{TNA}/{item}/pdfs/{filename}"
    require(any(value.replace("http://", "https://") == url
                for x in capture.root.iter() for value in x.attrib.values()), "Print is absent from the source")
    text = capture.root.find(f".//*[@id='section-{section}-2']/{LEG}P2para/{LEG}Text")
    require(text is not None and text.text.startswith("Arelevant offence ("), "Check raw XML node")
    path = WORK / filename
    if download and not path.is_file():
        download_pdf(url, path, OfficialSources(CACHE / "official"))
    command = ["pdftotext", "-f", str(pdf_page), "-l", str(pdf_page)]
    layout = plain(subprocess.check_output([*command, "-layout", str(path), "-"], text=True))
    require(f"{section} Powers of community support officers" in layout
            and "(2) A relevant offence (within the meaning of this Act)" in layout
            and ACTS[item][0].title() in layout and str(printed) in layout[:60].split(),
            "Print identity or wording changed")
    widths = spacing(subprocess.check_output([*command, "-bbox-layout", str(path), "-"]))
    return {"url": url, "sha256": digest(path), "clause": f"section/{section}/2",
            "pdf_page": pdf_page, "printed_page": printed, "xml": "Arelevant offence", "print": "A relevant offence",
            "adjacent_word_gaps_pt": widths, "classification": "xml_spacing_only"}


def evidence(download=False):
    manifest = json.loads((ROOT / "primary-sources.json").read_bytes())
    require(manifest["year"] == 2013 and set(ACTS) <= manifest["acts"].keys(), "Local Acts missing")
    sources = OfficialSources(CACHE / "official", offline=True)
    records, prints = {}, {}
    for item in ACTS:
        entry = manifest["acts"][item]
        doc = sources.document(item, "enacted")
        require(reference(doc) == entry["original"], "Enacted source differs from the primary manifest")
        require(sources.read(entry["source"]).digest == entry["catalogue_page_sha256"], "Catalogue differs")
        words = checked(doc, item, passages(item, entry["title"]))
        records[item] = {"title": entry["title"], **reference(doc), "words": words, "scheme": scheme(item, words),
                         "assent": doc.root.find(f".//{META}EnactmentDate").get("Date")}
        if item in PRINTS:
            prints[item] = print_discrepancy(item, doc, download)
    return {"scope": "enacted_only", "acts": records, "print_checks": prints,
            "model_sha256": digest(MODEL), "reader_sha256": digest(Path(__file__))}


def proof(result):
    tests = ["""import UKLaw.Legislation.LocalPenalties2013

open UKLaw Std.Time UKLaw.Legislation.LocalPenalties2013

-- Hypothetical dates and local facts. No assertion of actual council implementation.
private def day : PlainDate := ⟨2024, 3, 1, by decide +kernel⟩
private def officer : Issuer := .councilOfficer .established .established
private def occasion : Occasion :=
  ⟨day, day, .paragraph10, officer, .established, .established, .established, .established⟩
private def notice : Notice :=
  ⟨.established, .established, .established, .established, .established, .established⟩
private def publicOfficer : Issuer := .communitySupport .established .established
private def touting : Occasion := {occasion with allegation := .readingTouting}
"""]
    for item, act in result["acts"].items():
        rules = act["scheme"]
        c = "." + rules["council"]
        sections = rules["sections"]
        support = f"some {sections[-1]}" if sections[-1] else "none"
        expected = ".established" if sections[-1] else ".ruledOut"
        extra = ".established" if rules["touting_offer"] else ".ruledOut"
        values = ", ".join(map(str, sections[:-1]))
        days = rules["following_days"]
        months = rules["further_setting_months"]
        tests.append(f"""-- {item}, enacted, {act['title']}
example : sections {c} = ⟨{values}, {support}⟩ ∧
    issuerPower {c} .constable = {expected} ∧ issuerPower {c} publicOfficer = {expected} ∧
    issuerPower {c} (.communitySupport .established .ruledOut) = .ruledOut ∧
    issuerPower {c} (.councilOfficer .established .unverified) = .unverified ∧
    mayOffer {c} occasion = .established ∧ mayOffer {c} touting = {extra} ∧
    protections {c} occasion notice .established = .established := by decide +kernel

example : proceedingsBarred .established day (day.addDays {days}) = .established ∧
    proceedingsBarred .established day (day.addDays {days+1}) = .ruledOut ∧
    convictionBarred .established day (.letter (day.addDays {days}) .established) = .established ∧
    convictionBarred .established day (.letter (day.addDays {days+1}) .established) = .ruledOut ∧
    furtherSettingBarred day ((afterMonths day {months}).addDays (-1)) = .established ∧
    furtherSettingBarred day (afterMonths day {months}) = .ruledOut := by decide +kernel
""")
    tests.append("""private def january : PlainDate := ⟨2024, 1, 31, by decide +kernel⟩
private def february : PlainDate := ⟨2024, 2, 29, by decide +kernel⟩
private def first : InitialLevels :=
  ⟨.established, january, .statutory, .noneToThisLevel, day, .established, .unverified⟩

example : afterMonths january 1 = day ∧
    reserveClearance january february .statutory .noneToThisLevel = .ruledOut ∧
    reserveClearance january day .statutory (.notified february .ruledOut) = .ruledOut ∧
    reserveClearance january day .statutory (.notified day .ruledOut) = .established ∧
    reserveClearance january day .statutory (.notified february .established) = .established ∧
    reserveClearance january day .statutory .unknown = .unverified ∧
    reserveClearance january february (.shorter february .established) .noneToThisLevel = .established ∧
    reserveClearance january february (.shorter february .ruledOut) .noneToThisLevel = .ruledOut
    := by decide +kernel

example : first.publicationDutyMet = .unverified ∧
    offerUnderInitialLevels .leeds occasion first = .established ∧
    offerUnderInitialLevels .leeds occasion {first with notificationGiven := .ruledOut} = .ruledOut ∧
    offerUnderInitialLevels .leeds occasion {first with objection := .notified february .ruledOut} = .ruledOut ∧
    offerUnderInitialLevels .leeds occasion {first with activation := day.addDays 1} = .ruledOut ∧
    reserveRegulation .established .established .established 100 101 = .ruledOut ∧
    reserveRegulation .established .established .established 100 100 = .established := by decide +kernel

example : effects .canterbury occasion first notice .established (day.addDays 14) .none =
      ⟨.established, .ruledOut⟩ ∧
    effects .nottingham occasion first notice .established (day.addDays 15)
      (.letter (day.addDays 14) .established) = ⟨.ruledOut, .established⟩ ∧
    effects .reading touting first notice .established (day.addDays 10)
      (.direct day) = ⟨.unverified, .unverified⟩ := by decide +kernel

example : relevantOffence day february .paragraph10 = .ruledOut ∧
    relevantOffence day day .accessory = .established ∧
    relevantOffence day day .readingTouting = .ruledOut ∧
    protections .reading touting notice .established = .unverified ∧
    protections .reading occasion {notice with amountStated := .ruledOut} .established = .unverified ∧
    convictionBarred .established day .unknown = .unverified ∧
    proceedingsBarred .established day (day.addDays 1) = .established ∧
    convictionBarred .established day .none = .ruledOut := by decide +kernel

private def place : Designation :=
  ⟨day, day.addDays 28, day.addDays 29, day.addDays 30, day.addDays 58,
   .established, .established, .established, .established⟩

example : designationConditions place (day.addDays 58) = .established ∧
    designationConditions {place with objectionDeadline := day.addDays 27} (day.addDays 58) = .ruledOut ∧
    designationConditions {place with specifiedStart := day.addDays 57} (day.addDays 58) = .ruledOut ∧
    designationConditions {place with resolutionAfterConsideringObjections := .unverified}
      (day.addDays 58) = .unverified ∧
    readingGround .established .established .established = .ruledOut ∧
    readingGround .established .established .ruledOut = .established := by decide +kernel
""")
    return "\n".join(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--download-prints", action="store_true", help="Fetch the two official PDFs if missing.")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(args.download_prints)
    args.output.mkdir(parents=True, exist_ok=True)
    path = args.output / "Checked.lean"
    path.write_text(proof(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.LocalPenalties2013"], check=True)
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    result["proof_sha256"] = digest(path)
    if args.expect:
        require(json.loads(args.expect.read_bytes()) == result, "The local penalty evidence changed")
    manifest_write(args.output / "sources.json", result)
    print("Checked four enacted local penalty schemes and two XML-only spacing differences.")


if __name__ == "__main__":
    main()
