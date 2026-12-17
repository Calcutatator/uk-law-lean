"""Reproduce the transposed short title in Education Act 2011 commencement order No. 4."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .annual_timing_2011 import ROOT
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_lifecycle import HEADER
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

ITEM, PARENT, TARGET, LATER = "uksi/2012/1087", "ukpga/2011/21", "ukpga/2009/22", "uksi/2018/809"
AS_OF, MADE, REVOKED = "2026-12-11", "2012-04-12", "2018-07-09"
ARTICLE = "article/1/2"
ORIGINAL = "Apprenticeships, Skills, Learning and Children Act 2009"
CORRECT = "Apprenticeships, Skills, Children and Learning Act 2009"
OUTPUT = ROOT / "education-print"
PRINT = CACHE / "primary-cohorts/2011/education-print/uksi_20121087_en.pdf"
PRINT_URL = f"{TNA}/{ITEM}/pdfs/{PRINT.name}"
PRINT_SHA = "14542fcfa99dfa3e8501a64845302f617fe16579af6ef71472d0f36533620df0"
RESOURCES = f"{TNA}/{ITEM}/resources"
EFFECTS = "9f8103bdc1a3d8e42a1c79353bc92041f91d97ddab156cf0e9d111c44e306eab"
PINS = {
    xml_url(ITEM, "made"): "3e378f71f245866ab606aa18a20f839ecdd38ecaca55cc0411d61e92e91e4d35",
    xml_url(ITEM, AS_OF): "0ebcc811e8f722a1bd985e05b91f15ac749c9be7d203b88f42a7d07cedfbd580",
    xml_url(PARENT, "enacted"): "08bf75039101a7bfb23116a770fa09b9f09d5cbe8be91a474a2ef9748f85c06d",
    xml_url(TARGET, "enacted"): "650a28b2f467f4c197348c5d8bc1eaecf1a0e64b3d3f6203e381cb6368e10a36",
    xml_url(LATER, "made"): "63df8c65a932874a0a6944042e9a627265223a259e4fde4faa87b7235e4fd6f2",
    RESOURCES: "076caf46308aec19543e7cb88471e780a0816c6236078e1250cfaf03b3f6601a",
}


def print_evidence(first, second, defined, title):
    first, second = (" ".join(p.split()) for p in (first, second))
    require("2012 No. 1087 (C. 33)" in first and "Citation and interpretation 1.—(1)" in first
            and f"(2) In this Order— “ASCLA 2009” means the {defined}(b);" in first
            and "(b) 2009 c. 22." in first and "EXPLANATORY NOTE (This note is not part of the Order)" in second
            and f"{title} (“ASCLA 2009”)" in second, "Check print definition, citation or note")


def definition(doc):
    limb, = doc.root.findall(f".//{LEG}P2[@id='article-1-2']")
    leaf, = [e for e in limb.iter(LEG + "Text") if "“ASCLA 2009”" in text(e)]
    abbreviation, = leaf.iter(LEG + "Abbreviation")
    footnote, = leaf.iter(LEG + "FootnoteRef")
    note, = doc.root.findall(f".//{LEG}Footnote[@id='{footnote.get('Ref')}']")
    target, = note.iter(LEG + "Citation")
    match = re.fullmatch("“ASCLA 2009” means the (.+);", text(leaf))
    require(identifier(limb.get("IdURI", "")) == ITEM + "/" + ARTICLE and match
            and match[1] == ORIGINAL and abbreviation.get("Expansion") == CORRECT + " c. 22"
            and identifier(target.get("URI", "")) == TARGET and text(target) == "2009 c. 22",
            "Review the definition and its linked footnote")
    return match[1]


def verify_identity(original, dated, parent, target):
    stated = definition(original)
    citation, = source_words(target, TARGET)["section/270/1"]
    title = citation.removeprefix("This Act may be cited as the ").removesuffix(".")
    require(title == CORRECT and definition(dated) == stated
            and f"“ASCLA 2009” means the {title};" in source_words(parent, PARENT)["section/79"]
            and "“ASCLA 2009”" in text(next(original.root.iter(LEG + "ExplanatoryNotes")))
            and title in text(next(original.root.iter(LEG + "ExplanatoryNotes"))),
            "Check the target short title and the parent Act's definition")
    before, after = (source_words(doc, ITEM) for doc in (original, dated))
    require(after == {k: v for k, v in before.items() if k != "article/5"} and "article/5" in before
            and "section 88(2A) of ASCLA 2009" in " ".join(after["article/2"])
            and "section 207(3)(a) of ASCLA 2009" in " ".join(after["article/6"]),
            "Recheck the uses of ASCLA 2009 and the removal of article 5")
    return stated, title


def timeline(original, dated, later, effects):
    for doc in (original, later):
        power, owners = enabling_sources(doc)
        require(owners == [PARENT] and "section 82(3) and (7)" in power, "Wrong parent or power")
    require([n.get("Date") for n in original.root.iter(META + "Made")] == [MADE]
            and all([printed_date(text(n)) for n in original.root.iter(LEG + tag)] == [(MADE,)]
                    for tag in ("MadeDate", "DateSigned")), "Inconsistent made date")
    group, = [n for n in dated.root.iter(LEG + "P1group") if n.find(f"./{LEG}P1[@id='article-1']") is not None]
    require(group.get("RestrictStartDate") == MADE and group.get("TerritorialApplication") == "E+W"
            and group.get("RestrictExtent") == "E+W+S+N.I." and not group.get("RestrictEndDate")
            and not list(dated.root.iter(META + "UnappliedEffect")), "Check article 1's start and scope")
    starts = [e for e in effects if e["type"] == "coming into force"]
    require(len(effects) == 7 and len(starts) == 6 and
            {e["affected_path"] for e in starts} == {f"{ITEM}/article/{i}" for i in range(1, 7)}
            and all(e["affecting_act"] == ITEM and e["attributes"]["AffectedTerritorialApplication"] == "E+W"
                    and e["attributes"]["AffectedExtent"] == "E+W+S+N.I."
                    and [(stage["day"], stage["attributes"]["Qualification"]) for stage in e["stages"]]
                    == [(MADE, "wholly in force")] for e in starts)
            and all(e["attributes"].get("Applied") == "true" for e in effects), "Check the six article starts")
    amendment, = [e for e in effects if e["type"] == "revoked"]
    amending = source_words(later, LATER)
    require(amendment["affected_path"] == ITEM + "/article/5" and amendment["affecting_path"] == LATER + "/article/2"
            and [stage["day"] for stage in amendment["stages"]] == [REVOKED]
            and printed_date(amending["article/1/2"][0]) == (REVOKED,)
            and amending["article/2"][0] == "Article 5 of the Education Act 2011 (Commencement No. 4 and Transitional "
            "and Savings Provisions) Order 2012 is revoked."
            and ITEM in {identifier(n.get("URI", "")) for n in later.root.iter(LEG + "Citation")},
            "Check the 2018 revocation")
    words = source_words(original, ITEM)
    appointed = {k: printed_date(words[k][0])[0] for k in ("article/2", "article/3")}
    require(appointed == {"article/2": "2012-08-01", "article/3": "2012-09-01"}, "Review appointed days")
    return {"start": MADE, "start_basis": "editorialArticleCommencementAndDatedGroup",
            "extent": group.get("RestrictExtent"), "application": group.get("TerritorialApplication"),
            "appointed_days_for_parent": appointed, "later_revocation": {"article": 5, "day": REVOKED,
            "effect": amendment["id"], "authority": LATER + "/article/2"}, "effect_ids": [e["id"] for e in effects]}


def verify(sources):
    docs = [pinned(sources, {"url": url, "sha256": sha}) for url, sha in PINS.items()]
    original, dated, parent, target, later, resources = docs
    stated, title = verify_identity(original, dated, parent, target)
    metadata, = original.root.iter(META + "Alternative")
    content = resources.root.find('.//*[@id="content"]')
    links = [n.get("href") for n in content.iter() if n.get("href", "").endswith(".pdf")]
    words = " ".join("".join(content.itertext()).split())
    require(metadata.get("URI", "").replace("http:", "https:") == PRINT_URL and links == [PRINT_URL.removeprefix(TNA)]
            and "Correction slips if issued will be listed separately" in words
            and "There are no associated documents for this legislation." in words
            and all(not list(doc.root.iter(META + "CorrectionSlip")) for doc in (original, dated)),
            "Check correction slips and original print metadata")
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Original print differs")
    pages = subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "2", str(PRINT), "-"], text=True).split("\f")
    print_evidence(*pages[:2], stated, title)
    feed = feed_for(sources, ITEM)
    require([p["sha256"] for p in feed["pages"]] == [EFFECTS], "Changes receipt changed")
    history = timeline(original, dated, later, changes(sources, feed, ITEM))
    return {"clause": ITEM + "/" + ARTICLE, "classification": "transposedWordsInShortTitle",
            "review_day": AS_OF, "defined_title": stated, "statutory_short_title": title,
            "target": TARGET + "/section/270/1", "parent_definition": PARENT + "/section/79",
            "uses": ["article/2", "article/6"], "listed_correction_slips": 0, **history,
            "print": {"url": PRINT_URL, "sha256": PRINT_SHA, "pdf_page": 1, "explanatory_note_page": 2,
                      "metadata_bytes": int(metadata.get("Size")), "downloaded_bytes": PRINT.stat().st_size},
            "source_hashes": dict(sorted(sources.used.items())), "dependencies": {
                str(p): digest(p) for p in (Path("audit/education_print_2011.py"), Path("audit/primary_lifecycle.py"),
                                            Path("UKLaw/Interpretation/ProvisionLifecycle.lean"))}}


def proof(record):
    wrong = json.dumps(record["defined_title"])
    right = json.dumps(record["statutory_short_title"])
    revoked = record["later_revocation"]
    return "\n".join(HEADER) + f"""
-- Words from article 1(2) and the short title in 2009 c. 22 section 270(1).
private def printed := {wrong}
private def shortTitle := {right}
private def words : List String := {json.dumps(record["defined_title"].split())}
private def transpose (words : List String) : List String :=
  match words with
  | a :: b :: x :: "and" :: y :: rest => a :: b :: y :: "and" :: x :: rest
  | _ => words

example : printed ≠ shortTitle := by decide +kernel
example : String.intercalate " " words = printed := by decide +kernel
example : String.intercalate " " (transpose words) = shortTitle := by decide +kernel

-- Conditional on the captured commencement entries inside the stated E+W application
-- and on the only later recorded effect being the article 5 revocation.
private def asOf : PlainDate := {day_term(record["review_day"])}
private def startDay : PlainDate := {day_term(record["start"])}
private def article (number : Nat) : OrdinaryReading :=
  let started := readStart asOf .insidePublishedExtent [startDay] []
  let ending := if number == {revoked["article"]} then some (DayBoundary.beginsDay {day_term(revoked["day"])}) else none
  readOrdinary asOf started ending false

example : [1, 2, 3, 4, 6].all (fun n => article n == .startedWithNoApplicableEndingLocated) = true :=
  by decide +kernel
example : article 5 = .endedUnderReviewedRule := by decide +kernel
"""


def report(record):
    return f"""# A wrong short title in Education Act 2011 commencement order No. 4

[Article 1(2) of SI 2012/1087](https://www.legislation.gov.uk/uksi/2012/1087/article/1/2026-12-11)
defines ASCLA 2009 as the **{record['defined_title']}**.
The [original print, PDF page 1]({PRINT_URL}#page=1) and the
[as-made text](https://www.legislation.gov.uk/uksi/2012/1087/article/1/made) agree.

Footnote (b) in the print identifies 2009 c. 22. Its
[section 270(1)](https://www.legislation.gov.uk/ukpga/2009/22/section/270/enacted)
gives the short title **{record['statutory_short_title']}**.
[Section 79 of the Education Act 2011](https://www.legislation.gov.uk/ukpga/2011/21/section/79/enacted),
the order’s electronic abbreviation expansion and its explanatory note on PDF page 2 also place
“Children” before “Learning”. This supports one transposition in the definition. The destination of
the linked citation is identifiable. Articles 2 and 6 use the abbreviation.

## Status at 11 December 2026

The [seven official change entries](https://www.legislation.gov.uk/changes/affected/uksi/2012/1087)
record all six articles as commencing on 12 April 2012, the making day. The dated XML separately
records that start for article 1. Its extent covers the UK and its stated application is England
and Wales. The order appoints later dates for provisions of the parent Act, 1 August and
1 September 2012. Those dates do not supply the start of the order’s own definition.

[SI 2018/809, articles 1 and 2](https://www.legislation.gov.uk/uksi/2018/809/made)
revoked only article 5 from 9 July 2018. All other article wording compared here survives in the
dated edition. The [resources page]({RESOURCES}) lists no correction slip. The print link served
{record['print']['downloaded_bytes']:,} bytes against {record['print']['metadata_bytes']:,} in XML metadata.
The reader checks the actual file hash, page heading, definition and footnote. The rendered first
page was also inspected.

The [Lean checks](Checked.lean) compare the words and test the recorded start and revocation
within the stated application. The [source receipt](sources.json) records the inputs. These are
conditional checks of published evidence. They do not determine continuing practical effect, the
legal validity of appointments or any individual complaint.

With the captured cache and Poppler, run `python -m audit.education_print_2011 --expect`
to recheck the inputs and Lean proof and compare all three outputs byte for byte.
"""


def run(output=OUTPUT, expect=False, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        for name in ("sources.json", "README.md", "Checked.lean"):
            raw = (work / name).read_bytes()
            if expect:
                require((OUTPUT / name).read_bytes() == raw, f"Education review changed at {name}")
            if not expect or output != OUTPUT:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(raw)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["classification"])
