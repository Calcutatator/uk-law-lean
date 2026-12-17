"""Link whistleblowing and worker-status examples to dated legislation and court holdings."""
import argparse
import json
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from . import territory_profiles as tp
from . import uksc_judgments as courts
from .bulk import json_file
from .bulk_inputs import digest
from .judgment_sources import printed_date
from .primary_cohort_sources import feed_for
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, OfficialSources
from .tax_publications import passage

OUTPUT = tp.span.ROOT / "worker-protection"
MANIFEST = Path("audit/worker_protection.json")
CASES = Path("audit/WorkerCases.lean")
ERA = "ukpga/1996/18"
NI = "nisi/1996/1919"
NEW = "ukpga/2025/36"
ORDER = "uksi/2026/323"
REPORT = "uksi/2017/507"
INDEX = courts.RESULT / "publications.jsonl"
MODULES = ("WorkerStatus", "ProtectedDisclosures", "DisclosureReports", "EmploymentDismissal", "EnterpriseReform2013")
# Physical PDF pages. Pins check the numbered paragraph and its distinguishing words.
ANCHORS = {
    "autoclenz": ("Autoclenz", [(15, 35, "relative bargaining power")]),
    "bates": ("Bates van Winkelhof", [(14, 39, "mystery ingredient"), (14, 40, "her client or customer")]),
    "pimlico": ("Pimlico Plumbers", [(15, 34, "dominant feature"), (21, 49, "reasonable margin")]),
    "gilham": ("Gilham", [(15, 44, "holders of judicial office"), (15, 45, "Northern Ireland")]),
    "jhuti": ("Jhuti", [(19, 62, "invented reason")]),
    "uber": ("Uber BV", [(28, 87, "no substitute"), (38, 119, "claimant drivers"),
                         (41, 130, "ready and willing"), (42, 136, "fact and degree"),
                         (43, 138, "unmeasured work")]),
    "iwgb": ("Independent Workers Union", [(29, 69, "virtually unfettered"),
                                           (29, 70, "its reality"), (31, 73, "article 11")]),
    "rice": ("Rice and Treadwell", [(33, 103, "fell into error"), (33, 104, "losses consequential"),
                                    (36, 111, "in substance"), (36, 112, "whole of section 47B")]),
}


def compact(t):
    return re.sub(r"\s+", "", t.replace("’", "'").casefold())


def check_pin(pages, page, number, phrase):
    # A paragraph may continue over a page break. Do not accept the next numbered paragraph.
    require(1 <= page <= len(pages) and number > 0 and phrase.strip(), "Invalid judgment pinpoint")
    start = re.search(rf"(?<!\S){number}\.\s+", pages[page - 1])
    require(start is not None, f"Missing paragraph {number} on PDF page {page}")
    body = pages[page - 1][start.end():] + " " + " ".join(pages[page:page + 1])
    para = re.split(rf"(?<!\S){number + 1}\.\s+", body, maxsplit=1)[0]
    require(compact(phrase) in compact(para), f"Recheck PDF page {page} paragraph {number} for {phrase}")


def authorities(expected):
    require(set(expected) == set(ANCHORS), "Different case scope")
    index = {x["url"]: x for x in map(json.loads, INDEX.read_text().splitlines()) if x["format"] == "pdf"}
    decisions = {}
    for case, (label, pins) in ANCHORS.items():
        spec = expected[case]
        url, citation = spec["url"], spec["citation"]
        row = index[url]
        path = courts.Publication(url, "pdf", ()).path(courts.SOURCE)
        require(row["sha256"] == digest(path) == spec["sha256"] and row["dockets"] == spec["dockets"]
                and row["matching_uksc"] == [citation], "Judgment capture changed")
        headings, pages = courts.pdf_units(path.read_bytes())
        require(citation in headings[0][1] and "JUDGMENT GIVEN ON " + spec["date"] in pages[0]
                and "EWCA Civ" in pages[0], f"Check appeal or date in {label}")
        for page, number, phrase in pins:
            check_pin(pages, page, number, phrase)
        day = printed_date(spec["date"], int(citation[1:5])).isoformat()
        require(day <= tp.DAY, "Decision after snapshot")
        decisions[case] = {**spec, "label": label, "day": day,
                           "locations": [{"pdf_page": p, "paragraph": n} for p, n, _ in pins]}
    return decisions


def check_text(doc, ref, *phrases):
    body = compact(passage(doc, ref))
    require(all(compact(p) in body for p in phrases), f"Review {ref} of {doc.url}")
    return body


def controls(s):
    gb, ni, wage, union, time, equality, reporting = [
        s.document(p, tp.DAY) for p in (ERA, NI, "ukpga/1998/39", "ukpga/1992/52/section/296",
                                        "uksi/1998/1833", "ukpga/2010/15", REPORT)]
    shared = ("any other contract", "perform personally", "client or customer of any profession")
    for doc, ref in [(gb, "section-230-3"), (ni, "article-3-3"), (time, "regulation-2"), (wage, "section-54-3")]:
        check_text(doc, ref, *shared)
    check_text(union, "section-296", "normally works or seeks to work", "professional client")
    check_text(wage, "section-1", "ordinarily works", "compulsory school age")
    check_text(wage, "section-35", "whether personally or otherwise", "control or management")
    check_text(time, "regulation-2", "at his employer’s disposal", "relevant training", "relevant agreement")
    for doc, ref in ((time, "regulation-36"), (wage, "section-34")):
        check_text(doc, ref, "absence of a worker’s contract", "responsible for paying", "if neither")
    for doc, stem, detriment, complaint, award, service, cap, target in (
        (gb, "section-43", "section-47B", "section-48", "section-49", "section-108", "section-124", "103A"),
        (ni, "article-67", "article-70B", "article-71", "article-72", "article-140", "article-158", "134A"),
    ):
        for suffix, terms in {
            "A": ("qualifying disclosure", "made by a worker"),
            "B": ("reasonable belief", "public interest", "deliberately concealed", "privilege", "commits an offence"),
            "C": ("solely or mainly", "authorised by his employer"),
            "D": ("obtaining legal advice",),
            "E": ("Minister of the Crown", "any of whose members"),
            "F": ("prescribed", "substantially true"),
            "FA": ("annual report", "identified"),
            "G": ("personal gain", "concealed or destroyed", "substantially the same information"),
            "H": ("exceptionally serious", "identity of the person"),
            "J": ("void in so far",),
            "K": ("substantially determined", "whether personally or otherwise", "Nursing and Midwifery Council"),
            "KA": ("office of constable", "treated as an employee"),
            "L": ("personal gain", "already aware"),
        }.items():
            check_text(doc, stem + suffix, *terms)
        check_text(doc, detriment, "all reasonable steps", "amounts to dismissal", "deliberate failure")
        check_text(doc, complaint + "-1A", "detriment")
        check_text(doc, award + "-6", "termination", "must not exceed", target)
        check_text(doc, award + "-6A", "good faith", "25%")
        check_text(doc, service + "-3", target)
        check_text(doc, cap + "-1A", target)
    check_text(gb, "section-95", "limiting event", "employer’s conduct")
    check_text(ni, "article-127", "limiting event", "employer’s conduct")
    check_text(gb, "section-103A", "principal reason", "protected disclosure")
    check_text(ni, "article-134A", "reguarded", "principal reason", "protected disclosure")
    check_text(s.document("nisi/1998/1763", "made"), "article-8", "134A", "shall be regarded")
    check_text(equality, "section-26", "sexual nature", "perception", "reasonable")
    before, after = "2026-04-05", "2026-04-06"
    for suffix in ("43B", "43L"):
        ref = "section-" + suffix
        docs = [s.document(ERA + "/section/" + suffix, v) for v in (before, after, tp.DAY)]
        require("sexualharassment" not in check_text(docs[0], ref)
                and check_text(docs[1], ref, "sexual harassment") == check_text(docs[2], ref)
                == check_text(gb, ref), "Check commencement-day disclosure change")
    require("sexualharassment" not in check_text(ni, "article-67B"), "Check parallel NI route")
    check_text(s.document(NEW, "enacted"), "section-23", "43B", "43L", "26(2)")
    order = s.document(ORDER, "made")
    check_text(order, "regulation-3", "6th April 2026", "Section 23")
    check_text(order, "regulation-5", "section 30")
    check_text(order, "regulation-6", "Schedule 6")
    effects = changes(s, feed_for(s, NEW), NEW)
    matches = [r for r in effects if r["affected_label"] == "s. 23" and r["type"] == "coming into force"]
    check_text(s.document(NEW, "enacted"), "section-159-3", "regulations made by the Secretary of State")
    require(sorted((r["affecting_act"], r["affecting_label"],
                    [(t["day"], t["result"]) for t in r["stages"]]) for r in matches) == [
        (NEW, "s. 159(3)", [("", "undatedProspective")]),
        (ORDER, "reg. 3(1)(2)", [(after, "recordedWholeByDay")])], "Verify actual appointment")
    subsequent = changes(s, feed_for(s, ORDER), ORDER)
    require(all(r["type"] == "coming into force" or r["affected_label"] == "reg. 7(2)" for r in subsequent),
            "Recheck commencement order effects")
    old = s.document(REPORT, "made")
    amend = s.document("uksi/2022/1324", "made")
    check_text(old, "regulation-1", "1st April 2017", "1st April 2018")
    check_text(amend, "regulation-1", "15th December 2022")
    check_text(amend, "regulation-2", "Scottish Parliament", "omit sub-paragraph (e)")
    check_text(reporting, "regulation-2", "Scottish Parliament", "smaller authorities", "on behalf")
    check_text(reporting, "regulation-3", "12 months beginning on 1st April", "in writing")
    check_text(reporting, "regulation-4", "6 months", "website")
    check_text(reporting, "regulation-5", "identify a worker", "take further action", "objectives")
    return {"change": after, "previous": before, "snapshot": tp.DAY}


def study():
    spec = json.loads(MANIFEST.read_bytes())
    s = OfficialSources(CACHE / "official", offline=True)
    dates = controls(s)
    require(s.used == spec["statutes_and_feeds"], "Recheck captured legislation or feed pages")
    cases = authorities(spec["cases"])
    files = [MANIFEST, CASES, INDEX, Path("UKLaw/Judgments/Authority.lean"),
             *(Path(f"UKLaw/Legislation/{m}.lean") for m in MODULES),
             *(Path(f"audit/{m}.py") for m in ("worker_protection", "uksc_judgments", "judgment_sources",
                                               "remote_gambling_2014", "tax_publications"))]
    return {"as_of": tp.DAY, "in_force_denominator": None, "dates": dates, "judgments": cases,
            "sources": s.used, "dependencies": {str(p): digest(p) for p in files}}


def proof(inv):
    lines = ["import UKLaw.Legislation.DisclosureReports", "open UKLaw UKLaw.Legislation Std.Time",
             "open WorkerStatus ProtectedDisclosures", "set_option maxRecDepth 8192"]
    for key, row in inv["judgments"].items():
        lines.append(f"-- {row['citation']} ({row['day']})")
        lines.append(f"example : Case.day .{key} = {day_term(row['day'])} := by decide +kernel")
    for name in ("change", "snapshot"):
        target = "harassmentStart" if name == "change" else "snapshot"
        lines.append(f"example : {target} = {day_term(inv['dates'][name])} := by decide +kernel")
    lines.append(f"example : harassmentStart.addDays (-1) = {day_term(inv['dates']['previous'])} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(inv):
    notes = {
        "autoclenz": "Consider bargaining power and actual agreement when assessing the terms.",
        "bates": "Test the statutory words. A member of the LLP could qualify without a separate test of subordination.",
        "pimlico": "A swap limited to other operatives was compatible with the personal duty found by the tribunal.",
        "gilham": "Whistleblowing protection reaches judicial office. The express observation on the NI Order needs its own authority assessment.",
        "jhuti": "An invented dismissal reason can hide the determining superior’s actual reason.",
        "uber": "Separate the contract from time at work. Availability on competing apps is a factual question.",
        "iwgb": "The riders’ actual substitution arrangements mattered for Article 11. Other statutes pose different questions.",
        "rice": "A complaint substantively about an employee’s dismissal and consequential loss cannot bypass section 47B(2) by naming a co-worker.",
    }
    rows = []
    for key, r in sorted(inv["judgments"].items(), key=lambda item: item[1]["day"]):
        links = ", ".join(f"[{v['paragraph']}]({r['url']}#page={v['pdf_page']})" for v in r["locations"])
        rows.append(f"| {r['label']} {r['citation']} | {r['day']} | {links} | {notes[key]} |")
    return f"""# Worker status, whistleblowing and dismissal

The [worked cases](../../../audit/WorkerCases.lean) check how different legal tests interact. The review uses legislation captured for 11 December 2026. The individual disclosure model accepts dates from 1 January 2026 through that snapshot. It leaves dates outside this range open.

## Why the distinction matters

A worker speaks up, a superior invents a performance problem and a decision-maker accepts it. The [example](../../../audit/WorkerCases.lean) supplies a protected disclosure as the hidden principal reason. On those facts, the model finds an automatically unfair dismissal under [section 103A](https://www.legislation.gov.uk/ukpga/1996/18/section/103A). The ordinary service threshold and ordinary compensatory cap do not apply. If the detriment in substance amounts to the employee’s dismissal, the section 47B route is excluded, even against a co-worker. A distinct earlier detriment is assessed separately. A worker outside a contract of employment cannot use the employee route on those facts. The model separately checks the counterfactual limit on compensation for termination of a worker’s contract and the discretionary maximum reduction for lack of good faith.

## Court decisions

| Judgment | Given | Paragraphs in the court PDF | Proposition or application checked |
| --- | --- | --- | --- |
{chr(10).join(rows)}

The [authority model](../../../UKLaw/Judgments/Authority.lean) distinguishes judgment day from the events being decided. The examples supply a civil appeal in England and Wales, relevance and the absence of displacement on the point. They also test a case before the judgment and unresolved priority on the same day. The code treats the separate NI observation in *Gilham* as persuasive. It does not automatically transfer the GB dismissal holding in *Rice* to the NI Order.

## Statutory checks

- [Worker status](../../../UKLaw/Legislation/WorkerStatus.lean) applies the ordinary contract test and separately checks agency, home working, training, judicial office and specified police office cases. National minimum wage eligibility, working time and trade union definitions are separate. It does not use a contractual label as conclusive evidence or calculate minimum wage hours.
- [Protected disclosures](../../../UKLaw/Legislation/ProtectedDisclosures.lean) checks grounds, public interest belief, the offence and privilege exclusions, routes to recipients, confidentiality terms, retaliation and dismissal. [Section 23](https://www.legislation.gov.uk/ukpga/2025/36/section/23/enacted) and [SI 2026/323 regulation 3](https://www.legislation.gov.uk/uksi/2026/323/regulation/3/made) add a sexual harassment ground on 6 April 2026 in Great Britain. The reader compares 5 and 6 April and the December edition. Earlier or Northern Irish disclosures may still meet other grounds. The [NI provisions](https://www.legislation.gov.uk/nisi/1996/1919/part/VA) have separate statutory references.
- [Reporting](../../../UKLaw/Legislation/DisclosureReports.lean) tests the GB rules in [SI 2017/507](https://www.legislation.gov.uk/uksi/2017/507) after [SI 2022/1324](https://www.legislation.gov.uk/uksi/2022/1324/made). The period ending 31 March 2026 has a 30 September 2026 publication deadline. Unknown facts produce lower and upper counts. The example distinguishes the recipient’s assessment from the worker’s belief and checks the ban on identifying information.

**Publication difference.** The text inserted by [article 8 of the 1998 Order](https://www.legislation.gov.uk/nisi/1998/1763/article/8/made) uses “regarded”. [Article 134A in the revised NI Order](https://www.legislation.gov.uk/nisi/1996/1919/article/134A/2026-12-11) uses “reguarded”. This is a difference between the checked editions and is excluded from the drafting error count.

The [reader](../../../audit/worker_protection.py) verifies {len(inv['sources'])} XML captures and feed pages plus the eight PDFs, docket matches, dates and specified paragraph locations. [Lean checks](Checked.lean) compare the supplied dates to the definitions. The kernel checks the consequences of supplied facts. Whether testimony is reliable, conduct is reasonable, a term reflects reality, a court proposition applies or a later authority controls requires evidence and judgment. There is no inference of entitlement to damages or resolution of a real dispute.

[Source hashes and paragraph locations](coverage.json) · [Capture manifest](../../../audit/worker_protection.json)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.worker_protection --expect {OUTPUT} --output .audit-cache/worker-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = study()
        (work / "Checked.lean").write_text(proof(inv))
        (work / "REPORT.md").write_text(report(inv))
        for file in (CASES, work / "Checked.lean"):
            subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", str(file)], check=True)
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(len(run(args.output, args.expect)["judgments"]))
