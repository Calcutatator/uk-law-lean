"""Financial Services Act 2010 Sch. 2 para. 32 and the distinct receiving text."""

import argparse
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import WORK, feed_for
from .primary_commencement import AS_OF, read_assent
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources, xml_url

OUTPUT = Path(f"results/{AS_OF}/primary-2010/consumer-insert")
MODEL = "UKLaw.Legislation.ConsumerInsert2010"
ACT, MAIN = "ukpga/2010/28", "ukpga/2000/8"
ADDRESS = ACT + "/schedule/2/paragraph/32"
A, B = (MAIN + "/section/" + label for label in ("425A", "425B"))
FIRST, REVIEW = "2010-04-08", str(AS_OF)
DAYS = (FIRST, "2013-12-31", "2014-01-01", "2020-12-30", "2021-01-01", REVIEW)
CAPITAL, EXIT, ORDER = "uksi/2013/3115", "uksi/2019/632", "uksi/2020/75"
WA, EU = "ukpga/2020/1", "ukpga/2018/16"
UK = "E+W+S+N.I."
PHRASE = "or if does not have one"
SENTENCE = f"if it had its registered office ({PHRASE}, its head office) in an EEA State;"
PRINT = WORK / "2010/consumer-insert/ukpga_20100028_en.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
PRINT_SHA = "7d0292d9a77437a50c52dea3defccfb9318a20f2160329c8d5f5d7892ef028c4"
FILES = tuple(map(Path, (
    "audit/consumer_insert_2010.py", "audit/local_act_prints.py", "audit/sources.py",
    "audit/commencement_catalogue.py", "audit/primary_cohort_sources.py", "audit/primary_commencement.py",
    "audit/provision_assessment.py", "audit/remote_gambling_2014.py", "audit/provision_commencement.py",
    "audit/collect_effects.py", "audit/recovered_appointments.py", "audit/clml.py", "UKLaw/Core.lean",
    "UKLaw/Legislation/ConsumerInsert2010.lean",
)))


def normalized(node):
    return " ".join(" ".join(node.itertext()).split())


def tokens(node):
    return re.findall(r"\w+|[^\w\s]", normalized(node).replace("’", "'"))


def named(doc, item):
    node, = [e for e in doc.root.iter() if e.tag in {LEG + "P1", LEG + "P2"}
             and e.get("IdURI", "").replace("http:", "https:", 1) == f"{TNA}/id/{item}"]
    return node


def clause(doc, item, path):
    return " ".join(source_words(doc, item)[path])


def printed(first, second):
    require("32 After section 425 insert— “425A Consumers: regulated activities" in first
            and second.startswith("58 Financial Services Act 2010 (c. 28) Schedule 2")
            and second.count(PHRASE) == 1 and SENTENCE in second
            and "(7) In this section— “credit institution” means— (a)" in second
            and "(b) an institution which would satisfy the requirements" in second
            and "425B Consumers: regulated activities carried on by others" in second
            and "section 425A if the activities were carried on by authorised persons.” 33" in second,
            "Review original print labels, wording or missing subject")


def printing(sources, original, dated, pages):
    require(PRINT_URL in [n.get("href", "").replace("http:", "https:", 1)
                          for n in original.root.iter(ATOM + "link") if n.get("title") == "Print Version"]
            and all(not list(d.root.iter(META + "CorrectionSlip")) for d in (original, dated)),
            "Review XML links or corrections")
    for item, doc in pages.items():
        content, = [n for n in doc.root.iter() if n.get("id") == "content"]
        pdfs = [n.get("href") for n in content.iter() if n.get("href", "").endswith(".pdf")]
        links = ([PRINT_URL.removeprefix(TNA), f"/{ACT}/pdfs/ukpgaen_20100028_en.pdf"]
                 if item == ACT else [f"/{MAIN}/pdfs/ukpga_20000008_en.pdf"])
        require(pdfs == links and "Correction slips if issued will be listed separately" in text(content),
                f"Check correction slips at {item}")
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Original print differs")
    output = subprocess.check_output(["pdftotext", "-layout", "-f", "59", "-l", "60", str(PRINT), "-"],
                                     text=True, timeout=60)
    printed(*[" ".join(p.split()) for p in output.split("\f")[:2]])
    return {"url": PRINT_URL, "sha256": PRINT_SHA, "printed_page": 58, "pdf_page": 60}


def commencement(original, dated):
    words = source_words(original, ACT)
    require(read_assent(original) == {"day": FIRST, "printed_dates": (FIRST,)}
            and words["section/25"] == ("This Act extends to England and Wales, Scotland and Northern Ireland.",)
            and words["section/24/1"] == ("Schedule 2 contains minor and consequential amendments.",)
            and words["schedule/2/paragraph/1"] == ("The Financial Services and Markets Act 2000 is amended as follows.",)
            and "Part 1 contains amendments of the Financial Services and Markets Act 2000" in " ".join(words["section/24/2"])
            and words["section/26/1"] == ("The following provisions of this Act come into force on the day on which this Act is passed—",)
            and words["section/26/1/g"] == ("in section 24—",)
            and "relating to the paragraphs of Schedule 2 mentioned in paragraph (l)" in words["section/26/1/g/i"][0]
            and ", 30 to 32, " in words["section/26/1/l"][0] and words["section/26/1/l"][0].endswith("of Schedule 2.")
            and named(dated, ADDRESS).get("RestrictStartDate") == FIRST and dated.root.get("RestrictExtent") == UK
            and not list(dated.root.iter(META + "UnappliedEffect")),
            "Check 2010 insertion or express commencement")


def inserted(doc, labels):
    parent = named(doc, ADDRESS)
    block, = parent.iter(LEG + "BlockAmendment")
    inner = list(block.iter(LEG + "P1"))
    actual = [normalized(n.find(LEG + "Pnumber")) for n in inner]
    require(actual == labels and normalized(parent).startswith("32 After section 425 insert—")
            and normalized(parent).count(PHRASE) == 1 and SENTENCE in normalized(parent)
            and (labels != ["425A"] or "425B" not in normalized(doc.root.find(LEG + "Primary"))),
            "Review insertion text")
    return dict(zip(actual, inner, strict=True))


def receiving(doc, address, day):
    require(doc.url == xml_url(address, day) and doc.root.get("DocumentURI") == f"http://www.legislation.gov.uk/{MAIN}/{day}"
            and doc.root.get("RestrictExtent") == UK, "Wrong receiving edition")
    require(any(n.get("Type") == "F" and "Ss. 425A, 425B inserted (8.4.2010)" in text(n)
                and "26(1)(l), Sch. 2 para. 32" in text(n) for n in doc.root.iter(LEG + "Commentary")),
            "Review subsequent annotation")
    return named(doc, address)


def definitions(versions, old, dated):
    a0 = receiving(versions[A, FIRST], A, FIRST)
    require(tokens(old["425A"]) == tokens(dated["425A"]) == tokens(a0),
            "Check inserted consumer definition against first receiving text")
    for day in (FIRST, REVIEW):
        require(tokens(receiving(versions[B, day], B, day)) == tokens(old["425B"]), "Check the 425B text")
    words = source_words(versions[A, FIRST], MAIN)
    for position, fragment in (
        ("1", "provisions of this Act which apply this section"),
        ("2/a", "use, have used or may use"), ("2/b", "relevant rights or interests"),
        ("3/a", "authorised persons in carrying on regulated activities"),
        ("3/b", "investment firms, or credit institutions, in providing relevant ancillary services"),
        ("3/c", "acting as appointed representatives"),
        ("4/a", "attributable to, the use of the services by others"),
        ("4/b", "on P's behalf or in a fiduciary capacity"),
        ("5", "persons who are, have been or may be beneficiaries"),
        ("6", "deals with another person"), ("7", "does not involve the carrying on of a regulated activity"),
    ):
        require(fragment in " ".join(words["section/425A/" + position]), "Review original consumer test")
    require("would be consumers as defined by section 425A if the activities were carried on by authorised persons"
            in clause(versions[B, FIRST], MAIN, "section/425B/2"), "Check counterfactual route")
    samples = []
    for day in DAYS:
        doc = versions[A, day]
        receiving(doc, A, day)
        body = normalized(named(doc, A + "/7"))
        directive = ("banking consolidation directive" if day < "2014-01-01" else
                     "capital requirements directive" if day < "2020-12-31" else None)
        require((body.count(PHRASE) == 1 and SENTENCE in body and directive in body) if directive else
                (PHRASE not in body and "credit institution" not in body), "Check s.425A(7) date or wording")
        samples.append({"day": day, "contains_phrase": PHRASE in body, "directive_in_a": directive})
    for item in (A, B):
        unapplied = list(versions[item, REVIEW].root.iter(META + "UnappliedEffect"))
        powers = [e for e in unapplied if e.get("AffectedProvisions") == "Act"]
        require(len(unapplied) == 37 and all("425" not in e.get("AffectedProvisions", "") for e in unapplied)
                and [e.get("AffectingProvisions") for e in powers] == ["s. 79(4)", "s. 81(10)"]
                and all(e.get("AffectingURI", "").endswith("/ukpga/2014/21")
                        and e.get("Type", "").startswith("power to apply conferred") for e in powers),
                "Check unapplied receiving Act effects")
    return {"425A_7": samples, "425B_text_matches_insert": [FIRST, REVIEW],
            "unapplied_xml_entries": 37, "act_wide_application_powers": 2,
            "phrase_in_reviewed_receiving_text": samples[-1]["contains_phrase"]}


def later_authorities(docs):
    capital = docs[CAPITAL, "made"]
    p = source_words(capital, CAPITAL)
    schedule, = [e for e in capital.root.iter(LEG + "Schedule") if e.get("id") == "schedule-1"]
    entries = [normalized(row[0]) for row in schedule.iter() if row.tag.endswith("}tr")]
    require("come into force on 1st January 2014" in p["regulation/1/2"][0]
            and "Schedule 1" in p["regulation/1/3"][0]
            and entries == ["Provision", "Regulations 11(1)(d) to (f), 11(2) and 11(3)", "Regulation 12",
                            "Regulation 13", "Regulation 15(6)", "Regulations 16(5)(c) to (e)",
                            "Paragraphs 15 and 16 of Part 1 of Schedule 2"]
            and p["regulation/46/1"][0].startswith("Schedule 2, which contains amendments")
            and p["schedule/2/paragraph/28"][0].startswith("In section 425A(7)")
            and "paragraph (a) of the definition of “credit institution”" in p["schedule/2/paragraph/28"][0]
            and "substitute “capital requirements directive”" in p["schedule/2/paragraph/28"][0],
            "Check the 2014 substitution and exceptions")
    for v in ("made", REVIEW):
        d = docs[EXIT, v]
        made, = d.root.iter(META + "Made")
        p = source_words(d, EXIT)
        early = [p[f"regulation/1/2/{letter}"][0].split()[1].split("(")[0].strip(";") for letter in "abcdefghi"]
        require(made.get("Date") == "2019-03-22" and "Part 7, Part 8" in p["regulation/1/2"][0]
                and early == ["49", "85", "87", "88", "130", "171", "179", "187", "190"]
                and any(part.get("id") == "part-2" and any(n.get("id") == "regulation-91" for n in part.iter(LEG + "P1"))
                        for part in d.root.iter(LEG + "Part"))
                and p["regulation/1/3"] == ("The other provisions of these Regulations come into force on exit day.",)
                and p["regulation/91/1"][0].startswith("Section 425A (consumers:")
                and p["regulation/91/3"][0].replace(" —", "—") == "In subsection (7)—"
                and p["regulation/91/3/a"] == ("omit the definition of “credit institution”;",),
                "Check the 2019 omission and commencement rule")
    w = docs[WA, "enacted"]
    p = source_words(w, WA)
    order = docs[ORDER, "made"]
    q = source_words(order, ORDER)
    require("section 42(7) of the European Union (Withdrawal Agreement) Act 2020" in enabling_sources(order)[0]
            and q["regulation/3"][0].endswith("come into force immediately before exit day—")
            and "paragraph 1(1) and (2) of Schedule 5" in q["regulation/3/b"][0]
            and read_assent(w)["day"] == "2020-01-23" and "day on which this Act is passed" in p["section/42/6"][-1]
            and "31 to 40" in p["section/42/6/c"][0]
            and "any other enactment" in p["schedule/5/paragraph/1/1/b"][0]
            and "made before exit day" in p["schedule/5/paragraph/1/1"][0]
            and "on IP completion day" in p["schedule/5/paragraph/1/1"][-1]
            and "expressly disapplied" in p["schedule/5/paragraph/1/2"][0]
            and "make different provision" in p["schedule/5/paragraph/1/3/b"][0]
            and "11.00 p.m. on 31 December 2020" in p["section/39/2"][0]
            and "“exit day” means 31 January 2020 at 11.00 p.m." in clause(docs[EU, REVIEW], EU, "section/20/1"),
            "Check commencement of the IP completion day rule")
    require("does not apply to these Regulations" in clause(docs["uksi/2020/56", "made"],
                                                            "uksi/2020/56", "regulation/1/2")
            and any("Reg. 91 in force at 31.12.2020 on IP completion day" in text(e)
                    for e in docs[EXIT, REVIEW].root.iter(LEG + "Commentary"))
            and any("Words in s. 425A(7) omitted (31.12.2020)" in text(e) and "91(3)(a)" in text(e)
                    for e in docs[A, REVIEW].root.iter(LEG + "Commentary")),
            "Check recorded omission and separately disapplied instrument")
    return {"first_limb_substitution": "2014-01-01", "omission": "2020-12-31", "uk_second": 82800,
            "made_before_exit": "2019-03-22", "exit_day": "2020-01-31",
            "conditional_on_no_applicable_exception": True}


def feed_checks(sources, hashes):
    records = {}
    for item, total in ((ACT, 25), (EXIT, 297), (ORDER, 0)):
        feed = feed_for(sources, item)
        rows = changes(sources, feed, item)
        require(len(rows) == total, f"Review effects for {item}")
        hashes.update({q["url"]: q["sha256"] for q in feed["pages"]})
        records[item] = rows
    changes_to_act = [r["affected_label"] for r in records[ACT] if r["type"] != "coming into force"]
    require(sorted(changes_to_act) == sorted([
        "s. 8", "Sch. 2 para. 29(2)(b)", "Sch. 2 para. 29(3)(b)", "s. 2(1)(6)", "Sch. 1", "s. 1",
        "s. 2(2)-(5)", "s. 3(2)-(4)", "s. 6", "s. 7", "Sch. 2 para. 2-6", "Sch. 2 para. 11-14",
        "Sch. 2 para. 27", "Sch. 2 para. 34"]), "Check changes affecting paragraph 32")
    commencement, = [r for r in records[EXIT] if r["affected_label"] == "reg. 91"]
    revocation, = [r for r in records[EXIT] if r["affected_label"] == "Regulations" and r["type"] == "revoked"]
    require(revocation["affecting_act"] == "ukpga/2023/29"
            and [st["result"] for st in revocation["stages"]] == ["undatedProspective"],
            "Review the separate revocation record")
    require(commencement["affecting_label"] == "reg. 1(3)" and commencement["type"] == "coming into force"
            and [st["day"] for st in commencement["stages"]] == ["2020-12-31"],
            "Check the later instrument's commencement record")
    return {"entries": {item: len(v) for item, v in records.items()}, "other_2010_changes": changes_to_act,
            "regulation_91_commencement": commencement["id"], "prospective_revocation": revocation["id"]}


def verify(sources):
    editions = [(ACT, "enacted"), (ACT, REVIEW), *((A, day) for day in DAYS), (B, FIRST), (B, REVIEW),
                (CAPITAL, "made"), (EXIT, "made"), (EXIT, REVIEW), (ORDER, "made"), (WA, "enacted"),
                (EU, REVIEW), ("uksi/2020/56", "made")]
    docs = {pair: sources.document(*pair) for pair in editions}
    resources = {owner: sources.read(f"{TNA}/{owner}/resources") for owner in (ACT, MAIN)}
    original, revised = docs[ACT, "enacted"], docs[ACT, REVIEW]
    commencement(original, revised)
    old, dated = inserted(original, ["425A", "425B"]), inserted(revised, ["425A"])
    printed_record = printing(sources, original, revised, resources)
    history = definitions(docs, old, dated)
    later = later_authorities(docs)
    hashes = {doc.url: doc.digest for doc in (*docs.values(), *resources.values())}
    controls = feed_checks(sources, hashes)
    return {"address": ADDRESS, "start": FIRST, "review_day": REVIEW, "extent": UK, "phrase": PHRASE,
            "listed_correction_slips": 0, "classification": "missingSubjectInAmendingWords",
            "print": printed_record, "original": {"sections": list(old), "wording": SENTENCE},
            "dated": {"sections": list(dated), "wording": SENTENCE},
            "receiving": history, "timing": later, "changes": controls, "source_hashes": dict(sorted(hashes.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(record):
    from .provision_commencement import day_term
    timeline = record["timing"]
    reference = record["receiving"]
    items = ",\n".join(f"  ({day_term(e['day'])}, {str(e['contains_phrase']).lower()})"
                        for e in reference["425A_7"])
    amending = str(record["phrase"] in record["dated"]["wording"]).lower()
    receiving_phrase = str(reference["phrase_in_reviewed_receiving_text"]).lower()
    quoted = str("425B" in record["dated"]["sections"]).lower()
    received = str(REVIEW in reference["425B_text_matches_insert"]).lower()
    return f"""import {MODEL}
open UKLaw UKLaw.Legislation.ConsumerInsert2010 Std.Time
open Finding

private def instant : CivilInstant := ⟨{day_term(timeline["omission"])}, {timeline["uk_second"]}⟩
private def bound := deferredStart established established established instant
private def samples : List (PlainDate × Bool) := [
{items}
]
example : compare ({day_term(timeline["made_before_exit"])} : PlainDate)
    {day_term(timeline["exit_day"])} = .lt := by decide +kernel
example : (samples.head?).map Prod.fst = some {day_term(record["start"])} := by decide +kernel
example : samples.all (fun (day, present) =>
    (compare day {day_term(record["start"])} != .lt) &&
    ((omissionReached (.beginningOfDay day) bound == .ruledOut) == present)) = true := by decide +kernel
example : omissionReached ⟨instant.day, 82799⟩ bound = .ruledOut := by decide +kernel
example : omissionReached ⟨instant.day, 82800⟩ bound = .established := by decide +kernel
example : omissionReached instant (deferredStart established established unverified instant)
    = .unverified := rfl
example : locate {amending} {receiving_phrase} = .amendingOnly := rfl
example : locate {quoted} {received} = .receivingOnly := rfl

private def supplied : Service :=
  ⟨established, established, unverified, unverified, unverified, ruledOut⟩
private def beneficiary : Connection :=
  ⟨ruledOut, established, ruledOut, ruledOut, ruledOut, ruledOut⟩
example : originalA established unverified [(supplied, beneficiary)] = .established := rfl
example : originalA established established [] = .ruledOut := rfl
example : originalA established unverified [] = .unverified := rfl
example : originalB established established (definition established [(supplied, beneficiary)])
    = .established := rfl
example : originalB established ruledOut established = .ruledOut := rfl
example : creditInstitution ruledOut established ruledOut = .ruledOut := rfl
example : creditInstitution ruledOut established established = .established := rfl
example : creditInstitution ruledOut unverified established = .unverified := rfl
"""


def run(output=OUTPUT, expected=None, download=False):
    record = verify(OfficialSources(CACHE / "official", offline=not download, timeout=50))
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        checked = work / "Checked.lean"
        checked.write_text(proof(record))
        subprocess.run(["lake", "build", MODEL], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(checked)], check=True)
        json_file(work / "sources.json", record)
        if expected is not None:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        if output != expected:
            output.mkdir(exist_ok=True)
            for file in work.iterdir():
                file.replace(output / file.name)
    return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    mode.add_argument("--download", action="store_true")
    args = parser.parse_args()
    evidence = run(args.output, args.expect, args.download)
    print(evidence["address"], evidence["start"], evidence["receiving"]["425A_7"])
