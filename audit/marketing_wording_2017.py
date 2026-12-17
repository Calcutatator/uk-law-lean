"""Finance (No. 2) Act 2017, Schedule 17 para.57. A wording check in three official witnesses."""

import argparse
import json
import re
import subprocess
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import TERRITORIES, pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

OUTPUT = Path(f"results/{AS_OF}/primary-2017/marketing-wording")
ACT = "ukpga/2017/32"
ADDRESS = ACT + "/schedule/17/paragraph/57"
REFERENT = ACT + "/schedule/17/paragraph/10/2"
AUTHORITY = ACT + "/section/66/4"
FA21 = "ukpga/2021/26"
VAT20 = "ukpga/2020/26"
ASSENT = "2017-11-16"
WHOLE = "2018-01-01"
EXTENT = "E+W+S+N.I."
COMPARATOR = "“makes a marketing contact” has the meaning given by paragraph 10(2);"
PHRASE = "“marketing contact” has the meaning give by paragraph 10(2);"
PRINT = CACHE / "primary-cohorts/2010/loss-relief-numbering/ukpga_20170032_en.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
PRINT_SHA = "593eea4c394a3417899631d9f790ecad3743ffd632ce02434336a40ae4d7a874"
LISTING = f"{TNA}/{ACT}/resources"
FEED = "e7240abd82532688bd55ec7dd9979c9f577be622efd122ee884f895129e519d4"
PINS = {
    xml_url(ACT, "enacted"): "24118b8f41650bc33abb14a9138fece8aafaf981502493c837f59f98603599e4",
    xml_url(ACT, str(AS_OF)): "8560684276d7204ce3d974cb28c21cfb69bdb45fc3c0cc4fc37e8ad6afbaa6f4",
    xml_url(VAT20, "enacted"): "f6800c68d6b28cf6e5b798d53d49482ddf90a9f8a147eb6127fa2737386b4983",
    xml_url(FA21, "enacted"): "bd0c5a9a45a9a357d84df6b68b597109b3ee4e19368bdd237170a23afd1d0160",
    LISTING: "0f907e0655a4bd2f5d84cd9a0afe23ef39ebb53495d6c763e68bf1d112b2f505",
}
FILES = tuple(map(Path, (
    "audit/marketing_wording_2017.py", "audit/primary_cohort_sources.py", "audit/primary_commencement.py",
    "audit/provision_assessment.py", "audit/provision_commencement.py", "audit/remote_gambling_2014.py",
    "audit/sources.py", "audit/recovered_appointments.py", "audit/collect_effects.py",
    "UKLaw/Interpretation/ProvisionLifecycle.lean",
)))


def named(doc, label):
    item, = doc.root.findall(f".//*[@id='{label}']")
    return item


def compact(element):
    return re.sub(r"\s+", "", text(element)).replace("’", "'")


def paragraph(doc, version):
    p = named(doc, "schedule-17-paragraph-57")
    require(p.get("DocumentURI").replace("http:", "https:") == f"{TNA}/{ADDRESS}/{version}" and
            text(p.find(LEG + "Pnumber")) == "57" and not list(p.iter(LEG + "P2")), "Check address and numbering")
    items = list(p.iter(LEG + "ListItem"))
    require(len(items) == 21 and [text(i) for i in items[7:9]] == [COMPARATOR, PHRASE] and
            text(p).count(PHRASE) == 1, "Review adjacent definitions")
    target = named(doc, "schedule-17-paragraph-10-2")
    require(target.get("DocumentURI").replace("http:", "https:") == f"{TNA}/{REFERENT}/{version}" and
            "A person makes a marketing contact with another person" in text(target) and
            "tax advantage" in text(target), "The target definition changed")
    return items, target


def check_page(page):
    line = " ".join(page.split())
    require(line.startswith("644 Finance (No. 2) Act 2017 (c. 32) Schedule 17") and
            "PART 4 SUPPLEMENTAL" in line and "Interpretation 57 In this Schedule—" in line and
            line.count(COMPARATOR + " " + PHRASE) == 1, "Check printed text and the two separate definitions")
    return PHRASE


def print_check(original, revised, listing):
    alt, = original.root.iter(META + "Alternative")
    content = named(listing, "content")
    links = [e.get("href") for e in content.iter() if e.get("href", "").endswith(".pdf")]
    require(alt.get("URI").replace("http:", "https:") == PRINT_URL and
            links == [PRINT_URL.removeprefix(TNA)] and "Correction slips if issued will be listed separately"
            in text(content) and all(not list(d.root.iter(META + "CorrectionSlip")) for d in (original, revised)),
            "Check slip listing")
    require(digest(PRINT) == PRINT_SHA, "Revisit print bytes")
    page = subprocess.check_output(["pdftotext", "-layout", "-f", "652", "-l", "652", str(PRINT), "-"], text=True)
    return {"url": PRINT_URL, "sha256": PRINT_SHA, "printed_page": 644, "pdf_page": 652, "phrase": check_page(page),
            "metadata_bytes": int(alt.get("Size")), "downloaded_bytes": PRINT.stat().st_size}


def commencement(original, revised):
    clause = named(original, "section-66-4")
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)} and
            "This section and Schedule 17 come into force" in text(clause) and
            "so far as is necessary for enabling the making of regulations under that Schedule, on the passing" in
            text(clause) and "for all other purposes, on 1 January 2018" in text(clause) and
            compact(clause) == compact(named(revised, "section-66-4")), "Revisit split commencement")
    notes = [text(e) for e in revised.root.iter(LEG + "Commentary") if "Sch. 17 para. 57 in force" in text(e)]
    require(len(notes) == 1 and "Royal Assent for specified purposes and at 1.1.2018 otherwise" in notes[0],
            "Verify commencement annotation")
    addresses = publication(revised, ACT, True)
    for address in (ADDRESS, REFERENT, AUTHORITY):
        item, = addresses[address]
        require(item["extent"] == TERRITORIES and item["readings"] == ("displayedWording",) * 4 and
                not item["alternate"] and not item["retained_repeals"], f"Check extent or text at {address}")
    return notes[0]


def history(sources, docs, revised, urls):
    feed = feed_for(sources, ACT)
    require(sha256("".join(p["sha256"] for p in feed["pages"]).encode()).hexdigest() == FEED, "Review new effects")
    urls.update(p["url"] for p in feed["pages"])
    entries = changes(sources, feed, ACT)
    unapplied = [e.attrib["AffectedProvisions"] for e in revised.root.iter(META + "UnappliedEffect")]
    scope = re.compile(r"^(?:Sch\. 17\b|s\. 66\b|Pt\. 4\b|Act$)")
    selected = [e for e in entries if scope.search(e["affected_label"])]
    require(len(entries) == 301 and len(selected) == 79 and len(unapplied) == 51 and
            all(e["attributes"].get("Applied") == "true" for e in selected) and
            not any(scope.search(p) for p in unapplied), "Unreviewed change")
    nearby = [e for e in selected if not re.match(r"^Sch\. 17 (?:para\. (?!10\b|57\b)|Pt\. A1$)", e["affected_label"])]
    require({(e["affected_label"], e["affecting_act"], e["affecting_label"]) for e in nearby} == {
        ("Sch. 17 para. 10(1)", FA21, "Sch. 31 para. 21"), ("Sch. 17 para. 57", FA21, "Sch. 31 para. 41"),
        ("Sch. 17", VAT20, "Sch. 2 para. 2")} and len(nearby) == 3, "Check changes of direct relevance")
    inserted = named(docs[xml_url(VAT20, "enacted")], "schedule-2-paragraph-2")
    change, = [e for e in inserted.iter(LEG + "P1") if e.find(LEG + "Pnumber") is not None
               and text(e.find(LEG + "Pnumber")) == "80"]
    require("Schedule 17 to the Finance (No. 2) Act 2017" in text(change) and
            re.findall(r"paragraph (\d+)", text(change)) == ["6", "6"], "VAT modification exceeds para.6")
    amender = docs[xml_url(FA21, "enacted")]
    require(read_assent(amender)["day"] == "2021-06-10", "2021 assent")
    for n, phrase in [(19, "Schedule 17 to F(No.2)A 2017"), (21, "In paragraph 10(1)"),
                      (41, "in paragraph 57(1)"), (41, "for the definition of “reference number” substitute"),
                      (44, "subject to paragraphs 45 and 46"), (45, "commencement date"), (46, "commencement date")]:
        require(phrase.lower() in text(named(amender, "schedule-31-paragraph-" + str(n))).lower(), f"Review para.{n}")
    return {"entries": len(entries), "pages": len(feed["pages"]), "schedule_17": len(selected),
            "other_unapplied_xml_entries": len(unapplied), "scope_unapplied": 0,
            "related": [{k: e[k] for k in ("id", "affected_label", "affecting_act", "affecting_label", "type")}
                        for e in nearby], "changed_definition": "reference number", "target_changed": False}


def verify(sources):
    docs = {url: pinned(sources, {"url": url, "sha256": sha}) for url, sha in PINS.items()}
    urls = set(docs)
    original, revised = (docs[xml_url(ACT, v)] for v in ("enacted", str(AS_OF)))
    note = commencement(original, revised)
    before, left = paragraph(original, "enacted")
    after, right = paragraph(revised, str(AS_OF))
    require(compact(left) == compact(right) and [i for i, (a, b) in enumerate(zip(before, after, strict=True))
            if compact(a) != compact(b)] == [13] and text(before[13]).startswith("“reference number”,") and
            text(after[13]) == "“reference number” means a reference number allocated under paragraph 22;",
            "Unexpected revision of a definition")
    printed = print_check(original, revised, docs[LISTING])
    record = history(sources, docs, revised, urls)
    return {"address": ADDRESS, "classification": "missingFinalLetter", "phrase": PHRASE, "comparator": COMPARATOR,
            "referent": REFERENT, "review_day": str(AS_OF), "as_of": str(AS_OF), "extent": EXTENT,
            "authority": AUTHORITY, "assent": ASSENT, "whole_by": WHOLE, "commencement_note": note,
            "listed_correction_slips": 0, "print": printed, "history": record, "resource_listing": LISTING,
            "enacted": text(before[8]), "dated": text(after[8]), "source_hashes": {u: sources.used[u] for u in sorted(urls)},
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(record):
    line = json.dumps(record["phrase"], ensure_ascii=False)
    sources = ", ".join(json.dumps(value, ensure_ascii=False) for value in
                        [record["enacted"], record["print"]["phrase"], record["dated"]])
    return f"""import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.ProvisionLifecycle
namespace UKLaw.CheckedMarketingWording2017
def line : String := {line}
def versions : List String := [{sources}]
example : versions.length = 3 ∧ versions.all (· == line) = true := by decide +kernel
def definition (term verb : String) : String :=
  term ++ " has the meaning " ++ verb ++ " by paragraph 10(2);"
example : line = definition "“marketing contact”" "give" ∧
    line ≠ definition "“marketing contact”" "given" := by decide +kernel
example : "{record['comparator']}" = definition "“makes a marketing contact”" "given" := by decide +kernel
def whole : PlainDate := {day_term(record['whole_by'])}
example : readStart {day_term(record['review_day'])} .insidePublishedExtent [] [whole] =
    .fullyStartedBy whole := by decide +kernel
example : readStart {day_term(record['assent'])} .insidePublishedExtent [] [whole] =
    .remainderScheduled whole := by decide +kernel
end UKLaw.CheckedMarketingWording2017
"""


def report(record):
    p = record["print"]
    return f"""# Finance (No. 2) Act 2017, Schedule 17 paragraph 57

The definition of “marketing contact” reads **“has the meaning give by paragraph 10(2)”**.
The immediately preceding “makes a marketing contact” definition uses “given” for the
same [paragraph 10(2)]({TNA}/{REFERENT}/{AS_OF}). This supports a missing final *n* in
the first formulation. It does not imply a failed reference, invalidity or a different tax result.

The words agree in the [original print, page 644, PDF page 652]({PRINT_URL}#page=652),
[enacted XML]({TNA}/{ADDRESS}/enacted/data.xml) and [11 December 2026 text]({TNA}/{ADDRESS}/{AS_OF}).
The [publisher's resources]({LISTING}) list no correction slip. The downloaded PDF contains
{p['downloaded_bytes']:,} bytes against {p['metadata_bytes']:,} in CLML metadata. The [receipt](coverage.json)
pins the downloaded bytes and checks the printed page, heading, paragraph and adjacent definitions.

[Section 66(4)]({TNA}/{AUTHORITY}/enacted) started the Schedule on Royal Assent on
16 November 2017 to the extent necessary to enable regulations. The remainder started
on 1 January 2018. The dated text displays the definition across all four UK territories.
The margin date for the revised paragraph is a later textual revision.

All 301 recorded effects were replayed. Of 79 Schedule 17 entries, none was marked unapplied.
The [2020 insertion]({TNA}/{VAT20}/schedule/2/paragraph/2/enacted) of VAT Act 1994 Schedule 9ZA
para.80 modifies para.6. [Finance Act 2021 Schedule 31]({TNA}/{FA21}/schedule/31/enacted)
paras.21 and 41 concern para.10(1) and the “reference number” definition, subject to paras.44–46.
None changes the comparator or the phrase. The cited para.10(2) still contains the operative definition.
Paragraph 41 refers to “paragraph 57(1)” while para.57 appears undivided. That separate observation
has no classification here. No claim is made about changes absent from the source snapshot.

The [Lean checks](Checked.lean) compare the three transcriptions and the two commencement stages.
Selecting the evidence, comparing the later changes and inferring a typographical omission are
review steps outside the proof. Replay with `python -m audit.marketing_wording_2017 --expect {OUTPUT}`.
"""


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        (work / "Checked.lean").write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(data))
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected is not None:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["address"])
