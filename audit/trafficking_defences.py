"""Replay trafficking defences, commencement, charge exclusions and prosecution sources."""

import argparse
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path
from urllib.request import Request, urlopen

from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .instrument_dates import DAY_PARSE, calendar_day
from .judgment_sources import VisibleHTML, caselaw_paragraphs, plain, printed_date
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_lifecycle import read_assent
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources
from .trafficking_defence_schedule import MODEL as SCHEDULE_MODEL, extract, lean_source, words

OUTPUT = Path("results/2026-12-11/primary-2015/trafficking-defences")
WORK = CACHE / "trafficking-defences"
MODEL = Path("UKLaw/Legislation/TraffickingDefences.lean")
AS_OF = "2026-12-11"
ENGLAND_WALES = "ukpga/2015/30"
NORTHERN_IRELAND = "nia/2015/2"
SCOTLAND = "asp/2015/12"
PPS_URI = ("https://www.ppsni.gov.uk/files/ppsni/publications/"
           "PPS%20Policy%20for%20Prosecuting%20Cases%20of%20Modern%20Slavery%20and%20Human%20Trafficking"
           "%20%28Updated%20May%202022%29.pdf")
COPFS_URI = ("https://www.copfs.gov.uk/publications/"
             "lord-advocate-s-instructions-non-prosecution-of-victims-of-human-trafficking/html/")
AAD_PDF_URI = "https://www.judiciary.uk/wp-content/uploads/2022/07/R-v-AAD-and-Ors-2022-EWCA-Crim-106.pdf"


def only_date(text):
    match, = DAY_PARSE.finditer(text)
    day = calendar_day(match[0])
    require(bool(day), "Unrecognised date in the reviewed text")
    return day


def legislation(sources):
    documents = {}

    def review(item, version, tests):
        capture = sources.document(item, version)
        documents[f"{item}/{version}"] = {**reference(capture), "passages": checked(capture, item, tests)}
        return capture

    e_and_w = review("uksi/2015/1476", "made", {
        "regulation/2": ("come into force on",),
        "regulation/2/d": ("section 45",),
        "regulation/2/i": ("Schedule 4",),
    })
    current_msa = review(ENGLAND_WALES, AS_OF, {
        "section/45/1/a": ("aged 18 or over",),
        "section/45/1/b": ("compelled",),
        "section/45/1/d": ("no realistic alternative",),
        "section/45/2": ("another person", "circumstances"),
        "section/45/3/a": ("part of", "offence under section 1", "relevant exploitation"),
        "section/45/3/b": ("direct consequence", "having been", "victim"),
        "section/45/4/a": ("under the age of 18",),
        "section/45/4/b": ("direct consequence", "victim of slavery", "relevant exploitation"),
        "section/45/4/c": ("same situation", "would do that act"),
        "section/45/5": ("relevant characteristics", "age, sex", "illness or disability", "exploitation"),
        "section/45/6": ("include an omission",),
        "section/45/7": ("offence listed in Schedule 4",),
        "section/60/1": ("5 (except for section 53)", "England and Wales only"),
    })
    original_ni = review(NORTHERN_IRELAND, "enacted", {
        "section/22/9/a/i": ("Class B or Class C",),
        "section/22/9/a/ii": ("Class B drug",),
        "section/28/2": ("day after Royal Assent",),
    })
    review(NORTHERN_IRELAND, AS_OF, {
        "section/22/1/a": ("over the age of 18",),
        "section/22/1/b": ("compelled",),
        "section/22/1/d": ("no realistic alternative",),
        "section/22/2": ("Relevant characteristics", "age, sex", "illness or disability"),
        "section/22/3": ("another person", "circumstances"),
        "section/22/4/a": ("part of", "offence under section 1", "relevant exploitation"),
        "section/22/4/b": ("direct consequence", "having been", "victim"),
        "section/22/5": ("exploitation (within the meaning of section 3)", "offence under section 2"),
        "section/22/6/a": ("person is a child",),
        "section/22/6/b": ("direct consequence", "victim of an offence under section 1", "relevant exploitation"),
        "section/22/7": ("subsections (2) to (5) of section 3", "offence under section 2"),
        "section/22/8": ("include an omission",),
        "section/22/9": ("person over the age of 21", "on indictment", "for life", "at least 5 years"),
        "section/22/9/a/i": ("section 4(2)", "Class A, Class B or Class C"),
        "section/22/9/a/ii": ("section 5(2)", "Class A or Class B"),
        "section/22/9/a/iii": ("section 6(2)",),
        "section/22/9/b": ("section 26A(3)(a), (b), (d), (e), (f) or (g)",),
        "section/22/9/c": ("section 1, 2, 3 or 4",),
        "section/22/9/d": ("section 106",),
        "section/22/9/e": ("section 4", "Identity Documents Act 2010"),
        "section/25/1": ("“child” means a person under the age of 18",),
        "section/28/2": ("day after Royal Assent",),
    })
    ni_amendment = review("nia/2022/19", "enacted", {
        "section/22/a": ("subsection (9)(a)(i)", "insert “Class A,”"),
        "section/22/b": ("subsection (9)(a)(ii)", "insert “Class A or”"),
        "section/30/1": ("day after the day on which this Act receives Royal Assent",),
        "section/30/1/a": ("sections 21 to 27",),
    })
    review(SCOTLAND, AS_OF, {
        "section/8/1": ("must issue and publish instructions",),
        "section/8/1/a": ("of human trafficking",),
        "section/8/1/b": ("under section 4",),
        "section/8/3/a": ("adult", "compelled",),
        "section/8/3/b": ("directly attributable",),
        "section/8/4/a": ("child",),
        "section/8/4/b": ("as a consequence",),
    })
    scottish_order = sources.document("ssi/2016/128", "made")
    order_id = "ssi/2016/128"
    provision = next(" ".join(v) for k, v in source_words(scottish_order, order_id).items()
                     if k.startswith("regulation/2") and "day appointed" in " ".join(v))
    appointment_row, = ([[words(cell) for cell in row] for row in
                         scottish_order.root.iter("{http://www.w3.org/1999/xhtml}tr")
                         if len(row) and words(row[0]) == "Section 8"])
    require(appointment_row[1].startswith("Lord Advocate") and not appointment_row[2].strip(),
            "The Scottish appointment specifies a different provision or purpose")
    documents[f"{order_id}/made"] = {**reference(scottish_order), "appointment": provision, "row": appointment_row}
    dates = {
        "englandWalesStart": only_date(" ".join(source_words(e_and_w, "uksi/2015/1476")["regulation/2"])),
        "northernIrelandAssent": read_assent(original_ni)["day"],
        "scotlandInstructionsStart": only_date(provision),
        "northernIrelandAmendmentAssent": read_assent(ni_amendment)["day"],
    }
    return documents, dates, {"asEnacted": extract(sources.document(ENGLAND_WALES, "enacted")),
                              "onAuditDay": extract(current_msa)}


def official_file(name, url, download):
    file = WORK / name
    if not file.is_file() and download:
        WORK.mkdir(parents=True, exist_ok=True)
        request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
        with urlopen(request, timeout=30) as response:
            file.write_bytes(response.read())
    return file


def prosecution_sources(download):
    pps = official_file("pps-2022.pdf", PPS_URI, download)
    pps_raw = subprocess.check_output(["pdftotext", "-layout", str(pps), "-"], text=True)
    # Chapter headings can also appear in the contents. These numbered
    # paragraphs identify the two statements made in the policy itself.
    pps_text = plain(pps_raw)
    commencement, = re.findall(r"4\.2\.1\s+(section 22 .*?)\s+38\s", pps_text)
    adult_rule, = re.findall(r"4\.2\.2\s+(section 22 .*?)\s+4\.2\.3", pps_text)
    require("came into force on" in commencement and "aged 18 and over" in adult_rule
            and "relevant characteristics (as defined in subsection (3))" in adult_rule,
            "Review the PPS commencement, age and cross-reference readings")
    class_a_dates = re.findall(r"2022 \(for offences from (\d{1,2} [a-z]+ 2022)\)", pps_text)
    require(len(class_a_dates) == 2 and class_a_dates[0] == class_a_dates[1],
            "Review the PPS dates in the footnotes to the two Class A additions")
    copfs = official_file("lord-advocate.html", COPFS_URI, download)
    parser = VisibleHTML()
    parser.feed(copfs.read_text(encoding="utf-8"))
    parser.close()
    copfs_text = plain("".join(parser.content))
    update, = re.findall(r"last updated\s+(\d{1,2} [a-z]{3} \d{4})", copfs_text)
    clauses = {
        "17": ["child aged 17 or under", "in the course of or as a consequence", "strong presumption"],
        "18": ["person aged 18 or over", "compulsion is directly attributable", "strong presumption"],
        "19": ["balance of probabilities", "victim of human trafficking or exploitation"],
    }
    for number, fragments in clauses.items():
        following = int(number) + 1
        paragraph, = re.findall(rf"\b{number}\.\s+(.+?)\s+{following}\.\s", copfs_text)
        require(all(fragment in paragraph for fragment in fragments), f"Review COPFS paragraph {number}")
    return {
        "PPS": {"url": PPS_URI, "sha256": digest(pps), "reported_start": only_date(commencement),
                "relevant_characteristics_reference": 3, "adult_threshold_description": "aged 18 and over",
                "reported_class_a_start": only_date(class_a_dates[0])},
        "COPFS": {"url": COPFS_URI, "sha256": digest(copfs),
                  "edition": datetime.strptime(update, "%d %b %Y").date().isoformat(), "paragraphs": clauses},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--write-lean", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    documents, dates, editions = legislation(sources)
    prosecution = prosecution_sources(args.download)
    dates["reviewedScottishInstructionsEdition"] = prosecution["COPFS"]["edition"]
    judgments = {
        "MK [2018] EWCA Crim 667": caselaw_paragraphs(WORK, "mk", "ewca/crim/2018/667", "2018-03-28", {
            "44": ["benefit of any reasonable doubt on the issue of age", "rests on the prosecution"],
            "45": ["The burden on a defendant is evidential", "disprove one or more of them to the criminal standard"],
        }, args.download),
        "Brecani [2021] EWCA Crim 731": caselaw_paragraphs(WORK, "brecani", "ewca/crim/2021/731", "2021-05-19", {
            "59": ["expert in criminal proceedings", "inferred from the fact that a person holds the job of case worker"],
            "61": ["further impediments to the admissibility of the conclusive grounds decision"],
        }, args.download),
        "AAD [2022] EWCA Crim 106": caselaw_paragraphs(WORK, "aad", "ewca/crim/2022/106", "2022-02-03", {
            "81": ["potentially be adduced on an application for leave or an appeal", "Section 23"],
            "82": ["only one of the factors to be taken into consideration"],
        }, args.download, metadata_day="2022-03-02"),
    }
    aad = judgments["AAD [2022] EWCA Crim 106"]
    approved = official_file("aad-approved.pdf", AAD_PDF_URI, args.download)
    first_page = subprocess.check_output(["pdftotext", "-f", "1", "-l", "1", "-layout", str(approved), "-"], text=True)
    require("[2022] EWCA Crim 106" in first_page, "The approved judgment has a different neutral citation")
    printed, = re.findall(r"\bDate:\s*(\d{2}/\d{2}/\d{4})", first_page)
    require(printed_date(printed, 2022).isoformat() == aad["date"], "The approved judgment date differs")
    aad["approved_judgment"] = {"url": AAD_PDF_URI, "sha256": digest(approved), "printed_date": printed}
    generated = lean_source(editions)
    if args.write_lean:
        SCHEDULE_MODEL.write_text(generated, encoding="utf-8")
    require(SCHEDULE_MODEL.read_text(encoding="utf-8") == generated, "The Lean schedule differs from the checked editions")
    args.output.mkdir(parents=True, exist_ok=True)
    anchor = args.output / "SourceDates.lean"
    source_claims = [f"{term} = {day_term(day)}" for term, day in dates.items()]
    source_claims += [
        f"northernIrelandStart ≠ {day_term(prosecution['PPS']['reported_start'])}",
        f"northernIrelandAmendmentStart ≠ {day_term(prosecution['PPS']['reported_class_a_start'])}",
        f"asEnacted.length = {len(editions['asEnacted']['entries'])}",
        f"onAuditDay.length = {len(editions['onAuditDay']['entries'])}",
    ]
    claims = " ∧\n    ".join(source_claims)
    anchor.write_text("import UKLaw.Legislation.TraffickingOffenceSchedule\n\n"
                      "open UKLaw.Legislation.TraffickingDefences Std.Time\n\n"
                      f"example : {claims} := by decide +kernel\n", encoding="utf-8")
    cases = OUTPUT / "Cases.lean"
    subprocess.run(["lake", "build", "UKLaw.Legislation.TraffickingOffenceSchedule"], check=True)
    for proof in (anchor, cases):
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": AS_OF, "legislation": documents, "dates": dates, "schedule_editions": editions,
               "prosecution_sources": prosecution, "judgments": judgments,
               "model_sha256": digest(MODEL), "schedule_model_sha256": digest(SCHEDULE_MODEL),
               "lean_proofs": {p.name: digest(p) for p in (anchor, cases)}}
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The replay differs from the accepted sources")
    manifest_write(args.output / "sources.json", receipt)


if __name__ == "__main__":
    main()
