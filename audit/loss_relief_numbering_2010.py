"""Reconcile the two paragraph (a) labels at Corporation Tax Act 2010 s.269ZY(9)."""

import argparse
import json
import re
import subprocess
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

OUTPUT = originals_2010.ROOT / "loss-relief-numbering"
ACT, INSERTING, INTERPRETATION = "ukpga/2010/4", "ukpga/2017/32", "ukpga/1978/30"
SECTION = ACT + "/section/269ZY"
ADDRESS = SECTION + "/9"
ASSENT, BOUNDARY, SECOND, THIRD = "2017-11-16", "2017-04-01", "2020-06-26", "2022-02-24"
EXTENT = "E+W+S+N.I."
PRINT = CACHE / "primary-cohorts/2010/loss-relief-numbering/ukpga_20170032_en.pdf"
PRINT_URL = f"{TNA}/{INSERTING}/pdfs/{PRINT.name}"
PRINT_SHA = "593eea4c394a3417899631d9f790ecad3743ffd632ce02434336a40ae4d7a874"
FEEDS = {ACT: "fd4c2007270af40e750f4ece87c26dda3cd5875298d050b9c7efdb20470bdb19",
         INSERTING: "e7240abd82532688bd55ec7dd9979c9f577be622efd122ee884f895129e519d4"}
FILES = tuple(map(Path, (
    "audit/loss_relief_numbering_2010.py", "audit/primary_cohort_sources.py", "audit/primary_commencement.py",
    "audit/provision_assessment.py", "audit/remote_gambling_2014.py", "audit/provision_commencement.py",
    "audit/local_act_prints.py", "audit/sources.py", "audit/commencement_catalogue.py", "audit/recovered_appointments.py",
    "UKLaw/Legislation/LossRelief2010.lean", "UKLaw/Legislation/RegisterScotland2010.lean", "UKLaw/Core.lean",
    "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/Commencement.lean",
)))
PINS = {
    xml_url(ACT, "enacted"): "a1a2faba7ab14fef7f1350c6d07c1ca992c29703356c484bc2977f24be84a7b7",
    xml_url(ACT, str(AS_OF)): "a9e29afb973f29819e2a9ff1731669e848d5df308e7e3f284d061ec922938228",
    xml_url(INSERTING, "enacted"): "24118b8f41650bc33abb14a9138fece8aafaf981502493c837f59f98603599e4",
    xml_url(INSERTING, str(AS_OF)): "8560684276d7204ce3d974cb28c21cfb69bdb45fc3c0cc4fc37e8ad6afbaa6f4",
    xml_url(SECTION, ASSENT): "6d63f2d5c5f656605f0c0ec37671e9b075031d768515105e62d044aa690143b6",
    xml_url(SECTION, SECOND): "21fb169c2b385ce54599518b6b8242452296489377c6b3f66fbae9a250fee802",
    xml_url(INTERPRETATION, ASSENT): "acfe8534281dd6f8d8970af53fb9355c7f0f305203dd6adf8205511f9d6ad0d4",
    xml_url("ukpga/2022/3", "enacted"): "0618658b268837a8fffea74e76ca6280e10548bc345d40a218ac7217764f6886",
    xml_url("ukpga/2020/14", "enacted"): "9c2fa19c871e3bd2d8960a3a0e3c7503fea52917992f61d9fdb0176d3c0e0a39",
    xml_url("ukpga/2020/12", "enacted"): "8fa4f540b757b4c56952f46bfb54a1b2fc48c666e0641d8f23371b238a6c0911",
    xml_url("ukpga/2014/14", "enacted"): "0d3e0a636dd21601d6a15ee1b3f34701c64c937a8068cefb794b435d3b2737b6",
    xml_url("asp/2013/11", "enacted"): "a553137dc5e14c5a9334963985791ae90ca0eed6ae813ece3215ebc4fd08b54c",
    xml_url("uksi/2011/245", "made"): "9875aca7038334ce2d28de63558b2558f9b1e89a78cec8401f80b388bbb22207",
    xml_url("uksi/2021/716", "made"): "f8955545b6032cd989730d1f843c2d18a1a1d67bdde3dc8e990254e07885dd4d",
    xml_url("uksi/2023/1399", "made"): "635e7700bff97eb31dd9296685126ea761bd82dc685e1eea3bf96581ade2af95",
    f"{TNA}/{ACT}/resources": "b5eae4595c2fcf10c8d25368e302ea6422f9555cf7f7e718d9fdf734f8b286de",
    f"{TNA}/{INSERTING}/resources": "0f907e0655a4bd2f5d84cd9a0afe23ef39ebb53495d6c763e68bf1d112b2f505",
}


def named(root, label):
    node, = root.findall(f".//*[@id='{label}']")
    return node


def limbs(section):
    require(text(section.find(LEG + "Pnumber")) == "269ZY", "Unexpected section")
    clause, = [e for e in section.iter(LEG + "P2") if text(e.find(LEG + "Pnumber")) == "9"]
    body, = clause.findall(LEG + "P2para")
    require([el.tag for el in body] == [LEG + "Text", LEG + "P3", LEG + "P3"], "Check paragraph siblings")
    intro = text(body[0])
    labels = [text(el.find(LEG + "Pnumber")) for el in body[1:]]
    wording = [text(el.find(LEG + "P3para")) for el in body[1:]]
    require(labels == ["a", "a"] and intro.endswith("is in insolvent administration if—")
            and wording[0].startswith("it entered administration under Schedule B1")
            and "Insolvency (Northern Ireland) Order 1989" in wording[0]
            and wording[0].endswith("expenses of the administration, or")
            and wording[1].startswith("under the law of a country or territory outside the United Kingdom")
            and wording[1].endswith("circumstances corresponding to those mentioned in paragraph (a) exist.")
            and "Condition Y is that C is in insolvent administration." in text(section),
            "Review the two labels, reference or condition Y")
    return {"labels": labels, "intro": intro, "wording": wording}


def inserted(doc):
    part = named(doc.root, "schedule-4-part-2")
    host = named(part, "schedule-4-paragraph-16")
    require("CTA 2010 is amended as follows." in text(named(part, "schedule-4-paragraph-15"))
            and "After section 269 insert—" in text(host) and "Schedule 4 makes provision about corporation tax relief"
            in text(named(doc.root, "section-18-1")), "Check the amendment instruction")
    amendment, = host.findall(LEG + "P1para/" + LEG + "BlockAmendment")
    block, = amendment.iter(LEG + "Part")
    require(text(block.find(LEG + "Number")) == "PART 7ZA" and amendment.get("TargetClass") == "primary",
            "Wrong inserted Part")
    provision, = [e for e in block.iter(LEG + "P1") if text(e.find(LEG + "Pnumber")) == "269ZY"]
    return limbs(provision)


def version(doc, start, end):
    section = named(doc.root, "section-269ZY")
    group, = [g for g in doc.root.iter(LEG + "P1group") if section in list(g)]
    sub = named(section, "section-269ZY-9")
    children = list(sub.iter(LEG + "P3"))
    uris = [identifier(p.get("IdURI", "")) for p in children]
    require(identifier(sub.get("IdURI", "")) == ADDRESS and uris == [ADDRESS + "/a", ADDRESS + "/an1"]
            and group.get("RestrictExtent") == EXTENT and group.get("RestrictStartDate") == start
            and group.get("RestrictEndDate") == end, "Check revision dates, territorial extent or duplicate IDs")
    for node in [section, sub, *children]:
        require(node.get("RestrictExtent", EXTENT) == EXTENT and not node.get("RestrictEndDate")
                and not node.get("Status") and not node.get("TerritorialApplication"), "Review section qualifications")
    reference, = {e.attrib["CommentaryRef"] for e in sub.iter(LEG + "Addition")}
    commentary = named(doc.root, reference)
    citation, = commentary.iter(LEG + "Citation")
    require("Pt. 7ZA inserted" in text(commentary) and "Sch. 4 para. 190" in text(commentary)
            and "Sch. 4 para. 16" in text(commentary) and identifier(citation.attrib["URI"]) == INSERTING,
            "Check insertion note")
    return {**limbs(section), "uris": uris, "start": start, "end_exclusive": end,
            "extent": EXTENT, "insertion_note": reference, "url": doc.url}


def printed(pages, expected):
    first, middle, last = [" ".join(page.split()) for page in pages]
    body = " ".join(f"({key}) {words}" for key, words in zip(expected["labels"], expected["wording"], strict=True))
    require("269ZY Meaning of “relevant reversal credit”" in first
            and "Condition Y is that C is in insolvent administration." in middle
            and last.startswith("Finance (No. 2) Act 2017 (c. 32) 199 Schedule 4 — Relief for carried-forward losses Part 2")
            and f'(9) {expected["intro"]} {body} (10) In the application of subsection (5) to Scotland' in last
            and "269ZZ Company tax return" in last, "Check printed section, page or paragraph labels")


def print_check(docs, sources, expected):
    original = docs[xml_url(INSERTING, "enacted")]
    alt, = original.root.iter(META + "Alternative")
    require(alt.get("URI", "").replace("http:", "https:") == PRINT_URL, "Check official print URL")
    for act in (ACT, INSERTING):
        content = named(docs[f"{TNA}/{act}/resources"].root, "content")
        links = [e.get("href") for e in content.iter() if e.get("href", "").endswith(".pdf")]
        expected_links = ([PRINT_URL.removeprefix(TNA)] if act == INSERTING else
                          [f"/{ACT}/pdfs/ukpga{suffix}_20100004_en.pdf" for suffix in ("", "en", "tod", "too")])
        require(links == expected_links and "Correction slips if issued will be listed separately" in text(content)
                and all(not list(docs[xml_url(act, selector)].root.iter(META + "CorrectionSlip"))
                        for selector in ("enacted", str(AS_OF))), "Check correction slips and official print listings")
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Original print differs")
    pages = subprocess.check_output(["pdftotext", "-layout", "-f", "205", "-l", "207", str(PRINT), "-"],
                                    text=True).split("\f")
    printed(pages[:3], expected)
    return {"url": PRINT_URL, "sha256": PRINT_SHA, "printed_page": 199, "pdf_page": 207,
            "metadata_bytes": int(alt.get("Size")), "downloaded_bytes": PRINT.stat().st_size}


def commencement(docs):
    amended = docs[xml_url(ACT, "enacted")]
    act = docs[xml_url(INSERTING, "enacted")]
    revised = docs[xml_url(INSERTING, str(AS_OF))]
    require(not any(text(n) == "269ZY" for n in amended.root.iter(LEG + "Pnumber"))
            and "This Act may be cited as the Corporation Tax Act 2010." in text(named(amended.root, "section-1185"))
            and ["CTA 2010", "Corporation Tax Act 2010"] in [
                [text(c) for c in tr] for tr in named(act.root, "section-71").iter() if tr.tag.endswith("}tr")]
            and read_assent(act) == {"day": ASSENT, "printed_dates": (ASSENT,)}
            and named(revised.root, "schedule-4-paragraph-16").get("RestrictStartDate") == ASSENT,
            "Review identity and assent")
    baseline = source_words(docs[xml_url(INTERPRETATION, ASSENT)], INTERPRETATION)
    require("any Act passed after" in baseline["section/22/1"][0] and "1st January 1979" in baseline["section/26"][0]
            and "at the beginning of the day on which the Act receives the Royal Assent" in baseline["section/4/b"][0],
            "Check statutory commencement")
    original, current = [[text(e) for e in named(d.root, "schedule-4-paragraph-190").iter(LEG + "Text")]
                         for d in (act, revised)]
    require(original == current and "Parts 1 to 9 and 11" in original[0]
            and "accounting periods beginning on or after 1 April 2017" in original[0]
            and "separate accounting periods" in original[2] and "time basis" in original[4]
            and "just and reasonable basis" in original[5] and "paragraph 191 or 192 applies" in original[6],
            "Check timing of the amendments and exceptions")


def history(sources, docs, urls):
    records, controls = {}, {}
    for owner, expected in FEEDS.items():
        feed = feed_for(sources, owner)
        require(sha256("".join(p["sha256"] for p in feed["pages"]).encode()).hexdigest() == expected,
                f"Check changed feed at {owner}")
        urls.update(p["url"] for p in feed["pages"])
        rows = records[owner] = changes(sources, feed, owner)
        unapplied = [e.attrib["AffectedProvisions"] for e in docs[xml_url(owner, str(AS_OF))].root.iter(META + "UnappliedEffect")]
        require(len(unapplied) == (23 if owner == ACT else 51) and not any(
            re.search(r"269ZY|7ZA|^Act$" if owner == ACT else r"Sch\. 4\b|s\. 18\b|^Act$", p)
            for p in unapplied), "Unapplied effects need review")
        controls[owner] = {"pages": len(feed["pages"]), "entries": len(rows),
                           "other_unapplied_xml_entries": len(unapplied)}
    schedule_changes = [e["affected_label"] for e in records[INSERTING] if e["affected_label"].startswith("Sch. 4 ")]
    require(sorted(schedule_changes) == ["Sch. 4 para. 126", "Sch. 4 para. 155", "Sch. 4 para. 172"],
            "Review changes to the inserting Schedule")
    section = [e for e in records[ACT] if re.match(r"^s\. 269ZY(?:$|\()", e["affected_label"])]
    parts = [e for e in records[ACT] if e["affected_label"] == "Pt. 7ZA"]
    whole = [e for e in records[ACT] if e["affected_label"] == "Act"]
    insertion, = [e for e in parts if e["type"] == "inserted"]
    stage, = insertion["stages"]
    require(insertion["affecting_act"] == INSERTING and insertion["affecting_label"] == "Sch. 4 para. 16"
            and insertion["attributes"]["AffectingEffectsExtent"] == EXTENT and stage["day"] == ASSENT
            and stage["attributes"]["OtherQualification"] == "Sch. 4 para. 190"
            and all(e["attributes"].get("Applied") == "true" for e in section + parts + whole),
            "Review insertion or change status")
    require(len(parts) == 6 and len(whole) == 5 and len(section) == 8
            and {e["affected_path"] for e in section} == {SECTION + "/" + s for s in (
                "1", "2/b", "2A", "3", "3/a", "5", "8/b", "9A")}, "Review other changes to the section")
    # Inspect the actual modifications, including regimes that use a different reading of administration.
    for item, path, words in (
        ("ukpga/2022/3", "section-30-13", "After subsection (9) insert—"),
        ("ukpga/2022/3", "schedule-2-paragraph-21", "profits of a QAHC ring fence business"),
        ("ukpga/2020/12", "schedule-9-paragraph-43-3", "in subsection (8)(b)"),
        ("ukpga/2020/14", "schedule-4-paragraph-18-4", "for the purposes of Part 7ZA of CTA 2010"),
        ("ukpga/2020/14", "schedule-4-paragraph-44-4", "in relation to the straddling period"),
        ("ukpga/2020/14", "schedule-4-paragraph-45-4", "section 269ZYA of CTA 2010"),
        ("ukpga/2020/14", "schedule-4-paragraph-46", "So far as necessary for the purposes of this paragraph"),
        ("ukpga/2020/14", "schedule-4-paragraph-46-4", "29 October 2018"),
        ("ukpga/2014/14", "schedule-4-paragraph-156", "registered industrial and provident society"),
        ("asp/2013/11", "schedule-7-paragraph-20", "Section 1124"),
        ("uksi/2021/716", "schedule-3-paragraph-2", "Corporation Tax Act 2010"),
        ("uksi/2021/716", "schedule-3-paragraph-3-b", "insolvent administration"),
        ("uksi/2023/1399", "regulation-4", "limited liability partnerships"),
        ("uksi/2011/245", "schedule-6-part-1", "Corporation Tax Act 2010"),
        ("uksi/2011/245", "schedule-6-part-1", "include a reference to special administration"),
    ):
        d = docs[xml_url(item, "made" if item.startswith("uksi") else "enacted")]
        require(words in text(named(d.root, path)), f"Review modification at {item} {path}")
    return {"controls": controls, "insertion_effect": insertion["id"],
            "changes": [{k: e[k] for k in ("id", "affected_label", "affecting_act", "affecting_label", "type")}
                        for e in section + parts + whole], "schedule_changes": schedule_changes}


def verify(sources):
    docs = {url: pinned(sources, {"url": url, "sha256": sha}) for url, sha in PINS.items()}
    urls = set(docs)
    commencement(docs)
    original, current = (inserted(docs[xml_url(INSERTING, v)]) for v in ("enacted", str(AS_OF)))
    editions = [version(docs[xml_url(target, selector)], start, end)
                for target, selector, start, end in ((SECTION, ASSENT, ASSENT, SECOND),
                                                     (SECTION, SECOND, SECOND, THIRD),
                                                     (ACT, str(AS_OF), THIRD, None))]
    require(original == current and all(all(v[k] == value for k, value in original.items()) for v in editions),
            "Check differences across the five versions")
    print_record = print_check(docs, sources, original)
    history_record = history(sources, docs, urls)
    return {"address": ADDRESS, "classification": "duplicateSiblingLabels", "review_day": str(AS_OF),
            "inserted_by": INSERTING + "/schedule/4/paragraph/16", "start": ASSENT, "extent": EXTENT,
            "application_from": BOUNDARY, "application_authority": INSERTING + "/schedule/4/paragraph/190",
            "listed_correction_slips": 0, "print": print_record, "inserted": original,
            "earlier": editions[:2], "dated": editions[-1], **history_record,
            "source_hashes": {u: sources.used[u] for u in sorted(urls)},
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(record):
    lines = ["import UKLaw.Legislation.LossRelief2010", "", "open UKLaw UKLaw.Legislation.LossRelief2010",
             "open UKLaw.Legislation.RegisterScotland2010 UKLaw.Interpretation.PrimaryCommencement",
             "set_option maxHeartbeats 0", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    for i, edition in enumerate([record["inserted"], *record["earlier"], record["dated"]]):
        pairs = zip(edition["labels"], edition["wording"], strict=True)
        terms = ", ".join("⟨" + json.dumps(a) + ", " + json.dumps(b) + "⟩" for a, b in pairs)
        lines.append(f"private def words{i} : List Limb := [{terms}]")
        if i:
            check(f"words{i} = words0")
        check(f'resolve words{i} "a" = none')
    check('(words0.map (·.wording)).eraseDups.length = 2')
    check('(words0.map (·.wording)).eraseDups.length = 2')
    check(f"assent = {day_term(record['start'])}")
    check(f"boundary = {day_term(record['application_from'])}")
    check("readTiming .parliamentAct assent .commencement .statutoryDefault = .dated .commencement assent")
    check(f"(Reading.dated .commencement assent).isDueBy {day_term(record['review_day'])} = some true")
    check("(Reading.dated .temporalApplication boundary).isDueBy assent = none")
    check("timeScope boundary boundary boundary = .unverified")
    check("timeScope assent boundary boundary = .fromBoundary")
    check("timeScope assent assent boundary = .unverified")
    before = day_term("2017-03-31")
    check(f"timeScope assent {before} {before} = .before")
    check(f"timeScope assent {before} boundary = .split")
    check("ordinaryApportionment .established .unverified .ruledOut = .unverified")
    check("ordinaryApportionment .established .established .ruledOut = .ruledOut")
    check("conditionY .established .established .ruledOut .unverified .established .established = .established")
    check("conditionY .established .established .ruledOut .unverified .unverified .established = .unverified")
    check("conditionY .unverified .established .established .established .established .established = .unverified")
    return "\n".join(lines) + "\n"


def report(record):
    return f"""# Two paragraphs labelled (a) in Corporation Tax Act 2010 section 269ZY(9)

The [11 December 2026 text]({TNA}/{ADDRESS}/{AS_OF}) contains two adjacent paragraphs
labelled **(a)**. The first describes entry into administration under either of two UK
regimes at a time of insufficient assets. The second refers to circumstances under
foreign law corresponding to those in “paragraph (a)”. A label-only lookup gives two
matches. The XML identifiers ending in `a` and `an1` distinguish the occurrences for
navigation. Both printed labels are the same.

This is **one confirmed numbering discrepancy**. The provision was absent from the
original 2010 Act. [Finance (No. 2) Act 2017 Schedule 4 paragraph 16]({TNA}/{INSERTING}/schedule/4/paragraph/16/enacted)
inserted Part 7ZA. The [official print, page 199, PDF page 207]({PRINT_URL}#page=207)
shows both labels. The enacted and dated amending texts and the three section versions
beginning [16 November 2017]({TNA}/{SECTION}/{ASSENT}), [26 June 2020]({TNA}/{SECTION}/{SECOND})
and [24 February 2022]({TNA}/{SECTION}/{AS_OF}) agree. Neither the [2017]({TNA}/{INSERTING}/resources)
nor the [2010]({TNA}/{ACT}/resources) resources page lists a correction slip.
The print download is {record['print']['downloaded_bytes']:,} bytes against {record['print']['metadata_bytes']:,}
in the XML metadata. The file hash and operative text are checked. The rendered page was inspected.

## Commencement and legal scope

* [Interpretation Act 1978 s.4(b)]({TNA}/{INTERPRETATION}/section/4/{ASSENT}) gives the
  general start at Royal Assent on 16 November 2017. The published insertion entry and
  the first section version corroborate that date. Extent is England, Wales, Scotland
  and Northern Ireland. The later section versions change other subsections, including
  [the insertion of (9A)]({TNA}/ukpga/2022/3/section/30/enacted), leaving (9) unchanged.
* [Paragraph 190]({TNA}/{INSERTING}/schedule/4/paragraph/190/enacted) applies the amendments
  to periods beginning on or after 1 April 2017. It splits a straddling period at that
  date. Ordinary apportionment uses time or, where unjust or unreasonable, a just and
  reasonable basis. Paragraphs 191–192 can displace that method.
* The [2010 Act feed]({TNA}/changes/affected/{ACT}) has 2,202 entries. Eight concern
  this section specifically. Five later entries for Part 7ZA include [Finance Act 2020
  Schedule 4]({TNA}/ukpga/2020/14/schedule/4/enacted) paragraphs 18, 44–46. The 29 October
  2018 deemed date in paragraph 46 is limited to its purposes. [Finance Act 2022
  Schedule 2 paragraph 21]({TNA}/ukpga/2022/3/schedule/2/paragraph/21/enacted) disapplies
  the Part in determining profits of a qualifying asset holding company ring fence business.
* [S.I. 2011/245 Schedule 6]({TNA}/uksi/2011/245/schedule/6/made) and
  [S.I. 2021/716 Schedule 3]({TNA}/uksi/2021/716/schedule/3/made) modify references to
  insolvent administration in specified special regimes. These limits prevent a blanket
  application to all companies. The 301 [2017 Act entries]({TNA}/changes/affected/{INSERTING})
  include changes to other Schedule 4 paragraphs. Neither changes feed nor the outstanding
  XML effects identify a correction to the two labels.

The [Lean checks](Checked.lean) compare the actual labels and words, distinguish the
application threshold from commencement and exercise a conditional model of condition Y
in subsection (7). The ordinary overseas route requires independent support for the
comparator. Neither the intended legal reading, tax liability, invalidity nor the full
relief test is decided. The [receipt](sources.json) records the source evidence, including
the other section, Part and Act entries. Reproduce the three outputs with
`python -m audit.loss_relief_numbering_2010 --expect` using Lean, Poppler and the captured cache.
"""


def run(output=OUTPUT, expect=False, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.LossRelief2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        if expect:
            for path in work.iterdir():
                require((OUTPUT / path.name).read_bytes() == path.read_bytes(), f"Changed evidence at {path.name}")
        if not expect or output != OUTPUT:
            output.mkdir(exist_ok=True, parents=True)
            for path in work.iterdir():
                (output / path.name).write_bytes(path.read_bytes())
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["address"])
