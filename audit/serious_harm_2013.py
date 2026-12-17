"""Reconcile Defamation Act 2013 s. 1 with the judgment in Lachaux [2019] UKSC 27."""

import argparse
import json
import re
import subprocess
from calendar import monthrange
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from unicodedata import normalize

from .bulk_inputs import digest
from .clml import plain
from .collect_effects import collect_feed
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources
from .uksc_catalogue import RESULT as CATALOGUE
from .uksc_catalogue import SOURCE as DOCKETS
from .uksc_catalogue import read_docket
from .uksc_judgments import RESULT as COURT
from .uksc_judgments import SOURCE as JUDGMENTS
from .uksc_judgments import Publication, html_units

ACT = "ukpga/2013/26"
ORDER = "uksi/2013/3027"
OUTPUT = Path("results/2026-12-11/primary-2013/serious-harm")
PRIMARY = OUTPUT.parent / "primary-sources.json"
MODULE = "UKLaw.Legislation.SeriousHarm2013"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
AUTHORITY = Path("UKLaw/Judgments/Authority.lean")
LACHAUX = "uksc-2017-0175"
MUEEN = "uksc-2022-0135"
PINS = {
    "dated": "9bec4ed636cb08fdcdf55983b309c250dd0e29eb94feb6db94080563bbe03bce",
    ORDER: "8e1475a583e3056e7b9e8b1f60b7b857f469eeb7dafeb17eb71befe3ae525fb6",
    ACT + "/feed": "7558d6f510ab56fcd2307e6de1082cf3514c6657b2a9d8aa62a906103b04822e",
    ORDER + "/feed": "e0eef73bf718f258df52b9d1635920996d89347fe0a2ea146520f7ff7a9f1c66",
    LACHAUX: "b549e3885e5d5057750afb5ce0c65bb6b8f0b1575b814f5f5b56ecbf3d8a94a4",
    MUEEN: "91cf5c46020aa4ecdfb61f003ef6ea085a9f786f8282f7c22db5605cfd57b325",
}
COMMON = {
    "section/1/1": (("A statement is not defamatory unless its publication has caused or is likely to cause "
                    "serious harm to the reputation of the claimant."),),
    "section/1/2": (("For the purposes of this section, harm to the reputation of a body that trades for profit "
                    "is not “serious harm” unless it has caused or is likely to cause the body serious financial loss."),),
    "section/16/4": (("Nothing in section 1 or 14 affects any cause of action accrued before the commencement "
                     "of the section in question."),),
    "section/17/6": (("Section 15, subsections (4) to (8) of section 16 and this section come into force "
                     "on the day on which this Act is passed."),),
}
ORIGINAL = {
    "section/17/2": ("Subject to subsection (3), this Act extends to England and Wales only.",),
    "section/17/3": ("The following provisions also extend to Scotland",),
    "section/17/3/a": ("section 6;",),
    "section/17/3/b": ("section 7(9);",),
    "section/17/3/c": ("section 15;",),
    "section/17/3/d": ("section 16(5) (in so far as it relates to sections 6 and 7(9));",),
    "section/17/3/e": ("this section.",),
    "section/17/4": ("Subject to subsections (5) and (6)", "the Secretary of State may by order made by statutory instrument appoint.",),
    "section/17/5": ("Sections 6 and 7(9)", "the Scottish Ministers may by order appoint.",),
}
DATED = {
    "section/17/2": ("This Act extends to England and Wales only.",),
    "section/17/4": ("Subject to subsection (6)", "the Secretary of State may by order made by statutory instrument appoint.",),
}


def section15(doc):
    # The dated text wraps the retained E+W words in Scotland-only repeal nodes.
    node, = doc.root.findall(f".//{LEG}P1[@id='section-15']/{LEG}P1para")
    require(all(n.get("Extent") == "S" and n.get("RetainText") == "true" for n in node.iter(LEG + "Repeal")),
            "Review the extent of the section 15 repeal")
    value = plain(" ".join(node.itertext())).replace("“ ", "“").replace(" ”", "”")
    require("“publish” and “publication”" in value and "for the purposes of the law of defamation generally" in value,
            "The publication definition changed")
    return value


def order_terms(doc):
    preamble, acts = enabling_sources(doc)
    require(acts == [ACT] and "Secretary of State" in preamble and "section 17(4)" in preamble,
            "Review the enabling authority")
    clauses = checked(doc, ORDER, {
        "article/1": ("the Defamation Act 2013 (Commencement) (England and Wales) Order 2013.",),
        "article/2": ("The Defamation Act 2013 comes into force on", "so far as it is not already in force."),
    })
    require(set(source_words(doc, ORDER)) == set(clauses), "Unexpected commencement qualifications")
    appointed, = printed_date(clauses["article/2"])
    made, = [node.get("Date") for node in doc.root.iter(META + "Made")]
    printed, = [day for node in doc.root.iter(LEG + "MadeDate") for day in printed_date(plain(" ".join(node.itertext())))]
    require(made == printed and made < appointed, "Making and appointment dates require review")
    return {"enabling_words": preamble, **clauses, "made": made, "appointed": appointed}


def feed(sources, item):
    captured = collect_feed(sources, f"/changes/affected/{item}/data.feed", 100, atom_and_effect_identity=True)
    require(captured["complete"] and [page["sha256"] for page in captured["pages"]] == [PINS[item + "/feed"]],
            f"Review the incoming changes to {item}")
    rows = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, captured)]
    require(len(rows) == captured["unique_entries"] and all(r["affected_act"] == item for r in rows),
            "Incoming change identifiers differ")
    return captured, rows


def corroborate(row, appointed, article):
    require((row["type"], row["affected_path"], row["affecting_path"]) ==
            ("coming into force", ACT + "/section/1", ORDER + "/article/2"), "Different commencement authority")
    stage, = row["stages"]
    attrs = row["attributes"]
    require(stage["day"] == appointed and stage["qualification"] == "whole" and not stage["prospective"]
            and attrs["Applied"] == "true" and attrs["AffectedExtent"] == attrs["AffectedEffectsExtent"] == "E+W"
            and attrs["Comments"] == article.removesuffix("."), "Conflicting section 1 timing or extent")


def legislation():
    sources = OfficialSources(CACHE / "official", offline=True)
    original = sources.document(ACT, "enacted")
    dated = sources.document(ACT, str(AS_OF))
    order = sources.document(ORDER, "made")
    require(reference(original) == json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"]
            and dated.digest == PINS["dated"] and order.digest == PINS[ORDER], "Legislation receipts changed")
    assent = read_assent(original)
    require(assent["printed_dates"] == (assent["day"],), "Missing printed Royal Assent")
    same = checked(original, ACT, COMMON) | {"section/15": section15(original)}
    require(same == (checked(dated, ACT, COMMON) | {"section/15": section15(dated)}), "Reviewed clauses changed")
    for doc in (original, dated):
        require([node.get("id") for node in doc.root.find(f".//{LEG}P1[@id='section-1']").iter(LEG + "P2")] ==
                ["section-1-1", "section-1-2"], "Section 1 structure changed")
    appointment = order_terms(order)
    require(assent["day"] < appointment["made"] < appointment["appointed"] <= str(AS_OF), "Invalid chronology")
    act_feed, rows = feed(sources, ACT)
    order_feed, order_rows = feed(sources, ORDER)
    require(len(rows) == 32 and not order_rows, "Changes to the Act or commencement order require review")
    section1, = [r for r in rows if re.match(r"s\. 1(?:\D|$)", r["affected_label"])]
    corroborate(section1, appointment["appointed"], appointment["article/2"])
    start = dated.root.find(f".//{LEG}P1[@id='section-1']/{LEG}Pnumber/{LEG}CommentaryRef")
    require(start.get("Ref") == section1["id"], "The dated section points to a different commencement")
    annotation, = [plain(" ".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary")
                   if n.get("id") == section1["id"] and n.get("Type") == "I"]
    require("S. 1 in force at 1.1.2014" in annotation and "S.I. 2013/3027" in annotation and "art. 2" in annotation,
            "Section 1 commencement annotation differs")
    scottish = [r for r in rows if r["affecting_act"] == "asp/2021/10"]
    require(len(scottish) == 8 and all(r["stages"][0]["prospective"] for r in scottish),
            "Recheck the Scottish change records against the dated edition")
    scottish_notes = [plain(" ".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary")
                      if n.get("Type") == "F" and "(S.) (8.8.2022)" in plain(" ".join(n.itertext()))]
    require(len(scottish_notes) == 8, "Unexpected Scottish amendments in the dated edition")
    return {"assent": assent["day"], "same_ew_terms": same, "original_extent_and_power": checked(original, ACT, ORIGINAL),
            "dated_extent_and_power": checked(dated, ACT, DATED), "order": appointment, "commencement_note": annotation,
            "incoming_feeds": {ACT: act_feed, ORDER: order_feed}, "section1_effect": section1,
            "scotland_only_notes": scottish_notes, "official_hashes": sources.used}


def court_publication(key, citation, fmt):
    catalogue = json.loads((CATALOGUE / "catalogue.json").read_bytes())
    indexed, = (r for r in catalogue["dockets"] if r["key"] == key)
    docket = read_docket(DOCKETS, "/cases/" + key, set(catalogue["sitemap"]["judgment_paths"]))
    require(docket == indexed and docket["neutral_citations"] == [citation] and docket["case_status"] == "Judgment given",
            f"Different Supreme Court docket for {key}")
    if fmt == "pdf":
        url, = [r["url"] for r in docket["judgment_links"] if r["label"] == "judgment-pdf"]
    else:
        url = docket["court_judgment_page"]
    row, = (r for r in map(json.loads, (COURT / "publications.jsonl").read_text().splitlines()) if r["url"] == url)
    raw = Publication(url, fmt, (key,)).path(JUDGMENTS).read_bytes()
    require(row["format"] == fmt and row["dockets"] == [key] and row["matching_uksc"] == [citation]
            and row["sha256"] == sha256(raw).hexdigest() == PINS[key], "Supreme Court publication mismatch")
    day, = printed_date(docket["judgment_dates"][0])
    return {"citation": citation, "day": day, "title": docket["title"], "docket": docket["url"],
            "docket_sha256": docket["sha256"], "judgment": url, "sha256": row["sha256"]}, raw


def clean(text):
    return " ".join(normalize("NFKC", text).replace("\u00ad", "").split())


def paragraphs(pages):
    """Preserve paragraph identity across PDF page breaks, checking printed page numbers."""
    require(len(pages) == 13, "Unexpected number of PDF pages")
    current = 0
    bodies = {}
    locations = {}
    for page, page_text in enumerate(pages[2:], 3):
        footer = re.search(r"\n\s*Page (\d+)\s*$", page_text)
        require(footer and int(footer[1]) == page - 1, f"Unexpected footer at PDF page {page}")
        for line in page_text[:footer.start()].splitlines():
            if match := re.match(r"^(\d+)\.\s+(.+)$", line):
                current += 1
                require(int(match[1]) == current, f"Unexpected paragraph number at PDF page {page}")
                bodies[current], locations[current] = [], []
                line = match[2]
            if current and line.strip() and line.strip() not in {
                "The common law background", "Section 1 of the Defamation Act 2013", "Application to this case", "Disposal",
            }:
                bodies[current].append(line.strip())
                if page not in locations[current]:
                    locations[current].append(page)
    require(current == 26, "Missing judgment paragraphs")
    return {n: clean(" ".join(lines)) for n, lines in bodies.items()}, locations


# These anchors must occur within their numbered paragraph. A match elsewhere
# on the same page or in the press summary cannot satisfy the check.
ANCHORS = {
    2: ("Mr Lachaux", "British newspapers published articles", "two libel actions", "Independent", "Evening Standard"),
    3: ("trial of the issue", "section 1(1) of the Act of 2013"),
    10: ("Section 1 is in the following terms",),
    11: ("substantially accepted the defendant publishers’ case on the law", "did cause serious harm to Mr Lachaux",
         "upheld the judge’s finding of serious harm"),
    12: ("actual facts about its impact", "not just to the meaning of the words"),
    13: ("no presumption that it is “serious”",),
    14: ("historic harm", "actually occurred", "probable future harm", "functional equivalents"),
    15: ("a body trading for profit", "financial loss is the measure of the harm", "not the same as special damage"),
    16: ("small number of people", "none of whom believe it", "part of the test"),
    18: ("accruing on publication where it is actionable per se", "communication to a reader or hearer other than the claimant",
         "Their relevance is purely evidential"),
    19: ("not concerned with special damage", "serious financial loss"),
    20: ("The Court of Appeal’s analysis", "internally contradictory", "Warby J’s analysis of the law was coherent and correct"),
    21: ("must demonstrate as a fact", "Warby J held that it was", "inferences of fact", "must necessarily fail for want of such evidence"),
    22: ("errors of principle", "Warby J must have rejected all of these submissions", "So do I."),
    23: ("nothing to do with the threshold of seriousness",),
    24: ("earlier publications of the same matter as legally irrelevant", "entitled to apply it"),
    25: ("those who had never heard of him at the time", "harmed at the time of publication"),
    26: ("state the law differently", "dismiss these appeals on the facts"),
}
CONSIDERATIONS = {
    "scaleOfPublication": "(i) the scale of the publications",
    "knownReaderReached": "(ii) the fact that the statements complained of had come to the attention of at least one "
                          "identifiable person in the United Kingdom who knew Mr Lachaux",
    "probableReachToOthers": "(iii) that they were likely to have come to the attention of others who either knew him "
                             "or would come to know him in future",
    "gravityOfWords": "(iv) the gravity of the statements themselves",
}


def check_paragraph(text, number, phrases):
    require(all(word in text for word in phrases), f"Review the judgment at paragraph {number}")


def check_quotation(quotation, clauses):
    def wording(text):
        return re.sub("[‘’“”]", "", text)
    for n in (1, 2):
        require(f"({n}) " + wording(clauses[f"section/1/{n}"]) in wording(quotation),
                f"Paragraph 10 does not reproduce section 1({n})")


def case_facts(text):
    check_paragraph(text[21], 21, CONSIDERATIONS.values())
    months = re.search(r"In (January) and (February) (\d{4}), a number of British newspapers", text[2])
    require(months, "Different libel publication interval")
    year = int(months[3])
    return {"earliest": str(date(year, 1, 1)), "latest": str(date(year, 2, monthrange(year, 2)[1])),
            "basis_paragraph": 21, "considerations": list(CONSIDERATIONS),
            "findings": {"thirdParty": {"paragraph": 21, "finding": "established"},
                         "judgeFoundHistoricSeriousHarm": {"paragraph": 11, "finding": "established"},
                         "courtOfAppealUpheldFinding": {"paragraph": 11, "finding": "established"},
                         "supremeCourtEndorsedCourtOfAppealAnalysis": {"paragraph": 20, "finding": "ruledOut"},
                         "supremeCourtAcceptedInference": {"paragraph": 21, "finding": "established"},
                         "challengesRejected": {"paragraph": 22, "finding": "established"}},
            "disposal": "appeals dismissed on the facts", "disposal_paragraph": 26}


def lachaux(clauses):
    receipt, raw = court_publication(LACHAUX, "[2019] UKSC 27", "pdf")
    process = subprocess.run(["pdftotext", "-layout", "-enc", "UTF-8", "-", "-"], input=raw,
                             capture_output=True, check=True, timeout=30)
    pages = process.stdout.decode().rstrip().split("\f")
    cover = clean(pages[0])
    day, = printed_date(re.search(r"JUDGMENT GIVEN ON (\d+ \w+ \d{4})", cover)[1])
    require(receipt["citation"] in cover and receipt["title"] in cover and receipt["day"] == day
            and "[2017] EWCA Civ 1334" in cover and "LORD SUMPTION: (with whom Lord Kerr, Lord Wilson, "
            "Lord Hodge and Lord Briggs agree)" in clean(pages[2]), "Check the court, panel, route and date")
    text, locations = paragraphs(pages)
    for n, phrases in ANCHORS.items():
        check_paragraph(text[n], n, phrases)
    check_quotation(text[10], clauses)
    pins = {str(n): {"pdf_pages": locations[n], "printed_pages": [p - 1 for p in locations[n]],
                     "normalized_sha256": sha256(text[n].encode()).hexdigest()} for n in ANCHORS}
    return {**receipt, "judgment_by": "Lord Sumption", "unanimous": True, "appeal_from": "[2017] EWCA Civ 1334",
            "paragraphs": pins, "case": case_facts(text)}


def later_discussion():
    receipt, raw = court_publication(MUEEN, "[2024] UKSC 21", "html")
    header, blocks = html_units(raw)
    require(header == receipt["citation"], "Later judgment header changed")
    pins = {}
    for n, phrases in {
        78: ("Lachaux", "[2019] UKSC 27"),
        79: ("section 1 of the 2013 Act", "actual facts about the impact of the publication", "(para 12)"),
        80: ("Jameel, rather than the 2013 Act", "abuse of process"),
        95: ("continuing validity of the Dingle rule", "Lachaux, para 24"),
    }.items():
        block, = [text for text in blocks if text.startswith(f"{n}. ")]
        check_paragraph(block, n, phrases)
        pins[str(n)] = sha256(block.encode()).hexdigest()
    return {**receipt, "paragraphs_sha256": pins,
            "scope": "Later discussion of the impact and Dingle principles. The issue here was abuse of process."}


def evidence():
    statute = legislation()
    judgment = lachaux(statute["same_ew_terms"])
    later = later_discussion()
    require(statute["order"]["appointed"] <= judgment["case"]["earliest"] <= judgment["case"]["latest"]
            < judgment["day"] < later["day"] <= str(AS_OF), "Check the timeline")
    return {"as_of": str(AS_OF), "legislation": statute, "lachaux": judgment, "later_discussion": later,
            "model_sha256": digest(MODEL), "authority_sha256": digest(AUTHORITY),
            "scope": "Section 1 threshold and the appellate record. No determination of liability or complete citator review."}


def proof_source(result):
    law, judgment = result["legislation"], result["lachaux"]
    case = judgment["case"]
    factors = ", ".join("." + name for name in case["considerations"])
    findings = "\n".join(f"  {field} := .{row['finding']} -- para {row['paragraph']}"
                         for field, row in case["findings"].items())
    return f"""import {MODULE}

open Std.Time UKLaw UKLaw.Judgments {MODULE}

example : royalAssent = {day_term(law["assent"])} ∧
    commencement = {day_term(law["order"]["appointed"])} ∧
    handedDown = {day_term(judgment["day"])} ∧
    edition = {day_term(result["as_of"])} := by decide +kernel

private def prior := commencement.addDays (-1)
private def exact (day : PlainDate) : Option Accrual := some ⟨day, day⟩

example : scope (some .england) (exact prior) = .savedEarlierCause ∧
    scope (some .england) (exact commencement) = .inScope ∧
    scope (some .wales) (exact edition) = .inScope ∧
    scope (some .wales) (some ⟨prior, commencement⟩) = .needsAccrual ∧
    scope (some .england) (some ⟨edition, prior⟩) = .needsAccrual ∧
    scope (some .wales) (exact (edition.addDays 1)) = .beyondEdition := by decide +kernel

example : scope (some .scotland) (exact edition) = .outsideExtent ∧
    scope (some .northernIreland) (exact edition) = .outsideExtent ∧
    scope none (exact edition) = .needsTerritory ∧
    scope (some .england) none = .needsAccrual := by decide +kernel

-- Paragraphs 2, 11, 18 and 21–26. These reviewed findings are case inputs.
private def reviewed : AppealRecord := {{
  accrual := ⟨{day_term(case['earliest'])}, {day_term(case['latest'])}⟩
  material := [{factors}]
{findings}
}}

example : reviewed = lachaux ∧ reviewed.issue = (.inScope, some .established) ∧
    reviewed.supportsDismissal = true ∧
    ({{ reviewed with material := [.gravityOfWords] }} : AppealRecord).supportsDismissal = false ∧
    ({{ reviewed with supremeCourtAcceptedInference := .unverified }} : AppealRecord).supportsDismissal = false ∧
    ({{ reviewed with challengesRejected := .unverified }} : AppealRecord).supportsDismissal = false := by
  decide +kernel

private def ordinary : Claimant := .ordinary .established .unverified
private def observed : Record := ⟨.established, [.otherImpactFacts], ordinary⟩

example : assess (some .wales) (exact prior) observed = (.savedEarlierCause, none) ∧
    assess (some .scotland) (exact commencement) observed = (.outsideExtent, none) ∧
    assess (some .england) (exact commencement) observed = (.inScope, some .established) ∧
    threshold {{ observed with communicatedToThirdParty := .unverified }} = .unverified ∧
    threshold {{ observed with findings := .unclassified }} = .unverified := by decide +kernel

example : threshold ⟨.established, [.gravityOfWords, .reportingAnotherAllegation,
      .earlierSameMatterHarmByOthers, .specialDamageAlone], ordinary⟩ = .unverified ∧
    threshold ⟨.established, [.scaleOfPublication], .ordinary .unverified .unverified⟩ = .unverified ∧
    threshold ⟨.established, [.evidenceFromReaders], .ordinary .ruledOut .ruledOut⟩ = .ruledOut ∧
    threshold ⟨.established, [.probableReachToOthers], .ordinary .ruledOut .established⟩ = .established := by
  decide +kernel

private def financial (past future : Loss) : Finding :=
  threshold {{ observed with findings := .bodyTradingForProfit past future }}

private def linked : Loss := ⟨.established, .established⟩
private def unrelated : Loss := ⟨.established, .ruledOut⟩
private def minor : Loss := ⟨.ruledOut, .established⟩
private def unknown : Loss := ⟨.unverified, .unverified⟩

example : financial linked unknown = .established ∧ financial minor linked = .established ∧
    financial unrelated minor = .ruledOut ∧ financial unrelated unknown = .unverified ∧
    financial ⟨.established, .unverified⟩ minor = .unverified := by decide +kernel

-- Conditional authority in another case. No absence of displacement is inferred.
private def later : Context := {{
  decidingCourt := .ewHighCourtSingleJudge, onDay := edition,
  relevance := .established, displacedOnPoint := .unverified
}}

example : authorityAt impactHolding later = .needsEvidence .treatmentOnPoint ∧
    authorityAt impactHolding {{ later with onDay := commencement }} = .notYetGiven ∧
    authorityAt impactHolding {{ later with onDay := handedDown }} = .needsEvidence .earlierOnSameDay ∧
    authorityAt impactHolding {{ later with displacedOnPoint := .ruledOut }} = .binding ∧
    authorityAt impactHolding {{ later with displacedOnPoint := .established }} = .displaced ∧
    authorityAt disposal {{ later with displacedOnPoint := .ruledOut }} = .nonPrecedential := by decide +kernel
"""


def check_replay(expected, candidate):
    require(candidate.joinpath("sources.json").read_bytes() == expected.read_bytes(), "The evidence bytes differ")
    require(candidate.joinpath("Checked.lean").read_bytes() == expected.with_name("Checked.lean").read_bytes(),
            "The Lean replay bytes differ")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, help="Require byte identity with this sources.json and its Checked.lean")
    args = parser.parse_args()
    result = evidence()
    work = CACHE / "serious-harm-2013"
    work.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=work) as directory:
        candidate = Path(directory)
        proof = candidate / "Checked.lean"
        proof.write_text(proof_source(result), encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"] = digest(proof)
        manifest_write(candidate / "sources.json", result)
        if args.expect:
            check_replay(args.expect, candidate)
        args.output.mkdir(parents=True, exist_ok=True)
        for file in ("Checked.lean", "sources.json"):
            (candidate / file).replace(args.output / file)
    print(f"Checked section 1 at {AS_OF}, {len(ANCHORS)} Lachaux paragraphs and four later Supreme Court references.")


if __name__ == "__main__":
    main()
