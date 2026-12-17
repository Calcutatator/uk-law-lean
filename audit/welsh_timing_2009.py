"""Check original Welsh 2009 commencement in both languages and reconcile the self-feed."""

import argparse
import json
import re
import subprocess
from collections import Counter
from copy import deepcopy
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import editions_2009 as editions
from . import originals_2009 as intake
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF, Rule, expected_day, lean_outcome, lean_timing
from .provision_assessment import edition, pinned, publication, within
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources, identifier

ROOT = intake.OUTPUT.parent
OUTPUT = ROOT / "welsh-timing"
WORK = CACHE / "primary-cohorts/2009/welsh-timing"
PINS = {
    "originals/sources.json": "7e200e7aedcb5d7badb2627e1b52f9ae0c0f8d962b69455af5132aea13b8792c",
    "originals/coverage.json": "0c55a18e98c4dd16f2362a46131d62dbae120c8ce65db9d3b5371f7a0c82b556",
    "editions/dated-sources.json": "e1bb0ad7a7ed5d71102feaa39e37d1960646a3ce73a63d883bbc40a0f077db48",
    "effects/coverage.json": "92c3b8c38b750e9b94244a17dc8b7df0142eb2ca704f0354fc477191995df282",
    "welsh-curriculum/sources.json": "50ec0f3c7759297eac7164ccc7c6030cfb801d496fc51b671963f5fab2407fb9",
}
INTERPRETATION = "ukpga/1978/30"
GOVERNMENT = "ukpga/2006/32"
AMENDMENT = "wsi/2011/1651"
HISTORICAL = {
    "2009-05-13": ("5129fa0dc9357b8e16dd8c2e15d4d0ed21a13ab8245ead17001395e5879ae1de",
                   "d8a7ae30e8d11c85107b6c4078866a5affcc1b741ba4b9c72100fa95894a730c"),
    "2009-06-10": ("5fcda8a51dfc7dc02d678e4fb48ac5c84b4fb50f77fc2f147099a54a75b9d4c9",
                   "82f72c73370036d588f5321bd5b6b71adc231df6ea2de2bc4fa7f2e420d1d963"),
    "2009-10-15": ("852b73fc727eb989d39c2cfd26fc9aa1ecb4c13d3738a8f58d9f30e662549e9a",
                   "690f9827a35a1b87ae5688c6ad572db440bceb664061ea7d7ee87673a5c2eb78"),
    "2009-12-09": ("a4dd27d4c9bb78103e822c9ff2d6efc55be351b46e115c9cf078c38ac33020a5",
                   "e87e73a50743d646188d0cab5b0c304552ee29638478217f3ac3854406bfcc2c"),
}
LANGUAGE = {
    "2009-05-13": "c87cf936ca10ec7d94039746fc52a698667f448d11f8b26dd0977feef6331bf2",
    "2009-12-09": "7acc58f5cb6fb4f2a4c132a872be17628ada30f478c6ed98e3ac1a8c96e03eda",
}
FILES = tuple(map(Path, (
    "audit/welsh_timing_2009.py", "audit/originals_2009.py", "audit/editions_2009.py", "audit/welsh_measures.py",
    "audit/primary_cohort.py", "audit/primary_commencement.py", "audit/remote_gambling_2014.py",
    "audit/provision_assessment.py", "audit/provision_versions.py", "audit/recovered_appointments.py",
    "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/Commencement.lean",
    "UKLaw/Interpretation/Periods.lean",
)))
MAKER = "welshPrimaryUnder1978"
ACTS = tuple(f"mwa/2009/{n}" for n in range(1, 6))
END = (50, 54, 12, 21, 27)
SCHEDULES = ((22,), (36, 6, 9, 0), (), (7,), (12,))
COMMENCEMENT = (49, 53, 12, 21, 26)
CLOCKS = {
    "approval": Rule("commencement", "daysFromAssent", 0),
    "nextDay": Rule("commencement", "daysFromAssent", 1),
    "twoMonths": Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 2, 0)),
    "order": Rule("commencement", "byAppointment", "Welsh Ministers"),
    "afterNotice": Rule("commencement", "statutoryEvent", "", "mwa/2009/4/section/21/3"),
}


def sections(*numbers):
    return [f"section/{n}" for n in numbers]


# A direct scope is an entire original subtree. Remainder rules apply only
# outside those subtrees. An empty list here never means the entire Measure.
SCOPES = {
    1: {"49/1": ("twoMonths", sections(46, 48, 49, 50)), "49/2": ("order", [])},
    2: {"53/1": ("approval", sections(48, 49, 50, "51/4", "51/5", "51/6", "51/7", 53, 54)),
        "53/2": ("order", [])},
    3: {"12/2": ("approval", sections(12)), "12/3": ("order", [])},
    4: {"21/2/a": ("nextDay", [*sections(1, 3, 20, 21), "schedule"]), "21/2/b": ("afterNotice", [])},
    5: {"26/1": ("twoMonths", sections(24, 25, 26, 27)),
        "26/2": ("approval", [f"schedule/paragraph/{n}" for n in (10, 11, 12)]), "26/3": ("order", [])},
}
WORDS = {
    1: {
        "49/1": ("Sections 46, 48, 50 and this section", "adrannau 46, 48, 50 a'r adran hon"),
        "49/2": ("Different days may be appointed for different purposes", "ddibenion gwahanol"),
    },
    2: {
        "53/1": ("Sections 48 to 50, 51(4) to (7), 54 and this section", "adrannau 48 i 50, 51(4) i (7), 54 a'r adran hon"),
        "53/2": ("The other provisions of this Measure", "darpariaethau eraill y Mesur hwn"),
        "53/3": ("different days for different purposes", "gwahanol ddiwrnodau at wahanol ddibenion"),
    },
    3: {"12/2": ("This section comes into force", "Daw'r adran hon i rym"),
        "12/3": ("such day or days", "cyfryw ddydd neu ddyddiau")},
    4: {
        "21/2": ("This Measure comes into force as follows", "Daw'r Mesur hwn i rym fel a ganlyn"),
        "21/2/a": ("this section and sections 1, 3 (including the Schedule) and 20",
                   "adran hon ac adrannau 1, 3 (gan gynnwys yr Atodlen) a 20"),
        "21/2/b": ("day after that on which notice under subsection (3) is published",
                   "drannoeth y diwrnod y cyhoeddir hysbysiad o dan is-adran (3)"),
        "21/3": ("after the first appointment of a Commissioner under this Measure takes effect",
                 "ar ôl i benodiad cyntaf Comisiynydd o dan y Mesur hwn ddod i rym"),
        "21/3/a": ("the appointment in question has taken effect", "penodiad o dan sylw wedi dod i rym"),
        "21/3/b": ("other than those already in force", "heblaw'r rhai sydd eisoes mewn grym"),
    },
    5: {
        "26/1": ("section 24, section 25, this section, section 27", "adran 24, adran 25, yr adran hon, adran 27"),
        "26/2": ("Paragraphs 10 to 12 of the Schedule", "paragraffau 10 i 12 o'r Atodlen"),
        "26/3": ("in accordance with provision made by the Welsh Ministers", "yn unol â darpariaeth a wneir"),
    },
}
EXTRA = {
    1: {},
    2: {"51/5/a": "power to modify during staggered operation"},
    3: {"9": "saving for earlier regulations"},
    4: {"1/3/b": "eligibility for appointment", "1/3/d": "eligibility for appointment",
        "1/3/f": "eligibility for appointment", "6/2": "temporal application to conduct",
        "6/4": "temporal application to requirements", "18/1": "existing complaints"},
    5: {"17/5": "deadline for a report measured from regulations", "20/2": "meaning of repeal and re-enactment"},
}


def element(doc, tag):
    nodes = doc.root.findall(f".//*[@id='{tag}']")
    require(len(nodes) == 1, f"Missing or ambiguous address {tag} in {doc.url}")
    return nodes[0]


def enactments(sources):
    checked = {}
    for day, hashes in HISTORICAL.items():
        ia = sources.document(INTERPRETATION, day)
        gov = sources.document(GOVERNMENT + "/section/93", day)
        require((ia.digest, gov.digest) == hashes, f"Historical law changed on {day}")
        for doc, key, extent in ((ia, INTERPRETATION, "whole"), (gov, GOVERNMENT, "fragment")):
            view = edition(doc.root)
            require(view["act"] == key and view["scope"] == extent and view["edition_selector"] == day
                    and view["language"] == "en" and not view["extent_selector"], "Wrong historical edition")
        for doc, path, fragments in (
            (gov, "section-93-2", ("passed by the Assembly and approved by Her Majesty in Council",)),
            (ia, "section-23B-1-a", ("apply to a Measure", "as they apply to an Act")),
            (ia, "section-23B-4", ("references to the enactment of the Measure",)),
            (ia, "section-23B-5", ("Section 4(b) does not apply", "makes no provision",
                                   "beginning of the day on which the Measure is approved")),
            (ia, "section-22-1", ("any Act passed after the commencement of this Act",)),
            (ia, "section-26", ("1st January 1979",)),
            (ia, "section-4-a", ("at the beginning of that day",)),
            (ia, "section-5", ("unless the contrary intention appears", "according to that Schedule")),
            (ia, "schedule-1", ("“Month” means calendar month",)),
        ):
            require(all(q in text(element(doc, path)) for q in fragments), f"Historical clause changed {path}")
        checked[day] = {"interpretation": ia.url, "assemblyMeasures": gov.url}
        if day in LANGUAGE:
            bilingual = sources.document(GOVERNMENT + "/section/156", day)
            clause = text(element(bilingual, "section-156-1"))
            require(bilingual.digest == LANGUAGE[day] and "The English and Welsh texts" in clause
                    and "any Assembly Measure" in clause and "in both English and Welsh when it is enacted" in clause
                    and "for all purposes as being of equal standing" in clause, "Check language rule")
            checked[day]["language"] = bilingual.url
    return checked


def check_words(n, en, cy):
    for suffix, pair in WORDS[n].items():
        path = "section/" + suffix
        require(pair[0] in en[path] and pair[1] in cy[path], f"Reassess wording of Measure {n} {path}")
    for suffix, (kind, _) in SCOPES[n].items():
        path = "section/" + suffix
        words, welsh = en[path], cy[path]
        require("into force" in words and "i rym" in welsh, f"Missing timing at {path}")
        if kind == "order":
            require("Welsh Ministers" in words and "by order" in words and "einidogion Cymru" in welsh
                    and "orchymyn" in welsh, f"Order power at {path}")
            if n != 2:
                require("remaining provisions" in words and "gweddill darpariaethau" in welsh, f"Remainder at {path}")
        elif kind != "afterNotice":
            require("approved by Her Majesty in Council" in words and "Mawrhydi" in welsh
                    and ("cymeradwy" in welsh or "gymeradwy" in welsh or "gymeradwyo" in welsh), path)
            if kind == "nextDay":
                require("day after" in words and "drannoeth" in welsh, path)
            if kind == "twoMonths":
                require("two months beginning" in words and ("ddau fis" in welsh or "ddeufis" in welsh), path)
            if kind == "approval":
                require("on the day on which" in words and "ar y diwrnod" in welsh, path)
    if n == 4:
        require("in at least one newspaper circulating in Wales" in en["section/21/3"] and
                "mewn o leiaf un papur newydd sy'n cylchredeg yng Nghymru" in cy["section/21/3"],
                "Notice requires newspaper publication")
        require("The Clerk must, as soon as is reasonably practicable" in en["section/21/3"]
                and "Rhaid i'r Clerc, cyn gynted ag y bo'n rhesymol ymarferol" in cy["section/21/3"],
                "Publication by the Clerk")
        require("day after the day on which it is published" in en["section/21/3/b"] and
                "drannoeth y diwrnod y cyhoeddir" in cy["section/21/3/b"], "Day after publication")
    pattern = r"into force|commencement|into operation|comes? into effect"
    skip = "section/" + str(COMMENCEMENT[n-1])
    other = {p for p, line in en.items() if not within(skip, p) and (
        re.search(pattern, line, re.IGNORECASE) or "i rym" in cy.get(p, ""))}
    require(other == set(sections(*EXTRA[n])), f"Review remaining timing references {n} {other}")


def positive_scope(n, paths):
    section_count = END[n-1]
    nums = SCHEDULES[n-1]
    direct = {p: kind for kind, targets in SCOPES[n].values() for p in targets}
    complement, = [kind for kind, targets in SCOPES[n].values() if not targets]
    top = sections(*range(1, section_count+1))
    paragraphs = []
    for pos, count in enumerate(nums, 1):
        parent = "schedule" if len(nums) == 1 else f"schedule/{pos}"
        top.append(parent)
        paragraphs.extend(f"{parent}/paragraph/{p}" for p in range(1, count+1))
    require(all(sum(within(p, path) for p in top) == 1 for path in paths), "Unexpected original address")
    require(set(top + paragraphs) <= paths and direct.keys() <= paths, "Missing declared subject")
    require(all("paragraph" not in p or any(within(q, p) for q in paragraphs) for p in paths),
            "Check original Schedule boundaries")
    units = [r for r in top if not r.startswith("schedule")] + paragraphs
    if n == 2:
        units.remove("section/51")
        units += sections(*(f"51/{v}" for v in range(1, 8))) + ["schedule/4"]
    require(all(root in paths for root in units), "Missing root")
    domain = list(dict.fromkeys([*top, *units]))
    coverage = {}
    counts = Counter()
    for path in sorted(paths):
        hits = [k for p, k in direct.items() if within(p, path)]
        require(len(hits) <= 1, "Overlapping direct scopes")
        value = hits[0] if hits else "mixed" if any(within(path, p) for p in direct) else complement
        if path in domain:
            coverage[path] = value
        counts[value] += 1
    require(all(x in coverage for x in domain), "Domain not covered")
    return direct, coverage, units, dict(counts)


def read_target(owner, row):
    paths = [(r["path"], r["up_to"]) for r in row["affected_refs"]]
    label = row["affected_label"]
    if label == "s. 51(4)-(7)":
        start, end = [f"{owner}/section/51/{i}" for i in (4, 7)]
        require(owner == ACTS[1] and paths == [(start, end), (start, ""), (end, "")], "Recheck section 51 range")
        return sections(*(f"51/{i}" for i in range(4, 8)))
    if m := re.fullmatch(r"s\. (\d+)", label):
        result = "section/" + m[1]
        expected = [(owner + "/" + result, "")]
    elif m := re.fullmatch(r"Sch\. (?:(\d+) )?para\. (\d+)", label):
        parent = "schedule" + ("/" + m[1] if m[1] else "")
        result = f"{parent}/paragraph/{m[2]}"
        expected = [(owner + "/" + x, "") for x in (parent, result)]
    else:
        require(owner == ACTS[1] and label == "Sch. 4", f"Unmapped self-feed address {label}")
        result = "schedule/4"
        expected = [(owner + "/" + result, "")]
    require(paths == expected, f"Label and reference disagree for {label}")
    return [result]


def reconcile(owner, raw, domain, units, readings):
    records, seen, by_clock = [], set(), {r["clock"]: r for r in readings}
    appointments = Counter()
    for row in raw:
        if row["type"] != "coming into force":
            continue
        if row["affecting_act"] != owner:
            appointments[row["affecting_act"]] += 1
            continue
        paths = read_target(owner, row)
        require(not seen.intersection(paths) and set(paths) <= set(units), "Overlapping self-feed targets")
        seen.update(paths)
        clock, = {domain[p] for p in paths}
        result = by_clock[clock]
        clause = owner + "/" + result["clause"]
        stage, = row["stages"]
        refs = [r["path"] for r in row["affecting_refs"]]
        if clock == "afterNotice":
            require(refs == [clause, owner + "/section/21/3"] and stage["qualification"] == "qualified"
                    and stage["day"] == "2009-12-10" and not stage["invalid_date"]
                    and stage["attributes"]["Qualification"] == "coming into force in accordance with",
                    "Notice-linked entries cannot establish a newspaper date")
            status = "noticeConditionOnly"
        elif clock == "order":
            require(stage["prospective"] and not stage["day"] and not stage["invalid_date"],
                    "An undated order power is not a date")
            special = {(ACTS[0], "section/47"): "section/49", (ACTS[1], "section/2"): "section/53/3"}
            variant = special.get((owner, paths[0]))
            require(refs == ([owner + "/" + variant] if variant else [clause]), "Order gateway reference differs")
            status = "indirectGateway" if variant else "appointmentRequired"
        else:
            require(refs == [clause] and stage["day"] == result["outcome"][2] and
                    stage["qualification"] == "whole" and not stage["invalid_date"] and not stage["prospective"],
                    "Direct start or scope disagrees with the statutory reading")
            status = "directDayAgrees"
        records.append({"id": row["id"], "target": row["affected_label"], "paths": paths,
                        "cited": refs, "governing": clause, "feed_day": stage["day"] or None,
                        "qualification": stage["qualification"], "status": status})
    gaps = sorted(set(units) - seen)
    require(gaps == (sections("51/1", "51/2", "51/3") if owner == ACTS[1] else []),
            f"Review self-record gaps {owner} {gaps}")
    require(all(domain[p] == "order" for p in gaps), "Unlinked positive date")
    return {"records": records, "statuses": dict(Counter(r["status"] for r in records)), "gaps": gaps,
            "other_commencement_records": dict(appointments)}


def appointment_context():
    # The two public records show the appointment. Neither is the Clerk's newspaper notice.
    evidence = []
    for url, page, sha, words in (
        ("https://research.senedd.wales/media/et5ejr0w/12-049-english.pdf", 16,
         "66d88b76712ac7f6f3a8a8e72d215ea605874b33d42781f96e245bf7334a72a1",
         "Gerard Elias QC who was appointed by the Assembly in plenary on 17 November 2010"),
        ("https://senedd.wales/media/szbp1pd5/gen-ld8609-e-english.pdf", 64,
         "3ee08a16ec2394471803ea33bfb351654a50d7842a04ee69f2778b89c513ef1b",
         "an independent statutory Commissioner for Standards was appointed in November 2010"),
    ):
        file = WORK / url.rsplit("/", 1)[1]
        require(digest(file) == sha, f"Appointment context changed {file}")
        page_text = subprocess.check_output(["pdftotext", "-layout", "-f", str(page), "-l", str(page),
                                             str(file), "-"], text=True)
        require(words in " ".join(page_text.split()), f"Check appointment report {page}")
        evidence.append({"url": url, "sha256": sha, "pdfPage": page})
    return {"plenaryAppointment": "2010-11-17", "noticePublication": None, "remainingStart": None,
            "sources": evidence}


def printing(sources, docs, published):
    # The English message before the quoted new subsection is absent in both XML editions.
    owner = ACTS[4]
    label = "schedule-paragraph-12"
    lines = ("After subsection (6) insert—", "Ar ôl is-adran (6) mewnosoder—")
    result = {}
    receiving = sources.document("ukpga/2006/40/section/162", "2009-12-09")
    require(receiving.digest == "46fb938e48bede4703f18a3cb87394c4e7101ece255f3e03c5b4ed7c56383ece",
            "Review the receiving enactment")
    received = " ".join(text(p) for p in element(receiving, "section-162-7").iter(LEG + "Text"))
    require("In interpreting paragraphs (a) to (e)" in received and
            any("S. 162(7) inserted (E.W.) (9.12.2009)" in text(p) and "s. 26(2), Sch. para. 12" in text(p)
                for p in receiving.root.iter(LEG + "Commentary")), "Review the receiving annotation")
    for lang, line, original, dated in zip(("en", "cy"), lines, docs, published, strict=True):
        page, ref = intake.print_page(original, owner, lang, 21)
        flat = " ".join(page.split())
        require(re.search(r"\b19\b", flat[:80]) and f"12 {line} “(7) {received}”." in flat,
                f"Check printed page 19 {lang}")
        observed = []
        for doc in (original, dated):
            fragment = element(doc, label)
            parent, = fragment.findall(LEG + "P1para")
            block, = parent.findall(LEG + "BlockAmendment")
            require(block.findtext(f"{LEG}P2/{LEG}Pnumber") == "7" and
                    " ".join(text(p) for p in block.iter(LEG + "Text")) == received, "Quoted text changed")
            leading = " ".join(text(p) for p in parent.findall(LEG + "Text"))
            require(leading == ("" if lang == "en" else line) and (line in text(parent)) == (lang == "cy"),
                    "English or Welsh amendment instruction changed")
            observed.append(leading or None)
        result[lang] = {"print": ref, "page": 19, "instruction": line, "original": observed[0], "dated": observed[1]}
    return {"address": owner + "/schedule/paragraph/12", "classification": "xmlOmissionOnly", "versions": result,
            "receivingProvision": receiving.url}


def amended_gateway(sources, prior, dated, raw):
    record, = [e for e in raw if e["affected_label"] == "s. 26(3)" and e["type"] == "words inserted"]
    require(record["affecting_path"] == AMENDMENT + "/article/13/2" and
            [(s["day"], s["qualification"]) for s in record["stages"]] == [("2011-07-06", "whole")],
            "Review section 26(3) amendment")
    linked, = [e for e in raw if e["affected_label"] == "s. 20" and e["affecting_act"] == "wsi/2011/1468"]
    require(linked["affecting_path"] == "wsi/2011/1468/article/2" and linked["type"] == "coming into force"
            and [s["day"] for s in linked["stages"]] == ["2011-06-11"], "Review the reported s.20 appointment")
    evidence = {}
    for lang, version, digest_value, date, title, direction, inserted, en, now in zip(
            ("en", "cy"), ("made", "made/welsh"),
            ("994fe33f0fc5730b2c94df40e1a106fcfcf06ef3331f6a518917ca11529c7c1e",
             "ab01aff56317d278ae7fcd5941dae79148693cbb67801d901c78ebd80fb81ffa"),
            ("6 July 2011", "6 Gorffennaf 2011"),
            ("Education (Wales) Measure 2009", "Mesur Addysg (Cymru) 2009"),
            ("section 26 of the Measure, in subsection (3)", "adran 26 o'r Mesur, yn is-adran (3)"),
            ("those provisions as amended", "y darpariaethau hynny fel y'u diwygiwyd"), prior, dated, strict=True):
        doc = sources.document(AMENDMENT, version)
        require(doc.digest == digest_value and doc.root.get(intake.welsh.LANG, "en") == lang, "Wrong amending order")
        recital = text(doc.root.find(".//" + LEG + "SecondaryPrelims"))
        start = "5 July 2011" if lang == "en" else "5 Gorffennaf 2011"
        power = "including any provision of this Measure" if lang == "en" else "unrhyw ddarpariaeth yn y Mesur hwn"
        require(start in recital and "20(3)" in recital and "24(4)" in recital and power in en["section/20/4"],
                "Check making and enabling power")
        article = text(element(doc, "article-13-2"))
        require(date in text(element(doc, "article-1-2")) and title in text(element(doc, "article-2"))
                and direction in article and inserted in article, "Review order's authority")
        anchor, insertion = re.findall(r"“([^”]+)”", article)
        old = en["section/26/3"]
        lead = re.search(re.escape(anchor), old, re.IGNORECASE)
        require(lead, f"Missing insertion point in {lang}")
        expected = old[:lead.end()] + " " + insertion + old[lead.end():]
        observed = now["section/26/3"]
        if lang == "en":
            require(observed.count("amended)come into force") == 1, "Review the English insertion boundary")
            observed = observed.replace("amended)come into force", "amended) come into force")
        require(expected == observed, f"Check 2011 insertion in {lang}")
        evidence[lang] = {"url": doc.url, "direction": article, "datedText": now["section/26/3"],
                          "spaceRestoredForComparison": lang == "en"}
    return {"publishedDay": "2011-07-06", "record": record["id"], "languages": evidence,
            "independentAppointment": False, "enablingOrderFeedOnly": {
                "clause": linked["affecting_path"], "day": linked["stages"][0]["day"],
                "effect": linked["id"], "conditionsChecked": False}}


def receive(sources, owner, registration, intake_row, measured, dated):
    # This includes the bilingual preambles and the two independent Education PDF checks.
    row = intake.original(sources, registration, intake_row)
    require(row == measured and row["day"] in HISTORICAL and row["day"] != row["catalogue_date"],
            f"Different enactment evidence {owner}")
    originals, revised, prior, now = [], [], [], []
    details = dated["details"][owner]
    for key, lang, suffix in (("original", "en", ""), ("original_cy", "cy", "/welsh")):
        doc = pinned(sources, intake_row[key])
        require(identifier(doc.root.get("DocumentURI")) == owner + "/enacted" + suffix and
                doc.root.get(intake.welsh.LANG, "en") == lang, "Identity of original")
        originals.append(doc)
        urls = publication(doc, owner, False)
        require(all(len(v) == 1 and identifier(v[0]["uri"]) == p for p, v in urls.items()), "Ambiguous original")
        prior.append(urls)
        current = sources.document(owner, str(AS_OF) + suffix)
        revised.append(current)
        ref = {"url": current.url, "sha256": dated["sources"][current.url]}
        check, index = editions.checked_edition(sources, owner, ref, lang)
        require(check == details["edition" + ("_cy" if suffix else "")], "Different publication selector")
        now.append(index)
    require(prior[0].keys() == prior[1].keys() and len(prior[0]) == measured["address_count"] and
            editions.bilingual(*prior) == details["original_pair"] and
            editions.bilingual(*now) == details["dated_pair"], f"Edition indexes differ for {owner}")
    return originals, revised, {p.removeprefix(owner + "/") for p in prior[0]}


def commissioner_documents(en, cy):
    expected = [n for n in range(1, 22) if n not in (1, 3, 20, 21)]
    for doc, pattern in ((en, r"S\. (\d+) comes into force in accordance with s\. 21\(2\)\(b\)\(3\)"),
                         (cy, r"A\. (\d+) mewn grym yn unol â a\. 21\(2\)\(b\)\(3\)")):
        notes = [int(m[1]) for p in doc.root.iter(LEG + "Commentary") if p.get("Type") == "I"
                 and (m := re.fullmatch(pattern, text(p)))]
        require(sorted(notes) == expected, "Review the bilingual event references")
    return appointment_context()


def check_act(sources, n, reg, original, measured, dated, feed, details):
    owner = ACTS[n-1]
    docs, published, paths = receive(sources, owner, reg, original, measured, dated)
    en, clauses, headings = authority_passages(docs[0], owner)
    cy = authority_passages(docs[1], owner)[0]
    check_words(n, en, cy)
    authority = "section/" + str(COMMENCEMENT[n-1])
    require(list(headings) == [authority] and set(sections(*WORDS[n])) <= clauses.keys(),
            "Check commencement headings")
    require(set(clauses) == {path for path in en if within(authority, path)}
            == {path for path in cy if within(authority, path)}, "Unexpected commencement text")
    latest = [authority_passages(doc, owner)[0] for doc in published]
    for cited, current in zip((en, cy), latest, strict=True):
        changed = [p for p in clauses if cited[p] != current.get(p)]
        require(changed == (["section/26/3"] if n == 5 else []), f"New commencement discrepancy {owner}")
    raw = changes(sources, feed, owner)
    if n == 4:
        details["commissioner"] = commissioner_documents(*published)
    if n == 5:
        details["education"] = {"appointmentPower": amended_gateway(sources, (en, cy), latest, raw),
                                "publication": printing(sources, docs, published)}
    direct, domain, units, counts = positive_scope(n, paths)
    approval = measured["day"]
    readings = []
    resolved = []
    for pos, (suffix, (clock, roots)) in enumerate(SCOPES[n].items(), 1):
        clause = "section/" + suffix
        rule = CLOCKS[clock]
        outcome = expected_day(MAKER, approval, rule)
        readings.append({"clause": clause, "clock": clock, "rule": json.loads(json.dumps(asdict(rule))),
                         "outcome": list(outcome), "proof_file": "Checked.lean", "proof_name": f"reading{n}_{pos}"})
        if roots:
            require(outcome[:2] == ("dated", "commencement"), "A dated scope requires a date")
            resolved.append({"clause": owner + "/" + clause, "day": outcome[2], "roots": roots, "basis": "enactedClause"})
        else:
            require(outcome[0] in ("delegatedAppointment", "eventUnobserved"), "Deferred commencement")
    checked = reconcile(owner, raw, domain, units, readings)
    by_order = [owner + "/" + x["clause"] for x in readings if x["clock"] == "order"]
    if n == 2:
        for doc in docs:
            children = [p.get("id") for p in element(doc, "section-51").iter(LEG + "P2")]
            require(children == [f"section-51-{x}" for x in range(1, 8)], "Range in section 51 changed")
    if n == 4:
        for doc, terms in zip(docs, ("introduced by Section 3", "a gyflwynir gan adran 3"), strict=True):
            reference, = element(doc, "schedule").findall(LEG + "Reference")
            require(terms in text(reference), "Schedule connection to section 3")
    unbound = sum(counts.get(k, 0) for k in ("order", "afterNotice", "mixed"))
    excluded = {p: {"interpretation": label, "en": en[p], "cy": cy[p]}
                for suffix, label in EXTRA[n].items() for p in ["section/" + suffix]}
    qualifiers = {1: {"section/49/2": "different days may apply to different purposes"},
                  2: {"section/53/3": "different days may apply to different purposes"},
                  4: {"section/21/2": "introductory words", "section/21/3": "duty to publish",
                      "section/21/3/a": "first appointment has taken effect",
                      "section/21/3/b": "notice records the following-day rule"}}.get(n, {})
    return {
        "act": owner, "title": measured["title"], "maker": MAKER, "event": "approvalInCouncil",
        "day": approval, "approval": approval, "approval_source": measured["approval_source"],
        "passed": measured["preamble_dates"]["passed"], "metadata_date": measured["metadata_enactment_date"],
        "originals": original, "dated": [doc.url for doc in published], "headings": headings,
        "authority_text": clauses, "welsh_authority_text": {p: cy[p] for p in clauses},
        "other_timing_references": excluded, "qualifications": qualifiers, "unparsed": [],
        "readings": readings, "bindings": resolved,
        "orders_required": by_order, "clocks": direct, "domain": domain, "scope_counts": counts,
        "original_addresses": len(paths), "addresses_bound": len(paths)-unbound, "addresses_withheld": unbound,
        "deferred": [p for p in units if domain[p] in ("order", "afterNotice")],
        "effect_check": checked, "feed": feed,
    }


def verify(sources):
    for path, sha in PINS.items():
        require(digest(ROOT / path) == sha, f"Changed input {path}")
    capture, original, dated, effects, curriculum = [intake.read(ROOT / file) for file in PINS]
    regs = intake.welsh.registrations(sources, 2009)
    require(set(regs) == set(ACTS) == {o for o in original["acts"] if o.startswith("mwa/")}, "Measures list changed")
    require(all(i["as_of"] == str(AS_OF) for i in (capture, original, dated, effects, curriculum)), "Audit date")
    refs = {"regime": enactments(sources)}
    acts = {}
    for n, owner in enumerate(ACTS, 1):
        acts[owner] = check_act(sources, n, regs[owner], capture["originals"][owner], original["acts"][owner],
                                dated, effects["feeds"][owner], refs)
    flags = {p for owner in ACTS for p in dated["details"][owner]["dated_pair"]["different_publication_flags"]}
    require(flags == set(curriculum["flags"]) and not any(
        within(owner + "/" + root, path) for owner, row in acts.items() for root in row["clocks"] for path in flags),
        "Check the separate Welsh curriculum assessment")
    totals = {k: sum(row[k] for row in acts.values())
              for k in ("original_addresses", "addresses_bound", "addresses_withheld")}
    totals.update(bindings=sum(len(r["bindings"]) for r in acts.values()),
                  roots=sum(len(r["clocks"]) for r in acts.values()),
                  readings=sum(len(r["readings"]) for r in acts.values()),
                  deferred_orders=sum(len(r["orders_required"]) for r in acts.values()),
                  publication_flags_checked_separately=len(flags))
    scopes = sum((Counter(r["scope_counts"]) for r in acts.values()), Counter())
    records = sum((Counter(r["effect_check"]["statuses"]) for r in acts.values()), Counter())
    require(scopes.total() == totals["original_addresses"] and records.total() == 257
            and scopes["approval"] + scopes["nextDay"] + scopes["twoMonths"] == totals["addresses_bound"],
            "Counts differ from source partition")
    return {"as_of": str(AS_OF), "year": 2009, "totals": totals, "address_counts": dict(scopes),
            "self_effects": dict(records), "acts": acts, "references": refs, "inputs": PINS,
            "official_sources": dict(sorted(sources.used.items())), "in_force_denominator": None,
            "dependencies": {str(p): digest(p) for p in FILES}}


def bindings(owner, evidence=None):
    if evidence is None:
        evidence = verify(OfficialSources(CACHE / "official", offline=True))
    return deepcopy(evidence["acts"][owner]["bindings"])


LEAN = """import UKLaw.Interpretation.PrimaryCommencement

namespace WelshTiming2009
open Std.Time UKLaw.Interpretation.PrimaryCommencement

inductive Root where
  | sec (number : Nat)
  | sub (sectionNumber subsection : Nat)
  | schedule (number : Nat)
  | para (scheduleNumber paragraph : Nat)
deriving DecidableEq

inductive Clock where
  | approval | twoMonths | nextDay | order | afterNotice | mixed | unknown
deriving DecidableEq

/-- Zero identifies an unnumbered Schedule. Only the original section and
    paragraph boundaries and the expressly split s.51 are in this domain. -/
def scope (owner : Nat) (target : Root) : Clock :=
  match owner, target with
  | 1, .sec n =>
    if !(1 <= n && n <= 50) then .unknown
    else if [46,48,49,50].contains n then .twoMonths else .order
  | 1, .schedule 0 => .order
  | 1, .para 0 n => if 1 <= n && n <= 22 then .order else .unknown
  | 2, .sec n =>
    if !(1 <= n && n <= 54) then .unknown
    else if n == 51 then .mixed
    else if [48,49,50,53,54].contains n then .approval else .order
  | 2, .sub 51 n =>
    if 1 <= n && n <= 3 then .order
    else if 4 <= n && n <= 7 then .approval else .unknown
  | 2, .schedule n => if 1 <= n && n <= 4 then .order else .unknown
  | 2, .para s n =>
    if 1 <= n && ((s == 1 && n <= 36) || (s == 2 && n <= 6) || (s == 3 && n <= 9))
    then .order else .unknown
  | 3, .sec n =>
    if n == 12 then .approval else if 1 <= n && n < 12 then .order else .unknown
  | 4, .sec n =>
    if !(1 <= n && n <= 21) then .unknown
    else if [1,3,20,21].contains n then .nextDay else .afterNotice
  | 4, .schedule 0 => .nextDay
  | 4, .para 0 n => if 1 <= n && n <= 7 then .nextDay else .unknown
  | 5, .sec n =>
    if 1 <= n && n < 24 then .order
    else if 24 <= n && n <= 27 then .twoMonths else .unknown
  | 5, .schedule 0 => .mixed
  | 5, .para 0 n =>
    if 1 <= n && n <= 9 then .order
    else if 10 <= n && n <= 12 then .approval else .unknown
  | _, _ => .unknown

def timing : Clock → Timing
  | .approval => .daysFromAssent 0
  | .nextDay => .daysFromAssent 1
  | .twoMonths => .monthsAndDaysBeginningFromAssent 0 2 0
  | .order => .byAppointment
  | .afterNotice => .statutoryEvent none
  | .mixed | .unknown => .unresolved

def read (approved : PlainDate) (clock : Clock) : Reading :=
  readClause .welshPrimaryUnder1978 approved .commencement (timing clock) .unconditional

theorem noAppointmentFromApproval (approved : PlainDate) :
    read approved .order = .delegatedAppointment := rfl
theorem noNoticeFromApproval (approved : PlainDate) :
    read approved .afterNotice = .eventUnobserved := rfl
theorem mixedParentIsUnresolved (approved : PlainDate) :
    read approved .mixed = .unresolvedWording := rfl

/-- Section 21(3) requires the Clerk to cause publication, in a newspaper
    circulating in Wales, of both prescribed facts after the first appointment
    takes effect. Publication and appointment are distinct events. -/
structure Notice where
  published : PlainDate
  afterFirstAppointmentEffective : Bool
  causedByClerk : Bool
  newspaperCirculatingInWales : Bool
  statesAppointmentEffective : Bool
  statesFollowingDayStart : Bool

def followingNotice : Option Notice → Option PlainDate
  | none => none
  | some n =>
    if n.afterFirstAppointmentEffective && n.causedByClerk && n.newspaperCirculatingInWales &&
       n.statesAppointmentEffective && n.statesFollowingDayStart
    then some (n.published.addDays 1) else none

theorem noticeNecessary (n : Notice) (day : PlainDate) :
    followingNotice (some n) = some day ↔
      n.afterFirstAppointmentEffective = true ∧ n.causedByClerk = true ∧
      n.newspaperCirculatingInWales = true ∧ n.statesAppointmentEffective = true ∧
      n.statesFollowingDayStart = true ∧ n.published.addDays 1 = day := by
  simp [followingNotice, and_assoc]

example : followingNotice none = none := rfl
example : scope 2 (.sub 51 8) = .unknown := by decide +kernel
example : scope 2 (.sec 51) = .mixed := by decide +kernel
example : scope 5 (.schedule 0) = .mixed := by decide +kernel
example : scope 5 (.para 0 13) = .unknown := by decide +kernel
example : scope 4 (.sec 22) = .unknown := by decide +kernel
"""


def lean_root(path):
    match path.split("/"):
        case ["section", n]:
            return f".sec {n}"
        case ["section", n, sub]:
            return f".sub {n} {sub}"
        case ["schedule"]:
            return ".schedule 0"
        case ["schedule", n]:
            return f".schedule {n}"
        case ["schedule", "paragraph", n]:
            return f".para 0 {n}"
        case ["schedule", s, "paragraph", n]:
            return f".para {s} {n}"
        case _:
            raise ValueError(f"Unknown scope {path}")


def proof(data):
    lines = [LEAN, "", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192"]
    for n, owner in enumerate(ACTS, 1):
        row = data["acts"][owner]
        day = "approved" + str(n)
        lines.extend(("", "-- " + owner, f"private def {day} : PlainDate := {day_term(row['day'])}",
                      f"example : compare ({day_term(row['passed'])} : PlainDate) {day} = .lt := by decide +kernel",
                      f"example : {day} ≠ {day_term(row['metadata_date'])} := by decide +kernel"))
        for r in row["readings"]:
            rule = CLOCKS[r["clock"]]
            lines.append(f"theorem {r['proof_name']} : timing .{r['clock']} = {lean_timing(rule)} ∧ "
                         f"read {day} .{r['clock']} = {lean_outcome(r['outcome'])} := by decide +kernel")
        domain = [f"  ({lean_root(path)}, .{kind})" for path, kind in row["domain"].items()]
        lines.extend((f"private def roots{n} : List (Root × Clock) := [", ",\n".join(domain), "]",
                      f"example : (roots{n}.map Prod.fst).Nodup := by decide +kernel",
                      f"example : roots{n}.all (fun r => scope {n} r.1 == r.2) = true := by decide +kernel"))
        for binding in row["bindings"]:
            roots = ", ".join(lean_root(root) for root in binding["roots"])
            lines.append(f"example : ([{roots}] : List Root).all (fun r => "
                         f"read {day} (scope {n} r) == .dated .commencement {day_term(binding['day'])}) "
                         "= true := by decide +kernel")
    reported = data["references"]["commissioner"]["plenaryAppointment"]
    lines.extend(["", f"example : compare (approved4.addDays 1) {day_term(reported)} = .lt := by decide +kernel",
                  "", "end WelshTiming2009", ""])
    return "\n".join(lines)


def report(data):
    totals = data["totals"]
    appointment = data["references"]["commissioner"]
    day = appointment["plenaryAppointment"]
    plenary, annual = (f"{r['url']}#page={r['pdfPage']}" for r in appointment["sources"])
    return f"""# Welsh Assembly Measures 2009 · original commencement

The five Measures contain {totals['original_addresses']:,} distinct original addresses shared by the English and Welsh texts.
Six express timing rules cover {totals['addresses_bound']} addresses under {totals['roots']} complete roots.
The remaining 1,169 consist of 1,039 subject to an order, 128 subject to publication of a notice and two parents with mixed timing.

| Measure | Approval in Council | Direct start | Original scope |
| --- | --- | --- | --- |
| [Learning and Skills](https://www.legislation.gov.uk/mwa/2009/1/section/49/enacted) | 13 May 2009 | 13 July 2009 | ss.46, 48–50 |
| [Local Government](https://www.legislation.gov.uk/mwa/2009/2/section/53/enacted) | 10 June 2009 | 10 June 2009 | ss.48–50, 51(4)–(7), 53, 54 |
| [Healthy Eating in Schools](https://www.legislation.gov.uk/mwa/2009/3/section/12/enacted) | 15 October 2009 | 15 October 2009 | s.12 |
| [Commissioner for Standards](https://www.legislation.gov.uk/mwa/2009/4/section/21/enacted) | 9 December 2009 | 10 December 2009 | ss.1, 3, 20, 21 and the Schedule |
| [Education](https://www.legislation.gov.uk/mwa/2009/5/section/26/enacted) | 9 December 2009 | 9 December 2009 | Schedule paras.10–12 |
| Education | 9 December 2009 | 9 February 2010 | ss.24–27 |

## How dates were established

The [Government of Wales Act 2006 s.93(2)](https://www.legislation.gov.uk/ukpga/2006/32/section/93/2009-12-09)
requires passage and approval in Council. [Section 156(1)](https://www.legislation.gov.uk/ukpga/2006/32/section/156/2009-12-09)
gives both enacted language texts equal standing. The reader checks both preambles and the original print evidence for
Measures 2 and 5. All five catalogue dates differ from approval. In particular both Education XML preambles
omit the approval year. The two official print versions supply it on printed p.1, PDF p.3.

[Interpretation Act 1978 ss.4, 5, 22, 23B, 26 and Schedule 1](https://www.legislation.gov.uk/ukpga/1978/30/2009-12-09)
are checked at all four approval dates. The general rule for silence in s.23B(5) cannot supply a date
for a provision awaiting a specified event or order. The Measures specify days, including the first day
after a period of two calendar months beginning with approval. The dates concern commencement only.
The review leaves territorial extent, transitional application, amendments and present force to separate checks.

## Reconciliation of 257 records citing the Measures themselves

All 29 unqualified dated records agree. The Local Government s.51(4)–(7) range expands to four
subsections. The English annotation calls approval “Royal Assent”. The bilingual s.53(1) clauses use
approval in Council. Section 51 does not follow a single clock. Its first three subsections are absent
from the self-records and belong to s.53(2). The other mixed parent is the Education Schedule.

Of 211 prospective records, 209 cite the ordinary order route directly. A record for Learning and Skills s.47
points to s.49 as a whole. A record for Local Government s.2 points to s.53(3), the provision allowing
different days for different purposes. The governing appointment powers are ss.49(2) and 53(2) respectively.
All four order routes remain open in this review. A commencement record attributed to someone else
does not by itself establish the effect of an order.

The 17 remaining records show 10 December 2009 subject to Commissioner s.21(2)(b) and (3). The
[Senedd research paper]({plenary}) dates the plenary appointment to {day} and the
[Assembly annual report]({annual}) confirms November 2010. The statutory trigger is the day after
the Clerk causes the prescribed notice to be published in a newspaper circulating in Wales.
The [Welsh Government summary](https://www.gov.wales/national-assembly-wales-commissioner-standards-measure-2009)
describes the trigger without giving a publication date. This last link provides context outside the replay.
The newspaper date remains unverified. No date from these 17 qualified records is exported.

## Education · an omitted instruction in the English XML

The [original English paragraph 12](https://www.legislation.gov.uk/mwa/2009/5/schedule/paragraph/12/enacted)
and the [dated version](https://www.legislation.gov.uk/mwa/2009/5/schedule/paragraph/12/2026-12-11)
omit “After subsection (6) insert—” immediately before the text of the new subsection (7).
Both [English](https://www.legislation.gov.uk/mwa/2009/5/pdfs/mwa_20090005_en.pdf#page=21)
and [Welsh](https://www.legislation.gov.uk/mwa/2009/5/pdfs/mwa_20090005_we.pdf#page=21)
official prints on printed p.19, PDF p.21 contain the instruction. Both Welsh XML editions also include it.
The quoted text matches the [receiving s.162(7)](https://www.legislation.gov.uk/ukpga/2006/40/section/162/2009-12-09).
These checks support a publication omission. They give no evidence of an omission in the printed Measure.

[WSI 2011/1651 arts.1, 2 and 13(2)](https://www.legislation.gov.uk/wsi/2011/1651/made)
adds words to Education s.26(3) covering provisions as amended by that order. Both languages support
6 July 2011 in the publication record. The English comparison records a missing space following the inserted
parenthesis. This amendment supplies no independent appointment. The changes feed identifies
[WSI 2011/1468 art.2](https://www.legislation.gov.uk/wsi/2011/1468/article/2/made) for the start
of s.20. The order and statutory conditions for exercising that power require separate review. The separate
[Welsh curriculum review](../welsh-curriculum/REPORT.md) accounts for all 28 differences in dated
publication flags, all outside these direct starts.

## Replay

```sh
python -m audit.welsh_timing_2009 --expect {OUTPUT}
```

The Python reader rechecks the paired XML, approval evidence, historical authorities, published
changes, selected prints and appointment context. Lean checks the eleven clause readings, the
independently specified original roots, mixed scopes and necessary notice conditions. The legal reading
of the source words and extraction of the evidence are inputs to these proofs. The replay compares
each output byte for byte.
"""


def verify_files(work, expected):
    require({p.name for p in work.iterdir()} == {p.name for p in expected.iterdir()}, "Replay output set differs")
    for p in work.iterdir():
        require(p.read_bytes() == (expected / p.name).read_bytes(), f"Byte mismatch in {p.name}")


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory(prefix="welsh-timing-2009-") as directory:
        work = Path(directory)
        checked = work / "Checked.lean"
        checked.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Interpretation.PrimaryCommencement"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(checked)], check=True)
        report_file = work / "REPORT.md"
        report_file.write_text(report(data), encoding="utf-8")
        data["proof_sha256"] = digest(checked)
        data["report_sha256"] = digest(report_file)
        (work / "coverage.json").write_text(json.dumps(data, sort_keys=True, indent=2, ensure_ascii=False) + "\n",
                                             encoding="utf-8")
        if expected is not None:
            verify_files(work, expected)
        else:
            output.mkdir(exist_ok=True, parents=True)
            for p in work.iterdir():
                (output / p.name).write_bytes(p.read_bytes())
            verify_files(work, output)
    return data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    args = parser.add_mutually_exclusive_group()
    args.add_argument("--output", type=Path, default=OUTPUT)
    args.add_argument("--expect", type=Path)
    request = parser.parse_args()
    print(json.dumps(run(request.output, request.expect)["totals"], sort_keys=True))


if __name__ == "__main__":
    main()
