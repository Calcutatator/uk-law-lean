"""Verify publication, application and selected provision rules in the Assembly cohort."""

import argparse
import csv
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from pathlib import Path
from xml.etree import ElementTree as ET

from .bulk import json_file
from .clml import plain
from .collect_effects import effects_in_entry
from .financial_repeal_proofs import lean_date
from .instrument_dates import DAY, calendar_day
from .judgment_sources import VisibleHTML
from .reul_audit import AS_OF, plate_text
from .sources import ATOM, CACHE, OfficialSources
from .windsor_audit import OUTPUT as ANNEX_OUTPUT
from .windsor_audit import (
    articles,
    bytes_digest,
    oj_date,
    optional_day,
    original_title,
    require_words,
    write_rows,
)
from .windsor_scrutiny import PUBLISHED, TRACKER, WORK, detail_identity, inventory
from .windsor_sources import words

OUTPUT = ANNEX_OUTPUT / "application"
FORCE = re.compile(
    r"This (?:Regulation|Directive|Decision) shall enter into force on the "
    r"(?:(?P<offset>twentieth|20th|third|fifth|seventh) )?day "
    r"(?:(?P<following>following) (?:that of )?|of )its publication in the Official Journal of the European Union",
    re.IGNORECASE,
)
OFFSETS = {"twentieth": 20, "20th": 20, "third": 3, "fifth": 5, "seventh": 7}
GENERAL = re.compile(rf"\b(?:It|This Regulation) shall apply (?:as )?from (?P<day>{DAY})\b", re.IGNORECASE)
MEASURES = re.compile(rf"\b(?:by|no later than) (?P<day>{DAY})\b", re.IGNORECASE)
LABEL = re.compile(r"^Article \d+ ((?:Entry into force|Repeal|Transitional|Transposition|Addressees)\b)")
APPLICATION_LINES = re.compile(
    r"\b(?:shall apply|shall not apply|shall continue to apply|shall be repealed|repealed with effect)\b", re.IGNORECASE,
)
ARTICLE = re.compile(r"art_[0-9]+[a-z]?")


def verified_bytes(work, receipt):
    data = (work / receipt["file"]).read_bytes()
    if bytes_digest(data) != receipt["sha256"] or len(data) != receipt["bytes"]:
        raise ValueError(f"Capture changed for {receipt['url']}")
    return data


def visible_text(data):
    parsed = VisibleHTML()
    parsed.feed(data.decode("utf-8-sig"))
    parsed.close()
    return plain("".join(parsed.content))


def numbered_articles(root):
    numbers = {node.attrib["id"]: words(node) for node in root.iter() if ARTICLE.fullmatch(node.get("id", ""))}
    if not numbers:
        raise ValueError("The act has no numbered article divisions")
    return numbers


def closing_terms(nodes, *, original):
    tail = list(nodes.items())[-12:]
    force_clauses = [(address, wording, match) for address, wording in tail
                     if (match := FORCE.search(wording))]
    if not force_clauses:
        if original:
            raise ValueError(f"No supported force clause among the numbered closing provisions: {tail[-1]}")
        return []
    force_address = force_clauses[-1][0]
    return [{"article": address, "wording": wording} for address, wording in tail
            if address == force_address or LABEL.match(wording) or APPLICATION_LINES.search(wording)]


def extract_dates(original, original_terms, selected_terms, kind):
    entry_clauses = [(term, match) for term in original_terms if (match := FORCE.search(term["wording"]))]
    term, start = entry_clauses[-1]
    publication = oj_date(original)
    if start["offset"] and not start["following"]:
        raise ValueError("The entry-into-force formula needs a different offset")
    offset = OFFSETS[start["offset"].casefold()] if start["offset"] else int(bool(start["following"]))
    entry = publication + timedelta(days=offset)
    entry_field = {"publication": publication.isoformat(), "offset": offset, "day": entry.isoformat(),
                   "article": term["article"], "formula": start[0]}
    closing_force = [term for term in selected_terms if FORCE.search(term["wording"])]
    general_days = {calendar_day(match["day"]) for term in closing_force for match in GENERAL.finditer(term["wording"])}
    transposition = {}
    if kind == "L":
        for term in selected_terms:
            wording = term["wording"]
            transposes = "Transposition" in wording[:58] or (
                "Member States shall" in wording and ("laws, regulations and administrative provisions" in wording
                                                     or "measures necessary to comply" in wording)
            )
            if transposes and (match := MEASURES.search(wording)):
                transposition[term["article"]] = calendar_day(match["day"])
    return {"entry": entry_field, "stated_general_application_dates": sorted(general_days),
            "stated_transposition_deadlines": transposition}


def assembly_dates(data):
    text = visible_text(data)
    matches = {
        "publication": r"Date published in (?:the )?Official Journal of the EU:\s*",
        "notification": r"Date of Notification to (?:Windsor Framework Democratic Scrutiny Committee \(DSC\)|DSC):\s*",
    }
    result = {key: calendar_day(match["day"]) for key, prefix in matches.items()
              if (match := re.search(prefix + rf"(?P<day>{DAY})\b", text, re.IGNORECASE))}
    table_dates = {"scrutiny_start": "2-month scrutiny period starts",
                   "notification": r"Date of notification to the Democratic Scrutiny Committee \(DSC\)",
                   "assembly_notification": "Date of notification to the Assembly"}
    for key, label in table_dates.items():
        if match := re.search(label + r" (\d{2})/(\d{2})/(\d{4})\b", text, re.IGNORECASE):
            day, month, year = map(int, match.groups())
            result[key] = date(year, month, day).isoformat()
    return result


def annex_relationships(ids):
    with gzip.open(ANNEX_OUTPUT / "annex-ledger.jsonl.gz", "rt", encoding="utf-8") as file:
        anchors = defaultdict(list)
        for row in map(json.loads, file):
            if row["celex"]:
                anchors[row["celex"]].append([row["annex"], row["heading"], row["indent"]])
    pairs = defaultdict(set)
    with gzip.open(ANNEX_OUTPUT / "relations.jsonl.gz", "rt", encoding="utf-8") as file:
        for row in map(json.loads, file):
            if row["successor"] in ids and row["base"] in anchors:
                pairs[row["successor"]].add((row["base"], row["relation"]))
    return {identifier: [{"base": base, "relation": relation, "annex_positions": anchors[base]}
                         for base, relation in sorted(matches)] for identifier, matches in pairs.items()}


def application_index(work, indexes, captures):
    sources = {}
    for name, url in (("published", PUBLISHED), ("tracker", TRACKER)):
        receipt = indexes["sources"][name]
        sources[name] = inventory(verified_bytes(work, receipt), url)
        if sources[name] != indexes["rows"][name]:
            raise ValueError(f"The captured rows do not match {url}")
    by_id = defaultdict(list)
    for source, entries in sources.items():
        for row in entries:
            if row["celex"]:
                by_id[row["celex"]].append({"source": source, **row})
    if set(by_id) != set(captures["originals"]) or set(by_id) != set(captures["details"]):
        raise ValueError("Incomplete Official Journal or Assembly detail captures")
    relations = annex_relationships(set(by_id))
    rows = []
    for identifier, listings in sorted(by_id.items()):
        original = ET.fromstring(verified_bytes(work, captures["originals"][identifier]))
        original_articles = numbered_articles(original)
        original_terms = closing_terms(original_articles, original=True)
        latest = captures["editions"].get(identifier, {})
        revised = latest.get("capture", {})
        selected = ET.fromstring(verified_bytes(work, revised)) if "sha256" in revised else original
        selected_articles = numbered_articles(selected)
        terms = closing_terms(selected_articles, original=selected is original)
        if not terms:
            raise ValueError(f"The consolidated closing provisions for {identifier} need manual inspection")
        assembly = captures["details"][identifier]
        detail = verified_bytes(work, assembly)
        if detail_identity(detail) != identifier:
            raise ValueError(f"Assembly details record the wrong act for {identifier}")
        dated = assembly_dates(detail)
        timing = extract_dates(original, original_terms, terms, identifier[5])
        diff = [article for article, wording in selected_articles.items() if original_articles.get(article) != wording]
        rows.append({"celex": identifier, "listings": listings, "assembly_detail": assembly,
                     "assembly_recorded_dates": dated, "office_annex_links": relations.get(identifier, []),
                     "original_article_count": len(original_articles), "reviewed_edition": latest,
                     "selected_article_count": len(selected_articles), "revised_article_text_differences": diff,
                     "original_closing_provisions": original_terms, "selected_closing_provisions": terms, **timing})
    return rows


def named_capture(work, name, used):
    receipt = json.loads((work / (name + ".json")).read_text(encoding="utf-8"))
    receipt.setdefault("file", name + ".html")
    result = verified_bytes(work, receipt)
    used[name] = receipt
    return result


def source_terms(nodes, phrases):
    for node, phrase in zip(nodes, phrases, strict=True):
        require_words(node, *phrase)
    return nodes


def product_liability(work, used):
    original = ET.fromstring(named_capture(work, "32024L2853", used))
    corrected = ET.fromstring(named_capture(work, "02024L2853-20241118", used))
    correction = ET.fromstring(named_capture(work, "32024L2853R(01)", used))
    original_scope, = articles(original, 2)
    corrected_scope, proof, saving, transpose = articles(corrected, 2, 10, 21, 22)
    require_words(original_scope, "put into service after 9 December 2026")
    require_words(corrected_scope, "put into service after 8 December 2026")
    require_words(words(correction), "On page 11, Article 2(1)", "after 9 December 2026", "after 8 December 2026")
    require_words(saving, "repealed with effect from 9 December 2026", "put into service before that date")
    require_words(transpose, "necessary to comply with this Directive by 9 December 2026")
    require_words(proof, "fails to disclose relevant evidence", "mandatory product safety requirements",
                  "obvious malfunction", "typically consistent", "excessive difficulties", "right to rebut")
    gov_page = visible_text(named_capture(work, "product-safety-guidance", used))
    require_words(gov_page, "put into service in Northern Ireland after 9 December 2026",
                  "The Consumer Protection (Northern Ireland) Order 1987 will continue to apply until the regime is updated")
    faccini_dori = visible_text(named_capture(work, "faccini-dori", used))
    require_words(faccini_dori, "a directive cannot of itself impose obligations on an individual")
    scrutiny = visible_text(named_capture(work, "pld-scrutiny-report", used))
    require_words(scrutiny, "Directive 85/374/EEC", "Article 13(3)")
    official = OfficialSources(CACHE / "official", offline=True)
    order = official.document("nisi/1987/2049", AS_OF.isoformat())
    relevant_provisions = [plate_text(order, f"article-{number}") for number in range(4, 11)]
    for wording, pins in zip(relevant_provisions, [
        ("No. 85/374/EEC", "goods or electricity"),
        ("wholly or partly by a defect", "held himself out", "imported the product into the United Kingdom",
         "within a reasonable period", "joint and several"),
        ("persons generally are entitled to expect", "time when the product was supplied"),
        ("any retained Community obligation", "did not at any time supply", "defect did not exist",
         "scientific and technical knowledge", "wholly attributable to the design"),
        ("mainly for his own private use", "does not exceed £275", "damage to the product itself"),
        ("contributory negligence", "liability in tort"),
        ("shall not be limited or excluded",),
    ], strict=True):
        require_words(wording, *pins)
    feed = json.loads((work / "product-liability-changes.json").read_text(encoding="utf-8"))
    if not feed["complete"]:
        raise ValueError("The 1987 Order changes feed is incomplete")
    changes = []
    for page in feed["pages"]:
        capture = official.read(page["url"])
        if capture.digest != page["sha256"]:
            raise ValueError("The 1987 Order effects changed after capture")
        for entry in capture.root.findall(ATOM + "entry"):
            for effect in effects_in_entry(entry):
                changes.append({**effect.attrib, "details": [node.attrib for node in effect]})
    if feed["unique_entries"] != len(changes):
        raise ValueError("The number of official effects differs from the capture")
    return {"old_scope": original_scope, "corrected_scope": corrected_scope, "repeal_and_saving": saving,
            "transposition": transpose, "burden_of_proof": proof, "domestic_articles_4_to_10": relevant_provisions,
            "official_clml": official.used, "order_changes": changes, "order_changes_receipt": feed,
            "guidance_reading": "The captured GOV.UK wording omits products introduced on 9 December 2026.",
            "official_corrigendum": "Corrected by OJ L 2026/90364, published on 7 May 2026."}


def deforestation(work, used, captures):
    edited = ET.fromstring(named_capture(work, "02023R1115-20260918", used))
    addition = ET.fromstring(named_capture(work, "32026R2102", used))
    timing = source_terms(articles(edited, 1, 37, 38), (  # Articles 37 and 38 use distinct dates.
        ("produced before the date indicated in Article 38(1)",),
        ("repealed with effect from 30 December 2026", "produced before 29 June 2023",
         "placed on the market from 31 December 2029 shall comply with Article 3"),
        ("shall apply from 30 December 2026", "established as such by 31 December 2024",
         "shall apply from 30 June 2027"),
    ))
    require_words(words(addition), "Frozen cattle tongues", "30 December 2027", "Regulation (EU) 2023/1115")
    conf = visible_text(named_capture(work, "defra-deforestation", used))
    require_words(conf, "2023/1115", "30 December 2026", "30 June 2027")
    return {"consolidated_application": timing, "later_annex_instrument": articles(addition, 1, 2),
            "second_postponement_edition": captures["originals"]["32025R2650"]}


def clp(work, used):
    base = ET.fromstring(named_capture(work, "32024R2865", used))
    amends = ET.fromstring(named_capture(work, "32025R2439", used))
    latest = ET.fromstring(named_capture(work, "02024R2865-20251223", used))
    [original] = articles(base, 2)
    [amended] = articles(latest, 2)
    require_words(original, "points (13) and (14)", "Article 1, point (15)(c)", "shall apply from 1 January 2027")
    require_words(amended, "points (4) to (7)", "points (15)(a) and (b)", "shall apply from 1 July 2026",
                  "points (24)(b) and (d) and Annex IV shall apply from 1 January 2027",
                  "points (14), (15)(c), (26) and (27)", "shall apply from 1 January 2028")
    letter = visible_text(named_capture(work, "clp-brake-decision", used))
    require_words(letter, "35 Members of the Northern Ireland Assembly",
                  "I do not consider that the requirements of paragraph 14(1)(b)")
    return {"original_timing": original, "amended_timing": amended, "amending_instrument": articles(amends, 1, 2),
            "brake_reading": "The UK Minister declined the 35-member notification on 20 January 2025."}


def other_corrections(work):
    metadata = json.loads((work / "corrigenda-query.json").read_text(encoding="utf-8"))
    data = (work / "corrigenda.csv").read_bytes()
    if bytes_digest(data) != metadata["sha256"]:
        raise ValueError("Corrigenda query bytes changed")
    rows = list(csv.DictReader(data.decode("utf-8-sig").splitlines()))
    if len(rows) != metadata["rows"]:
        raise ValueError("Corrigenda rows differ from the query receipt")
    english = json.loads((work / "english-corrigenda.json").read_text(encoding="utf-8"))
    expected = {row["correction"] for row in rows if not row["language"] or row["language"].endswith("/ENG")}
    if set(english) != expected:
        raise ValueError("The English corrigenda selection does not match the Office query")
    for source, wording in english.values():
        root = ET.fromstring(verified_bytes(work, source))
        if wording and wording not in words(root):
            raise ValueError(f"Corrigendum wording changed at {source['url']}")
    return {"office_query": metadata, "office_rows": rows, "english": english}


def soho(work, used):
    original = ET.fromstring(named_capture(work, "32024R1938", used))
    revised = ET.fromstring(named_capture(work, "02024R1938-20240717", used))
    correction = ET.fromstring(named_capture(work, "32024R1938R(01)", used))
    source = words(correction)
    require_words(source, "before 7 August 2024", "before 7 August 2027",
                  "until 8 August 2028", "before 8 August 2029", "by 8 August 2032")
    clauses = (81, 82, 83, 84, 86, 87)
    before, after = articles(original, *clauses), articles(revised, *clauses)
    require_words(before[0], "before 7 August 2024")
    require_words(after[0], "before 7 August 2027", "deemed to be authorised")
    require_words(after[-1], "shall apply from 7 August 2027", "shall apply from 7 August 2028")
    return {"corrigendum": source, "original_transitions": before, "corrected_transitions": after}


def listed_additions(work, used, corrections):
    craft = ET.fromstring(named_capture(work, "32023R2411", used))
    pet = ET.fromstring(named_capture(work, "32023R2419", used))
    craft_decision = ET.fromstring(named_capture(work, "22025D1738", used))
    pet_decision = ET.fromstring(named_capture(work, "22024D2134", used))
    [craft_timing] = articles(craft, 73)
    pet_scope, pet_saving, pet_timing = articles(pet, 4, 5, 6)
    craft_addition, craft_start = articles(craft_decision, 1, 2)
    pet_addition, pet_start = articles(pet_decision, 1, 2)
    require_words(original_title(craft_decision), "of 29 April 2025")
    require_words(original_title(pet_decision), "of 16 May 2024")
    require_words(craft_addition, "with the exception of Articles 63 and 64", "under point 45")
    require_words(pet_addition, "under point 34")
    require_words(craft_start, "on the day following the day of its adoption")
    require_words(pet_start, "on the day following the day of its adoption")
    require_words(craft_timing, "It shall apply from 1 December 2025", "Article 35(1) Article 37(7)",
                  "shall apply from 16 November 2023")
    other_languages = {}
    for language, phrase in [
        ("fra", "l’article 35, paragraphe 1, l’article 37, paragraphe 7,"),
        ("spa", "el artículo 35, apartado 1, el artículo 37, apartado 7,"),
    ]:
        translated = ET.fromstring(named_capture(work, "32023R2411-" + language, used))
        [wording] = articles(translated, 73)
        other_languages[language] = require_words(wording, phrase)
    require_words(pet_timing, "Article 4(2) shall apply from 1 May 2024")
    require_words(pet_saving, "until stocks are exhausted")
    require_words(visible_text(named_capture(work, "ipo-nagi", used)), "This scheme now applies in NI")
    known_craft_corrections = [row for row in corrections["office_rows"] if row["base"] == "32023R2411"]
    if not known_craft_corrections or any(not row["language"] or row["language"].endswith("/ENG")
                                         for row in known_craft_corrections):
        raise ValueError("The craft geographical-indications English text requires a fresh review")
    return {"craft_operative_clauses": [craft_addition, craft_start, craft_timing],
            "craft_article_73_other_languages": other_languages,
            "pet_operative_clauses": [pet_addition, pet_start, pet_scope, pet_saving, pet_timing],
            "recorded_craft_corrections": known_craft_corrections}


def worked_checks(additions):
    cases = {
        "product-original-day-nine-gap":
            "euRegime ⟨2026, 12, 9, by decide +kernel⟩ .original = .unallocatedByLiteralText",
        "product-corrected-day-nine":
            "euRegime ⟨2026, 12, 9, by decide +kernel⟩ .corrected = .directive2024",
        "product-saved-on-day-eight":
            "euRegime ⟨2026, 12, 8, by decide +kernel⟩ .corrected = .saved1985Directive",
        "product-day-ten":
            "euRegime ⟨2026, 12, 10, by decide +kernel⟩ .corrected = .directive2024",
        "product-no-direct-invocation-against-private-firm":
            "directiveCanBeInvokedDirectlyAgainst .ruledOut .established .established = .ruledOut",
        "product-brand-owner-liability-role":
            "domesticLiableRole ⟨.ruledOut, .established, .ruledOut, .ruledOut, .unverified, .unverified, "
            ".unverified⟩ = .established",
        "product-defaulting-supplier-liability-role":
            "domesticLiableRole ⟨.ruledOut, .ruledOut, .ruledOut, .established, .established, .established, "
            ".established⟩ = .established",
        "product-property-at-threshold":
            "domesticDamageEligible (.property (some 27500) .ruledOut .established .established) = .ruledOut",
        "product-property-above-threshold":
            "domesticDamageEligible (.property (some 27501) .ruledOut .established .established) = .established",
        "product-excludes-damage-to-host-product":
            "domesticDamageEligible (.property (some 30000) .established .established .established) = .ruledOut",
        "product-development-risk-defence":
            "domesticDefence ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .established, "
            ".ruledOut⟩ = .established",
        "product-contributory-defect-causing-harm":
            "domesticLiability ⟨.established, .established, .established, .established, .ruledOut⟩ = .established",
        "product-contractual-exclusion":
            "contractCanLimitPartIILiability = .ruledOut",
        "product-safety-rule-presumption":
            "defectPresumption ⟨.ruledOut, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .established",
        "product-complexity-alone-insufficient":
            "defectPresumption ⟨.ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩ = .ruledOut",
        "product-typical-harm-causation-presumption":
            "causationPresumption ⟨.established, .established, .ruledOut, .unverified⟩ = .established",
        "clp-first-mandatory-stage":
            "readDate ⟨2026, 12, 11, by decide +kernel⟩ (clpArticle1Stage 15 (some 'b')) = .dateReached",
        "clp-second-mandatory-stage":
            "clpArticle1Stage 24 (some 'd') = some ⟨2027, 1, 1, by decide +kernel⟩",
        "clp-advertising-stage-postponed":
            "clpArticle1Stage 26 none = some ⟨2028, 1, 1, by decide +kernel⟩",
        "clp-amendment-15c-moved-from-second-to-third-stage":
            "clpArticle1Stage 15 (some 'c') = some ⟨2028, 1, 1, by decide +kernel⟩",
        "clp-unallocated-scope":
            "clpArticle1Stage 24 none = none",
        "clp-no-triggered-brake":
            "UKLaw.WindsorFramework.brakeDisapplication ⟨2026, 12, 11, by decide +kernel⟩ "
            ".includes .noUKNotice = .ruledOut",
        "soho-original-date-excluded-intervening-authorisation":
            "sohoDeemedAuthorisation ⟨2027, 8, 7, by decide +kernel⟩ "
            "⟨2026, 12, 11, by decide +kernel⟩ .established false = .ruledOut",
        "soho-corrected-date-includes-intervening-authorisation":
            "sohoDeemedAuthorisation ⟨2027, 8, 7, by decide +kernel⟩ "
            "⟨2026, 12, 11, by decide +kernel⟩ .established true = .established",
        "soho-deemed-authorisation-awaits-general-start":
            "sohoDeemedAuthorisation ⟨2026, 12, 11, by decide +kernel⟩ "
            "⟨2026, 12, 10, by decide +kernel⟩ .established true = .ruledOut",
        "craft-ni-ordinary-application-start":
            "operativeDate ⟨2025, 4, 30, by decide +kernel⟩ ⟨2025, 12, 1, by decide +kernel⟩ = "
            "⟨2025, 12, 1, by decide +kernel⟩",
        "craft-annex-excludes-article-63":
            "UKLaw.WindsorFramework.additionArticleScope [63, 64] 63 .established = .ruledOut",
        "craft-annex-excludes-article-64":
            "UKLaw.WindsorFramework.additionArticleScope [63, 64] 64 .established = .ruledOut",
        "craft-article-73-adjacent-citations":
            f'adjacentCitations {json.dumps(additions["craft_operative_clauses"][2], ensure_ascii=False)} '
            '"Article 35(1)" "Article 37(7)" = true',
        "organic-pet-food-ni-logo-requirement-date":
            "operativeDate ⟨2024, 5, 17, by decide +kernel⟩ ⟨2024, 5, 1, by decide +kernel⟩ = "
            "⟨2024, 5, 17, by decide +kernel⟩",
    }
    timber_legacy = "⟨.established, .established, .established, .ruledOut, .ruledOut⟩"
    timber_new = "⟨.established, .established, .ruledOut, .established, .ruledOut⟩"
    small = "⟨.established, .ruledOut, .ruledOut, .established, .ruledOut⟩"
    standard = "⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩"
    newly_added = "⟨.established, .ruledOut, .ruledOut, .ruledOut, .established⟩"
    for name, day, facts, result in [
        ("before-postponed-application", "2026-12-11", standard, "outsideReviewedRules"),
        ("general-application", "2026-12-30", standard, "forestRiskRules"),
        ("small-general-date", "2026-12-30", small, "outsideReviewedRules"),
        ("small-delayed-date", "2027-06-30", small, "forestRiskRules"),
        ("small-timber-no-delay", "2026-12-30", timber_new, "forestRiskRules"),
        ("produced-timber-still-saved", "2029-12-30", timber_legacy, "legacyTimberRegulation"),
        ("produced-timber-later-art3", "2029-12-31", timber_legacy, "deforestationArticle3Only"),
        ("new-annex-listing-at-general-start", "2026-12-30", newly_added, "outsideReviewedRules"),
        ("new-annex-listing-its-own-start", "2027-12-30", newly_added, "forestRiskRules"),
    ]:
        cases["deforestation-" + name] = f"deforestationRegime {lean_date(day)} {facts} = .{result}"
    return cases


def check_propositions(rows):
    proofs = []
    for row in rows:
        entry = row["entry"]
        proofs.append(f"fromPublication {lean_date(entry['publication'])} {entry['offset']} = {lean_date(entry['day'])}")
        dates = [entry["day"], *row["stated_general_application_dates"], *row["stated_transposition_deadlines"].values()]
        for day in dates:
            expected = "dateReached" if date.fromisoformat(day) <= AS_OF else "beforeDate"
            proofs.append(f"readDate {lean_date(AS_OF)} {optional_day(day)} = .{expected}")
    return list(dict.fromkeys(proofs))


def prove(rows, work, cases):
    preamble = ("import UKLaw.Legislation.WindsorApplication\nimport UKLaw.Legislation.ProductLiability\n"
                "open UKLaw UKLaw.WindsorApplication UKLaw.ProductLiability\n")
    groups = {"scrutiny-timing": check_propositions(rows), "reviewed-application": list(cases.values())}
    out = work / "proofs"
    out.mkdir(parents=True, exist_ok=True)
    receipts = {}
    for name, proofs in groups.items():
        data = (preamble + "\n".join(f"example : {prop} := by decide +kernel" for prop in proofs) + "\n").encode()
        file = out / (name + ".lean")
        file.write_bytes(data)
        subprocess.run(["lake", "env", "lean", str(file)], check=True)
        receipts[name] = {"checks": len(proofs), "sha256": bytes_digest(data)}
    return receipts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, default=WORK)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--replay", action="store_true")
    args = parser.parse_args()
    if args.replay:
        receipt = json.loads((args.output / "sources.json").read_text(encoding="utf-8"))
        raw = (args.output / "review-ledger.jsonl.gz").read_bytes()
        if bytes_digest(raw) != receipt["ledger"]["sha256"]:
            raise ValueError("The application ledger does not match the recorded fingerprint")
        rows = [json.loads(line) for line in gzip.decompress(raw).splitlines()]
        if prove(rows, args.work, receipt["worked_checks"]) != receipt["proofs"]:
            raise ValueError("Lean proof receipts differ on replay")
        print(f"Replayed proofs for {len(rows)} instruments")
        return
    indexes = json.loads((args.work / "indexes.json").read_text(encoding="utf-8"))
    captures = json.loads((args.work / "captures.json").read_text(encoding="utf-8"))
    rows = application_index(args.work, indexes, captures)
    used = {}
    corrections = other_corrections(args.work)
    worked = {"product_liability": product_liability(args.work, used),
              "deforestation": deforestation(args.work, used, captures),
              "clp": clp(args.work, used), "soho": soho(args.work, used),
              "listed_additions": listed_additions(args.work, used, corrections)}
    cases = worked_checks(worked["listed_additions"])
    proofs = prove(rows, args.work, cases)
    args.output.mkdir(parents=True, exist_ok=True)
    ledger = write_rows(args.output / "review-ledger.jsonl.gz", rows)
    coverage = {"as_of": AS_OF.isoformat(), "tracker_rows": len(indexes["rows"]["tracker"]),
                "committee_published_rows": len(indexes["rows"]["published"]),
                "numbered_acts": len(rows), "original_articles": sum(row["original_article_count"] for row in rows),
                "entry_reached": Counter("reached" if date.fromisoformat(row["entry"]["day"]) <= AS_OF else "pending"
                                         for row in rows),
                "annex_related_acts": sum(bool(row["office_annex_links"]) for row in rows),
                "recorded_assembly_publication": sum("publication" in row["assembly_recorded_dates"] for row in rows),
                "recorded_assembly_scrutiny_start": sum("scrutiny_start" in row["assembly_recorded_dates"]
                                                        for row in rows),
                "assembly_publication_disagreement": [row["celex"] for row in rows
                    if "publication" in row["assembly_recorded_dates"]
                    and row["assembly_recorded_dates"]["publication"] != row["entry"]["publication"]],
                "general_application_statements": sum(len(row["stated_general_application_dates"]) for row in rows),
                "transposition_statements": sum(len(row["stated_transposition_deadlines"]) for row in rows),
                "consolidation_captures": sum("sha256" in r["capture"] for r in captures["editions"].values()),
                "consolidation_missing": sum("error" in r["capture"] for r in captures["editions"].values()),
                "office_corrigenda": len({row["correction"] for row in corrections["office_rows"]}),
                "english_corrigenda_captures": len(corrections["english"]),
                "assembly_link_identity_conflicts": [
                    {"celex": key, **failure} for key, failures in captures["unavailable_detail_links"].items()
                    for failure in failures if failure.get("reason") == "detailIdentityMismatch"
                ],
                "lean_proofs": proofs}
    json_file(args.output / "sources.json", {"inventory_sources": indexes["sources"], "captures": captures,
                                           "case_captures": used, "case_evidence": worked, "corrigenda": corrections,
                                           "ledger": ledger,
                                           "worked_checks": cases, "proofs": proofs})
    json_file(args.output / "coverage.json", coverage)
    print(json.dumps(coverage, indent=2))


if __name__ == "__main__":
    main()
