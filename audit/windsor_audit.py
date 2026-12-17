"""Reproduce the five-annex inventory and the reviewed Windsor rule checks."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from datetime import date, timedelta
from hashlib import sha256
from itertools import batched
from pathlib import Path
from xml.etree import ElementTree as ET

from .bulk import json_file
from .clml import plain
from .eu_cellar import CDM, ENDPOINT
from .eu_financial_timing import published_start
from .financial_repeal_proofs import lean_date
from .instrument_dates import DAY, calendar_day
from .judgment_sources import VisibleHTML
from .reul_audit import AS_OF, RESULT, plate_text
from .sources import CACHE, OfficialSources
from .windsor_sources import (
    CONSOLIDATED_URL,
    STATE_AID_DECISIONS,
    SUPPORTING_ACTS,
    WORK,
    XHTML,
    annex_container,
    annex_rows,
    article_passages,
    edge_query,
    edge_rows,
    words,
)

OUTPUT = RESULT / "windsor-framework"
ROUTES = {1: "nondiminution", 2: "goods", 3: "goodsVatAndExcise", 4: "wholesaleElectricity",
          5: "tradeAffectingStateAid"}
RELATIONS = dict(zip(
    ("resource_legal_amends_resource_legal", "resource_legal_repeals_resource_legal",
     "resource_legal_implicitly_repeals_resource_legal", "resource_legal_corrects_resource_legal",
     "resource_legal_based_on_resource_legal"),
    (("amends", "amendment"), ("repeals", "replacementOrEnding"), ("implicitlyRepeals", "replacementOrEnding"),
     ("corrects", "correction"), ("basedOn", "possibleSupplementOrImplementation")), strict=True,
))
NOVEMBER_ADDITIONS = {"decision-3-2026": "32024R1689", "decision-4-2026": "32024R3015"}
MINISTER_STATEMENT = ("https://hansard.parliament.uk/commons/2026-11-04/debates/"
                      "422f1ab1-7827-4cf6-a118-4a3d13cfe1cf/WrittenStatements")


def require_words(wording, *pieces):
    for piece in pieces:
        if piece not in wording:
            raise ValueError(f"Missing reviewed wording {piece!r} in {wording[:220]!r}")
    return wording


def bytes_digest(data):
    return sha256(data).hexdigest()


class Evidence:
    def __init__(self, work):
        self.work = work
        self.catalogue = {}
        self.used = {}
        self.passages = {}
        for manifest in ("instruments.json", "supplemental-sources.json"):
            self.catalogue.update(json.loads((work / manifest).read_text(encoding="utf-8")))

    def read(self, name, suffix=".html"):
        data = (self.work / (name + suffix)).read_bytes()
        receipt = self.catalogue[name]
        if bytes_digest(data) != receipt["sha256"]:
            raise ValueError(f"Source bytes changed for {name}")
        self.used[name] = receipt
        return data

    def xhtml(self, name):
        return ET.fromstring(self.read(name))

    def page(self, name):
        parser = VisibleHTML()
        parser.feed(self.read(name).decode("utf-8"))
        parser.close()
        return plain("".join(parser.content))

    def pdf(self, name):
        self.read(name, ".pdf")
        data = subprocess.check_output(["pdftotext", "-layout", str(self.work / (name + ".pdf")), "-"],
                                       text=True, encoding="utf-8")
        return plain(data.replace("\u200b", ""))

    def passage(self, label, wordings):
        self.passages[label] = wordings
        return wordings


def articles(root, *numbers):
    return [words(next(node for node in root.iter() if node.get("id") == f"art_{number}")) for number in numbers]


def original_title(root):
    return " ".join(words(node) for node in root.iter(XHTML + "p") if node.get("class") == "oj-doc-ti")


def oj_date(root):
    [printed] = [words(node) for node in root.iter(XHTML + "p") if node.get("class") == "oj-hd-date"]
    day, month, year = map(int, printed.split("."))
    return date(year, month, day)


def printed_day(wording, prefix):
    match = re.search(prefix + rf"(?P<day>{DAY})\b", wording)
    if match is None:
        raise ValueError(f"Missing date after {prefix!r} in {wording[:220]!r}")
    return date.fromisoformat(calendar_day(match["day"]))


def scoped_domestic_rules(evidence):
    official = OfficialSources(CACHE / "official", offline=True)
    statute = (
        ("ukpga/2018/16/section/7A", AS_OF.isoformat(), "section-7A",
         ("without further enactment to be given legal effect", "recognised and available in domestic law")),
        ("ukpga/1998/47/schedule/6B", "2026-11-10", "schedule-6B-paragraph-18",
         ("by passing an applicability motion", "there are exceptional circumstances",
          "would not create a new regulatory border", "must make a statement to Parliament",
          "European Commission proposal of 27 February 2023")),
        ("ukpga/1998/47/schedule/6B", AS_OF.isoformat(), "schedule-6B-paragraph-16",
         ("If the Secretary of State decides not to accept a notification", "provide written reasons")),
        ("uksi/2026/1186", "made", "regulation-1",
         ("They come into force on the day after the day on which they are made",)),
        ("uksi/2026/1186", "made", "regulation-3",
         ("ten working days", "twelve working days")),
    )
    for item, version, selector, fragments in statute:
        capture = official.document(item, version)
        wording = require_words(plate_text(capture, selector), *fragments)
        evidence.passage(f"{capture.url}#{selector}", wording)
    return official.used


def framework_authority(evidence, consolidated):
    root = ET.parse(consolidated).getroot()
    protocol = article_passages(annex_container(consolidated))
    rules = {
        "2": ("no diminution of rights", "results from its withdrawal", "listed in Annex 1"),
        "5": ("Article 2(1) of Council Regulation (EC) No 1186/2009", "listed in Annex 2 to this Protocol"),
        "8": ("listed in Annex 3 to this Protocol concerning goods",),
        "9": ("governing wholesale electricity markets listed in Annex 4",),
        "10": ("in respect of measures which affect that trade", "determined maximum overall annual level"),
        "13": ("interpreted in conformity with the relevant case law", "as amended or replaced",
               "as from two weeks after the day on which the United Kingdom has notified",
               "within two months", "as from the third day after the day",
               "first indent of heading 1 and headings 7 to 47", "third subparagraph of Article 5(1)",
               "adopt a decision adding the newly adopted act"),
        "18": ("Articles 5 to 10", "4 years after the end of the transition period",
               "2 years after the end of the relevant period", "4 year period", "8-year period", "60 %", "40 %"),
    }
    for article, fragments in rules.items():
        evidence.passage(f"Windsor Framework Article {article}", require_words(" ".join(protocol[article]), *fragments))
    for article, fragment in [
        ("6(3)", "include references to the relevant Union acts supplementing or implementing those provisions"),
        ("166(2)", "They shall have the same legal effect as this Agreement"),
    ]:
        [reading] = [words(node) for node in root.iter() if node.get("class") == "norm"
                     and fragment in words(node)]
        evidence.passage(f"Withdrawal Agreement Article {article}", reading)
    footnotes = {child.get("id"): words(node) for node in root.iter(XHTML + "p") if node.get("class") == "footnote"
                 for child in node.iter(XHTML + "a") if child.get("id")}
    for ref, (celex, title, footnote) in STATE_AID_DECISIONS.items():
        require_words(footnotes[ref[1:]], footnote)
        front, adoption = title.rsplit(" of ", 1)
        original = original_title(evidence.xhtml(celex))
        require_words(original, front.upper(), f"of {adoption}")
        evidence.passage(f"{celex} identity", [footnotes[ref[1:]], original])


def additions(evidence, existing):
    statement = evidence.page("november-joint-statement")
    require_words(statement, "The co-chairs adopted three Joint Committee decisions relating to Social Security Coordination, "
                             "Artificial Intelligence and Forced Labour")
    evidence.passage("November Joint Committee decisions", [
        ("The two Annex 2 decisions were adopted. The social-security coordination decision amends Part I of Annex I "
        "to the Withdrawal Agreement."),
    ])
    ordinal = sum(row["annex"] == 2 and row["heading"] == "47" for row in existing)
    rows = []
    for name, celex in NOVEMBER_ADDITIONS.items():
        page = evidence.page(name)
        front, rest = page.split("HAS ADOPTED THIS DECISION: Article 1 ", 1)
        wording, rest = rest.split(" Article 2 ", 1)
        commencement = rest.split(" For the Joint Committee ", 1)[0]
        require_words(front, "of 10 November 2026", "Article 13(4)")
        require_words(commencement, "day following the date of its adoption", "Done at Brussels, 10 November 2026")
        require_words(wording, "shall be added to Annex 2 to the Windsor Framework under point 47")
        excluded = re.search(r"with the exception of Articles? ([\d, and]+) thereof", wording)
        if excluded is None:
            raise ValueError(f"Expected express exclusions in {name}")
        exceptions = [int(value) for value in re.findall(r"\d+", excluded[1])]
        adopted = printed_day(commencement, "Done at Brussels, ")
        ordinal += 1
        rows.append({"annex": 2, "heading": "47", "indent": ordinal, "wording": wording, "celex": celex,
                     "kind": "namedAct", "direct_scope_qualification": True, "entry_notes": [], "heading_notes": [],
                     "footnote_ids": [], "consolidation_authority": name,
                     "decision_adopted": adopted.isoformat(), "decision_entry": (adopted + timedelta(days=1)).isoformat(),
                     "excluded_articles": exceptions})
        evidence.passage(name, [wording, commencement])
        if celex == "32024R1689":
            require_words(front, "Articles 103 to 107 and Article 109", "are applicable pursuant to Article 13(3)")
            require_words(wording, "for their putting into service insofar as the free movement of products is concerned")
    return rows


def relation_reading(kind, adopted, issue_publication, act_publication, numbered_union_instrument):
    if issue_publication and act_publication and issue_publication != act_publication:
        return "inconsistentDates"
    publication = act_publication or issue_publication
    if adopted and publication and adopted > publication:
        return "inconsistentDates"
    if any(value and value > AS_OF for value in (adopted, publication)):
        return "beyondCutoff"
    if publication is None:
        return "publicationUnresolved"
    if kind == "resource_legal_based_on_resource_legal" and not numbered_union_instrument:
        return "otherLegalBasisWork"
    return RELATIONS[kind][1]


def office_links(work, identifiers):
    manifest = json.loads((work / "sources.json").read_text(encoding="utf-8"))
    if manifest["endpoint"] != ENDPOINT:
        raise ValueError("Unexpected Office endpoint")
    seen = set()
    ledger = []
    for receipt in manifest["requests"]:
        batch = receipt["identifiers"]
        if seen.intersection(batch) or bytes_digest(edge_query(batch).encode()) != receipt["query_sha256"]:
            raise ValueError("Unexpected or repeated Office query")
        seen.update(batch)
        data = gzip.decompress((work / f"{receipt['query_sha256']}.csv.gz").read_bytes())
        if bytes_digest(data) != receipt["sha256"] or len(data) != receipt["size"]:
            raise ValueError("Office relation source changed")
        rows = edge_rows(data, batch)
        if len(rows) != receipt["rows"]:
            raise ValueError("Office relation count differs from the receipt")
        for row in rows:
            kind = row["relation"].removeprefix(CDM)
            adopted, issue_publication, act_publication = (date.fromisoformat(row[key]) if row[key] else None
                                                          for key in ("adopted", "issuePublication", "actPublication"))
            numbered = bool(re.fullmatch(r"3[0-9]{4}[RDLF][0-9]{4,5}", row["successor"]))
            ledger.append({**row, "relation": kind, "query_sha256": receipt["query_sha256"],
                           "numbered_union_instrument": numbered,
                           "reading": relation_reading(kind, adopted, issue_publication, act_publication, numbered)})
    if seen != identifiers:
        raise ValueError(f"Annex and supporting act search differs from the query set: {seen ^ identifiers}")
    return manifest, ledger


def classify_listing(row):
    annex, kind = row["annex"], row["kind"]
    heading = int(row["heading"].partition(".")[0] or 0)
    qualification = row["direct_scope_qualification"] or bool(row["heading_notes"])
    reading = {
        "sourceClass": "requiresSourceSelection", "treatyProvision": "treatyRule", "guidanceOrNotice": "listedGuidance",
        "identityNeedsReview": "requiresIdentity",
        "namedAct": "qualifiedRoute" if qualification or annex != 2 else "followsAssignedRoute",
    }[kind]
    return {**row, "route": ROUTES[annex], "heading_number": heading, "has_scope_wording": qualification,
            "position_in_brake_scope": annex == 2 and ((heading, row["indent"]) == (1, 1) or 7 <= heading <= 47),
            "reading": reading}


def bool_term(value):
    return str(value).lower()


def optional_day(day):
    return f"(some {lean_date(day)})" if day else "none"


def route_term(change, scope, start, reading, brake=".ruledOut", on=AS_OF):
    return f"readRoute {lean_date(on)} ({change}) ({scope}) {optional_day(start)} ({brake}) = .{reading}"


def reviewed_cases(evidence, inventory, edges):
    rows = {row["celex"]: row for row in inventory if row["celex"]}
    supporting = ("32019R2124", "32019R1020", "32009R1186")
    roots = {item: evidence.xhtml(item) for item in (
        *supporting, "32026R2108", "32026R2152", "02024R1689-20260727", "32026R1744",
        "32024R3015", "32025R0014", "22026D1098", "32020R2190",
    )}
    expected_links = {("32013R0952", "32026R2108", "resource_legal_repeals_resource_legal"),
                      ("32026R2108", "32026R2152", "resource_legal_based_on_resource_legal"),
                      ("32017R0625", "32019R2124", "resource_legal_based_on_resource_legal"),
                      ("32019R2124", "32020R2190", "resource_legal_amends_resource_legal"),
                      ("32024R1689", "32026R1744", "resource_legal_amends_resource_legal")}
    if not expected_links <= {(edge["base"], edge["successor"], edge["relation"]) for edge in edges}:
        raise ValueError("The reviewed replacement or amendment links differ from the Office graph")

    ai, labour = rows["32024R1689"], rows["32024R3015"]
    if ai["excluded_articles"] != [102, 108, 110] or labour["excluded_articles"] != [36]:
        raise ValueError("The November decisions' excluded provisions need review")
    ai_earlier_amendment, ai_timing = articles(roots["02024R1689-20260727"], 103, 113)
    ai_amendment, = articles(roots["32026R1744"], 4)
    labour_prohibition, labour_timing = articles(roots["32024R3015"], 3, 39)
    require_words(ai_amendment, "third day following that of its publication")
    require_words(ai_earlier_amendment, "Amendment to Regulation (EU) No 167/2013")
    require_words(ai_timing, "Chapters I and II shall apply from 2 February 2025",
                  "shall apply from 2 December 2026", "2 December 2027 as regards AI systems classified as high-risk",
                  "2 August 2028 as regards AI systems classified as high-risk",
                  "Articles 102 to 110 shall apply from 27 July 2026")
    require_words(labour_prohibition, "products made with forced labour")
    require_words(labour_timing, "Articles 5(3), 7, 8, 9(2), 11, 33, 35 and 37(3) shall apply from 13 December 2024")
    evidence.passage("AI Act revised Articles 103 and 113 and Digital Omnibus Article 4",
                     [ai_earlier_amendment, ai_timing, ai_amendment])
    evidence.passage("Forced Labour Regulation Articles 3 and 39", [labour_prohibition, labour_timing])

    machine_amendment, machine_timing = articles(roots["32025R0014"], 51, 56)
    machine_adopted = printed_day(original_title(roots["22026D1098"]), "of ")
    machine_addition, machine_addition_force = articles(roots["22026D1098"], 1, 2)
    mechanism = " ".join(words(p) for p in roots["22026D1098"].iter(XHTML + "p"))
    require_words(mechanism, "Article 51 of Regulation (EU) 2025/14", "pursuant to Article 13(3)")
    require_words(machine_addition, "shall be added to Annex 2 to the Windsor Framework under point 14")
    require_words(machine_addition_force, "on the day following the date of its adoption")
    require_words(machine_amendment, "Regulation (EU) 2019/1020")
    require_words(machine_timing, "From 28 January 2025", "if a manufacturer so requests",
                  "This Regulation shall apply from 29 January 2028")
    evidence.passage("Non-road machinery Decision No 1/2026 and Regulation Articles 51 and 56",
                     [original_title(roots["22026D1098"]), machine_addition, machine_addition_force,
                      machine_amendment, machine_timing])

    customs_repeal, customs_transitions, customs_timing = articles(roots["32026R2108"], 284, 285, 287)
    require_words(customs_repeal, "Regulation (EU) No 952/2013 is repealed",
                  "shall continue to apply until repealed by delegated or implementing acts")
    require_words(customs_transitions, "From 1 July 2028", "Until 28 February 2031", "From 1 March 2031",
                  "From 1 March 2034")
    require_words(customs_timing, "Articles 35 to 39 and Article 51",
                  "Article 20(2) shall apply from 10 days after the entry into force of the delegated act")
    customs_entry = published_start(customs_timing, {"day": oj_date(roots["32026R2108"]).isoformat()})
    customs_general = printed_day(customs_timing, "This Regulation shall apply from ")
    customs_brake = evidence.pdf("customs-brake")
    require_words(customs_brake, "17 November 2026", "written notification from 34 Members",
                  "unable to accept the notification", "criteria at paragraph 11(b) are not met")
    customs_declaration = evidence.page("joint-declaration-customs")
    require_words(customs_declaration, "Article 5(1) of the Windsor Framework should be understood as also applying",
                  "Article 5(6) of the Windsor Framework should be understood as also applying")
    fee_amount, fee_timing = articles(roots["32026R2152"], 1, 2)
    require_words(original_title(roots["32026R2152"]), "supplementing Regulation (EU) 2026/2108")
    require_words(fee_amount, "Article 20(2) of Regulation (EU) 2026/2108", "EUR 2 per item")
    require_words(fee_timing, "enter into force on the day of its publication")
    fee_entry = oj_date(roots["32026R2152"])
    fee_start = printed_day(fee_timing, "It shall apply from ")
    evidence.passage("Customs Code Articles 284, 285 and 287",
                     [customs_repeal, customs_transitions, customs_timing, customs_entry])
    evidence.passage("Customs handling fee implementing dates and amount",
                     [fee_amount, fee_timing, {"publication": fee_entry.isoformat(), "application": fee_start.isoformat()}])
    evidence.passage("Secretary of State customs determination", [
        ("The minister declined the 34-member notification on 17 November 2026 and concluded that the persistent "
        "local-impact condition in paragraph 11(b) was unmet."),
    ])

    if (rows["32017R0625"]["annex"], rows["32017R0625"]["heading"]) != (2, "43"):
        raise ValueError("The official-controls Annex 2 source needs review")
    delegated = original_title(roots["32019R2124"])
    require_words(delegated, "supplementing Regulation (EU) 2017/625", "official controls of consignments")
    supplement_timing, = articles(roots["32019R2124"], 49)
    supplement_start = printed_day(supplement_timing, "It shall apply from ")
    amendment, control_timing = articles(roots["32020R2190"], 1, 2)
    require_words(amendment, "Delegated Regulation (EU) 2019/2124 is amended", "includes Northern Ireland")
    control_entry = published_start(control_timing, {"day": oj_date(roots["32020R2190"]).isoformat()})
    control_named_start = printed_day(control_timing, "It shall apply from ")
    evidence.passage("Official controls supplement and amendment",
                     [delegated, supplement_timing, amendment, control_timing, control_entry])

    votes = evidence.page("consent-vote")
    division = votes.split("10 December 2024 – Division 3 ", 1)[1]
    require_words(division, "Motion: Democratic Consent Resolution", "Ayes: 48 Noes: 36",
                  "Nationalist Votes 30 Nationalist Ayes 30", "Unionist Votes 36 Unionist Ayes 0",
                  "was carried by simple majority")
    consent = evidence.pdf("consent-notification")
    require_words(consent, "12 December 2024", "continued application of Articles 5-10",
                  "end of the continuation period in four years’ time, in 2028")
    evidence.passage("Article 18 consent", ["10 December 2024 – Division 3", "48 ayes, 36 noes",
                                           "30 of 30 voting nationalist and 0 of 36 voting unionist MLAs in favour",
                                           "UK notification of 12 December 2024"])

    def addition(row):
        return f".jointCommitteeAddition {lean_date(row['decision_entry'])}"

    ai_scope = "additionArticleScope [102, 108, 110]"
    labour_scope = "additionArticleScope [36]"
    replacement = ".amendedOrReplaced .established"
    machine_route = f".jointCommitteeAddition {lean_date(machine_adopted + timedelta(days=1))}"
    published_control = lean_date(control_entry["publication"]["day"])
    return [
        ("november-decisions-entry",
         f"({lean_date(ai['decision_adopted'])} : Std.Time.PlainDate).addDays 1 = {lean_date(ai['decision_entry'])}"),
        ("ai-prohibitions-before-addition",
         route_term(addition(ai), f"{ai_scope} 5 .established", "2025-02-02", "awaitingAddition",
                    on=date(2026, 11, 10))),
        ("ai-prohibitions-in-reviewed-product-scope",
         route_term(addition(ai), f"{ai_scope} 5 .established", "2025-02-02", "applicationDateReached")),
        ("ai-new-prohibitions", route_term(addition(ai), f"{ai_scope} 5 .established", "2026-12-02",
                                           "applicationDateReached")),
        ("ai-outside-product-scope",
         route_term(addition(ai), f"{ai_scope} 5 .ruledOut", "2025-02-02", "outsideReviewedScope")),
        ("ai-article-103-existing-amendment-route",
         route_term(replacement, ".established", "2026-07-27", "applicationDateReached",
                    on=date(2026, 11, 10))),
        ("ai-article-102-excluded",
         route_term(addition(ai), f"{ai_scope} 102 .established", "2026-07-27", "outsideReviewedScope")),
        ("ai-article-108-excluded",
         route_term(addition(ai), f"{ai_scope} 108 .established", "2026-07-27", "outsideReviewedScope")),
        ("ai-article-110-excluded",
         route_term(addition(ai), f"{ai_scope} 110 .established", "2026-07-27", "outsideReviewedScope")),
        ("ai-annex-iii-high-risk-phase",
         route_term(addition(ai), f"{ai_scope} 16 .established", "2027-12-02", "awaitingApplication")),
        ("ai-annex-i-high-risk-phase",
         route_term(addition(ai), f"{ai_scope} 16 .established", "2028-08-02", "awaitingApplication")),
        ("forced-labour-prohibition",
         route_term(addition(labour), f"{labour_scope} 3 .established",
                    printed_day(labour_timing, "It shall apply from "), "awaitingApplication")),
        ("forced-labour-earlier-commission-role",
         route_term(addition(labour), f"{labour_scope} 7 .established", "2024-12-13", "applicationDateReached")),
        ("forced-labour-whistleblowing-amendment",
         route_term(addition(labour), f"{labour_scope} 36 .established", "2027-12-14", "outsideReviewedScope")),
        ("november-ministerial-route",
         "ministerMayAgreeToAddition .unverified .unverified .established .established .unverified = .established"),
        ("machinery-early-approval-conditions-met",
         route_term(machine_route, ".established", "2025-01-28", "applicationDateReached")),
        ("machinery-ordinary-scope",
         route_term(machine_route, ".established", "2028-01-29", "awaitingApplication")),
        ("customs-entry", (f"({lean_date(customs_entry['publication']['day'])} : Std.Time.PlainDate)"
                          f".addDays {customs_entry['offset']} = "
                          f"{lean_date(customs_entry['day'])}")),
        ("customs-no-brake-after-rejected-request",
         f"brakeDisapplication {lean_date(AS_OF)} .includes .noUKNotice = .ruledOut"),
        ("customs-procedural-tests-without-local-impact",
         "brakeConditionsMet ⟨.unverified, .established, .established, .ruledOut, .unverified⟩ = .ruledOut"),
        ("customs-ordinary-phase", route_term(replacement, ".established", customs_general, "awaitingApplication")),
        ("customs-early-article-35", route_term(replacement, ".established", customs_entry["day"],
                                               "applicationDateReached")),
        ("customs-fee-cross-instrument-start-date",
         (f"({lean_date(fee_entry)} : Std.Time.PlainDate).addDays 10 = {lean_date(fee_start)}")),
        ("customs-article-20-fee-supplement",
         route_term(".supplementOrImplementation .established", ".established", fee_start, "applicationDateReached")),
        ("customs-article-5-fee-exemption", "customsHandlingFeeApplies .established .established = .ruledOut"),
        ("customs-article-5-risk-undetermined", "customsHandlingFeeApplies .established .unverified = .unverified"),
        ("stormont-brake-before-fourteen-day-boundary",
         (f"brakeDisapplication {lean_date('2026-12-10')} .includes "
         f"(.acceptedUKNotice {lean_date('2026-11-27')}) = .ruledOut")),
        ("stormont-brake-at-fourteen-day-boundary",
         (f"brakeDisapplication {lean_date('2026-12-11')} .includes "
         f"(.acceptedUKNotice {lean_date('2026-11-27')}) = .established")),
        ("stormont-brake-after-request-for-explanation",
         (f"brakeDisapplication {lean_date('2026-12-11')} .includes "
         f"(.acceptedAfterRequestedExplanation {lean_date('2026-12-08')}) = .established")),
        ("official-controls-section-3-timing",
         (f"(operationAtTransition (.daysAfterPublication {published_control} {control_entry['offset']}) "
         f".unverified (.separatelyDated (.onDay {lean_date(control_named_start)}))).finding = .ruledOut")),
        ("official-controls-relevant-delegated-rule",
         route_term(".supplementOrImplementation .established", ".established", supplement_start,
                    "applicationDateReached", on=date.fromisoformat(control_entry["day"]))),
        ("official-controls-amendment-under-framework-at-entry",
         route_term(replacement, ".established", control_entry["day"], "applicationDateReached",
                    on=date.fromisoformat(control_entry["day"]))),
        ("effect-under-section-7a-needs-own-evidence",
         "section7AEffect .applicationDateReached .unverified .established = .unverified"),
        ("retail-electricity-outside-the-wholesale-route",
         ("inAnnexScope .wholesaleElectricity ⟨.unverified, .unverified, .unverified, .ruledOut, "
          ".unverified, .unverified, .established⟩ = .ruledOut")),
        ("state-aid-requires-evidence-about-trade",
         ("inAnnexScope .tradeAffectingStateAid ⟨.unverified, .unverified, .unverified, .unverified, "
          ".unverified, .ruledOut, .established⟩ = .unverified")),
        ("relevant-eu-authority-on-referenced-eu-law",
         "requiresConformingInterpretation .established .established = .established"),
        ("new-act-requires-addition",
         route_term(".newActWithoutDecision", ".established", None, "awaitingAddition")),
        ("democratic-consent-division", "consentVote ⟨48, 36, 30, 30, 0, 36⟩ = .simpleConsent"),
        ("democratic-consent-next-boundary",
         (f"(nextConsentBoundary initialConsentBoundary (consentVote ⟨48, 36, 30, 30, 0, 36⟩)).day = "
         f"{lean_date('2028-12-31')}")),
    ]


def proof_source(inventory, edges, cases):
    listings = []
    for row in inventory:
        annex, heading, indent = row["annex"], row["heading_number"], row["indent"]
        scope, brake = map(bool_term, (row["has_scope_wording"], row["position_in_brake_scope"]))
        listings.append(f"annexRoute {annex} = .{row['route']} ∧ "
                        f"readListing {annex} .{row['kind']} {scope} = .{row['reading']} ∧ "
                        f"brakeCoversAnnexItem {annex} {heading} {indent} = {brake}")
    links = []
    for row in edges:
        role = RELATIONS[row["relation"]][0]
        dates = " ".join(optional_day(row[key]) for key in ("adopted", "issuePublication", "actPublication"))
        links.append(f"relationLead {lean_date(AS_OF)} .{role} {dates} "
                     f"{bool_term(row['numbered_union_instrument'])} = .{row['reading']}")
    return {
        "annex-checks": list(dict.fromkeys(listings)),
        "relation-checks": list(dict.fromkeys(links)),
        "case-checks": [f"-- {name}\nexample : {prop} := by decide +kernel" for name, prop in cases],
    }


def write_proofs(checks, path):
    preamble = ("import UKLaw.Legislation.WindsorFramework\n"
                "open UKLaw UKLaw.WindsorFramework UKLaw.EUTransitionTiming\n\n")
    path.mkdir(parents=True, exist_ok=True)
    receipts, files = {}, []
    for name, propositions in checks.items():
        checks_only = propositions if name == "case-checks" else [
            f"example : {prop} := by decide +kernel" for prop in propositions
        ]
        digest = sha256()
        for number, batch in enumerate(batched(checks_only, 512), 1):
            file = path / f"{name}-{number:03d}.lean"
            data = (preamble + "\n".join(batch) + "\n").encode()
            file.write_bytes(data)
            digest.update(data)
            files.append(file)
        receipts[name] = {"checks": len(propositions), "sha256": digest.hexdigest()}

    def run(file):
        subprocess.run(["lake", "env", "lean", str(file)], check=True)

    with ThreadPoolExecutor(max_workers=4) as executor:
        list(executor.map(run, files))
    return receipts


def write_rows(path, rows):
    data = "".join(json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n" for row in rows).encode()
    compressed = gzip.compress(data, mtime=0)
    path.write_bytes(compressed)
    return {"rows": len(rows), "sha256": bytes_digest(compressed)}


def replay(work, output):
    sources = json.loads((output / "sources.json").read_text(encoding="utf-8"))
    inputs = []
    for name in ("annex-ledger", "relations"):
        data = (output / (name + ".jsonl.gz")).read_bytes()
        receipt = sources["datasets"][name]
        if bytes_digest(data) != receipt["sha256"]:
            raise ValueError(f"{name} fingerprint differs from the receipt")
        rows = [json.loads(line) for line in gzip.decompress(data).splitlines()]
        if len(rows) != receipt["rows"]:
            raise ValueError(f"{name} row count differs from the receipt")
        inputs.append(rows)
    proofs = write_proofs(proof_source(*inputs, sources["cases"]), work / "proofs")
    if proofs != sources["proofs"]:
        raise ValueError("Replayed proof receipts differ from the captured run")
    print(json.dumps(proofs, indent=2))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, default=WORK)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--replay", action="store_true", help="recheck Lean from the saved evidence ledgers")
    args = parser.parse_args()
    if args.replay:
        replay(args.work, args.output)
        return
    evidence = Evidence(args.work)
    consolidated = args.work / "consolidated.html"
    original_rows, headings = annex_rows(annex_container(consolidated))
    framework_authority(evidence, consolidated)
    domestic = scoped_domestic_rules(evidence)
    november_rows = additions(evidence, original_rows)
    inventory = [classify_listing(row) for row in (*original_rows, *november_rows)]
    annex_ids = {row["celex"] for row in inventory if row["celex"]}
    office_sources, edges = office_links(args.work / "edges", annex_ids | SUPPORTING_ACTS)
    cases = reviewed_cases(evidence, inventory, edges)
    evidence.passage("November ministerial opinion", {
        "url": MINISTER_STATEMENT, "statement": "HCWS455", "day": "2026-11-04",
        "reading": "Paragraph 18(3) statement covering both additions. The minister gave the view required under "
                   "paragraph 18(2)(b) before the decisions were adopted.",
    })
    proofs = write_proofs(proof_source(inventory, edges, cases), args.work / "proofs")
    args.output.mkdir(parents=True, exist_ok=True)
    datasets = {
        "annex-ledger": write_rows(args.output / "annex-ledger.jsonl.gz", inventory),
        "relations": write_rows(args.output / "relations.jsonl.gz", edges),
    }
    json_file(args.output / "sources.json", {
        "consolidated": {"url": CONSOLIDATED_URL, "sha256": bytes_digest(consolidated.read_bytes())},
        "official_clml": domestic, "captures": evidence.used, "office_queries": office_sources,
        "headings": headings, "passages": evidence.passages, "cases": cases, "datasets": datasets, "proofs": proofs,
    })
    coverage = {"as_of": AS_OF.isoformat(), "printed_indents": len(original_rows),
                "committee_additions": len(november_rows), "annex_entries": len(inventory),
                "annex_counts": Counter(row["annex"] for row in inventory),
                "entry_kinds": Counter(row["kind"] for row in inventory),
                "direct_scope_qualifications": sum(row["direct_scope_qualification"] for row in inventory),
                "entries_with_scope_wording": sum(row["has_scope_wording"] for row in inventory),
                "brake_positions": sum(row["position_in_brake_scope"] for row in inventory),
                "distinct_annex_act_identifiers": len(annex_ids),
                "queried_act_identifiers": len(annex_ids | SUPPORTING_ACTS), "office_links": len(edges),
                "distinct_office_relationships": len({(row["base"], row["relation"], row["successor"]) for row in edges}),
                "identifiers_with_office_links": len({row["base"] for row in edges}),
                "office_link_relations": Counter(row["relation"] for row in edges),
                "office_link_readings": Counter(row["reading"] for row in edges),
                "reviewed_case_checks": [name for name, _ in cases], "lean_proofs": proofs}
    json_file(args.output / "coverage.json", coverage)
    print(json.dumps(coverage, indent=2))


if __name__ == "__main__":
    main()
