"""Check every other-Act appointment recorded for FA 2009, including retrospective and limited scopes."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from datetime import date, datetime, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .local_act_prints import download_pdf
from .numbering_2010 import normalized
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ROOT = Path("results/2026-12-11/primary-2009")
OUTPUT = ROOT / "tax-appointments"
REVIEW = OUTPUT / "sources.json"
COVERAGE, LEDGER = ROOT / "effects/coverage.json", ROOT / "effects/changes.jsonl.gz"
MODULE = "UKLaw.Legislation.FinanceAppointments2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACTS = ("ukpga/2009/10", "ukpga/2013/29", "ukpga/2016/24", "ukpga/2019/1", "ukpga/2020/14", "ukpga/2022/3")
TAX, Y13, Y16, Y19, Y20, Y22 = ACTS
IA = "ukpga/1978/30/section/4"
SUN, FIRST, APP = "uksi/2022/1321", "uksi/2010/1878", "uksi/2017/355"
DAY, UK = str(AS_OF), "E+W+S+N.I."
LEDGER_SHA = "4ce2d804343b4e6f8912b9f204f80ac86885c47a1f9d75450c35125f4fe3bd3b"
DOCS = {
    (TAX, "enacted"): "711ccc5face5757a8030b6aea0345f1babf5df7e622f17d018cf53b8f00a74e5",
    (TAX, DAY): "a49217bf86196c6550fc855ae94d61259599d8770e429576b63c5f04de1613b1",
    (Y13, "enacted"): "037d6067cd4609ffc24f5754ed48e02d9dae2b7afd4238b8ec15736c18c64b29",
    (Y13, DAY): "27ef00f2a50d0d3fea2039ba150475e6b72bb17b06f93882a0147dd943e6de34",
    (Y16, "enacted"): "4178ea28d4c629f3333344b5090ddd1f59d817afa1c5de173584ce0f065dd23f",
    (Y16, DAY): "217da919fc813065551b67aaf9b68a372f153e9ecd728137f88fbf81041b7e84",
    (Y19, "enacted"): "23e1dfafa53165df3bcdabf26bbccc896af8bd43c8be5cfd336ce3f67029336e",
    (Y19, DAY): "04a5896395d026620e3834b597df961b5505cafa02b373f68ed89c788959769d",
    (Y20, "enacted"): "9c2fa19c871e3bd2d8960a3a0e3c7503fea52917992f61d9fdb0176d3c0e0a39",
    (Y20, DAY): "659ef803266484cd423d5552b388461846d81d99066b57f4fd2e9ac079f76ad3",
    (Y22, "enacted"): "0618658b268837a8fffea74e76ca6280e10548bc345d40a218ac7217764f6886",
    (Y22, DAY): "a00d943578289096115e365633afef03f64c4350a066e1500f99f9435c9ccdd3",
    (IA, "2013-07-17"): "33c9bd08ccc9653f62f26b7cab8841fe5142e1d9a9dc29e2bb94840e39221b16",
    (IA, "2016-09-15"): "d097ceda525688b5d1c6105c65986130b0095081eb8785bfe47f10990ecb3dbf",
    (IA, "2019-02-12"): "37fc3281e3bfdc91ec5f2d4f6866871de5c9a0267cd23316e9777be12ac10545",
    (IA, "2020-07-22"): "ca6c21b17098bf5e9c276e166fc2626fb1ee53e81789d04457c2e0608a5aa99e",
    (IA, "2022-02-24"): "22b91a94d820d081d7e0ada68245203d25ef58cfd1ec5ff386f4600f1f84ff4c",
    (SUN, "made"): "c4ee04981d7eab3232f8a7c3bd9cabab7871fdafedd235a59463b4d9104ad0f9",
    (FIRST, "made"): "0485c30998f7fddf579ec6db4e50ccfc9f299d69a79b28e7a5b4c26faceddead",
    (APP, "made"): "f67d3abf8fc72470d8dfa49ee3323043fa0aa57d46e229148b6a144ffd82cea6",
}
FEEDS = {
    TAX: (1102, "e2d668f3f4c2b99529b92ff65b304fb64d052fe9e98d5bac78ea5219c0b62321"),
    Y13: (358, "d52b50d00f1fd357e3ba9d5dc57ecebae881d6e4140c9d26edb1f17368a1f707"),
    Y16: (210, "3539309fe38e17da1a8fa225f8e934236b66a0ca1a287b336a57daedd77d23f4"),
    Y19: (137, "f17d27893aa5ce106e5e9580df2dea23586aa7f1129ad65fe89589741576235f"),
    Y20: (60, "3541228e139ca66bd4036595b2fe3438a1c6f00d31840b2c1e0c8cdcf00f79ab"),
    Y22: (108, "5c86a082c647cdf2e09c5d0ab487440abf440ed73ceae5c597f81839aa5ece35"),
    SUN: (0, "58c31dd0ffb1760e3ae680bfa97c52d348f36838223c44118de438a03888e073"),
    FIRST: (0, "d1da79971605f5e6910a908dc72db8958abde06abeeee58386362d465bfe6147"),
    APP: (0, "3d81dfdece4bd01c21c0a418e9b2580db07a84b288aeecb317fd5c1317b64b59"),
}

ROUTES = {
    # Clause, authority, effective day, tax purpose and set of published targets.
    "atedReturns": (Y13, "schedule/34/paragraph/7/2", "Sch. 34 para. 7(2)", "2013-07-17", "ated", 55),
    "atedPayments": (Y13, "schedule/34/paragraph/12", "Sch. 34 para. 12", "2013-07-17", "ated", 56),
    "apprenticeship": (Y16, "section/113/18", "s. 113(18)", "2016-09-15", "levy", 56),
    "penaltyInterest": (Y19, "section/88/6", "s. 88(6)", "2014-05-06", "specifiedPenalties", 101),
    "landReturns": (Y19, "schedule/2/paragraph/29/3", "Sch. 2 para. 29(3)", "2019-02-12", "scheduleTwoReturns", 55),
    "landPayments": (Y19, "schedule/2/paragraph/30/5", "Sch. 2 para. 30(5)", "2019-02-12", "scheduleTwoReturns", 56),
    "landInterest": (Y19, "schedule/2/paragraph/31", "Sch. 2 para. 31", "2019-04-06", "scheduleTwoAmounts", 103),
    "intermediary": (Y20, "schedule/1/paragraph/29", "Sch. 1 para. 29", "2021-04-06", "recovery688AA", 103),
    "protection": (Y22, "schedule/10/paragraph/29", "Sch. 10 para. 29", "2021-04-06", "businessProtection", 103),
}
PRINTS = {
    TAX: ("section/103/3/e", "is or is not to be take place", 60, 52,
          "b0524fabbc7d069143fcac8ef47d18626e3b3854949716b04a14e111942fab38"),
    Y22: ("schedule/10/paragraph/37", "capitals gains tax", 183, 173,
          "06d4af0ed3bb97217a0626c46ef71946028772409f4d787227ec2060a81b0f66"),
}


def hashed(value):
    return sha256(value.encode()).hexdigest()


def node(doc, address):
    uid = address.replace("/", "-")
    result, = doc.root.findall(f".//*[@id='{uid}']")
    return result


def text(doc, address, *expected):
    value = normalized(node(doc, address))
    require(all(p in value for p in expected), f"Review {address} in {doc.url}")
    return value


def inherited_extent(doc, address):
    parent = {el: p for p in doc.root.iter() for el in p}
    e = node(doc, address)
    nearest = None
    while e is not None:
        require(not e.get("RestrictEndDate") and e.get("Status") not in {"Repealed", "Dead", "Prospective"},
                f"Check status {address}")
        nearest = nearest or e.get("RestrictExtent")
        e = parent.get(e)
    require(nearest == UK, f"Unexpected extent at {address}")
    return nearest


def read_sources(sources):
    docs, pins = {}, []
    for (item, version), pin in DOCS.items():
        doc = sources.document(item, version)
        require(doc.digest == pin, f"Check XML for {item}/{version}")
        docs[item, version] = doc
        pins.append({"item": item, "version": version, "url": doc.url, "sha256": pin})
    acts = {}
    for item, abbrev in zip(ACTS[1:], [235, 190, 96, 113, 103], strict=True):
        act = docs[item, "enacted"]
        passed = read_assent(act)["day"]
        text(docs[IA, passed], "section/4/b", "where no provision is made for its coming into force",
             "at the beginning of the day on which the Act receives the Royal Assent")
        text(act, "section/" + str(abbrev), "followed by a year", "Finance Act of that year")
        text(act, "section/" + str(abbrev + 1), f"Finance Act {item.split('/')[1]}")
        acts[item] = passed
    return docs, pins, acts


def ledger(sources):
    coverage = json.loads(COVERAGE.read_bytes())
    require(coverage["as_of"] == DAY and coverage["year"] == 2009
            and coverage["outputs"][LEDGER.name] == digest(LEDGER) == LEDGER_SHA, "Check 2009 effect ledger")
    with gzip.open(LEDGER, "rt") as stream:
        all_rows = [json.loads(line) for line in stream]
    subset = [r["record"] for r in all_rows if r["classification"] == "anotherAct"]
    counts = Counter(r["affecting_act"] for r in subset)
    require(counts == {Y13: 45, Y16: 18, Y19: 49, Y20: 5, Y22: 5}
            and all(coverage["inventory"]["other_cited_authorities"][k] == n for k, n in counts.items()),
            "Check other Act totals")
    feeds, effects = {}, {}
    for item, (count, pin) in FEEDS.items():
        feed = coverage["feeds"][TAX] if item == TAX else feed_for(sources, item)
        require(feed["complete"] and hashed(json.dumps(feed, sort_keys=True)) == pin, "Review changes to " + item)
        effects[item] = changes(sources, feed, item)
        require(len(effects[item]) == count, "Changed effect count for " + item)
        feeds[item] = {"count": count, "complete": True, "sha256": pin, "pages": feed["pages"]}
    rows = effects[TAX]
    require(rows == [r["record"] for r in all_rows if r["record"]["affected_act"] == TAX]
            and subset == [r for r in rows if r["type"] == "coming into force" and r["affecting_act"] in ACTS[1:]],
            "Published rows do not reconcile with the official changes pages")
    return subset, effects, feeds


def original_targets(doc):
    for schedule, expected in [(55, 27), (56, 18)]:
        key = f"schedule/{schedule}"
        paras = [e.get("IdURI").split("/id/")[-1] for e in node(doc, key).iter(LEG + "P1") if e.get("IdURI")]
        require(paras == [f"{TAX}/{key}/paragraph/{i}" for i in range(1, expected+1)], f"Review {key} paragraphs")
    text(doc, "section/104/3", "Sections 101 to 103", "Treasury may by order appoint")
    text(doc, "section/104/4", "only for specified purposes", "different days")
    text(doc, "section/101/5", "In Schedule 53", "late payment interest")
    text(doc, "section/102/4", "In Schedule 54", "repayment interest")
    for n, schedule in [(106, 55), (107, 56)]:
        text(doc, f"section/{n}/1", "Schedule " + str(schedule))
        text(doc, f"section/{n}/2", "Treasury may by order appoint")
        text(doc, f"section/{n}/3", "only for specified purposes", "different days")


def targets(item, kind):
    if kind in (55, 56):
        return [f"schedule/{kind}/paragraph/{i}" for i in range(1, 28 if kind == 55 else 19)]
    return [f"section/{i}" for i in range(101, kind+1)] + (["schedule/53", "schedule/54"] if item in (Y20, Y22) else [])


def binding(docs, passed, name):
    item, path, _, day, purpose, kind = ROUTES[name]
    fragments = {
        "atedReturns": ["as amended by sub-paragraph (1)", "for the purposes of annual tax on enveloped dwellings"],
        "atedPayments": ["Schedule 56 to FA 2009, as amended by paragraph 9", "annual tax on enveloped dwellings"],
        "apprenticeship": ["Schedule 56 to FA 2009, as amended by this section", "purposes of apprenticeship levy"],
        "penaltyInterest": ["Section 101 of FA 2009", "regarded as having come into force", "6B to 6D", "item 4",
                            "paragraphs 5 to 8", "item 2 or 4", "section 208 or 226", "income tax payable under PAYE"],
        "landReturns": ["Schedule 55 to FA 2009", "as amended by this paragraph", "purposes of returns under this Schedule"],
        "landPayments": ["Schedule 56 to FA 2009", "as amended by this paragraph", "purposes of returns under this Schedule"],
        "landInterest": ["amounts that are payable (or repayable)", "requirement under this Schedule",
                         "sections 101 to 103 of FA 2009"],
        "intermediary": ["Sections 101 to 103 of FA 2009", "amounts payable or paid to",
                         "under regulations made by virtue of section 688AA", "inserted by paragraph 19"],
        "protection": ["Sections 101 to 103 of FA 2009", "amounts payable or paid to",
                       "as a result of provision made by this Schedule"],
    }
    source = text(docs[item, "enacted"], path, *fragments[name])
    require(source == text(docs[item, DAY], path), f"Later wording change in {path}")
    if kind in [55, 56]:
        require("is taken to" in source and "on which this Act is passed" in source, "Review deeming")
        start = passed[item]
    else:
        literal, = re.findall(r"come into force on (\d+ \w+ \d{4})", source)
        start = datetime.strptime(literal, "%d %B %Y").date().isoformat()
    require(start == day, "Date differs from reported stage")
    return {"authority": item + "/" + path, "day": start, "passing_day": passed[item], "retrospective": start < passed[item],
            "purpose": purpose, "extent": inherited_extent(docs[item, DAY], path), "words_sha256": hashed(source)}


def qualified_row(record, name):
    item, clause, label, day, _, _ = ROUTES[name]
    s, = record["stages"]
    a = record["attributes"]
    qualification, other = {
        "penaltyInterest": ("Other", "retrospectively for specified purposes"),
        "protection": ("Other", "retrospective for specified purposes"),
        "apprenticeship": ("Other", "for the purposes of apprenticeship levy"),
    }.get(name, ("for specified purposes", None))
    require(record["affected_act"] == TAX and record["type"] == "coming into force"
            and record["affecting_act"] == item and record["affecting_label"] == label
            and record["affecting_refs"][-1]["path"] == f"{item}/{clause}"
            and a["Applied"] == "true" and a["AffectedExtent"] == UK and a.get("AffectingEffectsExtent", UK) == UK
            and a["EffectId"] == record["id"] and s["day"] == day and s["qualification"] == "qualified"
            and s["result"] == "datedQualifiedStage" and s["additional_scope"] and not s["prospective"]
            and not s["commencing_savings"] and not s["commencing_refs"]
            and s["attributes"]["Qualification"] == qualification and s["attributes"].get("OtherQualification") == other,
            f"Review stage {name}")
    savings = [(v["path"], v["up_to"]) for v in record["savings"]]
    sch = Y20 + "/schedule/1"
    start, end = [sch + "/paragraph/" + i for i in ("30", "34")]
    expected = {"apprenticeship": [(Y16 + "/section/117", "")],
                "intermediary": [(sch, ""), (start, end), (start, ""), (end, "")]}
    require(savings == expected.get(name, []), f"Review qualifying references {name}")
    return record["affected_refs"][-1]["path"].removeprefix(TAX + "/")


def reconcile(docs, passed, records):
    result, ids, uris = {}, set(), set()
    original_targets(docs[TAX, "enacted"])
    for name, (owner, _, label, _, _, kind) in ROUTES.items():
        rows = [r for r in records if r["affecting_act"] == owner and r["affecting_label"] == label]
        binding_row = binding(docs, passed, name)
        expected = targets(owner, kind)
        keyed = {}
        for r in rows:
            address = qualified_row(r, name)
            ref = r["affected_refs"][-1]
            original = node(docs[TAX, "enacted"], address)
            require(original.get("IdURI") == ref["attributes"]["URI"] == "http://www.legislation.gov.uk/id/" + TAX + "/" + address
                    and ref["attributes"]["Ref"] == original.get("id"), "Target mismatch")
            ids.add(r["id"])
            uris.add(r["attributes"]["URI"])
            keyed[address] = {"target": address, "effect_id": r["id"], "uri": r["attributes"]["URI"],
                              "scope": "associatedSchedule" if address in ("schedule/53", "schedule/54") else "purposeOnly"}
        require(len(keyed) == len(rows) == len(expected) and set(keyed) == set(expected), f"Review target set {name}")
        comments = {r["attributes"].get("Comments") for r in rows}
        require(len(comments) == 1 and None not in comments, "Review purpose qualification")
        comment, = comments
        if name == "intermediary":
            require("payable to HMRC" in comment and "or paid" not in comment,
                    "Review difference between feed summary and legislation")
        result[name] = dict(binding_row, recorded_comment=comment, records=[keyed[k] for k in expected])
    require(len(ids) == len(uris) == len(records) == 122, "Missing, duplicate or unrelated record")
    return result


def side_conditions(docs):
    tax, annual, levy, land, workers, protection = [docs[item, "enacted"] for item in ACTS]
    text(annual, "section/164", "Schedule 34", "Part 2 contains provision about penalties")
    text(annual, "section/94/8", "beginning with 1 April 2013", "31 March 2014")
    text(annual, "schedule/34/paragraph/7/1", "Schedule 55 to FA 2009", "11A", "11B")
    text(annual, "schedule/34/paragraph/8", "Paragraphs 9 to 12", "Schedule 56 to FA 2009")
    text(annual, "schedule/34/paragraph/9", "10A", "15A", "except an amount falling within item 23")
    text(annual, "schedule/34/paragraph/10", "Until paragraphs 2(13)(a) and 2(14)(a)", "With effect from")
    text(annual, "schedule/34/paragraph/11", "Until paragraph 3 of Schedule 11")
    text(levy, "section/113/9", "Schedule 56", "subsections (10) to (15)")
    text(levy, "section/113/10", "4A Apprenticeship levy", "section 105 of FA 2016")
    text(levy, "section/113/16", "subsections (1) to (4)", "Treasury by regulations")
    text(levy, "section/113/17", "section 106 of FA 2009", "Schedule 55", "subsections (5) to (8)")
    text(levy, "section/117", "This Part binds the Crown")
    text(levy, "section/120/2", "12 months beginning with 6 April in 2017 or any subsequent year")
    text(land, "section/14", "Schedule 2", "capital gains tax")
    text(land, "schedule/2/paragraph/1", "direct or indirect disposal", "non-residence condition",
         "on or after 6 April 2019", "other direct disposal", "residential property gain",
         "on or after 6 April 2020", "does not apply to excluded disposals", "paragraph 9")
    text(land, "schedule/2/paragraph/29/2", "item 2A", "other than one made under paragraph 9 or 15")
    text(land, "schedule/2/paragraph/30/2", "3B Capital gains tax", "paragraph 6", "not included", "section 8 or 8A")
    text(land, "schedule/2/paragraph/32", "disposals made on or after 6 April 2019",
         "section 12ZG of TMA 1970", "before 6 April 2020")
    text(workers, "section/7", "Schedule 1", "workers' services provided through intermediaries")
    text(workers, "schedule/1/paragraph/19", "688AA", "recovery of a deemed employer PAYE debt")
    text(workers, "schedule/1/paragraph/24", "tax year 2021-22 and subsequent tax years")
    text(workers, "schedule/1/paragraph/25", "deemed direct payments treated as made on or after 6 April 2021")
    text(workers, "schedule/1/paragraph/30", "not a public authority", "chain payment", "performed by the worker before",
         "to be disregarded for the purposes of Chapter 10")
    text(workers, "schedule/1/paragraph/31", "qualifying chain payment", "Chapter 8", "in addition to Chapter 10")
    text(workers, "schedule/1/paragraph/32", "two separate chain payments", "just and reasonable apportionment")
    text(workers, "schedule/1/paragraph/33", "status determination statement", "before 6 April 2021")
    text(workers, "schedule/1/paragraph/34", "representations", "section 61T", "were to 6 April 2021")
    text(protection, "section/67", "Schedule 10", "special measures")
    for clause, fragments in {
        "101/1": ["payable by a person to HMRC"], "101/3": ["until the date of payment"],
        "101/4": ["due and payable"], "101/6": ["non-business day"], "101/7": ["without any deduction"],
        "101/8": ["not payable on late payment interest"], "101/9": ["set-off takes effect"],
        "103/1": ["late payment interest rate", "regulations made by the Treasury"],
        "103/2": ["repayment interest rate", "regulations made by the Treasury"],
        "103/3": ["different provision for different purposes", "specify a rate", "determined", "averages"],
        "104/2": ["on or before which the amount must be paid"],
        "104/8": ["made by statutory instrument", "section 103(1) or (2)"],
        "104/9": ["section 103(1) or (2)", "annulment", "House of Commons"],
    }.items():
        text(tax, "section/" + clause, *fragments)
    require(text(tax, "section/103") == text(docs[TAX, DAY], "section/103"), "Rate power changed")
    return {"first_ated_period": "2013-04-01", "first_levy_year": "2017-04-06",
            "land_nonresident": "2019-04-06", "land_other_residential": "2020-04-06",
            "deemed_direct_payments": "2021-04-06", "new_schedule_dates_inferred": 0}


def later_effects(effects, docs):
    def effect(host, authority, address, provision, kind, day, scope="whole"):
        row, = [r for r in effects[host] if r["affected_label"] == address and r["affecting_act"] == authority
                and r["affecting_label"] == provision and r["type"] == kind]
        require([(v["day"], v["qualification"]) for v in row["stages"]] == [(day, scope)], "Review " + address)
        return row["id"]

    for order, enable, maker, created in [
            (FIRST, TAX, "section 104(3) to (5)", "2010-07-21"),
            (APP, Y16, "section 113(16)", "2017-03-09"),
            (SUN, Y22, "paragraph 43(2) of Schedule 10", "2022-12-13")]:
        doc = docs[order, "made"]
        preamble, parents = enabling_sources(doc)
        require(not effects[order] and parents == [enable] and maker in preamble and "The Treasury" in preamble
                and doc.root.find(".//" + META + "Made").get("Date") == created, f"Check authority for {order}")
    text(docs[FIRST, "made"], "article/2", "sections 101 to 103", "for the purposes of bank payroll tax",
         "including any penalties", "31st August 2010")
    text(docs[APP, "made"], "regulation/2", "Section 113(1) to (4)", "6th April 2017")
    subgroups = {Y13: "Sch. 34", Y16: "s. 113", Y19: "Sch. 2", Y20: "Sch. 1", Y22: "Sch. 10"}
    affected = {k: [r for r in effects[k] if re.match(re.escape(label) + r"(?:$| |\()", r["affected_label"])]
                for k, label in subgroups.items()}
    require([len(affected[k]) for k in subgroups] == [0, 1, 14, 0, 1]
            and not any(r["affected_label"].startswith("s. 88") for r in effects[Y19])
            and all(re.match(r"Sch\. 2 para\. (?:3|7|10|11|12|16|17)(?:\D|$)", r["affected_label"]) for r in affected[Y19]),
            "Review changes affecting the source provisions")
    require(not any(r["affected_label"].startswith("s. 103(") for r in effects[TAX]),
            "Review subsection changes to the rate power")
    linked = [r for r in effects[TAX] if r["affected_label"] == "s. 103" and r["type"] != "coming into force"]
    require(len(linked) == 12 and all(r["type"].startswith("applied") for r in linked), "Check s.103 controls")
    return {"first_selected_bank_payroll": effect(TAX, FIRST, "s. 103", "art. 2", "coming into force",
                                                 "2010-08-31", "qualified"),
            "levy_error_penalties": effect(Y16, APP, "s. 113(1)-(4)", "reg. 2", "coming into force",
                                           "2017-04-06", "qualified"),
            "business_window_change": effect(Y22, SUN, "Sch. 10 para. 43(1)(b)", "reg. 2(2)",
                                             "words substituted", "2023-01-05"),
            "land_schedule_changes_reserved": [r["id"] for r in affected[Y19]],
            "section103_applications": [r["id"] for r in linked]}


def business(docs):
    act, revised, order = docs[Y22, "enacted"], docs[Y22, DAY], docs[SUN, "made"]
    for i, fragments in {
        1: ["75% of the asset's adjusted value", "held by P wholly or partly", "not being used to some extent",
            "materially contributes", "significant increase", "ought reasonably to have been aware",
            "in contemplation", "delayed by the action of a public authority", "combined underlying value",
            "connected to P exceeds £100 million"],
        2: ["energy supply business", "description specified in regulations", "enters special administration",
            "transfer of customers", "other circumstances relating to insolvency"],
        3: ["Deduct an amount equal to 10%", "greater of", "fair value", "consideration paid",
            "just and reasonable basis"],
        8: ["period of 30 days beginning with later of", "entered special measures", "threshold condition is met",
            "day on which this Act is passed", "first of the disqualifying steps", "period of 4 years beginning",
            "payable on the day after the end of the period of 15 days beginning with the day after"],
        29: ["Sections 101 to 103", "6 April 2021", "payable or paid"],
        34: ["whether or not the person is resident in the United Kingdom"],
        35: ["reliefs"], 36: ["reduce or avoid a charge"], 37: ["no deduction is allowed"],
        41: ["made by statutory instrument", "annulment"], 42: ["section 1122 of CTA 2010", "fair value"],
    }.items():
        key = f"schedule/10/paragraph/{i}"
        require(text(act, key, *fragments) == text(revised, key), "Review " + key)
    original = text(act, "schedule/10/paragraph/43", "whenever taken", "on or after 28 January 2022",
                    "before 28 January 2023", "later date before 29 January 2025",
                    "may not be exercised on or after the date")
    commencement = text(order, "regulation/1", "come into force on 5th January 2023")
    text(order, "regulation/2/2", "43(1)(b)", "for “28 January 2023” substitute “30 April 2024”")
    updated = text(revised, "schedule/10/paragraph/43")
    require(updated.replace(" .", ".") == original.replace("28 January 2023", "30 April 2024").replace(" .", "."),
            "Check substituted end of window")
    made = order.root.find(".//" + META + "Made").get("Date")

    def dates(phrase):
        return [datetime.strptime(t, "%d %B %Y").date().isoformat()
                for t in re.findall(r"\d+ [A-Z][a-z]+ \d{4}", re.sub(r"(?<=\d)(?:st|nd|rd|th)\b", "", phrase))]

    first, old, ceiling = dates(original)
    _, new, _ = dates(updated)
    operation, = dates(commencement)
    require(read_assent(act)["day"] <= made < operation < old < new < ceiling, "Check power limits")
    para1 = text(act, "schedule/10/paragraph/1")
    threshold, = re.findall(r"exceeds £(\d+) million", para1)
    rate, = re.findall(r"tax equal to (\d+)%", para1)
    reduction, = re.findall(r"Deduct an amount equal to (\d+)%", text(act, "schedule/10/paragraph/3"))
    filing, gap = re.findall(r"period of (\d+) days", text(act, "schedule/10/paragraph/8"))
    return {"window_first": first, "old_end_exclusive": old, "window_end_exclusive": new,
            "ceiling_exclusive": ceiling, "made": made, "extension_start": operation,
            "aggregate_threshold_pence": int(threshold) * 100_000_000, "strict": True,
            "reduction_percent": int(reduction), "rate_percent": int(rate), "filing_period_days": int(filing),
            "payment_gap_days": int(gap)}


def wording(sources, docs, item):
    key, phrase, pdf_page, printed, pin = PRINTS[item]
    filename = "ukpga_" + item.split("/")[1] + item.split("/")[2].zfill(4) + "_en.pdf"
    url = f"{TNA}/{item}/pdfs/{filename}"
    path = CACHE / "tax-appointments-2009" / filename
    for v in ["enacted", DAY]:
        alternatives = list(docs[item, v].root.iter(META + "Alternative"))
        require(sum(el.get("URI").replace("http:", "https:") == url for el in alternatives) == 1
                and not any("correction" in str(el.attrib).casefold() for el in alternatives), "Check correction or source")
    if not sources.offline and not path.exists():
        path.parent.mkdir(parents=True, exist_ok=True)
        download_pdf(url, path, sources)
    require(digest(path) == pin, "Changed print")
    raw = subprocess.run(["pdftotext", "-layout", "-f", str(pdf_page), "-l", str(pdf_page),
                          "-enc", "UTF-8", str(path), "-"], text=True, capture_output=True, check=True).stdout
    page = " ".join(raw.split())
    enacted, dated = [text(docs[item, v], key, phrase).split(" ", 1)[1] for v in ("enacted", DAY)]
    require(enacted == dated and page.count(enacted) == 1 and str(printed) in page[:38], "Verify print and dated words")
    return {"address": item + "/" + key, "enacted": enacted, "dated": dated, "phrase": phrase,
            "extent": inherited_extent(docs[item, DAY], key), "correction_linked_in_xml": False,
            "print": {"url": url, "sha256": pin, "printed_page": printed, "pdf_page": pdf_page}}


def verify(sources):
    docs, pins, passed = read_sources(sources)
    subset, effects, feeds = ledger(sources)
    routes = reconcile(docs, passed, subset)
    auxiliary = side_conditions(docs)
    other = later_effects(effects, docs)
    window = business(docs)
    rate = wording(sources, docs, TAX)
    rate.update(bank_payroll_start="2010-08-31", land_gains_start=routes["landInterest"]["day"], whole_start=None)
    business_words = wording(sources, docs, Y22)
    business_words.update(default_start=passed[Y22], window_first=window["window_first"],
                          window_end_exclusive=window["window_end_exclusive"])
    all_records = [r for group in routes.values() for r in group["records"]]
    scopes = dict(Counter(r["scope"] for r in all_records))
    require(scopes == {"purposeOnly": 118, "associatedSchedule": 4}, "Check appointment partition")
    return {"as_of": DAY, "act": TAX, "ledger": {"path": str(LEDGER), "sha256": LEDGER_SHA},
            "documents": pins, "feeds": feeds, "routes": routes, "conditions": auxiliary, "controls": other,
            "business": window, "wording": rate, "business_wording": business_words,
            "totals": {**scopes, "all": len(all_records), "unique_targets": len({r["target"] for r in all_records}),
                       "retroactive": sum(len(g["records"]) for g in routes.values() if g["retrospective"]),
                       "whole": 0}}


def target_term(path):
    if path.startswith("section/"):
        return ".section" + path.split("/")[-1]
    if path in ["schedule/53", "schedule/54"]:
        return ".schedule" + path.split("/")[-1]
    tag = {55: "filing", 56: "payment"}[int(path.split("/")[1])]
    return f".{tag} {int(path.split('/')[-1])}"


def proof(data):
    lines = [f"import {MODULE}", "", f"open {MODULE}", "open UKLaw", "open Std.Time", "",
             "private def yes := Finding.established", "private def no := Finding.ruledOut",
             "private def unknown := Finding.unverified", ""]
    t = data["totals"]
    business_rules = data["business"]
    example_anchor = date.fromisoformat("2022-03-01")
    final_day = example_anchor + timedelta(days=business_rules["filing_period_days"] - 1)
    due = final_day + timedelta(days=business_rules["payment_gap_days"] + 1)

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    # Use the statutory order here so sorted JSON can independently replay the code.
    for name in ROUTES:
        r = data["routes"][name]
        rows = r["records"]
        check(f"passed .{name} = {day_term(r['passing_day'])}")
        check(f"appointed .{name} = {day_term(r['day'])}")
        check(f"purpose .{name} = .{r['purpose']}")
        check(f"before (appointed .{name}) (passed .{name}) = {str(r['retrospective']).lower()}")
        expected = ", ".join(target_term(v["target"]) for v in rows)
        check(f"reportedTargets .{name} = [{expected}]")
        expected_scopes = ", ".join("." + v["scope"] for v in rows)
        check(f"(reportedTargets .{name}).map (fun t => scope .{name} t .{r['purpose']}) = [{expected_scopes}]")
    lines += ["", "private def routes : List Authority := [" + ", ".join("." + n for n in ROUTES) + "]",
              "private def observed := routes.flatMap fun a => (reportedTargets a).map fun t =>",
              "  (t, scope a t (purpose a), before (appointed a) (passed a))"]
    check(f"observed.length = {t['all']}")
    check(f"(observed.map Prod.fst).eraseDups.length = {t['unique_targets']}")
    check(f"(observed.filter (fun r => r.2.1 == .purposeOnly)).length = {t['purposeOnly']}")
    check(f"(observed.filter (fun r => r.2.1 == .associatedSchedule)).length = {t['associatedSchedule']}")
    check(f"(observed.filter (fun r => r.2.2)).length = {t['retroactive']}")
    check(f"(observed.filter (fun r => r.2.1 == .whole)).length = {t['whole']}")
    check("(observed.filter (fun r => r.2.1 == .noRecord)).length = 0")
    check("scope .apprenticeship (.filing 1) .levy = .noRecord")
    check("scope .penaltyInterest .section102 .specifiedPenalties = .noRecord")
    check("scope .landPayments (.payment 3) .scheduleTwoAmounts = .noRecord")
    check("scope .landInterest .schedule53 .scheduleTwoAmounts = .noRecord")
    check("scope .intermediary .schedule53 .recovery688AA = .associatedSchedule")
    check("scope .protection .section101 .recovery688AA = .noRecord")
    check("available .penaltyInterest .section101 .specifiedPenalties (appointed .penaltyInterest) "
          "(appointed .penaltyInterest) yes = unknown")
    check("available .penaltyInterest .section101 .specifiedPenalties review (appointed .penaltyInterest) yes = yes")
    check("available .intermediary .section102 .recovery688AA review (appointed .intermediary) unknown = unknown")
    for term, answer in [("filing55 4 yes", "yes"), ("filing55 5 yes", "no"), ("filing55 4 unknown", "unknown"),
                         ("payment56 2 4", "no"), ("payment56 2 5", "yes"), ("payment56 4 8", "yes"),
                         ("payment56 4 9", "no"), ("payment56 3 6", "no"),
                         ("finance2014 208 no", "no"), ("finance2014 226 yes", "yes"), ("finance2014 210 yes", "no")]:
        check(f"specified (.{term}) = {answer}")
    check(f"apprenticeshipYear {day_term(data['conditions']['first_levy_year'])} = true")
    check("apprenticeshipYear (appointed .apprenticeship) = false")
    for when, facts, answer in [
            ("2019-04-05", "yes yes no no yes", "no"), ("2019-04-06", "yes yes no no yes", "yes"),
            ("2020-04-05", "yes no yes yes yes", "no"), ("2020-04-06", "yes no yes yes yes", "yes"),
            ("2020-04-06", "yes no yes yes no", "no"), ("2020-04-06", "yes no no yes yes", "no")]:
        check(f"landDisposal {day_term(when)} {facts} = {answer}")
    check("landFilingItem yes = no ∧ landFilingItem unknown = unknown")
    check("landPaymentItem yes no = no")
    check("disregard (appointed .intermediary) yes yes yes = yes")
    check("disregard (appointed .intermediary) no yes yes = no")
    check("disregard (appointed .intermediary) yes yes unknown = unknown")
    check("rateRoute ⟨yes, yes, yes, no⟩ = yes")
    check("rateRoute ⟨yes, no, yes, no⟩ = no")
    check("rateRoute ⟨yes, yes, yes, unknown⟩ = unknown")
    check("review = " + day_term(data["as_of"]))
    for label, field in [("first", "window_first"), ("oldEnd", "old_end_exclusive"),
                         ("extendedEnd", "window_end_exclusive"), ("ceiling", "ceiling_exclusive"),
                         ("operative", "extension_start")]:
        check(f"{label} = {day_term(business_rules[field])}")
    check(f"permittedExtension {day_term(business_rules['made'])} oldEnd extendedEnd = true")
    check("permittedExtension oldEnd oldEnd extendedEnd = false")
    check("permittedExtension operative oldEnd ceiling = false")
    check("endAt (operative.addDays (-1)) = oldEnd ∧ endAt operative = extendedEnd")
    check("inWindow review (first.addDays (-1)) = no ∧ inWindow review first = yes")
    check("inWindow review oldEnd = yes ∧ inWindow review (extendedEnd.addDays (-1)) = yes")
    check("inWindow review extendedEnd = no ∧ inWindow first first = unknown")
    check(f"threshold = {business_rules['aggregate_threshold_pence']}")
    rate, reduction = business_rules["rate_percent"], business_rules["reduction_percent"]
    check(f"grossTax40 8000000000 * 10000 = 8000000000 * (100 - {reduction}) * {rate} * 40")
    lines += ["", "private def qualified : Disqualification := ⟨yes, no, yes, no, no, yes, yes, no, yes, yes, no⟩",
              "private def asset : Asset := ⟨7500000000, 8000000000, none⟩",
              "private def dates : ReturnDates := ⟨⟨2021, 6, 1, by decide +kernel⟩, first, "
              + day_term(example_anchor.isoformat()) + "⟩",
              "private def returnDay : PlainDate := " + day_term(final_day.isoformat()),
              "private def paymentDay : PlainDate := " + day_term(due.isoformat())]
    check("underlying asset = some 8000000000")
    check("underlying {asset with useSharePence := some 6000000000} = some 6000000000")
    check("underlying {asset with useSharePence := some 8000000001} = none")
    check("principal review first qualified asset [2000000000] yes = no")
    check("principal review first qualified asset [2000000001] yes = yes")
    check("principal review first qualified asset [2000000000] unknown = unknown")
    check("principal review first {qualified with knewOrOught := no} asset [2000000001] yes = no")
    check("grossCharge40 review first qualified asset [2000000001] yes = some 216000000000")
    check("grossCharge40 review extendedEnd qualified asset [2000000001] yes = none")
    check("dates.anchor = dates.thresholdDay")
    check("dates.lastOrdinaryDay = returnDay ∧ dates.paymentDay = paymentDay")
    check("ReturnDates.anchor {dates with thresholdDay := first} = passed .protection")
    check("deliveryPermitted dates returnDay = yes")
    check("deliveryPermitted dates ⟨2025, 6, 1, by decide +kernel⟩ = no")
    check("ordinaryLateStart dates review returnDay yes yes yes = some paymentDay")
    check("ordinaryLateStart dates review returnDay yes yes unknown = none")
    check("ordinaryLateStart dates returnDay returnDay yes yes yes = none")
    check("lateInterest ⟨yes, paymentDay, true, no, .setOff paymentDay⟩ = no")
    check("lateInterest ⟨yes, paymentDay, true, no, .payment (paymentDay.addDays 1)⟩ = yes")
    check("lateInterest ⟨yes, paymentDay, false, yes, .payment (paymentDay.addDays 1)⟩ = no")
    return "\n".join(lines) + "\n"


def report(data):
    rate, tax = [data[k]["print"]["url"] for k in ("wording", "business_wording")]
    return f"""# Finance Act 2009 appointments by five later Acts

**All 122 commencement entries have a purpose restriction. None establishes a general start.** They concern 50 distinct original target addresses. Nine statutory directions cover 118 entries for named sections or the original paragraphs of named schedules. Four additional entries refer to schedules associated with the interest sections. Six records carry dates earlier than the Act supplying the date, including two of the four associated entries.

## Reconciliation

| Authority | Effective for this purpose | Entries | Original target and qualification |
| --- | --- | ---: | --- |
| [FA 2013 Sch.34 para.7(2)]({TNA}/{Y13}/schedule/34/paragraph/7/enacted) | 17 July 2013 | 27 | Sch.55 as amended for annual tax on enveloped dwellings |
| [FA 2013 Sch.34 para.12]({TNA}/{Y13}/schedule/34/paragraph/12/enacted) | 17 July 2013 | 18 | Sch.56 as amended by para.9 for the same tax |
| [FA 2016 s.113(18)]({TNA}/{Y16}/section/113/enacted) | 15 September 2016 | 18 | Sch.56 as amended for apprenticeship levy |
| [FA 2019 s.88(6)]({TNA}/{Y19}/section/88/enacted) | 6 May 2014 | 1 | S.101 for three specified classes of penalty, retrospectively |
| [FA 2019 Sch.2 para.29(3)]({TNA}/{Y19}/schedule/2/paragraph/29/enacted) | 12 February 2019 | 27 | Sch.55 as amended, for returns under Sch.2 |
| [FA 2019 Sch.2 para.30(5)]({TNA}/{Y19}/schedule/2/paragraph/30/enacted) | 12 February 2019 | 18 | Sch.56 as amended, also expressed in terms of returns under Sch.2 |
| [FA 2019 Sch.2 para.31]({TNA}/{Y19}/schedule/2/paragraph/31/enacted) | 6 April 2019 | 3 | Ss.101–103 for amounts payable or repayable as a result of a Sch.2 requirement |
| [FA 2020 Sch.1 para.29]({TNA}/{Y20}/schedule/1/paragraph/29/enacted) | 6 April 2021 | 5 | Ss.101–103 for sums payable or paid to HMRC under regulations made under ITEPA s.688AA. Two associated schedule entries |
| [FA 2022 Sch.10 para.29]({TNA}/{Y22}/schedule/10/paragraph/29/enacted) | 6 April 2021 | 5 | Ss.101–103 for sums payable or paid to HMRC as a result of Sch.10, retrospectively. Two associated schedule entries |

[FA 2009 ss.104, 106 and 107]({TNA}/{TAX}/part/7/enacted) separately allow the Treasury to appoint days for different purposes. The later primary directions supply the dates above. The reader checks assent, the [default commencement rule]({TNA}/{IA}/2022-02-24), source and target identities, the full-UK extent, qualification fields, savings references, enacted words and dated directions. Territorial extent alone does not establish a taxpayer's connection. The 2020 feed comment abbreviates the operative condition to amounts payable. The enacted text also covers amounts already paid.

The feed cross-references Schs.53 and 54 in 2020 and 2022. The cited paragraphs expressly identify ss.101–103. Sections 101(5) and 102(4) bring the schedules into the interest machinery, so the four records remain associated evidence without a separate appointment finding. The 2019 Sch.2 para.31 records list just three sections. No additional feed records have been inferred. Schedule references in amended legislation can reach inserted provisions. The 27 and 18 original paragraph labels are an inventory reconciliation, with no transfer of dates to replacement text.

### Dates that must stay separate

* The [first chargeable period for annual tax on enveloped dwellings]({TNA}/{Y13}/section/94/8/enacted) starts on 1 April 2013. Sch.34 paras.10–11 also qualify application pending commencement of specified 2010 amendments. Their detailed staging remains outside these findings.
* [FA 2016 s.120(2)]({TNA}/{Y16}/section/120/enacted) starts the tax-year definition on 6 April 2017. Section 113(17) keeps the Sch.55 appointment power. [S.I. 2017/355]({TNA}/{APP}/made) concerns s.113(1)–(4) error penalties. Neither supplies a Sch.55 date here. Section 117 binds the Crown.
* FA 2019 s.88(6) concerns Sch.55 paras.6B–6D for item 4, Sch.56 paras.5–8 for items 2 or 4 and FA 2014 ss.208 or 226 penalties linked to income tax under PAYE. The deeming date predates passage on 12 February 2019.
* The [2019 land rules]({TNA}/{Y19}/schedule/2/enacted) ordinarily reach qualifying non-resident disposals from 6 April 2019 and other qualifying direct residential gains from 6 April 2020. Check excluded disposals, special returns and para.32's transitional treatment. Sch.55 item 2A excludes para.9 and 15 returns. Sch.56 item 3B requires a para.6 amount outside a TMA 1970 s.8 or 8A return. Fourteen later changes elsewhere in Sch.2 are reserved for individual cases.
* The [2020 intermediary rules]({TNA}/{Y20}/schedule/1/enacted) depend on regulations for recovery of deemed employer PAYE debt. Paragraphs 24–25 address the 2021–22 tax year and deemed direct payments. Paragraphs 30–34 address earlier services, concurrent Chapter 8 treatment, just and reasonable division of mixed payments, status statements and client representations. The model tests the para.30 disregard on a separately apportioned payment. It assumes the other transitional findings are supplied.

## Worked interaction with the 2022 public interest business protection tax

[FA 2022 Sch.10]({TNA}/{Y22}/schedule/10/{DAY}) uses three different dates. The Act passed on **24 February 2022**. Interest provisions apply for the specified purpose from **6 April 2021**. Under para.43 the relevant business must have entered special measures from **28 January 2022 through 29 April 2024**. Steps can occur earlier. [S.I. 2022/1321]({TNA}/{SUN}/made), made 13 December 2022 and effective 5 January 2023, replaced the original exclusive end of 28 January 2023 with 30 April 2024. The amendment preceded the old endpoint and complied with the statutory ceiling. The window has closed. Existing liabilities may still matter.

* A principal charge requires qualifying business and special measures, a qualifying asset, loss of use or availability, material contribution to special measures or significantly increased costs, and actual or constructive awareness. UK residence is unnecessary. The model takes legal and economic findings as inputs, including the effective first step under paras.1(6)–(7).
* Take the greater of fair value immediately before the first step and consideration, applying a supplied just and reasonable allocation where needed. The aggregate for qualifying assets of the person and connected persons must **exceed** £100 million before the 10% adjustment. An £80 million underlying value plus exactly £20 million fails. One additional penny passes. In the example the £80 million asset alone attracts 75% of £72 million, or £54 million before reliefs. Lean checks the exact fraction 27/40 without rounding.
* Paragraph 8 takes the latest of first step, entry, threshold and passage. The example uses 1 June 2021, 28 January 2022, 1 March 2022 and 24 February 2022. The 30-day return period ends 30 March. Following 15 more days, the assessed amount is due 15 April 2022 on a valid para.8 return. The four-year delivery limit runs separately from the first step. Leap-day boundaries for that outer limit are reserved.
* [Section 101]({TNA}/{TAX}/section/101/{DAY}) ordinarily starts interest at the due date. A non-business day alone does not postpone it. The model checks the effective set-off date and the prohibition on interest on late interest. It assumes an eligible principal, including absence of overriding Schedule 53 rules. [Sections 103–104]({TNA}/{TAX}/section/103/{DAY}) require Treasury regulations by statutory instrument subject to Commons annulment for the rate route. No actual rate, taxpayer liability or amount of interest is certified.

The example assumes complete valuations, chronology, connected-party and disqualification findings, and no special reliefs or anti-avoidance adjustments. Joint liability, delegated definitions, the detailed costs counterfactual, tax assessments, appeals and interpretation of the wording below require further work.

## Wording review

Two apparent wording errors are present in both enacted and 11 December 2026 XML and the official print. Neither XML edition links a correction slip.

| Site | Words and evidence | Scope |
| --- | --- | --- |
| [FA 2009 s.103(3)(e)]({TNA}/{TAX}/section/103/3/e/{DAY}) | “is or is not to be take place” in [printed p.52, PDF p.60]({rate}#page=60) | [S.I. 2010/1878 art.2]({TNA}/{FIRST}/article/2/made) appoints ss.101–103 for bank payroll tax on 31 August 2010. The independent 2019 Sch.2 para.31 route above includes s.103 for qualifying land amounts. |
| [FA 2022 Sch.10 para.37]({TNA}/{Y22}/schedule/10/paragraph/37/{DAY}) | “capitals gains tax” in [printed p.173, PDF p.183]({tax}#page=183) | The no-deduction provision commenced by default at passage. The separate special-measures window has closed. |

The reader leaves the words unchanged. It makes no determination about their legal consequences. Two grammatical questions in the 2022 Schedule are reserved separately, the missing article in para.8(1) and agreement in para.1(5)(e). They are excluded from the two findings above.

## Verification

The [reader](../../../../audit/tax_appointments_2009.py) checks {len(DOCS)} statutory XML sources, two prints and nine complete change feeds. All 1,102 Finance Act 2009 rows are compared with the [existing ledger](../effects/changes.jsonl.gz). The [receipt](sources.json) retains every selected target, effect ID and URI. The [Lean model](../../../../UKLaw/Legislation/FinanceAppointments2009.lean) and [generated file](Checked.lean) check {proof(data).count('example :')} examples, including exact target lists, dates and partitions. The [journal](journal.json) pins inputs and outputs. Human source interpretation and Python extraction remain outside the kernel. These records add no whole starts or general in-force percentage.

~~~sh
python -m audit.tax_appointments_2009 --output .audit-cache/tax-appointments-2009/replay --expect {REVIEW}
~~~
"""



def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", MODULE], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        (work / "sources.json").write_text(json.dumps(data, sort_keys=True, indent=2, ensure_ascii=False) + "\n")
        dependencies = [MODEL, Path("audit/tax_appointments_2009.py"), Path("UKLaw/Core.lean"), LEDGER,
                        Path("audit/numbering_2010.py"), Path("audit/remote_gambling_2014.py")]
        journal = {"as_of": DAY, "kernel_examples": proof(data).count("example :"),
                   "inputs": {str(p): digest(p) for p in dependencies},
                   "outputs": {name: digest(work / name) for name in ("sources.json", "REPORT.md", "Checked.lean")}}
        (work / "journal.json").write_text(json.dumps(journal, sort_keys=True, indent=2) + "\n")
        names = ("sources.json", "Checked.lean", "REPORT.md", "journal.json")
        if expect:
            for name in names:
                ref = expect if name == "sources.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different tax review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return journal


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["kernel_examples"], "Lean examples")
