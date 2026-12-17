"""Verify Welsh editions and the appointment conditions in 2013 anaw 5."""

import argparse
import json
import re
import subprocess
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .local_act_prints import download_pdf
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK, collect_welsh_editions, manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ACT, ORDER, UK, JUSTICE = "anaw/2013/5", "wsi/2015/1679", "ukpga/2004/30", "ukpga/2009/25"
ASSENT, MADE, EARLY, LATE = "2013-09-10", "2015-09-09", "2015-09-12", "2015-12-01"
OUTPUT = Path("results/2026-12-11/primary-2013/welsh-consent")
MODEL = Path("UKLaw/Legislation/WelshConsent2013.lean")
STORE = WORK / "2013" / "welsh-consent"
QUOTE = "section 2(7)(b)(ii) or 3(6)(c)"
TARGET = "sections 2(7)(b)(ii) and 3(6)(c)"
REPLACEMENT = "a provision listed in subsection (1A)"
PHRASE = f"“{QUOTE}“"
CY = "{http://www.w3.org/XML/1998/namespace}lang"


def address_inventory(doc):
    tags = {LEG + f"P{i}" for i in range(1, 8)}
    return {e.get("id") for e in doc.root.iter() if e.get("id") and e.tag in tags}


def pairs(sources, welsh):
    cohort = json.loads((OUTPUT.parent / "primary-sources.json").read_bytes())["acts"]
    dated = json.loads((OUTPUT.parent / "dated-sources.json").read_bytes())["by_act"]
    acts = sorted(k for k in cohort if k.startswith("anaw/2013/"))
    require(len(acts) == 7 and set(acts) == welsh["acts"].keys() and welsh["as_of"] == str(AS_OF),
            "Check the Welsh cohort and date")
    inventory, selected = {}, {}
    for item in acts:
        inventory[item] = {}
        for role, version in (("original", "enacted"), ("dated", str(AS_OF))):
            en = sources.document(item, version)
            cy = sources.document(item, version + "/welsh")
            english = cohort[item]["original"] if role == "original" else dated[item]
            require(reference(en) == {k: english[k] for k in ("url", "sha256")}
                    and reference(cy) == welsh["acts"][item][role] and cy.root.get(CY) == "cy"
                    and en.root.get(CY, "en") == "en", f"Edition or language differs at {item} {role}")
            require(read_assent(en)["day"] == read_assent(cy)["day"], f"Different assent dates at {item}")
            roots = [{n.get("id") for n in doc.root.iter(LEG + "P1") if n.get("id")} for doc in (en, cy)]
            require(roots[0] and roots[0] == roots[1], f"English and Welsh P1 addresses differ at {item}")
            e, w = address_inventory(en), address_inventory(cy)
            inventory[item][role] = {"matching_p1": len(roots[0]), "shared_p1_to_p7": len(e & w),
                                     "english_only": sorted(e - w), "welsh_only": sorted(w - e)}
            if item == "anaw/2013/1":
                require("section-40-5" in e - w and "(5) Ni chaniateir i unrhyw newid" in text(node(cy, "section-40-4")),
                        "Recheck the apparent Welsh subsection omission")
                inventory[item][role]["embedded_welsh_subsection"] = {"section-40-5": "section-40-4"}
            if item == ACT:
                selected["en_" + role] = en
                selected["cy_" + role] = cy
    return inventory, selected


def paragraphs(doc, item):
    words = source_words(doc, item)
    if item == ACT:
        return {k: " ".join(v) for k, v in words.items() if k.startswith(("section/14/", "section/21/"))
                or k in ("section/20/5", "section/15/3/a", "section/15/3/c", "section/15/4/e")}
    return {k: " ".join(v) for k, v in words.items() if k.startswith(("article/2", "article/3"))}


def orders(sources, docs, clauses):
    en, cy = docs[ORDER + "/made"], docs[ORDER + "/made/welsh"]
    preamble, acts = enabling_sources(en)
    require(acts == [ACT] and "section 21(1), (2) and (5)" in preamble
            and "adran 21(1), (2) a (5)" in enabling_sources(cy)[0], "Order authority differs")
    _, anchors = official_evidence(sources, {en.url: en.digest}, AS_OF)
    require(verified_making_day(anchors[ORDER], AS_OF)[0] == date.fromisoformat(MADE), "Different order making day")
    require([e.get("Date") for e in cy.root.iter(META + "Made")] == [MADE] and
            [plain("".join(e.itertext())) for e in cy.root.iter(LEG + "MadeDate")] == ["Gwnaed 9 Medi 2015"],
            "Welsh making date differs")
    for language, doc in (("en", en), ("cy", cy)):
        require(paragraphs(doc, ORDER) == clauses["order_" + language], "Recheck the original order in both languages")
    for article, day, welsh in [(2, EARLY, "12 Medi 2015"), (3, LATE, "1 Rhagfyr 2015")]:
        key = f"article/{article}"
        require(printed_date(clauses["order_en"][key]) == (day,) and welsh in clauses["order_cy"][key],
                "Appointed days differ")
    return {"assent": ASSENT, "made": MADE, "earliest": "2015-09-10", "first": EARLY, "second": LATE}


def check_stages(rows):
    require(len(rows) == 43 and all(r["type"] == "coming into force" and len(r["stages"]) == 1 for r in rows),
            "Recheck all incoming effects on the Welsh Act")
    original = [r for r in rows if r["affecting_act"] == ACT]
    require(len(original) == 22 and {r["affected_label"]: r["stages"][0]["day"] for r in original}
            == {f"s. {i}": ASSENT if i in (1, 2, 21, 22) else "" for i in range(1, 23)}, "Assent stages differ")
    targets = [
        ("2(a)", [7, 8, 9], "qualified"), ("2(b)", ["15(1)-(3)(4)(a)-(d)(5)"], "whole"),
        ("2(c)", [20], "whole"), ("3(a)", [3, 4, 5, 6], "whole"), ("3(b)", [7, 8, 9], "remainder"),
        ("3(c)", [10, 11, 12, 13], "whole"), ("3(d)", ["14(1)(2)(3)(a)"], "whole"),
        ("3(e)", [16, 17, 18, 19], "whole"),
    ]
    expected = sorted([f"s. {n}", "art. " + p, EARLY if p.startswith("2") else LATE, qual]
                      for p, members, qual in targets for n in members)
    recorded = sorted([r["affected_label"], r["affecting_label"], r["stages"][0]["day"],
                       r["stages"][0]["qualification"]] for r in rows if r["affecting_act"] == ORDER)
    require(recorded == expected, "Order scope or appointment qualification differs")
    return recorded


def node(doc, key):
    found, = doc.root.findall(f".//*[@id='{key}']")
    return found


def text(element):
    return plain(" ".join(element.itertext()))


def check_prospective(row):
    require(row["type"] == "inserted" and len(row["stages"]) == 1 and row["stages"][0]["prospective"]
            and not row["stages"][0]["day"], "External trigger or code amendment needs new review")


def external(docs, feeds):
    original = docs[JUSTICE + "/schedule/21/paragraph/50/enacted"]
    dated = docs[JUSTICE + "/schedule/21/paragraph/50/" + str(AS_OF)]
    full = docs[JUSTICE + "/" + str(AS_OF)]
    paragraph = "schedule-21-paragraph-50"
    member = node(full, "schedule-21-part-1").find(f".//*[@id='{paragraph}']")
    require(member is not None and member.get("Status") == node(dated, paragraph).get("Status") == "Prospective"
            and text(member) == text(node(original, paragraph)) == text(node(dated, paragraph))
            and "In section 43" in text(member) and "5A Section 11(2) applies" in text(member),
            "Coroners and Justice Act trigger changed")
    for doc in (docs[JUSTICE + "/section/182/enacted"], full):
        require("Lord Chancellor may by order appoint" in text(node(doc, "section-182-4"))
                and "Parts 1 and 8 of Schedule 21" in text(node(doc, "section-182-4-e")),
                "Different external commencement power")
    uk = docs[UK + "/" + str(AS_OF)]
    receipt = {}
    for label, provision, parent, target in [
        ("s. 43(5A)", "Sch. 21 para. 50", JUSTICE, "section-43-5A"),
        ("s. 29(7)", "s. 15(4)(e)", ACT, "section-29-7"),
    ]:
        event, = [e for e in feeds[UK] if e["affected_label"] == label]
        require(event["affecting_act"] == parent and event["affecting_label"] == provision,
                "Unrecognised external insertion")
        check_prospective(event)
        unapplied, = [n for n in uk.root.iter(META + "UnappliedEffect") if n.get("EffectId") == event["id"]]
        require(unapplied.find(".//" + META + "InForce").get("Prospective") == "true"
                and uk.root.find(f".//*[@id='{target}']") is None, "Insertion now appears in UK text")
        receipt[label] = {"effect": event["id"], "status": "prospective", "source": parent, "provision": provision}
    for ver in ("enacted", str(AS_OF)):
        sec = docs[UK + "/section/43/" + ver]
        require(sec.root.find(".//*[@id='section-43-5A']") is None, "Section 43(5A) present")
    return receipt


def render_print(path, page):
    return plain(subprocess.check_output(
        ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"], text=True))


def print_controls(sources, capture, editions, original_uk):
    receipts = capture["prints"]
    for filename, pin in receipts.items():
        doc, owner = ((editions["en_original"], ACT) if filename.startswith("anaw") else (original_uk, UK))
        expected = f"{TNA}/{owner}/pdfs/{filename}"
        links = [e.get("URI", "").replace("http:", "https:") for tag in ("Alternative", "CorrectionSlip")
                 for e in doc.root.iter(META + tag)]
        require(pin["url"] == expected and expected in links, "Recheck the official PDF links")
        path = STORE / filename
        if not sources.offline:
            download_pdf(expected, path, sources)
        require(digest(path) == pin["sha256"], "PDF hash differs")
    slip = "anawcs_20130005_mi.pdf"
    for doc in editions.values():
        slips = [e.get("URI", "").replace("http:", "https:") for e in doc.root.iter(META + "CorrectionSlip")]
        require(slips == [receipts[slip]["url"]], "Review all correction slips")
    correction = render_print(STORE / slip, 1)
    require("Section 10(2)(a)(i), in the Welsh language version only" in correction and "Section 15" not in correction,
            "Review the scope of the correction slip")
    for language, page in (("en", 13), ("we", 13), ("mi", 26), ("mi", 27)):
        printed = render_print(STORE / f"anaw_20130005_{language}.pdf", page)
        require("11" in printed[:90] and printed.count(PHRASE) == 2, "Recheck printed s.15(3)(a),(c)")
        for n in (1, 4):
            anchor = f"in subsection ({n}) for" if language == "en" or page == 27 else f"yn is-adran ({n}) yn lle"
            require(f"{anchor} {PHRASE}" in printed, "Printed substitution instruction differs")
    uk = render_print(STORE / "ukpga_20040030_en.pdf", 20)
    require("17" in uk[:80] and "27 Provision with respect to consent" in uk
            and QUOTE in uk and TARGET in uk, "UK target text differs in the print")


def original_words(fragment):
    match, = re.findall(r"sections? 2\(7\)\(b\)\(ii\) (?:and|or) 3\(6\)\(c\)", fragment)
    return match


def applied_text(doc, number):
    clause = node(doc, f"section-27-{number}")
    old, = [e for e in clause.iter(LEG + "Repeal") if e.get("Extent") == "E+W" and e.text]
    new, = [e for e in clause.iter(LEG + "Addition") if e.get("Extent") == "E+W" and e.text]
    require(old.get("SubstitutionRef") and old.get("SubstitutionRef") == new.get("ChangeId")
            and old.get("CommentaryRef") == new.get("CommentaryRef"), "Published substitution is not linked")
    return old.text, new.text, old.get("CommentaryRef")


def compare_substitutions(docs, clauses, effects):
    out = {}
    for letter, number, before in (("a", 1, QUOTE), ("c", 4, TARGET)):
        path = f"section/15/3/{letter}"
        texts = {label: words[path] for label, words in clauses.items() if not label.startswith("order_")}
        require(len(texts) == 4 and all(s.count(PHRASE) == 1 and REPLACEMENT in s for s in texts.values()),
                "Recheck the wording in each version")
        quoted, = {original_words(s) for s in texts.values()}
        for version in ("enacted", "2015-09-11"):
            part = docs[f"{UK}/section/27/{version}"]
            require(original_words(text(node(part, f"section-27-{number}"))) == before, "Target prior to substitution differs")
        event, = [e for e in effects if e["affected_label"] == f"s. 27({number})" and e["affecting_act"] == ACT]
        require(event["affecting_label"] == f"s. 15(3)({letter})" and event["type"] == "words substituted"
                and [v["day"] for v in event["stages"] if v["day"]] == [EARLY], "Substitution date differs")
        for edition in (docs[UK + "/section/27/" + EARLY], docs[UK + "/" + str(AS_OF)]):
            require(applied_text(edition, number) == (before, REPLACEMENT, event["id"]),
                    "Recheck the publisher's treatment of the substitution")
        out[path] = {**texts, "phrase": PHRASE, "start": EARLY, "printed_page": 11, "mixed_pdf_pages": [26, 27],
                     "single_language_pdf_page": 13, "quoted_target": quoted, "target_before": before,
                     "target_matches": quoted == before, "target_after": REPLACEMENT,
                     "target": f"{UK}/section/27/{number}", "target_effect": event["id"], "target_extent": "E+W"}
    return out


def checked_documents(sources, capture):
    docs = {}
    for key, pin in capture["documents"].items():
        item, version = key.rsplit("/", 1)
        if version == "welsh":
            item, edition = item.rsplit("/", 1)
            version = edition + "/welsh"
        doc = sources.document(item, version)
        require(reference(doc) == pin, "Wrong document edition for " + key)
        docs[key] = doc
    return docs


def neighbouring_orders(docs, feeds):
    expected = {"uksi/2013/1869": {"article/2/o": "Part 1 of Schedule 21",
                                  "article/2/o/xvi": "paragraphs 44 and 45",
                                  "article/2/o/xvii": "paragraph 51 to the extent"},
                "uksi/2024/516": {"article/3": "Part 1 of Schedule 21", "article/3/q": "paragraph 49."}}
    for item, checks in expected.items():
        doc = docs[item + "/made"]
        words = source_words(doc, item)
        require(not feeds[item] and "section 182(4)" in enabling_sources(doc)[0]
                and all(term in " ".join(words[p]) for p, term in checks.items())
                and not any(re.search(r"\b50\b", " ".join(v)) for v in words.values()),
                "Check the adjacent UK appointments")
    entries = [r for r in feeds[JUSTICE] if r["type"] == "coming into force"
               and r["affected_label"].startswith("Sch. 21")]
    require(not any(re.search(r"\b50\b", r["affected_label"]) for r in entries),
            "An express stage for paragraph 50 needs review")
    neighbours = [r for r in entries if r["affected_label"] in ("Sch. 21 para. 49", "Sch. 21 para. 51")]
    require(len(neighbours) == 2 and {(r["affected_label"], r["affecting_act"]) for r in neighbours}
            == {("Sch. 21 para. 49", "uksi/2024/516"), ("Sch. 21 para. 51", "uksi/2013/1869")},
            "The appointments on either side of paragraph 50 differ")
    return [r["id"] for r in neighbours]


SCHOOLS, COMMISSION = "anaw/2013/1", "anaw/2013/4"


def guidance_check(docs, feeds, english, welsh):
    order = "wsi/2021/231"
    for version, phrase, link in (("made", "1 April 2021", "section 163;"),
                                  ("made/welsh", "1 Ebrill 2021", "adran 163;")):
        clauses = source_words(docs[order + "/" + version], order)
        require(phrase in clauses["article/3"][0] and clauses["article/3/a"] == (link,),
                "Check the appointment of section 163")
    require([(r["affected_label"], r["affecting_act"]) for r in feeds[order] if r["type"] != "coming into force"]
            == [("art. 6(t)", "wsi/2021/1249")], "Review amendments of the 2021 order")
    events = feeds[COMMISSION]
    effect, = [e for e in events if e["affected_label"] == "s. 8(4)(5)"]
    require(effect["affecting_act"] == "asc/2021/1" and effect["affecting_label"] == "s. 163(5)"
            and effect["attributes"]["WelshApplied"] == "true" and effect["attributes"]["Applied"] == "true"
            and [d["day"] for d in effect["stages"] if d["day"]] == ["2021-04-01"],
            "Recheck the bilingual insertion")
    may = sorted(r["affected_label"] for r in events if any(t["day"] == "2021-05-01" for t in r["stages"]))
    require(may == ["s. 56", "s. 59"], "Check coincident effects")
    base = COMMISSION + "/section/8/"
    language = {}
    for lang, suffix in (("en", ""), ("cy", "/welsh")):
        inserted = text(node(docs[base + "2021-04-01" + suffix], "section-8-5"))
        origin = text(node(docs["asc/2021/1/enacted" + suffix], "section-163-5"))
        require(inserted in origin and len(inserted) > 80, "Different enacted duty of regard")
        language[lang] = inserted
    require(text(node(docs[base + "2021-04-30/welsh"], "section-8-5")) == language["cy"]
            and text(node(docs[base + "2021-05-01"], "section-8-5")) == language["en"]
            and text(node(english, "section-8-5")) == language["en"], "Recheck the version boundary")
    for current in (welsh, *(docs[base + v + "/welsh"] for v in ("2021-05-01", "2024-01-01", str(AS_OF)))):
        require(current.root.find(".//*[@id='section-8-5']") is None
                and language["cy"][2:] not in text(current.root), "Welsh subsection located, reassess omission")
    return {"classification": "welshConsolidationOmission", "clause": "section-8-5", "text": language,
            "effect": effect["id"], "present_on": "2021-04-30", "absent_on": "2021-05-01",
            "other_changes_that_day": may}


def check_difference_coverage(inventory, aliases):
    for item, editions in inventory.items():
        for role, record in editions.items():
            english = {"section-40-5"} if item == SCHOOLS else set()
            welsh = set()
            if role == "dated":
                if item == COMMISSION:
                    english.add("section-8-5")
                for row in aliases:
                    if row["act"] == item:
                        english.add(row["en"])
                        welsh.add(row["cy"])
            require(set(record["english_only"]) == english and set(record["welsh_only"]) == welsh,
                    f"Unclassified bilingual address difference at {item} {role}")


def differences(sources, inventory, docs, feeds):
    en, cy = [sources.document(COMMISSION, str(AS_OF) + suffix) for suffix in ("", "/welsh")]
    aliases = []
    for left, right, parent, amendment in (
        ("section-4-3-ba", "section-4-3-b", "asc/2024/4", "section-14-1-c"),
        ("section-8-4-ba", "section-8-4-b", "asc/2024/4", "section-14-2-b"),
        ("section-11-2-ba", "section-11-2-b", "asc/2024/4", "section-16-1-b-iii"),
        ("section-35-aa", "section-35-3-aa", "asc/2024/5", "section-45-3-b-i"),
        ("section-35-ab", "section-35-3-ab", "asc/2024/5", "section-45-3-b-i"),
    ):
        refs = []
        number = left.rsplit("-", 1)[1]
        for doc, key, suffix in ((en, left, ""), (cy, right, "/welsh")):
            clause = node(doc, key)
            require(text(clause.find(LEG + "Pnumber")) == number
                    and text(clause) in text(node(docs[parent + "/enacted" + suffix], amendment)),
                    "The visible number or substituted text differs")
            # The English s.8(4)(ba) also carries the 2021 parent insertion.
            ids = {e.get("CommentaryRef") for e in clause.iter() if e.get("CommentaryRef")}
            ref, = [r["id"] for r in feeds[COMMISSION] if r["id"] in ids and r["affecting_act"] == parent]
            refs.append(ref)
        require(refs[0] == refs[1] and any(r["id"] == refs[0] and r["affecting_act"] == parent
                                          for r in feeds[COMMISSION]), "Unpaired legal effects")
        aliases.append({"act": COMMISSION, "en": left, "cy": right, "display": number, "effect": refs[0],
                        "amendment": parent + "/" + amendment})
    prefix = "schedule-5-paragraph-19-14-f-"
    for suffix in ("", "/welsh"):
        original = node(sources.document(SCHOOLS, "enacted" + suffix), prefix + "vii")
        current = node(sources.document(SCHOOLS, str(AS_OF) + suffix), prefix + ("vii" if suffix else "vin1"))
        require(text(current.find(LEG + "Pnumber")) == "vii"
                and text(original).replace(" ", "") == text(current).replace(" ", ""),
                "Recheck the seventh limb of paragraph 19(14)(f)")
    aliases.append({"act": SCHOOLS, "en": prefix + "vin1", "cy": prefix + "vii", "display": "vii"})
    check_difference_coverage(inventory, aliases)
    return {"same_display_different_id": aliases, "guidance": guidance_check(docs, feeds, en, cy)}


def evidence(sources, capture):
    pairs_by_act, editions = pairs(sources, capture["welsh"])
    for key, doc in editions.items():
        require(read_assent(doc)["day"] == ASSENT and paragraphs(doc, ACT) == capture["clauses"][key],
                f"Check the bilingual clauses for {key}")
    docs = checked_documents(sources, capture)
    feeds = {k: changes(sources, v, k) for k, v in capture["changes"].items()}
    require(not feeds[ORDER], "Later changes to the Welsh order need review")
    print_controls(sources, capture, editions, docs[UK + "/enacted"])
    result = {"as_of": str(AS_OF), "welsh_editions": pairs_by_act, "days": orders(sources, docs, capture["clauses"]),
              "bilingual_differences": differences(sources, pairs_by_act, docs, feeds),
              "appointment_stages": check_stages(feeds[ACT]), "effects_checked": {k: len(v) for k, v in feeds.items()},
              "prospective_insertions": external(docs, feeds), "neighbouring_effects": neighbouring_orders(docs, feeds),
              "excluded_from_order": ["section/14/3/b", "section/15/4/e"],
              "correction_slip_scope": {"language": "cy", "clause": "section/10/2/a/i", "issued": "2016-11"},
              "wording": compare_substitutions(docs, capture["clauses"], feeds[UK]),
              "official_source_hashes": {**sources.used, **{p["url"]: p["sha256"] for p in capture["prints"].values()}}}
    return result


def proof_source(result):
    fields = {k: day_term(v) for k, v in result["days"].items()}
    assent, made, floor, early, late = [fields[k] for k in ("assent", "made", "earliest", "first", "second")]
    source = f"""import UKLaw.Legislation.WelshConsent2013

open Std.Time UKLaw.Legislation.WelshConsent2013

namespace UKLaw.CheckedWelshConsent2013

def calendar : Dates := ⟨{assent}, {made}, {early}, {late}⟩

"""
    timing = [f"earliest calendar.assent = {floor}", f"noEarlier calendar.made {floor} = false",
              "meetsTimeLimits calendar.assent .first calendar.made none = false",
              f"meetsTimeLimits calendar.assent .first {floor} none = true",
              "meetsTimeLimits calendar.assent .coronerSection13 calendar.second none = false"]
    for n in range(1, 23):
        if n in (1, 2, 21, 22):
            d = f"some {assent}"
        elif n in (14, 15):
            d = "none"
        elif n == 20:
            d = f"some {early}"
        else:
            d = f"some {late}"
        timing.append(f"start calendar (sectionScope {n} false) none = {d}")
        if n in (7, 8, 9):
            timing.append(f"start calendar (sectionScope {n} true) none = some {early}")
    for number, subsections, when, exceptional in (
            (14, ["", "ab", "ab"], late, (3, "b")), (15, ["", "abc", "abcdef", "abcde", ""], early, (4, "e"))):
        for sub, letters in enumerate(subsections, 1):
            for letter in letters or [""]:
                paragraph = f'(some "{letter}")' if letter else "none"
                answer = "none" if (sub, letter) == exceptional else f"some {when}"
                timing.append(f"start calendar (section{number} {sub} {paragraph}) none = {answer}")
        timing.append(f"start calendar (section{number} {exceptional[0]} none) none = none")
    facts = []
    for basis, is_coroner, knowledge, consent, expected in (
        ("Three", "true", "none", "none", "outsideAct"),
        ("Three", "false", "none", "none", "factsUnresolved"),
        ("Three", "false", "(some false)", "none", "conditionNotTriggered"),
        ("Three", "false", "(some true)", "none", "factsUnresolved"),
        ("Three", "false", "(some true)", "(some false)", "priorConsentNeeded"),
        ("Three", "false", "(some true)", "(some true)", "priorConsentShown"),
        ("Thirteen", "false", "(some true)", "(some true)", "dayNotEstablished"),
    ):
        facts.append(f"coronerCondition calendar calendar.second .section{basis} {is_coroner} {knowledge} {consent} = .{expected}")
    facts.append("coronerCondition calendar calendar.first .sectionThree false none none = .beforeStart")
    hypothetical = ["meetsTimeLimits calendar.assent .coronerSection13 calendar.first (some calendar.second) = false",
                    "meetsTimeLimits calendar.assent .coronerSection13 calendar.second (some calendar.first) = true",
                    "start calendar .coronerSection13 (some calendar.first) = none",
                    "start calendar .codeApproval (some calendar.first) = none"]
    matches = [f'matchesTarget {json.dumps(row["quoted_target"])} {json.dumps(row["target_before"])} = {str(row["target_matches"]).lower()}'
               for row in result["wording"].values()]
    checks = 0
    for group, tests in (("coverage", timing), ("consent", facts), ("hypothetical", hypothetical), ("wording", matches)):
        for i, test in enumerate(tests, 1):
            source += f"theorem {group}{i:02} : {test} := by decide +kernel\n"
            checks += 1
        source += "\n"
    return source + "end UKLaw.CheckedWelshConsent2013\n", checks


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true", help="Acquire missing documents using the shared request clock")
    args = parser.parse_args()
    capture = json.loads(args.capture.read_bytes())
    if args.download:
        collect_welsh_editions(2013, WORK / "2013")
        require(json.loads((WORK / "2013" / "welsh-editions.json").read_bytes()) == capture["welsh"],
                "The Welsh source roster now differs")
    result = evidence(OfficialSources(CACHE / "official", offline=not args.download, timeout=40), capture)
    result["capture_sha256"] = digest(args.capture)
    result["model_and_parser_hashes"] = {str(p): digest(p) for p in (
        MODEL, Path("UKLaw/Interpretation/Periods.lean"), Path("audit/welsh_consent_2013.py"),
        Path("audit/primary_cohort_sources.py"), Path("audit/primary_commencement.py"), Path("audit/clml.py"),
        Path("audit/commencement_catalogue.py"), Path("audit/remote_gambling_2014.py"), Path("audit/collect_effects.py"),
        Path("audit/provision_commencement.py"), Path("audit/instrument_date_audit.py"), Path("audit/sources.py"))}
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        code, count = proof_source(result)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.WelshConsent2013"], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), count
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Welsh consent replay differs")
        manifest_write(draft / "sources.json", result)
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{count} kernel checks, {len(result['official_source_hashes'])} source hashes, {len(result['appointment_stages'])} order stages")


if __name__ == "__main__":
    main()
