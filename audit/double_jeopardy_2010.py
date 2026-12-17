"""Reconstruct section 145(2)(c) and test the Scottish respondent disclosure route."""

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
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2010/double-jeopardy")
MODEL = Path("UKLaw/Legislation/DoubleJeopardy2010.lean")
ACT, AMENDMENT = "asp/2010/13", "asp/2011/16"
FIRST, SECOND = "ssi/2011/178", "ssi/2011/365"
START, CHANGE = "2011-06-06", "2011-11-28"
SECTION = ACT + "/section/145"
INSERT = "key-42dae4b094586ec83f85840ad3ed8d43"
DOCS = {
    (ACT, "enacted"): "6694f61f19c7169273568fb717d8b483be198930c5a8e13e03fda4727655a016",
    (ACT, str(AS_OF)): "2fa8eb406da5cee360128d8d9607ffa1c2787786bfb7145bc34ec5dcc3afdfe0",
    (AMENDMENT, "enacted"): "8f4441281f7a4ede7265f35bf3367b4d080d2c9035ed390c875a28b5a5fb7f42",
    (AMENDMENT, str(AS_OF)): "7c94882ff809a3b8edaa0d88b96cdc7e904d1ab82f920dca70af10efdb5e6660",
    (FIRST, "made"): "4b3a0d031240bf01cc55598bb37358059117fad23be8df7db02f0255383cffac",
    (SECOND, "made"): "81c1e848d466b7066a4392641b82d64ad789af5a0b802e30623d37e7bf40d2c4",
    (SECTION, START): "bdf9463f7d77944506cf62493f7bed1dd88f4bbcfe890881d7fa566aad27601a",
    (SECTION, "2011-11-27"): "165f68d253eedec31c7fbbaf8606bf33c56d750bf1bb65fd9fa17df612fe180c",
    (SECTION, CHANGE): "74200604a1da941ec0308da52129a776b179112771790f0d55919783d3e9c8bf",
}
FEEDS = {
    ACT: (519, "81d63f8a86345b92b92c4325752a8c8675ddc30eb350d505f80b720756a07af0"),
    AMENDMENT: (54, "4b88eec50e533f5490fabf89629bd9f7debc1c387a9d76e26625676c304e959e"),
    FIRST: (0, "346f07f84ab4670c0e670e7e7c45096bd302bda29757a0bbaff50c0e4d17bd7c"),
    SECOND: (0, "13289486e8211eb09ff592f9f7baed555dd5deeb68b1997c61f1273bd26dd946"),
}
PRINTS = {
    ACT: (174, 165, "555d9b3be1415ca11aad55315dc26c95655792fcd457fbdff33aa7995d617639"),
    AMENDMENT: (21, 20, "8f96e41d582fde9506f62296de205b05163dffb9f63c610de4cb39fbaaf60707"),
}
FILES = (MODEL, *map(Path, ("audit/double_jeopardy_2010.py", "audit/bulk_inputs.py", "audit/bulk.py",
    "audit/sources.py", "audit/local_act_prints.py", "audit/primary_cohort.py", "audit/primary_cohort_sources.py",
    "audit/primary_commencement.py", "audit/recovered_appointments.py", "audit/remote_gambling_2014.py",
    "audit/provision_assessment.py", "audit/provision_commencement.py", "UKLaw/Core.lean")))
LIMB = re.compile(r"where the application for the section 145 order is made by virtue of section 141\((2|3A?)\), "
                  r"whether the conditions in subsection \((3|4A?)\) apply")
ORIGINAL = [["i", "2", "3"], ["ii", "3", "4"]]
THIRD = ["iii", "3A", "4A"]


def node(doc, key):
    found, = doc.root.findall(f".//*[@id='{key}']")
    return found


def entry(limb):
    label = text(limb.find(LEG + "Pnumber"))
    words = text(limb.find(LEG + "P4para"))
    match = LIMB.match(words)
    require(match and words[match.end():] in (", or", ", and", ", ...", " or", ","), f"Unexpected limb {words}")
    return [label, *match.groups()]


def branches(doc):
    return [entry(e) for e in node(doc, "section-145-2-c").iter(LEG + "P4")]


def added(doc):
    passage = node(doc, "schedule-paragraph-22-a-ii")
    block, = passage.iter(LEG + "BlockAmendment")
    require("after sub-paragraph (ii) insert" in text(passage) and text(block.find(LEG + "Text")) == "or",
            "Review insertion direction")
    third, = block.iter(LEG + "P4")
    return entry(third)


def printed(sources, owner, original, dated):
    page, number, pin = PRINTS[owner]
    year, n = owner.split("/")[1:]
    file = f"asp_{year}00{n}_en.pdf"
    url = f"{TNA}/{owner}/pdfs/{file}"
    link, = [e for e in original.root.iter(META + "Alternative") if not e.get("Title")]
    require(link.get("URI", "").replace("http:", "https:") == url, "Check print locator")
    path = CACHE / "double-jeopardy-2010" / file
    if not sources.offline:
        download_pdf(url, path, sources)
    require(digest(path) == pin, "Changed official print")
    line = " ".join(subprocess.check_output(
        ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"], text=True).split())
    found = [list(m.groups()) for m in re.finditer(r"\((i{1,3})\) " + LIMB.pattern, line)]
    if owner == ACT:
        require("2010 (asp 13) 165" in line and "145 Application for section 145 order: determination" in line
                and found == ORIGINAL, "Check printed section 145")
    else:
        require(line.startswith("20 Double Jeopardy (Scotland) Act 2011 (asp 16)")
                and "22 In section 145 (application for section 145 order: determination)" in line
                and "(ii) after sub-paragraph (ii) insert “or (iii)" in line and found == [THIRD],
                "Check printed paragraph 22(a)(ii)")
    index = sources.read(f"{TNA}/{owner}/resources")
    content = node(index, "content")
    links = [e.get("href") for e in content.iter() if e.get("href", "").endswith(".pdf")]
    require(links == [url.removeprefix(TNA), url.removeprefix(TNA).replace("asp_", "aspen_")]
            and "Correction slips if issued will be listed separately" in text(content)
            and not any(list(d.root.iter(META+"CorrectionSlip")) for d in (original, dated)),
            "Recheck correction slips")
    return {"url": url, "sha256": pin, "printed_page": number, "pdf_page": page, "limbs": found,
            "resources": index.url, "resources_sha256": index.digest, "listed_correction_slips": 0}


def compare(original, added_limb, shown):
    require(original == ORIGINAL and added_limb == THIRD, "Review original and amending branches")
    expected = original + [added_limb]
    require(shown == ORIGINAL + [["ii", "3A", "4A"]], "Review the revised edition")
    require([b[1:] for b in expected] == [b[1:] for b in shown], "Change to the substantive links")
    return expected


def section_review(docs):
    original = branches(docs[ACT, "enacted"])
    addition = added(docs[AMENDMENT, "enacted"])
    require(addition == added(docs[AMENDMENT, str(AS_OF)]), "Check the amending Act in both editions")
    dated = docs[ACT, str(AS_OF)]
    shown = branches(dated)
    expected = compare(original, addition, shown)
    child = node(dated, "section-145-2-c-iin1")
    require(child.get("IdURI", "").endswith("/section/145/2/c/iin1")
            and {e.get("CommentaryRef") for e in child.iter(LEG+"Addition")} == {INSERT},
            "Wrong insertion identity")
    note = text(node(dated, INSERT))
    require("145(2)(c)(iii)" in note and "Sch. para. 22(a)(ii)" in note and "2011/365" in note,
            "Check editorial commentary")
    versions = {}
    for owner, day in [(SECTION, START), (SECTION, "2011-11-27"), (SECTION, CHANGE), (ACT, str(AS_OF))]:
        doc = docs[owner, day]
        section = node(doc, "section-145")
        group, = [e for e in doc.root.iter(LEG+"P1group") if section in list(e)]
        when = START if day < CHANGE else CHANGE
        require(doc.root.get("RestrictExtent") == "S" and group.get("RestrictExtent", "S") == "S"
                and group.get("RestrictStartDate") == when and group.get("RestrictEndDate") ==
                (CHANGE if day < CHANGE else None) and branches(doc) == (original if day < CHANGE else shown),
                f"Check Scottish edition {day}")
        versions[day] = {"url": doc.url, "sha256": doc.digest, "limbs": branches(doc), "version_start": when}
    return {"owner": ACT, "address": SECTION + "/2/c", "as_of": str(AS_OF), "territory": "S",
            "finding": "revisedEditionNumberingError", "original": original, "insertion": addition,
            "expected": expected, "shown": shown, "versions": versions, "commentary": note,
            "change_id": INSERT, "inserted_address": child.get("IdURI")}


def effects(sources, docs):
    feeds, matching = {}, {}
    for item, (count, pin) in FEEDS.items():
        feed = feed_for(sources, item)
        rows = changes(sources, feed, item)
        stamp = sha256(json.dumps(feed, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()
        require(stamp == pin and len(rows) == count, f"Check all changes to {item}")
        feeds[item] = feed
        if not count:
            continue
        if item == ACT:
            targets = [r for r in rows if re.match(r"^s\. (140A|14[1-5])\b", r["affected_label"])]
            require(len(targets) == 17 and {r["affecting_act"] for r in targets} == {FIRST, AMENDMENT}
                    and any(r["id"] == INSERT and r["affected_label"] == "s. 145(2)(c)(iii) and word"
                            and r["affecting_label"] == "Sch. para. 22(a)(ii)" for r in targets),
                    "Review affected sections and labels")
        else:
            targets = [r for r in rows if r["affected_label"] in
                       ("s. 13", "s. 16", *(f"sch. para. {n}" for n in range(17, 23)))]
            require(len(targets) == 8 and all(r["affecting_act"] == SECOND and r["affecting_label"] == "art. 3"
                                             for r in targets), "Review amendment commencement")
        require(all(r["attributes"]["Applied"] == "true" and [s["day"] for s in r["stages"] if s["day"]]
                    == [START if r["affecting_act"] == FIRST else CHANGE] for r in targets), "Check stages")
        unapplied = [e.get("AffectedProvisions") for e in docs[item, str(AS_OF)].root.iter(META+"UnappliedEffect")]
        require(all(t.startswith(("s. 117(", "s. 118(", "s. 121(", "s. 122(", "s. 123(") if item == ACT
                                 else ("s. 4(", "s. 9(")) for t in unapplied), "Check outstanding amendments")
        matching[item] = {"unapplied_elsewhere": unapplied, "selected": [
            {k: r[k] for k in ("id", "affected_label", "affecting_label", "affecting_act", "type")} for r in targets]}
    return {"feeds": feeds, "selected_effects": matching}


def appointment(doc, item, made, expected, excerpts):
    preamble = text(next(doc.root.iter(LEG + "SecondaryPreamble")))
    require(next(doc.root.iter(META+"Made")).get("Date") == made and "Scottish Ministers make" in preamble
            and expected in preamble, "Check order authority")
    terms = {}
    for location, strings in excerpts.items():
        terms[location] = text(node(doc, location))
        require(all(v in terms[location] for v in strings), f"Check {item} {location}")
    return {"made": made, "url": doc.url, "sha256": doc.digest, "terms": terms, "preamble": preamble}


def starts(docs):
    first = docs[FIRST, "made"]
    initial = appointment(first, FIRST, "2011-03-07", "206(1) of the Criminal Justice and Licensing (Scotland) Act 2010", {
        "article-1-2": ("first appearance of the accused", "on petition", "on indictment"),
        "article-2": ("corresponding date specified in column3", "unless otherwise specified in articles 3 to 10"),
        "article-3": ("Sections 141 to 149", "first appearance of the accused", "recording of a plea of not guilty",
                      "on or after 6thJune 2011", "appellate proceedings arising out of such criminal proceedings")})
    entries = [[text(c) for c in e] for e in node(first, "schedule").iter() if e.tag.endswith("}tr")
               and len(e) and text(e[0]) in ("Section 141", "Section 145")]
    require(entries == [["Section 141", "Application for section 145 order", "6th June 2011", ""],
                        ["Section 145", "Application for section 145 order: determination", "6th June 2011", ""]],
            "Check original appointments")
    initial.update(day=START, schedule=entries, scope="subjectToArticle3")
    later = appointment(docs[SECOND, "made"], SECOND, "2011-10-25",
                        "15(1) and 17(3) of the Double Jeopardy (Scotland) Act 2011", {
        "article-1": ("comes into force on 28th November 2011",),
        "article-2-1": ("first appearance of the respondent", "first appearance on petition",
                        "first appearance on indictment", "recording of a plea of not guilty"),
        "article-3": ("2011 Act, in so far as not already in force", "28thNovember 2011"),
        "article-4": ("before 6th June 2011", "Sections 140B to 140F", "section 140B(3)(a) to (c)"),
        "article-5": ("convicted or acquitted", "before 28th November 2011", "140B(4), 140C(3) and 140D(4)",
                      "need not disclose information already disclosed only where",
                      "consistent with the respondent receiving a fair hearing")})
    later.update(day=CHANGE, scope="remainder")
    return {FIRST: initial, SECOND: later}


def terms(doc, owner, cues):
    words = authority_passages(doc, owner)[0]
    for k, phrase in cues.items():
        require(phrase in words[k], f"Check statutory text at {owner}/{k}")
    return {k: words[k] for k in cues}


def verify(sources):
    docs = {k: sources.document(*k) for k in DOCS}
    require(all(d.digest == DOCS[k] for k, d in docs.items()), "Changed legislation XML")
    require(read_assent(docs[ACT, "enacted"])["day"] == "2010-08-06" and
            read_assent(docs[AMENDMENT, "enacted"])["day"] == "2011-04-27", "Check Royal Assent")
    result = section_review(docs)
    prints = {o: printed(sources, o, docs[o, "enacted"], docs[o, str(AS_OF)]) for o in (ACT, AMENDMENT)}
    require(prints[ACT]["limbs"] == result["original"] and prints[AMENDMENT]["limbs"] == [result["insertion"]],
            "Divergent printed numbering")
    statute = terms(docs[ACT, "enacted"], ACT, {
        "section/201/2/b": "different provision for different purposes", "section/206/1": "order by the Scottish Ministers"})
    amendment = terms(docs[AMENDMENT, "enacted"], AMENDMENT, {
        "section/13/2": "After section 140", "section/15/1": "paragraphs 17 to 34",
        "section/16": "schedule", "section/17/3": "except this section",
        "schedule/paragraph/17": "Part 6 of the Criminal Justice and Licensing (Scotland) Act 2010",
        "schedule/paragraph/22": "In section 145", "schedule/paragraph/22/a": "in subsection (2)(c)",
        "schedule/paragraph/22/a/i": "omit “or”", "schedule/paragraph/22/a/ii": "after sub-paragraph (ii) insert"})
    duties = terms(docs[ACT, str(AS_OF)], ACT, {
        "section/140A": "Double Jeopardy (Scotland) Act 2011",
        **{"section/"+k: "already disclosed to the respondent" for k in ("140B/4", "140C/3", "140D/4")},
        "section/141/1": "(3A)", "section/141/3A/a": "140B(2)(b), 140C(2) or 140D(3)(b)",
        "section/141/3A/b": "not likely to form part of the evidence", "section/141/3A/c": "prosecutor considers",
        "section/141/4": "likely to cause a real risk", "section/141/5": "must apply",
        "section/142/8": "subsection (3A) of that section being met, the respondent",
        "section/143/11": "sections 144 and 145", "section/143/11/b": "respondent receiving a fair hearing",
        "section/145/1/a": "prosecutor applies", "section/145/1/b": "has been determined by the court",
        "section/145/2": "court must", "section/145/2/a": "consider the item",
        "section/145/2/b": "if the court has not made an exclusion order",
        "section/145/2/d": "determine whether subsection (5) applies",
        "section/145/4A/a": "140B(2)(b), 140C(2) or 140D(3)(b)",
        "section/145/4A/b": "not likely to form part of the evidence", "section/145/4A/c": "real risk of substantial harm",
        "section/145/4A/d": "not inconsistent", "section/145/4A/e": "protected only if",
        "section/145/5": "disclosed or partly disclosed", "section/145/5/a": "paragraph (c) of subsection (4A)",
        "section/145/5/b": "receiving a fair trial", "section/145/6": "(but not subsection (5))",
        "section/145/7": "may make a section 145 order requiring", "section/145/8": "in particular"})
    result.update(prints=prints, authorities={ACT: statute, AMENDMENT: amendment}, duties=duties,
                  orders=starts(docs), **effects(sources, docs))
    hashes = dict(sources.used)
    for paper in prints.values():
        hashes[paper["url"]] = paper["sha256"]
    result.update(official_source_hashes=dict(sorted(hashes.items())), dependencies={str(p): digest(p) for p in FILES})
    return result


def proof(data):
    lines = ["import UKLaw.Legislation.DoubleJeopardy2010", "open UKLaw UKLaw.Legislation.DoubleJeopardy2010", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    def limb(row):
        return "⟨" + ", ".join(json.dumps(s) for s in row) + "⟩"

    def limbs(rows):
        return "[" + ", ".join(map(limb, rows)) + "]"

    check(f"original = {limbs(data['prints'][ACT]['limbs'])}")
    check(f"inserted = {limb(data['prints'][AMENDMENT]['limbs'][0])}")
    check(f"originalDay = {day_term(data['orders'][FIRST]['day'])} ∧ changeDay = {day_term(data['orders'][SECOND]['day'])}")
    check(f"insertThird {limbs(data['original'])} {limb(data['insertion'])} = some {limbs(data['expected'])}")
    for day, edition in data["versions"].items():
        seen = limbs(edition['limbs'])
        check(f"original = {seen}" if day < CHANGE else f"numberingError {limbs(data['expected'])} {seen}")
    check("initialScope originalDay ∧ ¬ initialScope (originalDay.addDays (-1))")
    check("assumeEarlierDisclosureRules (originalDay.addDays (-1)) ∧ ¬ assumeEarlierDisclosureRules originalDay")
    check("priorDisclosureException (changeDay.addDays (-1)) .established .ruledOut = .ruledOut")
    check("priorDisclosureException changeDay .established .ruledOut = .established")
    check("priorDisclosureException (changeDay.addDays (-1)) .established .unverified = .unverified")
    check("applicationDuty .established .established .established = .established")
    check("applicationDuty .established .ruledOut .established = .ruledOut")
    check("respondentHearing .established .established .ruledOut = .ruledOut")
    check("respondentHearing .established .unverified .established = .unverified")
    check("courtConditions .established .established .established .established .established = .established")
    check("alternative .established .unverified = .unverified")
    check("mayPrevent .established .established .ruledOut = .established")
    check("mayRequire .established .established = .established")
    return "\n".join(lines) + "\n"


def report(data):
    return f"""# Section 145 and the repeated Scottish subparagraph

**One numbering error in the revised publication.** The third limb of
[Criminal Justice and Licensing (Scotland) Act 2010 s 145(2)(c)]({TNA}/{SECTION}/{data["as_of"]})
is displayed as a second (ii). The [amending Act]({TNA}/{AMENDMENT}/schedule/paragraph/22/enacted)
directs insertion of (iii). The three substantive links agree with the amending text.

| Subparagraph | Basis in s 141 | Conditions in s 145 | Display on {data["as_of"]} |
| --- | --- | --- | --- |
| (i) | (2) | (3) | (i) |
| (ii) | (3) | (4) | (ii) |
| (iii) | (3A) | (4A) | (ii) |

The [2010 print, page 165, PDF page 174]({data["prints"][ACT]["url"]}#page=174)
had only (i) and (ii). The [2011 print, page 20, PDF page 21]({data["prints"][AMENDMENT]["url"]}#page=21)
contains both the instruction in paragraph 22(a)(ii) and the inserted (iii).
Neither [2010 resources]({TNA}/{ACT}/resources) nor [2011 resources]({TNA}/{AMENDMENT}/resources)
listed a correction slip. The revised 2010 text uses the same editorial change identifier on
the displayed second (ii) and the commentary identifying that limb as (iii). The error appears
in the publisher’s [28 November 2011 edition]({TNA}/{SECTION}/2011-11-28) and the review edition.
This comparison identifies a discrepancy in the revised text and establishes no defect in
either printed Act. It does not date the publisher's first introduction of the discrepancy.

## Timing and transitions

[SSI 2011/178 articles 2–3 and Schedule]({TNA}/{FIRST}/made)
commenced sections 141–149 on 6 June 2011 for specified proceedings. Article 3 looks to
the initial solemn appearance or recorded summary plea of not guilty on or after that date
and includes appellate proceedings arising from qualifying criminal proceedings.
A changes-feed description of a whole start cannot dispense with this qualification.

[SSI 2011/365 articles 3–5]({TNA}/{SECOND}/made)
began the remaining provisions of the Double Jeopardy (Scotland) Act 2011 on 28 November 2011.
Its article 4 supplies an assumption for section 140B(3) where the respondent first appeared
in the original proceedings before 6 June 2011. Article 5 qualifies the prior-disclosure
exception for an original conviction or acquittal before 28 November 2011. Reliance
on prior disclosure must then be consistent with a fair hearing. Whether sections 141–145
apply in a particular proceeding is a separate premise.

## Conditional disclosure rules

[Sections 141–145]({TNA}/{ACT}/part/6/{AS_OF}) create a respondent route.
On a qualifying disclosure duty, if the information is unlikely to form part of the evidence
and the prosecutor considers the statutory risk test met, the prosecutor must apply to the court.
Once an application is made and ancillary applications are resolved, the court must consider
the item and offer the prosecutor an opportunity to be heard. It must offer the respondent
the same opportunity unless excluded. Sections 142(8) and 143(11) extend the relevant references to the respondent
and a fair hearing.

The court separately determines the five conditions in s 145(4A). When those are met, the court
must determine whether a form of full or partial disclosure would remove the risk while
preserving fairness. The model proves that the powers under subsections (6) and (7)
cannot both be established on the same findings. It leaves the exercise of discretion,
the underlying duty of disclosure, contested facts and other possible remedies open.

## Verification

The [reader](../../../../audit/double_jeopardy_2010.py) checks 519 captured effects for the 2010 Act,
54 for the 2011 Act and zero for each order. It retains the relevant records, four dated
readings of s 145, print receipts and source digests in [sources.json](sources.json).
The [Lean model](../../../../UKLaw/Legislation/DoubleJeopardy2010.lean) checks the ordered
triples, transition boundaries and decision rules. Source parsing and legal interpretation
are reviewed inputs. The limb comparison concerns labels and substantive links only.
Punctuation and conjunctions are outside the comparison.

~~~sh
python -m audit.double_jeopardy_2010 --output .audit-cache/double-jeopardy-2010/replay --expect {OUTPUT}/sources.json
~~~
"""


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", "UKLaw.Legislation.DoubleJeopardy2010"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        data.update(proof_sha256=digest(lean), report_sha256=digest(work / "REPORT.md"))
        json_file(work / "sources.json", data)
        names = ("Checked.lean", "REPORT.md", "sources.json")
        if expect:
            for name in names:
                ref = expect if name == "sources.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different Scottish check in {name}")
        for name in names:
            (work / name).replace(output / name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["finding"])
