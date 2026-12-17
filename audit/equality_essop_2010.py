"""Reconcile the joined Essop and Naeem appeals, dated Equality Act text and express s.19A route."""

import argparse
import json
import re
import subprocess
from datetime import datetime
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .equality_direct_2010 import (
    ACT,
    AMEND,
    CATALOGUE,
    COURT,
    DOCKETS,
    FIRST,
    JUDGMENTS,
    ORDER,
    Publication,
    clauses,
    hashed,
    normalize,
    read_docket,
    require_phrases,
    select,
)
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2010/equality-essop")
REVIEW = OUTPUT / "coverage.json"
MODULE = "UKLaw.Legislation.EqualityEssop2010"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
DIRECT = MODEL.with_name("EqualityDirect2010.lean")
DAY = str(AS_OF)
START, PAY, JUDGMENT, NEW = "2010-10-01", "2011-04-01", "2017-04-05", "2024-01-01"
EDITIONS = {
    "enacted": "618b80a2166949cdb59ed85bfbf8f88f62b8b810253ff954c01a9f2865b170bc",
    START: "1766bfc4c4a0e419aa53d7147285547de68d2a5abeebab39b0a6bd8435f65d82",
    PAY: "a0e2090273bf1047862a2ee006cc8406763608cfc81b900457c14339ab1a7a03",
    JUDGMENT: "544500a3aa11443a9e847c9287363cba7e063fedb0dcece6f7e9ec0a291cc69a",
    "2023-12-31": "7fd196c3c9f8a2d12fa0943bdc63e092e5907c8feeb8e7a9773f039269e9de94",
    NEW: "31de9afde874b823102c61aaae57ef7421e7978ad8714d32d15ab074fe5cabe3",
    "2026-12-11": "4289183b92f2ac98561a5dba093c12c90489a815e2eb400c94355fc51abad627",
}
INSTRUMENTS = {
    FIRST: "d9d05423536f8d5e9d1fc2923720b8252772c3e3b0255416e5e96108aae7383d",
    ORDER: "5fb1debc403f9f9bdf634bd7bf8846931bb998e5ee77d6a76b248e8e16d7f227",
    AMEND: "52e83bf949416f4155bfbbb1cec539aab7740196ee7c6fcc336f693e76949242",
}
PREFIXES = tuple("section/" + part for part in (
    "5", "9/1", "9/2", "9/3", "9/4", "10", "19", "23/1", "39/2/a", "39/2/b",
    "136/1", "136/2", "136/3", "136/5", "136/6/a", "217"))
MEMO = "https://www.legislation.gov.uk/uksi/2023/1425/pdfs/uksiem_20231425_en_001.pdf"
MEMO_SHA = "1a2ad405b184c409b423c2fd2001aa0ef16b5a0dd92860655fe209251ff670e3"
COURT_SHA = "a575cac7025572fc050987b857dcc1697f8a886fbb9b80ded9ea53db15b98c3f"
NEUTRAL = "[2017] UKSC 27"
KEYS = {
    "uksc-2015-0161": "bc00467c0baeca4abb2a6aeb4c6ca462c5ba95a8c41ec873b9612c28f7508d49",
    "uksc-2016-0005": "ff680e37f59470566aa4acf250703492dc2e79b490427a5d08fd8b279fa2e932",
}


def pdf_pages(path):
    raw = subprocess.check_output(["pdftotext", "-layout", "-enc", "UTF-8", str(path), "-"], text=True)
    return raw.removesuffix("\f").split("\f")


def paragraph_index(pages):
    """Anchor on numbered *lines*, never on 'Grade 7.' within paragraph 8."""
    chunks, locations = {}, {}
    for page, raw in enumerate(pages[2:], 3):
        require(raw.rstrip().endswith(f"Page {page-1}"), f"Unexpected printed page at PDF page {page}")
        for line in raw.splitlines():
            line = line.rstrip()
            if not line or re.fullmatch(r"\s*Page \d+", line):
                continue
            match = re.match(r"^(\d{1,2})\.\s+(.+)", line)
            if match:
                n = int(match[1])
                require(n == len(chunks) + 1, f"Unexpected judgment paragraph {n}")
                chunks[n], locations[n] = [], []
                line = match[2]
            elif not chunks or line.strip() in {
                "The Essop case", "The Naeem case", "Direct and indirect discrimination",
                "The arguments in Essop", "The arguments in Naeem", "Disadvantage", "Justification",
            }:
                continue
            n = len(chunks)
            chunks[n].append(line.strip())
            if page not in locations[n]:
                locations[n].append(page)
    require(len(chunks) == 48, "Unexpected judgment length")
    parts = {n: normalize(" ".join(lines)) for n, lines in chunks.items()}
    return parts, {str(n): {"pdf_pages": pages, "printed_pages": [p-1 for p in pages],
                            "text_sha256": hashed(parts[n])} for n, pages in locations.items()}


def court_facts(p):
    require_phrases(p, {
        2: "defined in section 19 of the Equality Act 2010",
        3: "both race and religion but primarily religion",
        4: "no material difference between the circumstances",
        5: "opportunities for promotion",
        6: "section 136(2) and (3)",
        7: "group of 49 people, six of whom",
        8: "All the appellants have, at some time, failed the CSA",
        9: "left open by the Employment Tribunal",
        10: "failed the test for that same reason",
        11: "principal issue of law",
        12: "June 2001, at first on a sessional basis, but in October 2004",
        13: "a new joiner in 2009 would take only nine years",
        14: "same appraisal record, would be paid the same",
        15: "chaplains employed before 2002 should be excluded",
        16: "all prison chaplains or only those employed since 2002",
        24: "any express requirement for an explanation",
        25: "causal link between the PCP and the particular disadvantage",
        26: "context factors",
        27: "no requirement that the PCP in question put every member",
        28: "statistical evidence",
        29: "always open to the respondent",
        30: "no need to prove the reason",
        31: "same disadvantage",
        32: "no causal link between the PCP and the disadvantage",
        33: "not only by the group, but also by the individual",
        34: "greater likelihood of failure",
        35: "potential and actual disadvantage but the disadvantage is the same",
        36: "allow the appeal in the Essop case and remit the claims",
        37: "shorter lengths of service than Christian chaplains",
        38: "itself to be related to the protected characteristic",
        39: "But this cannot be right",
        40: "only those who were employed since 2002",
        41: "all the workers affected by the PCP in question should be considered",
        42: "section 19(2)(b) and (c) were satisfied",
        43: "managing an orderly and structured transition",
        44: "They had not considered alternative ways",
        45: "to remit the claim to the Employment Tribunal",
        46: "backdating his length of service",
        47: "It must detect an error of law",
        48: "dismiss the appeal in Mr Naeem's case",
    })
    require_phrases(p, {8: "Specific Skills Assessment", 9: "No-one knows why",
                        15: "objectively justified as a proportionate means",
                        33: "not necessary to establish the reason",
                        42: "Muslim chaplains at a particular disadvantage compared with the Christians",
                        47: "Where alternative means are suggested or are obvious"})
    ratio = re.search(r"In (\d{4}), a report.*?BME pass rate was (\d+\.\d)% of that of the white candidates\. "
                      r"The pass rate of candidates aged (\d+) or older was (\d+\.\d)% of that of those below "
                      r"that age\. In each case, there was a (\d+\.\d)% likelihood", p[9])
    pay = re.search(r"On (\d+ \w+ \d+), the average basic pay for Muslim chaplains was £([\d,]+), "
                    r"whereas the average basic pay for Christian chaplains was £([\d,]+)", p[14])
    require(ratio and pay, "Court figures or their interpretation changed")
    day = datetime.strptime(pay[1], "%d %B %Y").date().isoformat()
    ratios = [int(ratio[i].replace(".", "")) for i in [2, 4, 5]]
    means = [int(pay[i].replace(",", "")) for i in [2, 3]]
    require(day == PAY and means == [31847, 33811] and ratios == [403, 374, 1]
            and ratio[1] == "2010" and ratio[3] == "35", "Review employment evidence")
    return {
        "essop": {"study_year": int(ratio[1]), "individual_test_dates": None, "minimum_age": int(ratio[3]),
                  "pass_ratio_per_thousand": {"pooledEthnicity": ratios[0], "from35": ratios[1]},
                  "reported_chance_per_thousand": ratios[2], "groups": {"pooledEthnicity": "race", "from35": "age"},
                  "article": "s.39(2)(b)", "decision": "allowAndRemit", "merits": "openQuestions"},
        "naeem": {"pay_day": day, "average_basic_pay_gbp": {"muslim": means[0], "christian": means[1]},
                  "difference_gbp": means[1] - means[0], "ground_modelled": "religion",
                  "article": "s.39(2)(a)", "decision": "dismiss", "merits": "justified"},
    }


def compare_statute(p, original):
    """Compare the Court's quotation of s.19(1)–(2)(d) to the wording used by the dated reader."""
    extracted = p[2].split("“", 1)[1].split("”", 1)[0].replace(" - ", "— ")
    paths = ["1", "2", "2/a", "2/b", "2/c", "2/d"]
    expected = " ".join(f"({path.split('/')[-1]}) {original['section/19/' + path]}" for path in paths)
    require(extracted == expected, "The quoted s.19 test differs from the original text")
    return {"paragraph": 2, "addresses": ["section/19/" + path for path in paths],
            "normalized_sha256": hashed(extracted)}


def judgment(original):
    catalogue = json.loads((CATALOGUE / "catalogue.json").read_bytes())
    dockets, urls = [], set()
    for key, pin in KEYS.items():
        indexed, = (r for r in catalogue["dockets"] if r["key"] == key)
        d = read_docket(DOCKETS, "/cases/" + key, set(catalogue["sitemap"]["judgment_paths"]))
        require(d == indexed and d["sha256"] == pin and d["neutral_citations"] == [NEUTRAL]
                and d["judgment_dates"] == ["5 April 2017"], f"Check docket {key}")
        link, = [r["url"] for r in d["judgment_links"] if r["label"] == "judgment-pdf"]
        urls.add(link)
        dockets.append({k: d[k] for k in ("key", "title", "url", "sha256", "judgment_dates")})
    url, = urls
    row, = (r for r in map(json.loads, (COURT / "publications.jsonl").read_text().splitlines()) if r["url"] == url)
    path = Publication(url, "pdf", tuple(KEYS)).path(JUDGMENTS)
    require(row["dockets"] == list(KEYS) and row["matching_uksc"] == [NEUTRAL] and
            row["sha256"] == digest(path) == COURT_SHA, "Different court publication")
    pages = pdf_pages(path)
    cover = normalize(pages[0])
    require(len(pages) == 18 and all(d["title"] in cover for d in dockets)
            and NEUTRAL in cover and "JUDGMENT GIVEN ON 5 April 2017" in cover
            and "[2015] EWCA Civ 609 and [2015] EWCA Civ 1264" in cover
            and normalize(pages[2]).startswith(
                "LADY HALE: (with whom Lord Clarke, Lord Wilson, Lord Carnwath and Lord Hodge agree)"),
            "Review court cover and majority")
    p, index = paragraph_index(pages)
    return {"dockets": dockets, "url": url, "sha256": COURT_SHA, "citation": NEUTRAL, "day": JUDGMENT,
            "paragraphs": index, "cases": court_facts(p), "section19_quotation": compare_statute(p, original)}


def explanatory_memo(sources, download):
    path = CACHE / "equality-essop-2010" / MEMO.split("/")[-1]
    if download and not path.exists():
        download_pdf(MEMO, path, sources)
    require(digest(path) == MEMO_SHA, "Changed explanatory memorandum")
    page = normalize(pdf_pages(path)[4])
    require("CHEZ" in page and "7.12" in page and "interpretive effects of retained EU law" in page,
            "Review prior EU-law route")
    return {"url": MEMO, "sha256": MEMO_SHA, "pdf_page": 5, "paragraphs": ["7.10", "7.11", "7.12"],
            "scope": "Explanatory context only. Reserve pre-2024 non-sharer claims."}


def inserted(doc):
    block, = doc.root.findall(f".//*[@id='regulation-3-2']//{LEG}BlockAmendment//{LEG}P1")
    require(text(block.find(LEG + "Pnumber")) == "19A", "Different insertion")
    words = {}

    def walk(section, parent, level):
        for clause in section.findall(f"{LEG}P{level}"):
            key = parent + "/" + text(clause.find(LEG + "Pnumber"))
            require(key not in words, f"Duplicate amendment at {key}")
            para = clause.find(f"{LEG}P{level}para")
            words[key] = normalize(text(para if key == "section/19A/2" else para.find(LEG + "Text")))
            walk(para, key, level + 1)

    walk(block.find(LEG + "P1para"), "section/19A", 2)
    require(len(words) == 10, "Unexpected s.19A structure")
    require_phrases(words, {"section/19A/1/b/i": "persons who share",
                            "section/19A/1/b/ii": "persons who do not share",
                            "section/19A/1/c": "B does not share",
                            "section/19A/1/d": "particular disadvantage",
                            "section/19A/1/e": "substantively the same disadvantage",
                            "section/19A/1/f": "proportionate means"})
    return words


def selected(doc, version):
    base = "http://www.legislation.gov.uk/"
    require(doc.root.get("DocumentURI") == f"{base}{ACT}/{version}", "Different Act edition")
    all_words = clauses(doc, ACT)
    result = select(all_words, PREFIXES)
    result.update({k: all_words[k] for k in ["section/39/2", "section/136/6"]})
    sections = {k.split("/")[1] for k in result}
    if version != "enacted" and version >= NEW:
        sections.add("19A")
        result.update(select(all_words, ("section/19A",)))
    else:
        require(not any(k.startswith("section/19A/") for k in all_words), "Early s.19A")
    for section in sorted(sections):
        node, = doc.root.findall(f".//*[@IdURI='{base}id/{ACT}/section/{section}']")
        require(node.get("DocumentURI") == f"{base}{ACT}/section/{section}/{version}",
                f"Different section address {section}")
    return result


def revise(enacted, amendment):
    expected = dict(enacted)
    require(expected["section/23/1"].count("or 19") == 1, "Unclear comparison amendment")
    expected["section/23/1"] = expected["section/23/1"].replace("or 19", "19 or 19A")
    expected.update(amendment)
    require(expected["section/19/3"].split("— ")[1] == expected["section/19A/2"].split("— ")[1],
            "Different relevant characteristics")
    return expected


def check_effects(rows):
    apps = {"s. 5": "2(2)(a)", "s. 9": "2(2)(c)", "s. 10": "2(2)(c)", "s. 19": "2(2)(d)",
            "s. 23": "2(2)(f)", "s. 39": "2(5)(a)", "s. 136(1)-(5)(6)(a)-(e)": "2(9)(g)"}
    expected = {target: (ORDER, "art. " + clause, "coming into force", START)
                for target, clause in apps.items()}
    expected.update({"s. 19A": (AMEND, "reg. 3(2)", "inserted", NEW),
                     "s. 23(1)": (AMEND, "reg. 3(3)", "words substituted", NEW)})
    verified = {}
    for row in rows:
        key = row["affected_label"]
        if not re.match(r"^s\. (5|9|10|19A?|23|39|136|217)(?:\(|$)", key):
            continue
        if key.startswith(("s. 9(5)", "s. 23(3)", "s. 23(4)", "s. 136(6)(e)", "s. 136(6)(f)")):
            continue
        require(key in expected and key not in verified, "Additional selected effect at " + key)
        stage, = row["stages"]
        require(stage["qualification"] == "whole" and
                (row["affecting_act"], row["affecting_label"], row["type"], stage["day"]) == expected[key],
                f"Different effect at {key}")
        verified[key] = {"id": row["id"], "item": row["affecting_act"], "clause": row["affecting_label"],
                         "day": stage["day"], "type": row["type"], "savings": row["savings"]}
    require(verified.keys() == expected.keys(), "Missing appointment or amendment")
    return verified


def controls(sources):
    feeds, selected_effects = {}, {}
    for item in [ACT, *INSTRUMENTS]:
        feed = feed_for(sources, item)
        rows = changes(sources, feed, item)
        feeds[item] = feed
        if item == ACT:
            selected_effects = check_effects(rows)
        elif item == ORDER:
            later = [r for r in rows if r["type"] != "coming into force" or r["affecting_act"] != item]
            require(sorted((r["affected_label"], r["type"], r["affecting_act"]) for r in later) ==
                    [("art. 10", "excluded", "uksi/2013/425"), ("art. 11(5)", "inserted", "uksi/2010/2337")],
                    "Recheck the appointment order")
        else:
            require(not rows, "Recheck " + item)
    return {"feeds": feeds, "selected_effects": selected_effects,
            "other_order_effects": [{k: row[k] for k in ["id", "affected_label", "affecting_act", "type"]}
                                    for row in later]}


def legislation(sources):
    docs = {item: sources.document(item, "made") for item in INSTRUMENTS}
    require({k: v.digest for k, v in docs.items()} == INSTRUMENTS, "Different legislation")
    w = {item: clauses(doc, item) for item, doc in docs.items()}
    require_phrases(w[FIRST], {"article/1/2": "1st October 2010"})
    require_phrases(w[ORDER], {
        "article/1/2": "1st October 2010 immediately after the commencement of the 2010 Order",
        "article/1/3": "“the 2010 Act” means the Equality Act 2010",
        "article/2/1": "Subject to articles 3 to 25", "article/2/2/a": "sections 4 and 5",
        "article/2/2/c": "sections 7 to 13", "article/2/2/d": "sections 15 to 21",
        "article/2/2/f": "sections 23 to 27", "article/2/5/a": "sections 39 to 60",
        "article/2/9/g": "section 136(1) to (6)(a) to (e)", "article/7": "Part 9",
        "article/7/b": "continues on or after 1st October 2010",
        "article/15": "occurs wholly before 1st October 2010",
    })
    require(w[FIRST]["article/1/1"].split("cited as the ")[1][:-1] in w[ORDER]["article/1/3"]
            and "come into force on 1st October 2010" in w[ORDER]["article/2/1"], "Check appointed day")
    require_phrases(w[AMEND], {
        "regulation/1/2": "come into force on 1st January 2024",
        "regulation/1/3": "England and Wales and Scotland",
        "regulation/3/2": "After section 19 (indirect discrimination) insert",
        "regulation/3/3": "for “or 19” substitute “19 or 19A”",
    })
    editions, readings = {}, {}
    for version, pin in EDITIONS.items():
        doc = sources.document(ACT, version)
        require(pin == doc.digest, f"Different {version} text")
        words = selected(doc, version)
        if version == "enacted":
            require_phrases(clauses(doc, ACT), {"section/216/3": "as a Minister of the Crown may by order appoint"})
            require_phrases(words, {
                "section/19/1": "A applies to B", "section/19/2/a": "A applies, or would apply",
                "section/19/2/b": "particular disadvantage", "section/19/2/c": "B at that disadvantage",
                "section/19/2/d": "proportionate means of achieving a legitimate aim",
                "section/23/1": "no material difference", "section/39/2": "employee",
                "section/39/2/a": "terms of employment", "section/39/2/b": "opportunities for promotion",
                "section/136/2": "in the absence of any other explanation",
                "section/136/3": "A shows that A did not contravene", "section/136/5": "offence",
                "section/136/6/a": "employment tribunal", "section/217/1": "England and Wales",
                "section/217/2": "Scotland", "section/217/3": "Northern Ireland",
            })
            readings = {"original": words, "amended": revise(words, inserted(docs[AMEND]))}
        status = "amended" if version != "enacted" and version >= NEW else "original"
        require(words == readings[status], "Unexplained wording at " + version)
        editions[version] = {"url": doc.url, "sha256": pin, "reading": status,
                             "selected_addresses": len(words), "s19A": status == "amended"}
    return {"editions": editions, "instruments": {k: {"url": d.url, "sha256": d.digest} for k, d in docs.items()},
            "clause_hashes": {v: {k: hashed(t) for k, t in words.items()} for v, words in readings.items()},
            **controls(sources)}


def proof(data):
    court, law = data["court"], data["legislation"]
    cases, effects = court["cases"], law["selected_effects"]
    e, n = cases["essop"], cases["naeem"]
    proof = [f"import {MODULE}", "", f"open {MODULE}", "open UKLaw", "",
             "private def rejected : Defence := ⟨.established, .ruledOut⟩",
             "private def resolved := resolvedLinks (essop .from35)",
             "private def differentReason : Context := ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩",
             "private def substantive : Comparison := { resolved with substantivelySame := .established }",
             "private def job : EmploymentEvidence := ⟨.established, .ruledOut, .established, .established⟩",
             "private def salary : EmploymentEvidence := ⟨.established, .established, .ruledOut, .established⟩",
             ""]

    def check(expression):
        proof.append(f"example : {expression} := by decide +kernel")

    check("UKLaw.Legislation.EqualityDirect2010.appointed = " + day_term(effects["s. 19"]["day"]))
    check("UKLaw.Legislation.EqualityDirect2010.reviewed = " + day_term(data["as_of"]))
    check("amendment = " + day_term(effects["s. 19A"]["day"]))
    check("payDay = " + day_term(n["pay_day"]))
    for version, reading in law["editions"].items():
        if version != "enacted":
            date = day_term(version)
            check(f"route {date} .england .established = .section19")
            check(f"route {date} .wales .ruledOut = ." + ("section19A" if reading["s19A"] else "reserved"))
            check(f"route {date} .northernIreland .established = .reserved")
    for day in ["2010-09-30", "2026-12-12"]:
        check(f"route {day_term(day)} .scotland .established = .reserved")
    check("route amendment .scotland .ruledOut = .section19A")
    check("route amendment .england .unverified = .reserved")
    check("route amendment .other .established = .reserved")
    for group, ground in sorted(e["groups"].items()):
        ratio = e["pass_ratio_per_thousand"][group]
        check(f"passRatio .{group} = {ratio} ∧ passRatio .{group} < 1000")
        check(f"(essop .{group}).basis = .{ground} ∧ (essop .{group}).employment = .promotion")
        check(f"(essop .{group}).matches = .established")
        check(f"assess (essop .{group}) openDefence .section19 = .{e['merits']}")
        check(f"essopAppeal .{group} = .{e['decision']}")
        check(f"section39 job (essop .{group}) openDefence .section19 = .unverified")
    check("lowerTest resolved = .unverified ∧ resolved.elements .section19 = .established")
    check("assess { resolved with context := differentReason } rejected .section19 = .indirect")
    check("assess { resolved with employee := ⟨.failsAssessment, false, .ruledOut⟩ } "
          "rejected .section19 = .missingElement")
    check("assess { resolved with employee := ⟨.lowerPay, false, .established⟩ } "
          "rejected .section19 = .missingElement")
    check("assess { resolved with group := ⟨.failsAssessment, true, .unverified⟩ } "
          "rejected .section19 = .openQuestions")
    for field in ("appliedToEmployee", "appliesOrWouldToNonSharers", "comparable", "groupDisparity"):
        check(f"assess {{ resolved with {field} := .ruledOut }} rejected .section19 = .missingElement")
    check("assess resolved openDefence .section19 = .openQuestions")
    check("section39 job resolved rejected .section19 = .established")
    check("section39 salary resolved rejected .section19 = .ruledOut")
    check("section39 { job with noExceptionApplies := .unverified } resolved rejected .section19 = .unverified")
    check("section39 { job with employeeOfRespondent := .ruledOut } resolved rejected .section19 = .ruledOut")
    check("dated amendment .england .ruledOut substantive rejected = .indirect")
    check("dated amendment .england .ruledOut resolved rejected = .openQuestions")
    check(f"dated {day_term(court['day'])} .england .ruledOut substantive rejected = .reserved")
    for field in ("appliesOrWouldToSharers", "appliesOrWouldToNonSharers", "substantivelySame"):
        check(f"dated amendment .england .ruledOut {{ substantive with {field} := .ruledOut }} "
              "rejected = .missingElement")
    check("mustInfer .established .ruledOut = .established")
    check("mustInfer .established .established = .ruledOut")
    check("mustInfer .established .unverified = .unverified")
    check("mustInfer .unverified .ruledOut = .unverified")
    check(f"muslimMean = {n['average_basic_pay_gbp']['muslim']} ∧ christianMean = "
          f"{n['average_basic_pay_gbp']['christian']} ∧ christianMean - muslimMean = {n['difference_gbp']}")
    check("affected ⟨true, 2001⟩ = true ∧ restrictedPool ⟨true, 2001⟩ = false")
    check("affected ⟨false, 2001⟩ = false ∧ affected ⟨true, 2004⟩ = true")
    check(f"naeem.basis = .{n['ground_modelled']} ∧ naeem.employment = .terms")
    check("naeem.groupTest = .established ∧ naeem.individualTest .section19 = .established")
    check("peculiarCauseTest naeem = .ruledOut ∧ naeem.elements .section19 = .established")
    check(f"dated payDay .england .established naeem transition.tribunal = .{n['merits']}")
    check("section39 salary naeem transition.tribunal .section19 = .ruledOut")
    check(f"afterTrial naeem (route payDay .england .established) transition = .{n['decision']}")
    check("afterTrial naeem .section19 { transition with otherLegalError := .established } = .reviewRequired")
    check("afterTrial naeem .section19 { transition with alternatives := .omissionHeldError } = .reviewRequired")
    check("afterTrial naeem .section19 { transition with alternatives := .unresolved } = .reserved")
    check("afterTrial naeem .section19 { transition with transitionAtIssue := false } = .reserved")
    check("afterTrial naeem .section19 { transition with appellateViewOfMerits := .ruledOut } = .dismiss")
    check("section39 salary naeem rejected .section19 = .established")
    return "\n".join(proof) + "\n"


def report(data):
    court = data["court"]
    d1, d2 = court["dockets"]
    salary = court["cases"]["naeem"]
    amount = salary["average_basic_pay_gbp"]
    return f"""# Indirect discrimination at work under the Equality Act 2010

**The Supreme Court allowed [Essop]({d1['url']}) and sent the claims back to a tribunal. It dismissed [Naeem]({d2['url']}).** The first ruling removed an additional hurdle to proving disadvantage. The second corrected the approach to comparing groups but left the tribunal's justification finding intact.

Lady Hale delivered the unanimous [judgment, [2017] UKSC 27]({court['url']}) on 5 April 2017. Both appeals concern section 19. The text below distinguishes reported evidence, legal findings and counterfactual checks. Paragraph numbers refer to the judgment. Printed pages are one lower than PDF pages.

## What each appeal established

| Record | Findings used by the model | Issue left open or restricted |
| --- | --- | --- |
| [2–6] · printed 2–4 · PDF 3–5 | Sections 5, 9 and 10 identify the characteristics. Section 19 sets the test, section 23(1) controls comparison and section 39(2)(a) and (b) cover employment terms and promotion access. | Section 136(2) and (3) make the civil tribunal inference conditional. The model requires findings on sufficient facts and the respondent's answer. It draws no converse inference. |
| [7–11] · printed 4–5 · PDF 5–6 | The Home Office required a Core Skills Assessment for promotion eligibility. The 49 appellants included six test cases. They had each failed at some point. Successful candidates still needed a further skills assessment. | The litigation concerned a preliminary legal test. No individual assessment dates are supplied. The 2010 report dates the study only. |
| [9] · printed 5 · PDF 6 | The pooled ethnic group's pass rate was 40.3% **of** the white group's rate. For candidates aged 35 and over it was 37.4% **of** the younger group's rate. Each reported chance figure was 0.1%. | These ratios describe relative rates. The Court left the pooling issue open. No headcounts, individual causes or population probabilities are inferred. |
| [24–36] · printed 10–14 · PDF 11–15 | The practice must cause both group and individual disadvantage. The two need no common explanation. Greater likelihood of failing and actual failure can describe the same disadvantage. A respondent can challenge causation or justify the practice. | A hypothetical unrelated failure illustrates a missing link. The judgment made no such finding about any named person. Liability, justification, remedies and subsequent proceedings remain open in this review. |
| [12–16] · printed 6–7 · PDF 7–8 | Mr Naeem worked sessionally from June 2001 and became a salaried chaplain in October 2004. Pay reflected incremental service. On 1 April 2011 average basic pay was £{amount['muslim']:,} for Muslim and £{amount['christian']:,} for Christian chaplains. | The £{salary['difference_gbp']:,} difference compares means. It gives no personal loss figure. The claim also concerned race. The comparison modelled here follows the Court's express religion finding. |
| [37–42] · printed 14–16 · PDF 15–17 | Include all affected chaplains, including salaried starters before 2002. Exclude people outside that pay structure. The explanation need not be peculiar to religion. The Court found group and individual disadvantage under section 19(2)(b) and (c). | The same start date and appraisal record would yield equal pay. That comparison alone would hide the effect of unequal lengths of service. |
| [43–48] · printed 16–17 · PDF 17–18 | The accepted aim combined rewarding service and experience with orderly transition to a shorter scale. The tribunal accepted proportionality. Its finding survived review. | The Employment Appeal Tribunal suggested alternatives including backdating service or extra increments. The tribunal had not considered alternative ways. Obvious or suggested alternatives require consideration. The Supreme Court found no basis to retry factual matters insufficiently explored below. It gave no blanket approval to the old scale. |

## Which law applies

* [The Act as enacted](https://www.legislation.gov.uk/ukpga/2010/15/enacted) and [Commencement No. 4, article 2](https://www.legislation.gov.uk/uksi/2010/2317/article/2/made) establish the selected employment provisions from 1 October 2010, immediately after [SI 2010/2279](https://www.legislation.gov.uk/uksi/2010/2279/article/1/made). Article 2(2)(a), (c), (d) and (f), (5)(a) and (9)(g) supply the relevant scopes. Article 15 preserves wholly earlier conduct outside the Act. Article 7 addresses continuing unlawful conduct for Part 9. The dated function assumes a single domestic act in Great Britain and reserves transitional questions.
* Section 19 matches the original at [Naeem's pay comparison](https://www.legislation.gov.uk/ukpga/2010/15/section/19/2011-04-01) and [judgment](https://www.legislation.gov.uk/ukpga/2010/15/section/19/2017-04-05). Essop uses the legal test the Court specified, with no determination of each assessment's date or territorial application. Naeem's 2011 snapshot concerns the pay comparison, independent of when he entered employment.
* [SI 2023/1425, regulations 1 and 3](https://www.legislation.gov.uk/uksi/2023/1425/made) added [section 19A](https://www.legislation.gov.uk/ukpga/2010/15/section/19A/2024-01-01) and changed section 23(1) from 1 January 2024. The additional route covers someone outside the affected group where the practice applies or would apply to both groups and causes substantively the same disadvantage to that person. The respondent can justify the practice. The route was absent from both appeals. Earlier non-member cases are reserved in light of the [explanatory memorandum, paragraphs 7.10–7.12]({MEMO}#page=5) on retained EU law.
* The reader reconstructs all ten selected section 19A addresses from the inserting instrument and applies the precise section 23(1) substitution. It compares 41 original addresses and 51 after amendment at selected snapshots, including both sides of the 2024 boundary and [11 December 2026](https://www.legislation.gov.uk/ukpga/2010/15/section/19/{DAY}). It checks the identified effects and captures other changes to the commencement order separately. The review does not certify every intermediate date, every exception, later case treatment or any claimant's present rights.

## Proof and replay

[The Lean model](../../../../UKLaw/Legislation/EqualityEssop2010.lean) separates evidence of disadvantage, justification, the employment prohibition and appellate disposition. It proves that both causal links are necessary, and exhibits a possible finding that passes the statutory test but fails the additional Essop requirement. It checks that an established legal error in Naeem calls for further review, while an appellate disagreement on the merits alone leaves the result intact.

[The receipt](coverage.json) pins both dockets, one judgment, all 48 numbered paragraphs, legislation and the explanatory memorandum. The quotation of section 19(1) and (2) in paragraph 2 matches the enacted text after normalising apostrophes, whitespace and the introductory dash. [Generated Lean checks](Checked.lean) run {data['kernel_examples']} examples. They include hypothetical reversals of individual facts, scope and date boundaries. English interpretation, assignment of findings to inputs and source extraction remain reviewable human and Python work. Lean proves consequences of the encoded rules and assumptions.

From the repository root with the archived sources, Poppler and Lean available, replay with

~~~sh
python -m audit.equality_essop_2010 --output .audit-cache/equality-essop-2010/replay --expect {REVIEW}
~~~
"""


def verify(sources, download=False):
    original = clauses(sources.document(ACT, "enacted"), ACT)
    data = {"as_of": DAY, "court": judgment(original), "legislation": legislation(sources),
            "memo": explanatory_memo(sources, download),
            "model_sha256": digest(MODEL), "dependency_sha256": digest(DIRECT),
            "reader_sha256": digest(Path(__file__))}
    data["kernel_examples"] = proof(data).count("example : ")
    return data


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download), download)
    subprocess.run(["lake", "build", MODULE], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        data.update(proof_sha256=digest(lean), report_sha256=digest(work / "REPORT.md"))
        (work / "coverage.json").write_text(json.dumps(data, indent=2, sort_keys=True, ensure_ascii=False) + "\n")
        names = ("Checked.lean", "REPORT.md", "coverage.json")
        if expect:
            for name in names:
                ref = expect if name == "coverage.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different appeal review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["kernel_examples"], "Lean examples")
