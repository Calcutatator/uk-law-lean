"""2009 Welsh Measure original-address commencement, checking both language editions."""

import argparse
import json
import re
import subprocess
from collections import Counter
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import welsh_timing_2009 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources, xml_url

OUTPUT = ROOT / "welsh-addresses"
WORK = CACHE / "primary-cohorts/2009/welsh-addresses"
PRIOR = timing.OUTPUT
MODULE = "UKLaw.Interpretation.WelshAddresses2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
DEPS = (
    ROSTER,
    MODEL,
    PRIOR / "coverage.json",
    PRIOR / "Checked.lean",
    PRIOR / "REPORT.md",
    ROOT / "welsh-curriculum/sources.json",
    *map(
        Path,
        (
            "audit/welsh_addresses_2009.py",
            "audit/welsh_timing_2009.py",
            "audit/provision_assessment.py",
            "audit/provision_versions.py",
            "audit/sources.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
        ),
    ),
)
ACTS = timing.ACTS
ROUTES = {
    "approval": "exact",
    "next": "exact",
    "twoMonths": "exact",
    "exactDay": "exact",
    "byDay": "by",
    "omitted": "open",
    "replaced": "open",
    "unresolvedDescription": "open",
    "noticeMissing": "open",
}
START = {"exact": "wholeStarted", "by": "fullyStartedBy", "open": "noWholeAuthorityLocated"}
L1, L2, G1, G2, H, E1, E2, E3 = [
    "wsi/" + x
    for x in ("2009/3174", "2011/97", "2009/1796", "2009/3272", "2013/1985", "2011/1468", "2011/1951", "2012/320")
]
POWERS = {
    L1: (1, "49(2)"),
    L2: (1, "49(2)"),
    G1: (2, "53(2)"),
    G2: (2, "53(2)"),
    H: (3, "12(3)"),
    E1: (5, "26"),
    E2: (5, "26"),
    E3: (5, "26(3)"),
}
WELSH_NAMES = {1: "Dysgu a Sgiliau", 2: "Llywodraeth Leol", 3: "Bwyta’n Iach mewn Ysgolion", 5: "Addysg"}
DEC, JAN, COURSE, ENTITLEMENT = "2009-12-07", "2010-01-01", "2011-01-19", "2011-02-14"
JULY, APRIL, AUDIT = "2009-07-17", "2010-04-01", "2011-04-01"
AUG, SEPT = "2013-08-08", "2013-09-02"
JUNE, FOUNDATION, FEB, MARCH = "2011-06-11", "2011-09-01", "2012-02-10", "2012-03-06"
CY = ["a", "b", "c", "ch", "d", "dd", "e", "f", "ff", "g", "ng", "h", "i", "j", "l", "ll", "m", "n"]
# The two language editions use different letter sequences.
LISTS = [
    (
        L1,
        "2-1",
        DEC,
        "7 December 2009",
        "7 Rhagfyr 2009",
        [1, 4, 7, 9, 11, 12, 13, 14, 18, 20, 40, 41, 42, 43, 44, 45, 47, list(range(11, 23))],
    ),
    (L1, "2-2", JAN, "1 January 2010", "1 Ionawr 2010", [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 15, 16, 17, 19]),
    (
        L2,
        "2-1",
        COURSE,
        "19 January 2011",
        "19 Ionawr 2011",
        [23, 25, 26, 28, 30, *range(31, 40), 47, list(range(1, 11))],
    ),
    (L2, "2-2", ENTITLEMENT, "14 February 2011", "14 Chwefror 2011", [21, 22, 24, 27, 28, 29, 30]),
    (
        G1,
        "2",
        JULY,
        "17 July 2009",
        "17 Gorffennaf 2009",
        [1, "2(2)(3)", 4, 5, 6, 7, "8(1)-(6)", "15(8)(9)", 16, 25, 31, 32, 35, 36, 38, 45, 47],
    ),
    (E3, "2", FEB, "10 February 2012", "10 Chwefror 2012", [3, 7, 8, 11, 12, 17, 18, 19, 23, [1, 4]]),
    (E3, "3", MARCH, "6 March 2012", "6 Mawrth 2012", [1, 2, 4, 5, 6, 9, 10, 13, 14, 15, 16, 23, [2, 3, 5]]),
]


def norm(node):
    return " ".join(" ".join(node.itertext()).split())


def element(doc, key):
    (result,) = [n for n in doc.root.iter() if n.get("id") == key]
    return result


def wording(doc, tag="Body"):
    return norm(next(doc.root.iter(LEG + tag)))


def pinned_orders(sources, originals):
    captures = {}
    docs = {}
    for k, (n, power) in POWERS.items():
        owner = ACTS[n - 1]
        en, cy = [sources.document(k, version) for version in ("made", "made/welsh")]
        docs[k] = (en, cy)
        preambles = [wording(d, "SecondaryPreamble") for d in docs[k]]
        require(
            "The Welsh Ministers" in preambles[0]
            and originals[owner]["title"] in preambles[0]
            and "Gweinidogion Cymru" in preambles[1]
            and WELSH_NAMES[n] in preambles[1]
            and all(power in t for t in preambles),
            "Check order power or Measure",
        )
        (made,) = [x.get("Date") for x in en.root.iter(META + "Made")]
        cymade = [x.get("Date") for x in cy.root.iter(META + "Made")]
        require(
            originals[owner]["day"] <= made
            and cy.root.get(timing.intake.welsh.LANG) == "cy"
            and (
                cymade == [made]
                or (
                    not cymade
                    and k == E2
                    and made == "2011-07-29"
                    and "Gwnaed 29 Gorffennaf 2011" in wording(cy, "SecondaryPrelims")
                )
            ),
            "Wrong maker date",
        )
        feed = feed_for(sources, k)
        require(feed["complete"], "Incomplete incoming effects")
        controls = changes(sources, feed, k)
        entries = [
            (x["type"], x["affected_label"], x["affecting_act"], x["affecting_label"], x["stages"][0]["day"])
            for x in controls
        ]
        want = (
            []
            if k != L1
            else [("coming into force", f"art. {a}", k, "", made) for a in (1, 2, 3)]
            + [("words substituted", "art. 3", "wsi/2010/1142", "Sch. 2 para. 27", "2010-05-05")]
        )
        if k == G2:
            want = [
                ("word inserted", "art. 3(3)(a)", "wsi/2010/2237", "art. 2(2)", "2010-09-08"),
                ("substituted", "art. 3(4)", "wsi/2010/2237", "art. 2(3)", "2010-09-08"),
            ]
        if k == E3:
            want = [("coming into force", f"art. {a}", k, "", made) for a in (1, 2, 3, 4)] + [
                ("revoked", "art. 4", "wsi/2014/3267", "reg. 2(2)", "2015-01-05")
            ]
        require(Counter(entries) == Counter(want), "Unreviewed amendment or commencement")
        captures[k] = {
            "owner": owner,
            "made": made,
            "en": reference(en),
            "cy": reference(cy),
            "preambles": preambles,
            "feed": feed,
            "controls": entries,
        }
    return docs, captures


def ss(*subjects):
    return [f"s. {s}" for s in subjects]


def expected_records(docs, orders):
    records = []

    def add(k, article, day, labels, scope="whole"):
        require(orders[k]["made"] <= day, "Order made after appointment")
        for label in labels:
            records.append((orders[k]["owner"], k, "art. " + article, day, label, scope))

    for k, article, day, edate, wdate, subjects in LISTS:
        en, cy = docs[k]
        anchor = "article-" + article
        require(edate in norm(element(en, anchor)) and wdate in norm(element(cy, anchor)), "Review appointed day")
        for ix, subject in enumerate(subjects):
            letter = chr(97 + ix)
            parts = [norm(element(d, anchor + "-" + l)) for d, l in ((en, letter), (cy, CY[ix]))]
            if isinstance(subject, list):
                expected = subject if k == E3 else [subject[0], subject[-1]]
                require(
                    all(list(map(int, re.findall(r"\d+", p))) == expected for p in parts), "Check Schedule list"
                )
                labels = [f"Sch. para. {i}" for i in subject]
            else:
                number = int(re.match(r"\d+", str(subject))[0])
                require(
                    re.match(rf"\w+ section {number}\b", parts[0], re.IGNORECASE)
                    and re.match(rf"\w+ adran {number}\b", parts[1], re.IGNORECASE),
                    f"Changed appointment {k} {parts}",
                )
                if k == G1:
                    require(
                        all(re.findall(r"\d+", p) == re.findall(r"\d+", str(subject)) for p in parts),
                        "Different split in local government order",
                    )
                labels = ss(subject)
            scope = "whole"
            if (k == L1 and subject in (4, 7, 9, 11, 47)) or (k == L2 and subject in (28, 30, 47)):
                scope = "qualified" if article == "2-1" and (k, subject) != (L2, 47) else "remainder"
            if k == E3 and subject == 23:
                scope = "qualified"
            ref = article[0] + ("(" + article[-1] + ")" if len(article) > 1 else "") + f"({letter})"
            if k == L2 and subject == 26:
                ref = "2)(1)(c)"  # literal feed spelling, not a clause identifier
            add(k, ref, day, labels, scope)
    for k, edition in docs.items():
        en, cy = map(wording, edition)
        for frag, wfrag in {
            L1: [
                ("preparatory work", "gwaith paratoi"),
                ("section 116D(2)", "adran 116D(2)"),
                ("section 116F(3)", "adran 116F(3)"),
                ("section 116H(3)", "adran 116H(3)"),
                ("fully", "yn llawn"),
                ("academic year 2009 to 2010", "2009 i 2010"),
            ],
            L2: [
                ("section 33G(3)", "adran 33G(3)"),
                ("section 33I(3)", "adran 33I(3)"),
                ("in so far as not commenced", "i'r graddau nad yw wedi ei chychwyn"),
            ],
            H: [
                ("8 August 2013 for section 4", "8 Awst 2013 ar gyfer adran 4"),
                (
                    "2 September 2013 for sections 1 to 3 and 5 to 11",
                    "2 Medi 2013 ar gyfer adrannau 1 i 3 a 5 i 11",
                ),
            ],
            E1: [
                ("Section 20", "adran 20"),
                ("day after the day on which this Order is made", "drannoeth y diwrnod y gwneir y Gorchymyn hwn"),
            ],
            E2: [("Sections 21", "adrannau 21"), ("and 22", "a 22"), ("1 September 2011", "1 Medi 2011")],
            E3: [
                ("paragraphs 1 and 4", "paragraffau 1 a 4"),
                ("paragraphs 2, 3 and 5", "paragraffau 2, 3 a 5"),
                ("regulations under section 17", "rheoliadau o dan adran 17"),
                (
                    "Carmarthenshire County Council and Wrexham County Borough Council",
                    "Cyngor Sir Caerfyrddin a Chyngor Bwrdeistref Sirol Wrecsam",
                ),
            ],
            G2: [
                ("1 January 2010", "1 Ionawr 2010"),
                ("1 April 2010", "1 Ebrill 2010"),
                ("1 April 2011", "1 Ebrill 2011"),
                ("insofar as they are not already in force", "i'r graddau nad ydynt eisoes mewn grym"),
            ],
        }.get(k, []):
            require(frag in en and wfrag in cy, f"Scope changed at {k} {frag} / {wfrag}")
    require((date.fromisoformat(orders[E1]["made"]) + timedelta(days=1)).isoformat() == JUNE, "Check s.20 day")
    add(E1, "2", JUNE, ss(20))
    add(E2, "2", FOUNDATION, ss(21, 22))
    add(H, "2(a)", AUG, ss(4))
    add(H, "2(b)", SEPT, ss(1, 2, 3, *range(5, 12)))
    first, second, third = "2 Sch. 1", "3(1) Sch. 2", "4 Sch. 3"
    add(G2, first, JAN, ss("15(7)", 52) + ["Sch. 4"], "qualified")
    add(
        G2,
        first,
        JAN,
        ss(37, *range(39, 45), 46, "51(2)(3)")
        + [f"Sch. {n} para. {p}" for n, count in ((2, 6), (3, 9)) for p in range(1, count + 1)],
    )
    add(
        G2,
        second,
        APRIL,
        ss(
            "2(1)",
            3,
            "8(7)",
            *range(9, 14),
            "15(1)(6)",
            18,
            "19(1)(c)-(h)(2)-(4)",
            *range(20, 25),
            *range(26, 31),
            33,
            34,
            "51(1)",
        )
        + [f"Sch. 1 para. {i}" for i in range(1, 37)],
    )
    add(G2, second, APRIL, ss("15(7)"), "remainder")
    add(G2, second, APRIL, ss("17(a)", "19(1)(b)", 52) + ["Sch. 4"], "qualified")
    add(G2, third, AUDIT, ss(14, "15(2)-(5)", 17), "remainder")
    add(G2, third, AUDIT, ss("19(1)(a)(b)", "24(2)(a)"))
    return Counter(records)


def check_records(docs, orders, raw):
    expected = expected_records(docs, orders)
    found = Counter()
    for k, rows in raw.items():
        for r in rows:
            if r["type"] != "coming into force" or r["affecting_act"] == k:
                continue
            (stage,) = r["stages"]
            require(
                r["attributes"]["AffectedExtent"] == "E+W"
                and not stage["prospective"]
                and not stage["invalid_date"],
                "Different extent or stage",
            )
            found[
                k,
                r["affecting_act"],
                r["affecting_label"],
                stage["day"],
                r["affected_label"],
                stage["qualification"],
            ] += 1
    require(found == expected and found.total() == 229, f"Review index {(found - expected).most_common(3)}")
    return dict(Counter(key[-1] for key in found.elements()))


def print_ref(doc, owner, path, printed, pdf, needles):
    url = f"{TNA}/{owner}/pdfs/{path.name}"
    links = {n.get("href", "").replace("http:", "https:", 1) for n in doc.root.iter(ATOM + "link")}
    links.update(n.get("URI", "").replace("http:", "https:", 1) for n in doc.root.iter(META + "Alternative"))
    require(url in links, "Print metadata missing")
    contents = subprocess.check_output(
        ["pdftotext", "-layout", "-f", str(pdf), "-l", str(pdf), str(path), "-"], text=True
    )
    words = " ".join(contents.split())
    require(all(x in words for x in needles), f"Review printed page {pdf} at {url}")
    return {
        "url": url,
        "sha256": digest(path),
        "printed_page": printed,
        "pdf_page": pdf,
        "checked_fragments": needles,
    }


def discrepancy(sources, docs):
    checks = {}
    for order, act, section, part, key in (
        (G2, ACTS[1], 17, 1, "localGovernment17"),
        (E3, ACTS[4], 23, 2, "education23"),
    ):
        result = {"order": order, "target": act + f"/section/{section}", "part": part, "editions": {}}
        for lang, suffix in (("en", ""), ("cy", "/welsh")):
            original = docs[order][int(bool(suffix))]
            response = sources.read(xml_url(order, str(AS_OF) + suffix))
            if order == G2:
                require(response.digest == original.digest, "Review the as-made-only status of 2009/3272")
                phrase = ("Adran" if suffix else "Section") + " 17(1)(a)"
                require(
                    phrase in norm(list(original.root.iter(LEG + "Schedule"))[1]),
                    "Recheck printed cross-reference",
                )
            else:
                require(
                    response.digest == sources.document(order, str(AS_OF)).digest
                    and response.root.get(timing.intake.welsh.LANG, "en") == "en",
                    "Recheck language of returned edition",
                )
                phrase = "Rhan 1" if suffix else "Part 1"
                for art in ("article-2", "article-3"):
                    require(
                        phrase in norm(element(original, art))
                        and ("adran 23" if suffix else "section 23") in norm(element(original, art)),
                        "Check Part description",
                    )
                require(
                    wording(response).count("section 23") == 2 and wording(response).count("Part 1") >= 2,
                    "Check dated Part description",
                )
            targets = {}
            for version in ("enacted", str(AS_OF)):
                parent = sources.document(act, version + suffix)
                node = element(parent, f"part-{part}")
                subject = element(parent, f"section-{section}")
                require(subject in list(node.iter(LEG + "P1")), "Wrong Measure Part")
                if section == 17:
                    require(
                        [x.get("id") for x in subject.iter() if x.get("id")]
                        == ["section-17", "section-17-a", "section-17-b"],
                        "Target numbering changed",
                    )
                targets[version] = reference(parent)
            extra = WORK if (section == 17 and suffix) else timing.intake.INTAKE.parent
            path = extra / f"mwa_2009000{act[-1]}_{'we' if suffix else 'en'}.pdf"
            parent = sources.document(act, "enacted" + suffix)
            if section == 17:
                printed = [
                    print_ref(
                        parent,
                        act,
                        path,
                        11,
                        14,
                        [
                            "17 Gwybodaeth am welliannau" if suffix else "17 Improvement information and planning",
                            "(a) a yw" if suffix else "(a) whether",
                            "(b) i ba raddau" if suffix else "(b) the extent",
                        ],
                    )
                ]
            else:
                printed = [
                    print_ref(parent, act, path, 15, 17, ["RHAN 2" if suffix else "PART 2"]),
                    print_ref(
                        parent,
                        act,
                        path,
                        16,
                        18,
                        ["23 Mân ddiwygiadau" if suffix else "23 Minor and consequential"],
                    ),
                ]
            result["editions"][lang] = {
                "order_original": reference(original),
                "order_expression": phrase,
                "order_dated_request": {
                    **reference(response),
                    "returned_uri": response.root.get("DocumentURI"),
                    "returned_language": response.root.get(timing.intake.welsh.LANG, "en"),
                },
                "target_xml": targets,
                "target_print": printed,
            }
        if order == G2:
            result["order_print"] = [
                print_ref(
                    docs[order][0],
                    order,
                    WORK / "wsi_20093272_mi.pdf",
                    5,
                    5,
                    ["Section 17(1)(a)", "Adran 17(1)(a)"],
                )
            ]
            result["reading"] = "No numbered subsection (1). Article 4 and Schedule 3 give a later whole bound."
        else:
            p = WORK / "wsi_20120320_mi.pdf"
            result["order_print"] = [
                print_ref(
                    docs[order][0],
                    order,
                    p,
                    4,
                    4,
                    [
                        "Part 1",
                        "Rhan 1",
                        '"Mesur 2009"',
                        'In this Order, "the 2009 Measure" ("Mesur',
                        '2009") means the Education',
                    ],
                ),
                print_ref(docs[order][0], order, p, 5, 5, ["Part 1", "Rhan 1", "section 23", "adran 23"]),
            ]
            result["reading"] = "Part 1 description conflicts with Part 2 section 23. No whole date exported."
            require(
                all("Mesu 2009" in norm(element(d, "article-1-2")) for d in (docs[order][0], response))
                and "Mesur 2009" in norm(element(docs[order][1], "article-1-2")),
                "Check English definition",
            )
            result["xml_only"] = {"article": "1(2)", "english_xml": "Mesu 2009", "bilingual_print": "Mesur 2009"}
        checks[key] = result
    return checks


def local_controls(sources, docs):
    en, cy = docs[G2]
    en_s = [norm(x) for x in en.root.iter(LEG + "Schedule")]
    cy_s = [norm(x) for x in cy.root.iter(LEG + "Schedule")]
    require(
        len(en_s) == len(cy_s) == 3
        and all(re.findall(r"\d+", a) == re.findall(r"\d+", b) for a, b in zip(en_s, cy_s, strict=True)),
        "Review local list alignment",
    )
    for group, phrases in zip(
        en_s,
        (
            (
                "Section 15(7)",
                "Section 15(7)(b)",
                "Section 37",
                "Sections 39 to 44",
                "Section 46",
                "Section 51(2) and (3) and Schedule 2 and 3",
                "Section 52 and Schedule 4",
                "Local Government Act 2000",
            ),
            (
                "Section 2(1)",
                "Section 3;",
                "Section 8(7)",
                "Sections 9 to 13",
                "Sections 15(1), (6) and (7)",
                "Section 17(1)(a)",
                "Section 18",
                "Section 19(1)(b) for the purposes",
                "Section 19(1)(c) to (h)",
                "Sections 20 to 24",
                "Sections 26 to 30",
                "Sections 33 and 34",
                "Section 51(1) and Schedule 1",
                "Section 52 and Schedule 4",
                "Audit Commission Act 1998 and the Local Government Act 1999",
            ),
            (
                "Section 14",
                "Section 15(2), (3), (4) and (5)",
                "Section 17;",
                "Section 19(1)(a)",
                "Section 19(1)(b)",
                "Section 24(2)(a)",
            ),
        ),
        strict=True,
    ):
        require(all(p in group for p in phrases), "Review local enactment targets")
    parent = sources.document(ACTS[1], "enacted")
    titles = re.findall(r"([A-Z][a-z]+ [A-Z][a-z]+ Act \d{4})", norm(element(parent, "schedule-4")))
    require(
        titles == ["Audit Commission Act 1998", "Local Government Act 1999", "Local Government Act 2000"],
        "Check completeness of the repeal table",
    )
    return {"schedules_en": en_s, "schedules_cy": cy_s, "repeal_subjects": titles}


def gateway(sources, raw):
    parent = sources.document(ACTS[4], "enacted")
    amend = sources.document("wsi/2011/1651", "made")
    equality = sources.document("ukpga/2010/15", "enacted")
    require(
        "prior to commencement" in norm(element(parent, "section-20-2"))
        and "including any provision of this Measure" in norm(element(parent, "section-20-4"))
        and "Schedule 27" in norm(element(equality, "section-211-2"))
        and "Disability Discrimination Act 1995 The whole Act." in norm(element(equality, "schedule-27"))
        and "Disabled pupils" in norm(element(equality, "schedule-17"))
        and "The Equality Act 2010 repealed the Disability Discrimination Act 1995."
        in wording(amend, "ExplanatoryNotes"),
        "Review repeal and corresponding provisions",
    )
    require(
        "approved by resolution" in wording(amend, "SecondaryPrelims")
        and "omit paragraphs 6 to 9" in norm(element(amend, "article-13-3")),
        "Check approval or omission",
    )
    marks = []
    for number in range(9, 17):
        require(
            f"For section {number} of the Measure" in norm(element(amend, f"article-{number - 6}")),
            "Amendment target changed",
        )
        marks.append(("substituted", f"s. {number}", f"art. {number - 6}", "2011-07-06"))
    marks.append(("omitted", "Sch. para. 6-9", "art. 13(3)", "2011-07-06"))
    observed = [
        (r["type"], r["affected_label"], r["affecting_label"], r["stages"][0]["day"])
        for r in raw[ACTS[4]]
        if r["affecting_act"] == "wsi/2011/1651" and r["type"] in ("substituted", "omitted")
    ]
    require(Counter(marks) == Counter(observed), "Check pre-appointment substitutions")
    feed = feed_for(sources, "wsi/2011/1651")
    require(
        feed["complete"] and not changes(sources, feed, "wsi/2011/1651"),
        "Unreviewed change to amending instrument",
    )
    return {
        "change": reference(amend),
        "effects": observed,
        "authority": reference(equality),
        "controls": feed,
        "s20_appointment": JUNE,
        "made": "2011-07-05",
        "operative": "2011-07-06",
    }


def amendments(sources):
    out = {}
    for k, target, phrases in [
        ("wsi/2010/1142", L1, ["In article 3 of the Learning and Skills", "substitute “local authority”"]),
        ("wsi/2010/2237", G2, ["In paragraph (3)(a) of article 3", "For paragraph (4) of article 3 substitute"]),
        (
            "wsi/2014/3267",
            E3,
            [
                "5 January 2015",
                "(Pilot) Regulations 2012 are revoked",
                "Article 4 of the Education (Wales) Measure 2009",
                "Order 2012 is revoked",
            ],
        ),
    ]:
        doc = sources.document(k, "made")
        t = norm(element(doc, "schedule-2-paragraph-27")) if target == L1 else wording(doc)
        require(all(p in t for p in phrases), "Review later savings changes")
        out[k] = {"target": target, "source": reference(doc), "checked_phrases": phrases}
    pilot = "wsi/2012/321"
    doc = sources.document(pilot, "made")
    require(
        "come into force on 6 March 2012" in wording(doc)
        and "cease to have effect at the end of 30 June 2015" in wording(doc)
        and "Carmarthenshire County Council and Wrexham County Borough Council are specified" in wording(doc),
        "Check pilot dates and areas",
    )
    feed = feed_for(sources, pilot)
    effects = changes(sources, feed, pilot)
    require(
        Counter(
            (z["type"], z["affected_label"], z["affecting_act"], z["affecting_label"], z["stages"][0]["day"])
            for z in effects
        )
        == Counter(
            [("revoked", "Regulations", "wsi/2014/3267", "reg. 2(1)", "2015-01-05")]
            + [("coming into force", f"reg. {a}", pilot, "reg. 1(1)", MARCH) for a in range(1, 6)]
        ),
        "Different pilot effects",
    )
    out[pilot] = {
        "source": reference(doc),
        "feed": feed,
        "appointed": MARCH,
        "sunset_end": "2015-06-30",
        "revoked": "2015-01-05",
    }
    return out


def subject(n, path):
    parts = path.split("/")
    if parts[0] == "section":
        number = int(parts[1])
        sub = int(parts[2]) if n == 2 and number in (2, 8, 15, 19, 24, 51) and len(parts) > 2 else 0
        letter = ord(parts[3]) - 96 if n == 2 and (number, sub) in ((19, 1), (24, 2)) and len(parts) > 3 else 0
        return ("body", number, sub, letter)
    match = re.fullmatch(r"schedule(?:/(\d+))?(?:/paragraph/(\d+)(?:/.+)?)?", path)
    require(match is not None, "Unknown Measure address")
    number, para = (int(x or 0) for x in match.groups())
    return ("schedule", number, para)


def schedule(n, k, p):
    if n == 1:
        if not p:
            return "byDay", COURSE, L1 + " art.2(1)(r) and " + L2 + " art.2(1)(p)"
        if p <= 10:
            return "exactDay", COURSE, L2 + " art.2(1)(p)"
        return "exactDay", DEC, L1 + " art.2(1)(r)"
    if n == 2:
        if k in (2, 3):
            return "exactDay", JAN, G2 + " art.2 Sch.1"
        return "byDay", APRIL, G2 + (" art.3(1) Sch.2" if k == 1 else " arts.2 and 3, Sch.1 and 2, savings apply")
    if n == 5:
        if 6 <= p <= 9:
            return "omitted", None, "wsi/2011/1651 art.13(3), omitted before appointment"
        return "unresolvedDescription", None, E3 + " arts.2(i)–(j) and 3(l)–(m), Part 1 scope issue"
    raise ValueError(f"Uncovered Schedule {n}")


def learning(section):
    if section == 47:
        return "byDay", COURSE, L1 + " art.2(1)(q), " + L2 + " art.2(1)(o)"
    if section in (4, 7, 9, 11):
        return "byDay", JAN, L1 + " art.2(1) limited purposes and 2(2) fully"
    if section in (28, 30):
        return "byDay", ENTITLEMENT, L2 + " art.2(1) limited purposes and 2(2) remainder"
    for order, art, day, _, _, numbers in LISTS:
        if order in (L1, L2) and section in numbers:
            ref = order + " art.2(" + art[-1] + ")(" + chr(97 + numbers.index(section)) + ")"
            if section == 5:
                ref += ", subject to the 2009–10 reporting exception in art.3"
            return "exactDay", day, ref
    raise ValueError("Unassigned learning provision")


def local(number, sub, letter):
    if (
        number in (1, 4, 5, 6, 7, 16, 25, 31, 32, 35, 36, 38, 45, 47)
        or (number == 2 and sub in (2, 3))
        or (number == 8 and 1 <= sub <= 6)
        or (number == 15 and sub in (8, 9))
    ):
        return "exactDay", JULY, G1 + " art.2"
    if number in (37, 39, 40, 41, 42, 43, 44, 46) or (number == 51 and sub in (2, 3)):
        return "exactDay", JAN, G2 + " art.2 Sch.1"
    if (
        number in (14, 17)
        or (number == 15 and sub in (0, 2, 3, 4, 5))
        or (number == 19 and (not sub or (sub == 1 and letter in (0, 1, 2))))
        or (number == 24 and (not sub or (sub == 2 and letter in (0, 1))))
    ):
        extra = {17: ", disregarding the earlier unmatched s.17(1)(a)", 24: ", duplicate listing of s.24(2)(a)"}
        return "byDay", AUDIT, G2 + " arts.3–4 Sch.2–3" + extra.get(number, "")
    earlier = {
        2: G1 + " art.2(b)",
        8: G1 + " art.2(g)",
        15: G2 + " art.2 Sch.1",
        51: "s.53(1) and " + G2 + " art.2 Sch.1",
        52: G2 + " art.2 Sch.1",
    }
    first = earlier.get(number)
    return "byDay", APRIL, (first + " and " if first else "") + G2 + " art.3(1) Sch.2 subject to savings"


def education(number):
    if number == 20:
        return "exactDay", JUNE, E1 + " art.2, day after making"
    if number in (21, 22):
        return "exactDay", FOUNDATION, E2 + " art.2"
    if number == 23:
        return "unresolvedDescription", None, E3 + " arts.2(i) and 3(l), limited purposes and Part 1 issue"
    if 9 <= number <= 16:
        return "replaced", None, f"wsi/2011/1651 art.{number - 6}. Appointment under {E3} applies to substitute"
    for order, article, day, _, _, numbers in LISTS:
        if order == E3 and number in numbers:
            ref = order + " art." + article + "(" + chr(97 + numbers.index(number)) + ")"
            if number in (4, 5):
                ref += ", art.4 saving as made, revoked 5 January 2015"
            return "exactDay", day, ref
    raise ValueError("Unassigned Education subject")


def classify(n, row, path, category):
    labels = path.split("/")
    root = next(p for i in range(len(labels), 0, -1) if (p := "/".join(labels[:i])) in row["domain"])
    rule = row["domain"][root]
    if rule in ("approval", "nextDay", "twoMonths"):
        (item,) = [x for x in row["readings"] if x["clock"] == rule]
        return ("next" if rule == "nextDay" else rule), item["outcome"][2], item["clause"]
    if rule == "afterNotice":
        return "noticeMissing", None, "ss.21(2)(b) and (3), Clerk’s newspaper publication unverified"
    require(rule in ("mixed", "order"), "Unreviewed route")
    kind, number, *sub = category
    if kind == "schedule":
        result = schedule(n, number, *sub)
    elif n == 1:
        result = learning(number)
    elif n == 2:
        result = local(number, *sub)
    elif n == 3:
        result = ("exactDay", AUG, H + " art.2(a)") if number == 4 else ("exactDay", SEPT, H + " art.2(b)")
    elif n == 5:
        result = education(number)
    else:
        raise ValueError("Unsupported appointment")
    clock, day, ref = result
    return clock, day, {1: "s.49(2)", 2: "s.53(2)", 3: "s.12(3)", 5: "s.26(3)"}[n] + ", " + ref


def review(sources):
    receipt = read(PRIOR / "coverage.json")
    for key, file in [("report_sha256", "REPORT.md"), ("proof_sha256", "Checked.lean")]:
        require(receipt.pop(key) == digest(PRIOR / file), "Previous proof or report changed")
    data = timing.verify(sources)
    require(json.loads(json.dumps(data)) == receipt, "Bilingual receipt changed")
    return receipt


def ledger(sources, data, emit):
    acts = {}
    counts = Counter()
    for n, k in enumerate(ACTS, 1):
        parent = data["acts"][k]
        original = parent["originals"]["original"]
        en, cy = [publication(sources.document(k, v), k, False) for v in ("enacted", "enacted/welsh")]
        roster = read(ROSTER)["acts"][k]
        checksum = sha256("".join(p + "\n" for p in sorted(en)).encode()).hexdigest()
        require(
            original == roster["original"]
            and len(en) == roster["address_count"]
            and en.keys() == cy.keys()
            and checksum == roster["address_sha256"],
            "Different original inventory",
        )
        groups = Counter()
        totals = Counter()
        ids = set()
        for full, entries in sorted(en.items()):
            (entry,) = entries
            (counterpart,) = cy[full]
            require(
                entry["uri"] == counterpart["uri"]
                and entry["uri"]
                and entry["uri"] not in ids
                and not entry["alternate"]
                and not counterpart["alternate"],
                "Ambiguous source identifier",
            )
            ids.add(entry["uri"])
            path = full.removeprefix(k + "/")
            category = subject(n, path)
            clock, day, basis = classify(n, parent, path, category)
            kind = ROUTES[clock]
            require(
                (day is None) == (kind == "open") and (not day or parent["day"] <= day <= str(AS_OF)),
                f"Unexpected start {full}",
            )
            start = [START[kind]] + ([day] if day else [])
            totals[kind] += 1
            groups[category, clock, tuple(start)] += 1
            if emit:
                emit(
                    {
                        "act": k,
                        "path": full,
                        "source_ids": [entry["uri"]],
                        "subject": category,
                        "clock": clock,
                        "kind": kind,
                        "day": day,
                        "start": start,
                        "basis": k + " " + basis,
                    }
                )
        require(
            len(groups) == len({s for s, _, _ in groups}) and len(ids) == roster["source_identifier_count"],
            "Ambiguous subject or incomplete coverage",
        )
        acts[k] = {
            "title": parent["title"],
            "day": parent["day"],
            "original": original,
            "original_cy": parent["originals"]["original_cy"],
            "counts": dict(totals),
            "addresses": totals.total(),
            "groups": [
                {"subject": list(s), "clock": c, "start": list(r), "count": w}
                for (s, c, r), w in sorted(groups.items())
            ],
        }
        counts.update(totals)
    return acts, counts


def verify(sources, emit=None):
    data = review(sources)
    docs, orders = pinned_orders(sources, data["acts"])
    raw = {k: changes(sources, r["feed"], k) for k, r in data["acts"].items()}
    labels = check_records(docs, orders, raw)
    checks = discrepancy(sources, docs)
    reviewed = local_controls(sources, docs)
    amended = gateway(sources, raw)
    savings = amendments(sources)
    acts, counts = ledger(sources, data, emit)
    return {
        "as_of": str(AS_OF),
        "in_force_denominator": None,
        "counts": dict(counts),
        "addresses": counts.total(),
        "acts": acts,
        "orders": orders,
        "other_records": labels,
        "cross_checks": checks,
        "savings": savings,
        "local_government": reviewed,
        "education": amended,
        "inputs": {str(p): digest(p) for p in DEPS},
        "sources": dict(sorted(sources.used.items())),
    }


def proof(data):
    lines = [
        f"import {MODULE}",
        f"open Std.Time {MODULE}",
        "open UKLaw.Interpretation.ProvisionLifecycle",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        f"private def snapshot : PlainDate := {day_term(str(AS_OF))}",
        "private def check (act : Nat) (assent : PlainDate)",
        "    (entries : List (Subject × Rule × StartReading × Nat)) (count : Nat) : Bool :=",
        "  entries.all (fun (s, r, result, n) => n > 0 && decide (select act s = r) &&",
        "      decide (evaluate snapshot assent r = result)) &&",
        "    decide ((entries.map (fun x => x.2.2.2)).sum = count)",
        "",
    ]
    for n, owner in enumerate(ACTS, 1):
        row = data["acts"][owner]
        terms = []
        for g in row["groups"]:
            label = "." + " ".join(map(str, g["subject"]))
            kind = g["clock"]
            outcome, *value = g["start"]
            d = " " + day_term(value[0]) if value else ""
            parameter = d if kind in ("exactDay", "byDay") else ""
            terms.append(f"  ({label}, .{kind}{parameter}, .{outcome}{d}, {g['count']})")
        for i in range(0, len(terms), 35):
            weight = sum(g["count"] for g in row["groups"][i : i + 35])
            lines.extend(
                [
                    f"example : check {n} {day_term(row['day'])} [",
                    ",\n".join(terms[i : i + 35]),
                    f"] {weight} = true := by decide +kernel",
                    "",
                ]
            )
    for kind in START.values():
        summed = [g["count"] for row in data["acts"].values() for g in row["groups"] if g["start"][0] == kind]
        (key,) = [k for k, v in START.items() if v == kind]
        lines.append(f"example : ({summed} : List Nat).sum = {data['counts'][key]} := by decide +kernel")
    lines.append(
        f"example : ({list(data['counts'].values())} : List Nat).sum = {data['addresses']} := by decide +kernel"
    )
    for section in range(9, 17):
        actual = FEB if section in (11, 12) else MARCH
        lines.append(
            f"example : educationAppointment {section} = .exactDay {day_term(actual)} := by decide +kernel"
        )
    for day, yes in (
        ("2012-03-05", False),
        (MARCH, True),
        ("2015-01-04", True),
        ("2015-01-05", False),
        ("2015-06-30", False),
    ):
        reading = "established" if yes else "ruledOut"
        lines.append(f"example : pilotOn {day_term(day)} = .{reading} := by decide +kernel")
        for area in ("wrexham", "carmarthenshire", "otherWelsh", "unknown"):
            expected = (
                ("unverified" if area == "unknown" else "established")
                if yes and area in ("otherWelsh", "unknown")
                else "ruledOut"
            )
            for num in (4, 5):
                lines.append(
                    f"example : savedTreatment {num} 2 .{area} (pilotOn {day_term(day)}) = .{expected} := by decide +kernel"
                )
    lines.append("example : savedTreatment 4 1 .otherWelsh .established = .ruledOut := by decide +kernel")
    lines.append("example : savedTreatment 4 2 .otherWelsh .unverified = .unverified := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(data):
    lines = []
    for owner, row in data["acts"].items():
        values = " | ".join(f"{row['counts'].get(k, 0):,}" for k in ("exact", "by", "open"))
        lines.append(f"| [{row['title']}]({TNA}/{owner}/enacted) | {values} |")
    counts = data["counts"]
    groups = sum(len(x["groups"]) for x in data["acts"].values())
    return f"""# Historical commencement by original address in the five Welsh Measures of 2009

The English and Welsh originals share **{data["addresses"]:,} addresses**. Counting each
once gives **{counts["exact"]} exact dates**, **{counts["by"]} upper bounds** and **{counts["open"]} open
addresses**. This includes enclosing provisions and subdivisions. The
[ledger](timing.jsonl.gz) records each published identifier, date, kind,
statutory basis and legal subject. It counts historical readings within
their relevant scope. Present legal force and territorial totals are outside this count.

| Original Measure | Exact date | Started by | Open |
|---|---:|---:|---:|
{chr(10).join(lines)}

The [initial timing study](../welsh-timing/REPORT.md) established 185
direct dates. The eight commencement orders add 646 exact whole days
and 347 bounds. A bound is used for a remaining-purpose appointment
or a parent with different dates. This avoids assigning a single start
to provisions brought into force in stages.

## Two discrepancies in the printed orders

**Local Government, section 17.** Both columns of
[WSI 2009/3272 Schedule 2, printed and PDF page 5](https://www.legislation.gov.uk/wsi/2009/3272/pdfs/wsi_20093272_mi.pdf#page=5)
cite section 17(1)(a) for a limited audit purpose. The Measure
goes directly from section 17 to paragraphs (a) and (b). There is
no subsection (1) in either the
[English](https://www.legislation.gov.uk/mwa/2009/2/pdfs/mwa_20090002_en.pdf#page=14)
or [Welsh](https://www.legislation.gov.uk/mwa/2009/2/pdfs/mwa_20090002_we.pdf#page=14)
print, both printed page 11 and PDF page 14. Both enacted and
[dated target](https://www.legislation.gov.uk/mwa/2009/2/section/17/2026-12-11)
language editions retain that structure. The changes index uses
section 17(a). The ledger relies on the separate later appointment
of section 17 in article 4 and Schedule 3 for a bound of 1 April 2011.

**Education, section 23.** Both language columns in
[WSI 2012/320 articles 2 and 3, printed and PDF pages 4–5](https://www.legislation.gov.uk/wsi/2012/320/pdfs/wsi_20120320_mi.pdf#page=4)
describe provisions in or of Part 1. Both articles name section 23
for particular Schedule paragraphs. That section is in Part 2 in
the [English](https://www.legislation.gov.uk/mwa/2009/5/pdfs/mwa_20090005_en.pdf#page=17)
and [Welsh](https://www.legislation.gov.uk/mwa/2009/5/pdfs/mwa_20090005_we.pdf#page=17)
prints, printed pages 15–16 and PDF pages 17–18. The enacted and dated
XML of the Measure agree on the Part. The ledger leaves section 23,
the Schedule root and the addresses under paragraphs 1–5 open. This
conservative reading leaves the effect of the specific lists unresolved.
It makes no finding of invalidity.

The [receipt](coverage.json) stores URLs, print pages, digests and
returned edition identities in `cross_checks.localGovernment17` and
`cross_checks.education23`. The two dated requests for WSI 2009/3272
return the respective **as-made** editions. Both dated selectors for
WSI 2012/320 return **the same English edition**. It retains the Part 1
description. Both as-made languages were checked directly. The English
XML of article 1(2) reads “Mesu 2009” where both columns in the print
read “Mesur 2009”. This last discrepancy concerns XML transcription.

## What the appointments establish

* **Learning and Skills.** [WSI 2009/3174](https://www.legislation.gov.uk/wsi/2009/3174/made)
  and [WSI 2011/97](https://www.legislation.gov.uk/wsi/2011/97/made)
  start certain powers or purposes first. Sections 4, 7, 9 and 11 are
  wholly covered by 1 January 2010. Sections 28 and 30 are covered by
  14 February 2011. Section 47 and the Schedule combine the December
  2009 and January 2011 groups. The [later curriculum changes](../welsh-curriculum/REPORT.md)
  affect use of the text in particular cases.
* **Local Government.** [WSI 2009/1796](https://www.legislation.gov.uk/wsi/2009/1796/made)
  starts specified sections or subsections on 17 July 2009.
  [WSI 2009/3272](https://www.legislation.gov.uk/wsi/2009/3272/made)
  adds three phases. Section 51 begins with subsections (4)–(7)
  at approval, then (2)–(3) on 1 January 2010 and (1) by 1 April 2010.
  Schedule 2 lists sections 20–24, while Schedule 3 also names
  section 24(2)(a). A 1 April 2011 bound for that paragraph and
  its parents avoids deciding the earlier overlap. Section 52 and
  Schedule 4 reach all three named Acts by 1 April 2010, subject to
  the article 3 savings, later [amended](https://www.legislation.gov.uk/wsi/2010/2237/made).
* **Healthy Eating in Schools.** [WSI 2013/1985](https://www.legislation.gov.uk/wsi/2013/1985/made)
  appoints section 4 for 8 August 2013 and sections 1–3 and 5–11
  for 2 September 2013.
* **Commissioner for Standards.** The 128 addresses under
  [section 21(2)(b) and (3)](https://www.legislation.gov.uk/mwa/2009/4/section/21/enacted)
  need publication of the Clerk’s notice. The appointment record cannot
  establish that newspaper date.
* **Education.** [WSI 2011/1468](https://www.legislation.gov.uk/wsi/2011/1468/made)
  appoints section 20 the day after making, 11 June 2011.
  [WSI 2011/1951](https://www.legislation.gov.uk/wsi/2011/1951/made)
  appoints sections 21 and 22 for 1 September 2011.
  [WSI 2011/1651](https://www.legislation.gov.uk/wsi/2011/1651/made)
  substituted sections 9–16 and removed Schedule paragraphs 6–9 on
  6 July 2011. Section 20(2) expressly accommodates repeal and
  re-enactment before their commencement. The reader checks the
  [Equality Act repeal table](https://www.legislation.gov.uk/ukpga/2010/15/schedule/27/enacted),
  corresponding provisions and the later order’s approval recital.
  The correspondence of every provision and legality of the exercise
  remain review questions. The February and March 2012 appointments of
  the substitutes are recorded separately. They do not establish original
  dates for the 25 replaced or 11 omitted addresses. With the 12
  description-related reservations above, this gives 48 open addresses.

## A saving that ended early

[Article 4 of WSI 2012/320](https://www.legislation.gov.uk/wsi/2012/320/article/4/made)
preserved earlier treatment under the Education Act 1996 for local
authorities in Wales other than Carmarthenshire and Wrexham while
the pilot regulations were in force. It concerned the amendments made
by sections 4(2) and 5(2). The [pilot regulations](https://www.legislation.gov.uk/wsi/2012/321/made)
started on 6 March 2012 and provided for expiry at the end of 30 June
2015. [WSI 2014/3267](https://www.legislation.gov.uk/wsi/2014/3267/made)
revoked both the pilot and article 4 on 5 January 2015. The model
checks this earlier endpoint, its preceding day, each area class and
the unknown input case. It does not decide a child’s entitlement.

## Verification boundary

The reader checks {len(data["sources"])} official XML responses, print pages,
paired original identifiers and **229 external commencement records**
(202 whole labels, 16 qualified and 11 remainder). The literal index
label for section 26 of Learning and Skills contains an extra closing
parenthesis in “art. 2)(1)(c)”. The order itself is checked at article
2(1)(c). Index labels are reconciled separately from the operative
language. [Lean](Checked.lean) checks {groups} weighted subjects against
an [independent rule selection](../../../../UKLaw/Interpretation/WelshAddresses2009.lean)
and the provision lifecycle evaluator. Language interpretation,
mapping addresses, text and PDF extraction, and the weights remain
outside the kernel. A day assigned at an address cannot establish the
survival of its wording through subsequent changes.

Run `python -m audit.welsh_addresses_2009 --expect` with the official
cache and print files present to replay and compare every output byte.
"""


def run(output=OUTPUT, expected=None):
    if expected is True:
        expected = OUTPUT
    if expected and expected.is_file():
        require(expected.name == "coverage.json", "Expected receipt or its directory")
        expected = expected.parent
    with TemporaryDirectory() as tmp:
        work = Path(tmp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            data = verify(OfficialSources(CACHE / "official", offline=True), emit)
        path = work / "Checked.lean"
        script = proof(data)
        path.write_text(script, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        (work / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["kernel_checks"] = script.count("example :")
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Changed Welsh evidence {p.name}")
        if expected is None or (output != OUTPUT and output != expected):
            output.mkdir(exist_ok=True, parents=True)
            for p in work.iterdir():
                (output / p.name).write_bytes(p.read_bytes())
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
