"""Review the two printed (a)s in Banking Act 2009 s.26(3) against the original and revised law."""

import argparse
import json
import re
import subprocess
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .local_act_prints import download_pdf
from .primary_cohort import enabling_sources
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

OUTPUT = Path("results/2026-12-11/primary-2009/banking-numbering")
ACT, ORDER, EXCLUSION = "ukpga/2009/1", "uksi/2009/296", "uksi/2010/35"
FINANCE, REGULATORS, RECOVERY = "ukpga/2012/21", "uksi/2013/423", "uksi/2014/3329"
CLEARING, FSMA, REVOCATION = "uksi/2013/504", "ukpga/2023/29", "uksi/2023/779"
REFORM = "ukpga/2013/33"
SECTION = ACT + "/section/26"
ADDRESS = SECTION + "/3"
EXTENT = "E+W+S+N.I."
ASSENT, MADE, EARLY, START = "2009-02-12", "2009-02-16", "2009-02-17", "2009-02-21"
CHANGE, EXTENDED = "2013-04-01", "2015-01-01"
PRINT = CACHE / "primary-cohorts/2009/originals/ukpga_20090001_en.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
PRINT_SHA = "f2923e830389eec444316d0d6860acfc951a5e9abf30fecde44c13481bf8e367"
RESOURCES = f"{TNA}/{ACT}/resources"
PINS = {
    (ACT, "enacted"): "4e687d47ca04bc653a7c7b34a4327a888c445383cd2d8cca8d4027ffe53ffea1",
    (ACT, str(AS_OF)): "a550b7ebacf7f0ee96f3233a370032df9a28b1c4ef396432ea1f4ed3e9ed9127",
    (SECTION, START): "883e10c40878ba000bc4ef823ff0062f9932ac206ac5ee805ef4d200a3c7f488",
    (SECTION, CHANGE): "cb7bc580d3c4db9410f068a4b23b945cb0d0503fd73a24c16dcf5bea100e294f",
    (ORDER, "made"): "0d9efee13296eab0ecdd06a2561c1f8ef41027e670b137390d41f132d68ad321",
    (FINANCE, "enacted"): "c19b432d65db5a6026edf3bb7b3843b7e193f1cddb689250c1bac4aba00f9ddb",
    (REGULATORS, "made"): "1ab1ce1d5e76d149d8bd97ca1758b2c5144db1ee55c9208d4d560fc411abbd88",
    (RECOVERY, "made"): "5b3656a5eecbb91d1616c8e5f9f813b7461e44bbe9971ad2844b4b2dc3d6bddd",
    (EXCLUSION, "made"): "aa9a8882cee603d5a0e1d1d402deb011b3a0e48ff769080f211b117c9e920300",
    (CLEARING, "made"): "3a821e5dc41aa2a245ede6b76a34beff77d20e005b52bece09825e0d8d1f3d7b",
    (FSMA, "enacted"): "bbf8da392239b8463c3b7899814d5ad78757cee6732e9a169171c3fb37cd42be",
    (REVOCATION, "made"): "c32dcc0c26cec978f2faec8c36c4ddfb380bf86419a8af9a6ba2767ac128e2ee",
    (REFORM, str(AS_OF)): "50bd7e31a9ee30bf7a5a0122715e03e9a64f8ae901256564bfa8034f8eaccd72",
}
SLIPS = {
    FINANCE: ("ukpgacs_20120021_en.pdf", "e87a3286e150e39fee3e3946fea3f4f10603bdc6bef35a29b1f708f7c197da9b",
              "Section 50(2)(b)"),
    FSMA: ("ukpgacs_20230029_en_001.pdf", "1973ae33d55206ea0f2f6f70029b86b06567898f11ca29874c883839523449c4",
           "Schedule 2, paragraph 33"),
}
FEEDS = {
    ACT: "657391de7d6c57cb8dcfe208d17f769e2462e3efa64c15e730ab0bea5957a5af",
    ORDER: "3fa01a5d536626f746cdd7710567444d6b579527eea12cdcb174a42285efbd84",
    REGULATORS: "756a6036598cbd58254920cc345f2d5d3d4393a4a2f38059845b7931310e4ba2",
    RECOVERY: "f1722a034410671e287779a5373f7e18a322e29f87ea3e5c53b5836b878e8e45",
    EXCLUSION: "9c3e01aee6ef7f2ad563d3f75882126d3f11736a559a91df9180dcbfe6206c60",
}
RESOURCE_SHA = "8adb681e35c9f49ac0d26c433804774d3e08df7bb18a8f21fa85b89820778e01"
FILES = tuple(map(Path, (
    "audit/banking_numbering_2009.py", "audit/bulk.py", "audit/bulk_inputs.py", "audit/local_act_prints.py",
    "audit/primary_cohort.py", "audit/primary_cohort_sources.py", "audit/primary_commencement.py",
    "audit/collect_effects.py", "audit/provision_assessment.py", "audit/remote_gambling_2014.py",
    "audit/provision_commencement.py", "audit/recovered_appointments.py", "audit/sources.py",
    "UKLaw/Legislation/BankingNumbering2009.lean", "UKLaw/Legislation/RegisterScotland2010.lean", "UKLaw/Core.lean",
)))


def named(root, label):
    node, = root.findall(f".//*[@id='{label}']")
    return node


def words(doc, label):
    return [text(t) for t in named(doc.root, label).iter(LEG + "Text")]


def limbs(section):
    require(identifier(section.get("IdURI", "")) == SECTION and text(section.find(LEG + "Pnumber")) == "26",
            "Wrong section")
    clause, = [e for e in section.iter(LEG + "P2") if text(e.find(LEG + "Pnumber")) == "3"]
    body, = clause.findall(LEG + "P2para")
    require(identifier(clause.get("IdURI", "")) == ADDRESS and clause.get("id") == "section-26-3"
            and [e.tag for e in body] == [LEG + "Text", LEG + "P3", LEG + "P3"], "Check paragraph siblings")
    intro = text(body[0])
    labels = [text(e.find(LEG + "Pnumber")) for e in body[1:]]
    uris = [identifier(e.get("IdURI", "")) for e in body[1:]]
    short_ids = [e.get("shortId") for e in body[1:]]
    wording = [text(e.find(LEG + "P3para")) for e in body[1:]]
    prefix = ACT + "/part/1/crossheading/transfer-of-securities/section/26/3/"
    require(labels == ["a", "a"] and short_ids == ["section-26-3-a"] * 2
            and uris == [prefix + "an1", prefix + "an2"]
            and intro == "A supplemental share transfer instrument is a share transfer instrument which—"
            and wording == [
                ("provides for the transfer of securities which were issued by the bank before the original instrument "
                "and have not been transferred by the original instrument or another supplemental share transfer instrument;"),
                ("makes provision of a kind that a share transfer instrument may make under section 15(1)(b) "
                "(whether or not in connection with a transfer under the original instrument)."),
            ], "Recheck the printed labels, occurrence addresses and words")
    return {"labels": labels, "intro": intro, "wording": wording, "uris": uris, "short_ids": short_ids}


def version(doc, start, end):
    section = named(doc.root, "section-26")
    row = limbs(section)
    group, = [g for g in doc.root.iter(LEG + "P1group") if section in list(g)]
    require(group.get("RestrictStartDate") == start and group.get("RestrictEndDate") == end,
            "Check the section version boundaries")
    if start:
        require(group.get("RestrictExtent", doc.root.get("RestrictExtent")) == EXTENT, "Check the published extent")
        notes = [named(doc.root, n.attrib["Ref"]) for n in group.iter(LEG + "CommentaryRef")]
        note, = [n for n in notes if n.get("Type") == "I"]
        require(text(note) == "S. 26 in force at 21.2.2009 by S.I. 2009/296, art. 3, Sch. para. 1"
                and [identifier(e.get("URI", "")) for e in note.iter(LEG + "CitationSubRef")]
                == ([SECTION] if start == START else []) + [ORDER + "/article/3", ORDER + "/schedule/paragraph/1"],
                "Check the commencement note")
    for node in [section, *named(section, "section-26-3").iter()]:
        require(node.get("RestrictExtent", EXTENT) == EXTENT and not any(node.get(k) for k in (
            "Status", "TerritorialApplication", "RestrictStartDate", "RestrictEndDate", "CommentaryRef")),
            "Review a qualification or amendment in subsection (3)")
    original = "11(2) or 12(2)" if start == EXTENDED else "11(2)"
    consultees = (["the PRA,", "the FCA, and"] if start in (CHANGE, EXTENDED) else ["the FSA, and"]) + ["the Treasury."]
    require(words(doc, "section-26-1") == [("This section applies where the Bank of England has made a share transfer "
                                          f"instrument in accordance with section {original} (“the original instrument”).")]
            and f"in accordance with section {original} (and not in reliance" in words(doc, "section-26-6")[0]
            and words(doc, "section-26-5") == [("Before making a supplemental share transfer instrument the Bank of "
                                               "England must consult—"), *consultees], "Check version-specific changes")
    return {**row, "start": start, "end_exclusive": end, "original_instrument": original,
            "consultees": consultees, "url": doc.url}


def print_check(sources, docs, expected):
    original = docs[ACT, "enacted"]
    alt, = [e for e in original.root.iter(META + "Alternative") if e.get("Title") == "Print Version"]
    resource = sources.read(RESOURCES)
    content = named(resource.root, "content")
    links = [el.get("href") for el in content.iter() if el.get("href", "").endswith(".pdf")]
    require(resource.digest == RESOURCE_SHA and alt.get("URI", "").replace("http:", "https:") == PRINT_URL
            and links == [PRINT_URL.removeprefix(TNA), f"/{ACT}/pdfs/ukpgaen_20090001_en.pdf"]
            and "Correction slips if issued will be listed separately" in text(content)
            and all(not list(d.root.iter(META + "CorrectionSlip")) for (item, _), d in docs.items()
                    if item in (ACT, SECTION, ORDER, REGULATORS, RECOVERY)),
            "Check the print listing or a correction slip")
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Original print differs")
    output = subprocess.check_output(["pdftotext", "-layout", "-f", "22", "-l", "23", str(PRINT), "-"], text=True)
    before, page = [" ".join(s.split()) for s in output.split("\f")[:2]]
    body = " ".join(f"({a}) {b}" for a, b in zip(expected["labels"], expected["wording"], strict=True))
    require("26 Supplemental instruments (1) This section applies where the Bank of England" in before
            and before.endswith(f'(3) {expected["intro"]}')
            and page.startswith(f"Banking Act 2009 (c. 1) 13 Part 1 — Special Resolution Regime {body} (4) Sections 7")
            and "27 Supplemental orders" in page and "(b) makes provision of a kind that a share transfer order" in page,
            "Review printed pages 12 and 13")
    return {"url": PRINT_URL, "sha256": PRINT_SHA, "printed_page": 13, "pdf_page": 23}


def commencement(original, dated, order):
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}
            and words(original, "section-265") == ["This Act may be cited as the Banking Act 2009."],
            "Check identity or Royal Assent")
    power = words(original, "section-263")
    extent = words(original, "section-264")
    require(words(dated, "section-263") == power and words(dated, "section-264") == extent
            and power[0].endswith("come into force in accordance with provision made by the Treasury by order.")
            and power[1].startswith("Subsection (1) does not apply to section 254,")
            and "only in relation to specific provisions or purposes" in power[3]
            and power[6] == "shall be made by statutory instrument."
            and "may rely on consultation or other action carried out before the commencement" in power[7]
            and extent == ["This Act extends to—", "England and Wales,", "Scotland, and", "Northern Ireland.", "But—",
                           "sections 253 and 254 extend to Scotland only, and",
                           "an amendment of an enactment has the same extent as the enactment (or the relevant part)."],
            "Check the power, consultation or extent")
    preamble, owners = enabling_sources(order)
    made, = order.root.iter(META + "Made")
    printed, = order.root.iter(LEG + "MadeDate")
    require(owners == [ACT] and "section 263(1) and (3) of the Banking Act 2009, the Treasury" in preamble
            and made.get("Date") == MADE and text(printed) == "Made 16th February 2009"
            and "the Act” means the Banking Act 2009" in text(named(order.root, "article-1-2")),
            "Review the Treasury order and its power")
    early, = words(order, "article-2")
    general, = words(order, "article-3")
    listed, = words(order, "schedule-paragraph-1")
    require(early.startswith("To the extent that the provisions in the Schedule to this Order confer or relate to the "
                             "power to make subordinate legislation or codes of practice")
            and "on 17th February 2009 for the purpose of enabling subordinate legislation or codes of practice" in early
            and early.endswith("may come into force before 21st February 2009.")
            and general == "The provisions of the Act listed in the Schedule to this Order come into force on 21st February 2009."
            and listed == "Sections 1 to 89 (Part 1 of the Act: the special resolution regime)",
            "Check the limited and general appointments")
    return {"made": MADE, "power": ACT + "/section/263", "item": ORDER, "limited_day": EARLY,
            "limited_clause": ORDER + "/article/2", "general_clause": ORDER + "/article/3",
            "scope": ORDER + "/schedule/paragraph/1", "general_day": START, "scope_words": listed,
            "limited_words": early, "general_words": general}


def amending_slips(sources, docs):
    out = {}
    for item, (file, expected, target) in SLIPS.items():
        url = f"{TNA}/{item}/pdfs/{file}"
        slip, = docs[item, "enacted"].root.iter(META + "CorrectionSlip")
        path = CACHE / "primary-cohorts/2009/banking-numbering" / file
        require(slip.get("URI", "").replace("http:", "https:") == url, "Check correction PDF")
        if not sources.offline:
            download_pdf(url, path, sources)
        require(digest(path) == expected, "Correction PDF changed")
        content = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True)
        require(target in content and "Banking Act 2009" not in content, "Review correction target")
        out[item] = {"url": url, "sha256": expected, "target": target}
    return out


def later_text(docs):
    act, dated = docs[ACT, "enacted"], docs[ACT, str(AS_OF)]
    finance, regulators, recovery = docs[FINANCE, "enacted"], docs[REGULATORS, "made"], docs[RECOVERY, "made"]
    wording = words(act, "section-15-1-b")
    require(wording == words(dated, "section-15-1-b") and "in connection with, the transfer of securities" in wording[0],
            "Recheck the kind of provision described in the second paragraph")
    require("Part 1 of the Banking Act 2009 is amended" in text(named(finance.root, "schedule-17-paragraph-1"))
            and words(finance, "schedule-17-paragraph-14") == [
                ("In section 26 (supplemental instruments), in subsection (5), for paragraph (a) and the “and” "
                "following it, substitute—"), "the PRA,", "the FCA, and"]
            and "as the Treasury may by order appoint" in text(named(finance.root, "section-122-3"))
            and enabling_sources(regulators)[1] == [FINANCE]
            and "1st April 2013 is the day appointed" in text(named(regulators.root, "article-3"))
            and "not already in force" in text(named(regulators.root, "article-3"))
            and text(named(regulators.root, "schedule")).endswith("Schedules 1 to 19"),
            "Review the replacement of the FSA consultation limb")
    require("comes into force on 1st January 2015" in text(named(recovery.root, "article-1-2"))
            and "The Banking Act 2009 is amended in accordance with Articles 3 to 111" in text(named(recovery.root, "article-2"))
            and "Sections 4 to 83 become Chapter 3 of Part 1" in text(named(recovery.root, "article-7"))
            and words(recovery, "article-31") == [
                "Section 26 (supplemental instruments) is amended as follows.",
                "In subsection (1), after “11(2)” insert “or 12(2)”.",
                "In subsection (6), after “11(2)” insert “or 12(2)”."], "Review the additional original instrument route")
    require("to effect or carry out contracts of insurance as principal" in text(
                named(docs[EXCLUSION, "made"].root, "article-2"))
            and "make further amendments of Part 1 of the Banking Act 2009" in text(
                named(docs[REFORM, str(AS_OF)].root, "section-17-3-f"))
            and "for “UK clearing house” or “UK clearing houses”" in text(
                named(docs[CLEARING, "made"].root, "regulation-25-2"))
            and all("clearing house" not in text(named(d.root, "section-26")).lower() for d in (act, dated)),
            "Check the Part 1 restriction, amending power or general substitution")
    fsma, revocation = docs[FSMA, "enacted"], docs[REVOCATION, "made"]
    item = "Bank Recovery and Resolution Order 2014 (S.I. 2014/3329)"
    for doc, key in [(fsma, "schedule-1-part-2"), (revocation, "schedule")]:
        entry, = [e for e in named(doc.root, key).iter(LEG + "ListItem") if text(e) == item]
        citation, = entry.iter(LEG + "Citation")
        require(identifier(citation.get("URI", "")) == RECOVERY, "Review the revoked instrument")
    made, = revocation.root.iter(META + "Made")
    require("The legislation referred to in Schedule 1 is revoked." in text(named(fsma.root, "section-1-1"))
            and "does not affect the continued effect of any amendments to other legislation" in text(
                named(fsma.root, "section-1-4"))
            and "as those amendments had effect immediately before the revocation" in text(named(fsma.root, "section-1-4"))
            and "the Banking Act 2009" in text(named(fsma.root, "schedule-11-paragraph-165"))
            and "as the Treasury may by regulations appoint" in text(named(fsma.root, "section-86-3"))
            and enabling_sources(revocation)[1] == [FSMA] and made.get("Date") == "2023-07-10"
            and "day after the day on which these Regulations are made" in text(named(revocation.root, "regulation-2"))
            and "section 1(2), (4), (5) and (6)" in text(named(revocation.root, "regulation-2-b"))
            and "come into force on 29th August 2023" in text(named(revocation.root, "regulation-3"))
            and "section 1(1)" in text(named(revocation.root, "regulation-3-a"))
            and "in Part 2 (subordinate legislation) of Schedule 1" in text(named(revocation.root, "regulation-3-b")),
            "Review the saving, date of revocation or application power")
    return {"item": RECOVERY, "day": "2023-08-29", "revocation": FSMA + "/schedule/1/part/2",
            "saving": FSMA + "/section/1/4", "saving_appointed": REVOCATION + "/regulation/2/b",
            "appointed": REVOCATION + "/regulation/3", "preserves_amendments": True}


def section_history(rows):
    selected = [r for r in rows if re.search(r"\b26\b", r["affected_label"]) or
                any(ref["path"] == SECTION or (ref["path"] or "").startswith(SECTION + "/") for ref in r["affected_refs"])]
    expected = {
        ("s. 26", ORDER, "art. 3 Sch. para. 1", START),
        ("s. 26(5)(a) (aa)", FINANCE, "Sch. 17 para. 14", CHANGE),
        ("s. 26(1)", RECOVERY, "art. 31(2)", EXTENDED),
        ("s. 26(6)", RECOVERY, "art. 31(3)", EXTENDED),
    }
    observed = [(r["affected_label"], r["affecting_act"], r["affecting_label"], stage["day"])
                for r in selected for stage in r["stages"] if stage["day"] and stage["qualification"] == "whole"]
    require(len(selected) == len(observed) == 4 and set(observed) == expected, "Check effects targeting section 26")
    start, = [r for r in selected if r["type"] == "coming into force"]
    require(start["affected_path"] == SECTION and start["attributes"]["AffectedExtent"] == EXTENT
            and [ref["path"] for ref in start["affecting_refs"]] ==
            [ORDER + "/article/3", ORDER + "/schedule", ORDER + "/schedule/paragraph/1"],
            "Check the appointment feed links")
    return selected


def history(sources, dated, urls):
    controls, records = {}, {}
    for owner, expected in FEEDS.items():
        feed = feed_for(sources, owner)
        require(feed["complete"] and sha256("".join(p["sha256"] for p in feed["pages"]).encode()).hexdigest() == expected,
                f"Check changed feed at {owner}")
        urls.update(p["url"] for p in feed["pages"])
        rows = records[owner] = changes(sources, feed, owner)
        controls[owner] = {"pages": len(feed["pages"]), "entries": len(rows)}
    require(not any(records[k] for k in (ORDER, REGULATORS, EXCLUSION)), "Review an order amendment")
    unapplied = [e.attrib["AffectedProvisions"] for e in dated.root.iter(META + "UnappliedEffect")]
    require(len(unapplied) == 11 and not any(re.search(r"\b(?:26|263|264)\b|^Pt\. 1\b|^Act$", p) for p in unapplied),
            "Review outstanding effects")
    relevant = section_history(records[ACT])
    broad = [r for r in records[ACT] if r["affected_label"] in {"Act", "Pt. 1", "Pt. 1 Ch. 3"}]
    require(len(broad) == 5 and {r["affecting_act"] for r in broad} == {FSMA, REFORM, EXCLUSION, CLEARING, RECOVERY},
            "Review general or structural effects")
    revoked, = [r for r in records[RECOVERY] if r["type"] == "revoked"]
    require(revoked["affected_label"] == "Order" and revoked["affecting_act"] == FSMA
            and [r["path"] for r in revoked["savings"]] == [FSMA + "/section/1/4"]
            and [r["day"] for r in revoked["stages"] if r["day"]] == ["2023-08-29"]
            and all(r["type"] == "coming into force" for r in records[RECOVERY] if r["affected_label"] == "art. 31"),
            "Check the amending order history")
    return {"controls": controls, "other_unapplied": unapplied,
            "changes": [{**{k: r[k] for k in ("id", "affected_label", "affecting_act", "affecting_label", "type")},
                         "stages": r["stages"]} for r in relevant + broad]}


def verify(sources):
    docs = {}
    for key, sha in PINS.items():
        capture = sources.document(*key)
        require(capture.digest == sha, f"Source changed at {capture.url}")
        docs[key] = capture
    urls = {xml_url(*k) for k in PINS} | {RESOURCES}
    original, dated = docs[ACT, "enacted"], docs[ACT, str(AS_OF)]
    order = commencement(original, dated, docs[ORDER, "made"])
    editions = [version(doc, start, end) for doc, start, end in (
        (original, None, None), (docs[SECTION, START], START, CHANGE), (docs[SECTION, CHANGE], CHANGE, EXTENDED),
        (dated, EXTENDED, None))]
    for key in ("labels", "wording", "short_ids", "uris", "intro"):
        require(all(e[key] == editions[0][key] for e in editions), "Check the continuity of the duplicate")
    printed = print_check(sources, docs, editions[0])
    corrections = amending_slips(sources, docs)
    revocation = later_text(docs)
    effects = history(sources, dated, urls)
    return {"address": ADDRESS, "classification": "duplicateSiblingLabels", "review_day": str(AS_OF),
            "assent": ASSENT, "start": START, "extent": EXTENT, "order": order, "listed_correction_slips": 0,
            "amending_act_slips": corrections, "print": printed, "enacted": editions[0],
            "earlier": editions[1:3], "dated": editions[3], "revocation": revocation, **effects,
            "source_hashes": {u: sources.used[u] for u in sorted(urls)},
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(record):
    lines = ["import UKLaw.Legislation.BankingNumbering2009", "",
             "open UKLaw UKLaw.Legislation.BankingNumbering2009 UKLaw.Legislation.RegisterScotland2010",
             "set_option maxHeartbeats 0", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    editions = [record["enacted"], *record["earlier"], record["dated"]]
    for i, edition in enumerate(editions):
        pairs = zip(edition["labels"], edition["wording"], strict=True)
        terms = ", ".join("⟨" + json.dumps(a) + ", " + json.dumps(b) + "⟩" for a, b in pairs)
        lines.append(f"private def words{i} : List Limb := [{terms}]")
        if i:
            check(f"words{i} = words0")
        check(f'resolve words{i} "a" = none')
        check(f'(words{i}.filter (·.label == "a")).length = 2')
    check("(words0.map (·.wording)).eraseDups.length = 2")
    check(f'{json.dumps(editions[0]["uris"][0])} ≠ {json.dumps(editions[0]["uris"][1])}')
    check(f'{json.dumps(editions[0]["short_ids"][0])} = {json.dumps(editions[0]["short_ids"][1])}')
    for name, day in (("generalStart", record["start"]), ("firstPurpose", record["order"]["limited_day"]),
                      ("regulatorChange", editions[2]["start"]), ("additionalRoute", editions[3]["start"]),
                      ("reviewDay", record["review_day"])):
        check(f"{name} = {day_term(day)}")
    n = record["address"].split("/")[-2]
    article = record["order"]["general_clause"].split("/")[-1]
    check(f'wholeStart {n} {article} = some {day_term(record["order"]["general_day"])}')
    check(f'wholeStart {n} {record["order"]["limited_clause"].split("/")[-1]} = none')
    check(f'edition {day_term(record["assent"])} = none')
    check("earlyWindow firstPurpose .established .established = .established")
    check("earlyWindow firstPurpose .unverified .established = .unverified")
    check("earlyWindow generalStart .established .established = .ruledOut")
    check("edition firstPurpose = none")
    for e in editions[1:]:
        kind = (".extended" if e["original_instrument"] == "11(2) or 12(2)"
                else ".fsa" if e["consultees"][0] == "the FSA, and" else ".praFca")
        check(f'edition {day_term(e["start"])} = some {kind}')
    check("edition reviewDay = some .extended")
    check("originalRoute .praFca .ruledOut .established = .ruledOut")
    check("originalRoute .extended .ruledOut .established = .established")
    check("transferDescription .established .established .established .established = .established")
    check("transferDescription .established .established .established .unverified = .unverified")
    check("transferDescription .established .established .ruledOut .established = .ruledOut")
    check("provisionDescription .established .ruledOut = .established")
    check("consultation generalStart .established .established .ruledOut .ruledOut .established = .established")
    check("consultation regulatorChange .established .established .ruledOut .ruledOut .established = .ruledOut")
    check("consultation reviewDay .established .ruledOut .established .established .established = .established")
    check("consultation reviewDay .unverified .ruledOut .established .established .established = .unverified")
    check(f'edition {day_term(record["revocation"]["day"])} = some .extended')
    check("atRevocation .established .established .established = .established")
    check("atRevocation .established .unverified .established = .unverified")
    return "\n".join(lines) + "\n"


def report(record):
    return f"""# Banking Act 2009, section 26(3)

**Include one confirmed numbering discrepancy.** Both paragraphs carry **(a)** in the
[section as enacted]({TNA}/{SECTION}/enacted) and the [11 December 2026 text]({TNA}/{SECTION}/{AS_OF}).
The introductory words are on printed page 12. Both labels appear at the top of
[printed page 13, PDF page 23]({PRINT_URL}#page=23). I inspected the rendered page.
The [official resources]({RESOURCES}) list no correction slip for this Act.

The first paragraph describes a transfer of previously untransferred securities issued
before the original instrument. The second refers to the kind of provision authorised
by [section 15(1)(b)]({TNA}/{ACT}/section/15/{AS_OF}). Both have the XML short identifier
`section-26-3-a`. The full identifiers end in `an1` and `an2`. These preserve order,
but citing “section 26(3)(a)” alone fails to select one paragraph. The adjacent
section 27(3) uses (a) and (b) for supplemental orders. The evidence supports a
duplicate label. It does not settle the intended correction, the relationship between
the two descriptions or the validity of any instrument.

## Commencement and extent

* Royal Assent was 12 February 2009. [Section 263(1)–(3)]({TNA}/{ACT}/section/263/enacted)
  authorises Treasury commencement orders. The exception for section 254 does not
  cover section 26. [Section 264]({TNA}/{ACT}/section/264/enacted) gives UK extent.
* The Treasury made [S.I. 2009/296]({TNA}/{ORDER}/made) on 16 February.
  [Article 2]({TNA}/{ORDER}/article/2/made) permits an earlier start on 17 February
  only for the specified purpose of making subordinate legislation and codes. It
  prevents them taking effect before 21 February. The audit makes no finding that
  either paragraph in subsection (3) independently met that condition.
* [Article 3]({TNA}/{ORDER}/article/3/made) and [Schedule paragraph 1]({TNA}/{ORDER}/schedule/paragraph/1/made)
  bring sections 1–89 into general force on **21 February 2009**. This follows from
  the order itself. The [first general version]({TNA}/{SECTION}/{START}) and commencement
  note corroborate it. The feed marks the date wholly in force but carries an unusual
  extent string. The review uses the express Act and order text for scope.

## Later legislation

The [Act changes feed]({TNA}/changes/affected/{ACT}) returned {record["controls"][ACT]["entries"]:,}
entries. Four target section 26, including the original appointment. The 11 outstanding
effects in the dated XML concern other sections. The two commencement orders have no
recorded subsequent effects in their respective feeds.

| General version | Change to section 26 | Source |
|---|---|---|
| [21 February 2009]({TNA}/{SECTION}/{START}) | Subsection (1) refers to section 11(2). Subsection (5) lists the FSA and Treasury. | [S.I. 2009/296]({TNA}/{ORDER}/made) |
| [1 April 2013]({TNA}/{SECTION}/{CHANGE}) | Subsection (5) replaces the FSA with the PRA and FCA. Treasury consultation remains. | [2012 c.21 Sch.17 para.14]({TNA}/{FINANCE}/schedule/17/paragraph/14/enacted) and [S.I. 2013/423 art.3 and Schedule]({TNA}/{REGULATORS}/made) |
| [1 January 2015]({TNA}/{SECTION}/{EXTENDED}) | Subsections (1) and (6) add section 12(2). Sections 4–83 become Part 1 Chapter 3. | [S.I. 2014/3329 arts.1, 2, 7 and 31]({TNA}/{RECOVERY}/made) |

The 2014 amending order was [revoked]({TNA}/{FSMA}/schedule/1/part/2/enacted) on
29 August 2023 under [S.I. 2023/779 reg.3 and Schedule]({TNA}/{REVOCATION}/made).
[Section 1(4)]({TNA}/{FSMA}/section/1/enacted), brought into force by regulation 2(b),
expressly preserves amendments to other legislation as they stood immediately before
revocation. The [2012 correction slip]({record["amending_act_slips"][FINANCE]["url"]}) concerns
section 50(2)(b) and the [2023 slip]({record["amending_act_slips"][FSMA]["url"]}) concerns
Schedule 2 paragraph 33. Neither changes this finding.

The Act-wide [clearing house substitution]({TNA}/{CLEARING}/regulation/25/made)
has no matching phrase in section 26. A [Part 1 amendment power]({TNA}/{REFORM}/section/17/{AS_OF})
and [power to apply legislation with modifications]({TNA}/{FSMA}/schedule/11/paragraph/165/enacted)
do not themselves change the labels. [S.I. 2010/35 art.2]({TNA}/{EXCLUSION}/article/2/made)
restricts the definition of bank in specified insurance cases. Territorial extent
alone cannot establish application to any institution.

## Scope of verification

The [replayable checks](Checked.lean) compare the actual words and labels across
four captures. Lean checks the general appointment, the two subsection (3) descriptions
separately, the original-instrument routes, and the changing consultation checklist.
Each consultation input means legally sufficient prior consultation, including any
permitted reliance under section 263(4). The checklist requires independent support
that the duty applies. Special applications, savings and the full financial resolution
regime remain outside this fragment.

The [source journal](sources.json) records the source hashes, changes, dates and
correction checks. With the captured cache, Lean and Poppler, run
`python -m audit.banking_numbering_2009 --expect` to regenerate the three files offline
and compare every byte.
"""


def run(output=OUTPUT, expect=False, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download, timeout=60))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.BankingNumbering2009"], check=True)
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
