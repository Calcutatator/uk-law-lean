"""Reconcile reviewed wording occurrences with the dated audit's evidence files."""

import argparse
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import (
    banking_numbering_2009,
    consumer_insert_2010,
    digital_markets_2024,
    finance_followup_2021,
    financial_markets_2023,
    income_tax_rates,
    local_wording_2009,
    loss_relief_numbering_2010,
    marketing_wording_2017,
    ni_financial_assistance_2009,
    ni_numbering_2009,
    ni_timing_2009,
    numbering_2010,
    tax_appointments_2009,
    tax_publications,
    westminster_timing_2010,
)
from . import education_print_2011 as education
from . import reservoirs_print_2011 as reservoirs
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, META, OfficialSources

ROOT = Path("results") / str(AS_OF)
OUTPUT = ROOT / "wording-register"
ARCHIVE = "published-inventory/secondary-archive"
BASE = "https://www.legislation.gov.uk/"

# The source address may name a whole schedule. These labels locate the
# specific phrase within it. Identifiers remain stable for later replays.
INITIAL_LABELS = {
    "KeadbyMarineLicence": "Keadby 3 Order 2022, Schedule 13 paragraph 19",
    "HistoricEnvironmentSuccessor": "Historic Environment (Wales) Act 2023, s.50(9)(b)",
    "NorthernIrelandHealthTrust": "Health and Personal Social Services Order (NI) 2003, art.21(3)(c)",
    "UttlesfordElectoralBoundary": "Uttlesford electoral changes 2024, art.2",
    "HyNetCostRecovery": "HyNet Carbon Dioxide Pipeline Order 2024, Schedule 10 paragraph 106(1)(a)",
    "GatwickNoiseMitigation": "Gatwick development consent 2025, Schedule 2 requirement 18(7)",
    "FinanceApplicationPeriod": "Finance Act 2025, Schedule 4 paragraph 72(2)",
    "Finance214ToOmitted220": "Finance (No. 2) Act 2023, s.214(4)(b)",
    "Finance220ToOmitted220": "Finance (No. 2) Act 2023, s.220(1)",
    "Finance225ToOmitted201": "Finance (No. 2) Act 2023, s.225(3)(b)",
    "WelshTribunalDeputyChair": "Public Service Pensions and Judicial Offices Act 2022, Schedule 3 Part 5",
    "LowerThamesCrossingRectoryRoad": "Lower Thames Crossing Order 2025, Schedule 1, Rectory Road",
    "LowerThamesCrossingMardykeAccess": "Lower Thames Crossing Order 2025, Schedule 1, Mardyke access",
    "WiltshireHeywoodElectoralBoundary": "Wiltshire electoral changes 2024, art.4(1)",
    "LowerThamesCrossingControlDocuments": "Lower Thames Crossing Order 2025, Schedule 2 paragraph 20",
}

LATER_LABELS = {
    "uksi/2023/1382/regulation/15/2": "Financial Services and Markets Act 2023 commencement regulations (No. 4), reg.15(2)",
    "ukpga/2009/20/section/67/4": "Local Democracy, Economic Development and Construction Act 2009, s.67(4)",
    "nia/2009/4/section/15/1": "Building Regulations (Amendment) Act (NI) 2009, s.15(1)",
    "nia/2009/4/section/15/3": "Building Regulations (Amendment) Act (NI) 2009, s.15(3)",
    "ukpga/2009/10/section/103/3/e": "Finance Act 2009, s.103(3)(e)",
    "ukpga/2022/3/schedule/10/paragraph/37": "Finance Act 2022, Schedule 10 paragraph 37",
    "ukpga/2010/28/schedule/2/paragraph/32": "Financial Services Act 2010, Schedule 2 paragraph 32",
    "nisr/2025/23/schedule/1/paragraph/2/3/c": "Emergency fuel payment regulations (NI) 2025, Schedule 1 paragraph 2(3)(c)",
    "ukpga/2009/1/section/26/3": "Banking Act 2009, s.26(3)",
    "nia/2009/1/schedule/6/paragraph/3": "Health and Social Care (Reform) Act (NI) 2009, Schedule 6 paragraph 3",
    "ukpga/2010/4/section/269ZY/9": "Corporation Tax Act 2010, s.269ZY(9), inserted in 2017",
    "asp/2010/3/section/14/4": "Tobacco and Primary Medical Services (Scotland) Act 2010, s.14(4)",
    "ukpga/2010/29/section/1/2": "Flood and Water Management Act 2010, s.1(2)",
    "uksi/2012/1087/article/1/2": "Education Act 2011 commencement order No. 4, art.1(2)",
    "asp/2011/9/section/116/1": "Reservoirs (Scotland) Act 2011, s.116(1)",
    "nisr/2016/49/regulation/20/3/e": "Working Time Regulations (NI) 2016, reg.20(3)(e)",
    "ukpga/1993/11/schedule/1A/paragraph/4/4": "Clean Air Act 1993, Schedule 1A paragraph 4(4)",
    "ukpga/1993/11/schedule/1A/paragraph/4/5": "Clean Air Act 1993, Schedule 1A paragraph 4(5)",
    "ukpga/2022/15/section/44/1/c": "Nuclear Energy (Financing) Act 2022, s.44(1)(c)",
    "ukpga/2004/20/section/170/1": "Energy Act 2004, s.170(1)",
    "ukpga/2013/3/section/7/7/e/ii": "Prevention of Social Housing Fraud Act 2013, s.7(7)(e)(ii)",
    "uksi/2014/1641/article/2/1/c": "Gambling transitional order 2014, art.2(1)(c)",
    "ssi/2026/339/schedule/paragraph/1": "Dundee temporary speed restrictions 2026, Schedule paragraph 1",
    "wsi/2018/1302/schedule/2": "Welsh international aviation and shipping regulations 2018, Schedule 2",
    "wsi/2018/1301/regulation/5/3/b": "Carbon Accounting (Wales) Regulations 2018, reg.5(3)(b)",
    "anaw/2016/1/schedule/12/paragraph/2/6/a/welsh": "Renting Homes (Wales) Act 2016, Welsh Schedule 12 paragraph 2(6)(a)",
    "anaw/2016/1/schedule/12/paragraph/2A/1/welsh": "Renting Homes (Wales) Act 2016, Welsh Schedule 12 paragraph 2A(1)",
    "anaw/2016/1/schedule/12/paragraph/25C/welsh": "Renting Homes (Wales) Act 2016, Welsh Schedule 12 paragraph 25C",
    "ukpga/1999/31/section/9/1": "Contracts (Rights of Third Parties) Act 1999, s.9(1)",
    "ukpga/2023/52/section/334/3": "Energy Act 2023, s.334(3)",
    "uksi/2024/716/schedule/section53": "Procurement commencement regulations S.I. 2024/716, Schedule entry for s.53",
    "nisr/2025/97/article/11": "Belfast parking and waiting order 2025, art.11",
    "nisr/2025/97/article/12/1": "Belfast parking and waiting order 2025, art.12(1)",
    "nisr/2025/97/article/12/2": "Belfast parking and waiting order 2025, art.12(2)",
    "nisr/2025/97/article/12/3": "Belfast parking and waiting order 2025, art.12(3)",
    "nisr/2025/97/article/5(1)(d)(vi)": "Belfast parking and waiting order 2025, art.5(1)(d)(vi)",
    "nisr/2026/142/article/15(1)(d)(vi)": "Dungannon order 2026, art.15(1)(d)(vi)",
    "ukpga/2014/14/section/150/4": "Co-operative and Community Benefit Societies Act 2014, s.150(4)",
    income_tax_rates.SITE: "Finance Act 2016, s.6(9)",
    "ukpga/2021/26/section/126/8": "Finance Act 2021, s.126(8)",
    marketing_wording_2017.ADDRESS: "Finance (No. 2) Act 2017, Schedule 17 paragraph 57",
    "ukpga/2024/13/section/116/6/a": "Digital Markets, Competition and Consumers Act 2024, s.116(6)(a)",
    "ukpga/2024/13/section/317": "Digital Markets, Competition and Consumers Act 2024, s.317",
    tax_publications.SITE: "Finance Act 2025, Schedule 4 paragraph 52(3)",
    "ukpga/2014/26/section/18/5": "Finance Act 2014, s.18(5)",
    "anaw/2013/3/schedule/3/paragraph/13/3": "Public Audit (Wales) Act 2013, Schedule 3 paragraph 13(3)",
    "anaw/2013/5/section/15/3/a": "Human Transplantation (Wales) Act 2013, s.15(3)(a)",
    "anaw/2013/5/section/15/3/c": "Human Transplantation (Wales) Act 2013, s.15(3)(c)",
}


def validate(rows):
    keys = [(r["address"], r["occurrence"]) for r in rows]
    require(len(keys) == len(set(keys)), "The same wording site is listed twice")
    for address, count in Counter(k[0] for k in keys).items():
        require(sorted(n for k, n in keys if k == address) == list(range(1, count + 1)),
                f"Missing or misnumbered occurrence at {address}")
    require(all(r["url"].startswith(BASE) and r["observation"] for r in rows), "Missing source or observation")


def transplant_quotes(data):
    phrase = "“section 2(7)(b)(ii) or 3(6)(c)“"
    url = BASE + "anaw/2013/5/pdfs/anaw_20130005_mi.pdf"
    require(data["as_of"] == str(AS_OF) and url in data["official_source_hashes"], "Unverified bilingual print")
    for limb, target in (("a", "1"), ("c", "4")):
        path = f"section/15/3/{limb}"
        row = data["wording"][path]
        before = phrase[1:-1] if limb == "a" else "sections 2(7)(b)(ii) and 3(6)(c)"
        require(row["phrase"] == phrase and row["start"] == "2015-09-12" and row["printed_page"] == 11
                and row["mixed_pdf_pages"] == [26, 27] and row["target"] == "ukpga/2004/30/section/27/" + target
                and row["quoted_target"] == phrase[1:-1] and row["target_before"] == before
                and row["target_matches"] is (limb == "a") and row["target_after"] == "a provision listed in subsection (1A)"
                and all(row[k].count(phrase) == 1 for k in ("en_original", "en_dated", "cy_original", "cy_dated")),
                f"Check the quotation and the words replaced at {path}")
        observation = "An opening quotation mark closes the passage in both languages."
        if limb == "c":
            observation += (" It quotes “section … or” where the 2004 Act s.27(4) said “sections … and”."
                            " The revised text shows the substitution.")
        yield "anaw/2013/5/" + path, observation, url + "#page=27", phrase


def reservoirs_wording(row):
    require(row["review_day"] == str(AS_OF) and row["clause"] == "asp/2011/9/section/116/1"
            and "except this section" in row["text"] and "Scottish Minsters" in row["text"]
            and row["assent"] == "2011-04-12" and row["default_day"] == row["dated_section_start"] == "2011-04-13"
            and row["published_extent"] == "S" and row["effects_identified_for_s116"] == row["listed_correction_slips"] == 0
            and row["checked_effects"] == 167 and len(set(row["orders"])) == 5
            and row["print"]["pdf_page"] == 66, "Revisit the Reservoirs wording and commencement")
    return row["clause"], "“Scottish Minsters” where section 114 says “Scottish Ministers”", row["print"]["url"] + "#page=66"


def education_wording(row):
    require(row["review_day"] == str(AS_OF) and row["clause"] == "uksi/2012/1087/article/1/2"
            and row["defined_title"] == "Apprenticeships, Skills, Learning and Children Act 2009"
            and row["statutory_short_title"] == "Apprenticeships, Skills, Children and Learning Act 2009"
            and row["target"] == "ukpga/2009/22/section/270/1"
            and row["listed_correction_slips"] == 0 and row["start"] == "2012-04-12" and row["application"] == "E+W"
            and row["later_revocation"]["article"] == 5 and row["print"]["pdf_page"] == 1,
            "Check the title, commencement and scope of revocation")
    return row["clause"], "“Learning and Children” transposes “Children and Learning” in the Act’s title", (
        row["print"]["url"] + "#page=1")


def general_interest_order(sources):
    # The five later Acts in tax-appointments supply purpose-specific dates.
    # A separate instrument supplies the general day and qualifies its effect.
    key = "uksi/2011/2401"
    order = sources.document(key, "made")
    feed = feed_for(sources, key)
    first, second = [text(e) for e in order.root.iter() if e.get("id") in {"article-2-1", "article-2-2"}]
    require(order.digest == "71eeb571eb9eb6812b8a5ecadc30fb2310c7f694e25fff5ca66bcf5ae4d0fd16"
            and feed["complete"] and feed["unique_entries"] == 0
            and "section 103 of the Finance Act 2009 comes into force generally is 6 October 2011" in first
            and "articles 3 and 4" in second and "Income Tax Self Assessment" in second
            and "only affected by paragraph (1) in relation to the making of regulations by the Treasury" in second,
            "Review the general commencement and transitional qualification for section 103")
    return {"order": order.url, "sha256": order.digest, "feed": feed, "general_day": "2011-10-06",
            "qualification": second}


def digital_titles(data):
    dm = digital_markets_2024
    sources = OfficialSources(CACHE / "official", offline=True)
    enacted, _, dated = dm.controls(sources)
    evidence = dm.wording(sources, enacted, dated)
    require(data["as_of"] == str(AS_OF) and data["registered"] == dm.ACT
            and data["wording"] == evidence
            and all(data["sources"][u] == h for u, h in sources.used.items())
            and data["pdf_sources"] == {f"{BASE}{dm.ACT}/pdfs/{file}": sha for file, sha in dm.PDFS.items()}
            and all(digest(dm.OUTPUT / name) == h for name, h in data["outputs"].items())
            and digest(Path(dm.__file__)) == data["dependencies"]["audit/digital_markets_2024.py"]
            and digest(dm.MODEL) == data["dependencies"][str(dm.MODEL)],
            "Recheck the amending and receiving passages, orders, original print and both correction slips")
    for path, target, pdf, recipient in (
        ("section/116/6/a", "ukpga/1998/41/schedule/8A/paragraph/7/2A", 90, "the Competition Act 1998"),
        ("section/317", "ukpga/2002/40/schedule/14", 237, "the Enterprise Act 2002"),
    ):
        address = f"{dm.ACT}/{path}"
        row = evidence[address]
        require(row["commenced"] == "2025-01-01" and row["receiving_path"] == target
                and set(row["receiving"]) == {row["commenced"], str(AS_OF)}
                and row["pdf_page"] == pdf and row["correct_title"] == dm.TITLE
                and row["phrase"] == "Digital Markets, Competition and Consumer Act 2024",
                f"Check singular short title and insertion at {address}")
        observation = f"The insertion into {recipient} says “Consumer Act 2024”. Section 340 says “Consumers Act 2024”."
        yield address, observation, row["pdf"] + f"#page={pdf}", row["phrase"]


def financial_reference(data):
    fm = financial_markets_2023
    sources = OfficialSources(CACHE / "official", offline=True)
    original = sources.document(fm.ACT, "enacted")
    current = fm.reviewed_edition(sources, fm.ACT, str(AS_OF))
    evidence = fm.wording(sources, original, current, data["later_changes"])
    require(data["as_of"] == str(AS_OF) and data["act"] == fm.ACT and data["wording"] == evidence
            and all(data["sources"][u] == h for u, h in sources.used.items())
            and all(digest(fm.OUTPUT / name) == h for name, h in data["outputs"].items())
            and {str(p): digest(p) for p in fm.FILES} == data["dependencies"],
            "Recheck the printed regulation, the made XML, the insertion and its annotation")
    row = evidence["regulation_15_2"]
    require(row["address"] == "uksi/2023/1382/regulation/15/2" and row["print"]["pdf_page"] == 7
            and row["phrase"] == "section 409B of FSMA 2023" and row["default_edition"] == "made"
            and row["target"]["url"] == f"{BASE}ukpga/2000/8/section/409B/{AS_OF}/data.xml"
            and "reg. 9(1)(b) (with reg. 15)" in row["target_note"],
            "Check the transitional reference and its target")
    observation = "Paragraph (2) says “section 409B of FSMA 2023”. Paragraph (1) cites the 2000 Act, which contains that section."
    return row["address"], observation, row["print"]["url"] + "#page=7", row["phrase"]


def collect():
    inputs = {}
    rows = []

    def receipt(path):
        file = ROOT / path
        inputs[path] = digest(file)
        return json.loads(file.read_bytes())

    def add(source, address, observation, url, occurrence=1, *, group="followUp", check=None):
        data = receipt(source)
        if check is not None:
            require(check in json.dumps(data, ensure_ascii=False), f"Missing reviewed fragment at {address}")
        rows.append({"group": group, "address": address, "occurrence": occurrence, "observation": observation,
                     "url": url if url.startswith(BASE) else BASE + url, "receipt": source})

    initial = "reviewed-evidence.json"
    baseline = [r for r in receipt(initial) if r["group"] == "current_statutory_text"]
    seen = Counter()
    for row in baseline:
        require(row["phrase"].casefold() in row["witness_passage"].casefold(), "Witness passage changed")
        seen[row["item"]] += 1
        words = row["phrase"]
        if row["kind"] == "omitted_target":
            omitted = "201(4)" if row["id"] == "Finance225ToOmitted201" else "220(2)"
            words = f"Refers to omitted section {omitted}"
        add(initial, row["item"], words, row["evidence_url"], seen[row["item"]], group="initial")
        rows[-1]["review_id"] = row["id"]

    add("holiday-pay/source-receipts.json", "nisr/2016/49/regulation/20/3/e",
        "Annual leave calculation cites weekly rest provision 13", "nisr/2016/49/regulation/20/2026-12-11",
        check="entitlement under regulation 13, Articles 5 and 19(3)")
    smoke = "primary-2021/welsh-smoke-control-sources.json"
    for r in receipt(smoke)["literal_substitutions"]:
        count = r["after"].casefold().count("the the relevant national authority")
        require(r["repeated_words"] == count and "the the" not in r["before"].casefold(), "Recheck smoke wording")
        for n in range(1, count + 1):
            add(smoke, "ukpga/1993/11/" + r["address"], "the the relevant national authority",
                "ukpga/1993/11/schedule/1A/paragraph/4/2026-12-11", n)
            if count > 1:
                context = "must consult" if n == 1 else "considers"
                require(r["after"].casefold().split("the the relevant national authority")[n].strip().startswith(context),
                        "The location of a repeated word changed")
                rows[-1]["observation"] += " " + context
    nuclear = "primary-2022/commencement-publication.json"
    add(nuclear, "ukpga/2022/15/section/44/1/c", "Insolvency Act 1986 Act",
        "ukpga/2022/15/section/44/2026-12-11", check="Insolvency Act 1986 Act")
    add(nuclear, "ukpga/2004/20/section/170/1", "Finance in place of Financing in Act title",
        "ukpga/2004/20/section/170/2026-12-11", check="Nuclear Energy (Finance) Act 2022")
    add("primary-2018/reviewed-commencement-sources.json", "ukpga/2013/3/section/7/7/e/ii",
        "Welsh abolition Act cited as 2017 instead of 2018", "ukpga/2013/3/section/7/2026-12-11",
        check="Abolition of the Right to Buy and Associated Rights (Wales) Act 2017")
    add("primary-2014/gambling-continuation-licences/sources.json", "uksi/2014/1641/article/2/1/c",
        "Unpaired closing quotation mark", "uksi/2014/1641/article/2/2026-12-11", check="advance application”")
    add(f"{ARCHIVE}/2026-effects/dundee-road-order/sources.json", "ssi/2026/339/schedule/paragraph/1",
        "746 metres of thereby", "ssi/2026/339/pdfs/ssi_20260339_en.pdf#page=3", check="746 metres of thereby")
    climate = "primary-2016/climate-budgets/sources.json"
    # The third finding is an XML-only discrepancy and the print is correct.
    for key in ("shipping_heading", "accounting_declaration"):
        r = receipt(climate)["findings"][key]
        words = "GREENHOSE GAS" if key == "shipping_heading" else "the Welsh Ministers considers appropriate"
        require(words in r["wording"], "The climate wording changed")
        add(climate, r["provision"], words, r["print"]["url"] + "#page=5")
    renting = "primary-2016/occupation-contracts/sources.json"
    for part, fragment in (("2/6/a", "fe pe bai"), ("2A/1", ")Nid yw adran"), ("25C", "fel be bai")):
        path = "anaw/2016/1/schedule/12/paragraph/" + part
        add(renting, path + "/welsh", fragment, path + "/2026-12-11/welsh/data.xml", check=fragment)
    contract = "contract-third-party-rights/sources.json"
    require(receipt(contract)["northern_ireland_reference"]["omitted"] == [2], "Recheck omitted target")
    add(contract, "ukpga/1999/31/section/9/1", "Reference to omitted subsection (2)",
        "ukpga/1999/31/section/9/2026-12-11", check="subsections (2) and (3)")
    energy = "primary-2023/energy-commencement-sources.json"
    require([r["label"] for r in receipt(energy)["duplicate_paragraphs"]] == ["f", "f"], "Duplicate changed")
    add(energy, "ukpga/2023/52/section/334/3", "Two consecutive paragraphs labelled (f)",
        "ukpga/2023/52/section/334/2026-12-11")
    add("primary-2024/publication-findings.json", "uksi/2024/716/schedule/section53",
        "publiction", "uksi/2024/716/2026-12-11/data.xml", check="publiction")

    waiting = f"{ARCHIVE}/2024-2025-effects/ni-waiting/sources.json"
    ni = receipt(waiting)
    prohibition, exceptions, _, target, refs, _ = ni["replacement_links"]
    require((prohibition, exceptions, target, refs) == (11, 12, 13, [12, 12, 12]), "Belfast numbering changed")
    belfast = ni["prints"]["nisr/2025/97"]["url"]
    add(waiting, "nisr/2025/97/article/11", "Refers to revocations instead of waiting exceptions",
        belfast + "#page=4", group="roadOrders")
    for n, page in enumerate([5, 6, 6], 1):
        add(waiting, f"nisr/2025/97/article/12/{n}", "Exception refers to its own article",
            belfast + f"#page={page}", group="roadOrders")
    for r in ni["code_references"]:
        if r["expected"] == "actMistitled":
            add(waiting, r["item"] + "/article/" + r["article"], r["title"] + " instead of Communications Act 2003",
                ni["prints"][r["item"]]["url"] + f"#page={r['page']}", group="roadOrders")
    add("primary-2014/societies/sources.json", "ukpga/2014/14/section/150/4",
        "Schedule 3 contain provisions", "ukpga/2014/14/section/150/2026-12-11",
        group="societies", check="Schedule 3 contain provisions")
    finance = "primary-2014/reviewed-appointments/sources.json"
    sources = OfficialSources(CACHE / "official", offline=True)
    for edition in ("enacted", str(AS_OF)):
        text = sources.document("ukpga/2014/26", edition)
        assent, = text.root.iter(META + "EnactmentDate")
        require(receipt(finance)["official_source_hashes"][text.url] == text.digest
                and assent.get("Date") == "2014-07-17" and
                source_words(text, "ukpga/2014/26")["section/18/5"][0].startswith("The amendments made subsections (2) to (4)"),
                "Finance Act wording or date changed")
    starts = {n.get("id"): n.get("RestrictStartDate") for n in text.root.iter()
              if n.get("id", "").startswith("section-18-")}
    require(starts == {f"section-18-{n}": "2015-04-06" if 2 <= n <= 4 else None for n in range(1, 6)},
            "The application annotation at section 18 changed")
    add(finance, "ukpga/2014/26/section/18/5", "Missing by after made in power exercised in 2015",
        "ukpga/2014/26/section/18/2026-12-11", group="exercisedPower")
    public_audit = "primary-2013/public-audit/sources.json"
    saving = receipt(public_audit)
    phrase = "with respect that person and that sum"
    require(phrase in saving["texts"]["en"] and saving["as_of"] == str(AS_OF)
            and ["Sch. 3 para. 13", "art. 2(w)(ii)", "2013-07-04"] in saving["events"]
            and "o ran y person hwnnw" in saving["texts"]["we"], "Check the Welsh saving and commencement")
    add(public_audit, saving["address"], "Missing “to” in “with respect that person and that sum”",
        saving["prints"]["en"]["url"] + "#page=43", group="welshSaving", check=phrase)
    consent = "primary-2013/welsh-consent/sources.json"
    for address, observation, url, phrase in transplant_quotes(receipt(consent)):
        add(consent, address, observation, url, group="welshConsent", check=phrase)
    reservoir = "primary-2011/scotland-orders/reservoirs-print/sources.json"
    document = receipt(reservoir)
    require(reservoirs.verify(OfficialSources(CACHE / "official", offline=True)) == document,
            "Reservoirs evidence changed")
    add(reservoir, *reservoirs_wording(document), group="scottishAppointment", check="Scottish Minsters")
    title = "primary-2011/education-print/sources.json"
    document = receipt(title)
    subprocess.run(["lake", "build", "UKLaw.Interpretation.ProvisionLifecycle"], check=True)
    require(json.loads(json.dumps(education.run(expect=True))) == document, "Education order receipt changed")
    add(title, *education_wording(document), group="educationTitle", check=document["defined_title"])
    scotland = "primary-2010/numbering/sources.json"
    register = receipt(scotland)["scottish_register"]
    require(json.loads(json.dumps(numbering_2010.register(sources))) == register
            and register["dated"]["labels"] == ["a", "a"]
            and register["appointment"]["day"] == "2011-04-01", "Review Scottish labels and commencement")
    add(scotland, register["address"], "The notification and conditional certificate duties both carry (a)",
        register["print"]["url"] + "#page=9", group="duplicateLabels2010", check="notify")
    westminster = "primary-2010/westminster-timing/coverage.json"
    flood = receipt(westminster)["numbering"]["ukpga/2010/29"]
    require(json.loads(json.dumps(westminster_timing_2010.flood(sources))) == flood
            and flood["dated"]["labels"] == list("abcdee") and flood["territories"] == ["E", "W"]
            and flood["order"]["limited_day"] == "2010-09-01" and flood["order"]["remainder_day"] == "2010-10-01",
            "Review Flood Act labels and staged commencement")
    add(westminster, "ukpga/2010/29/section/1/2", "Both “groundwater” and “anything else” carry (e)",
        flood["printed"]["url"] + "#page=4", group="duplicateLabels2010", check="groundwater, or")
    tax = "primary-2010/loss-relief-numbering/sources.json"
    relief = receipt(tax)
    require(loss_relief_numbering_2010.verify(sources) == relief and relief["dated"]["labels"] == ["a", "a"]
            and relief["start"] == "2017-11-16" and relief["extent"] == "E+W+S+N.I."
            and relief["application_from"] == "2017-04-01" and relief["listed_correction_slips"] == 0,
            "Review the duplicated loss relief labels and their application")
    add(tax, relief["address"], "Two paragraphs carry (a) and the second refers to paragraph (a)",
        relief["print"]["url"] + "#page=207", group="duplicateLabels2010", check="mentioned in paragraph (a) exist.")
    banking = "primary-2009/banking-numbering/sources.json"
    bank = receipt(banking)
    require(banking_numbering_2009.verify(sources) == bank and bank["review_day"] == str(AS_OF)
            and bank["address"] == "ukpga/2009/1/section/26/3" and bank["dated"]["labels"] == ["a", "a"]
            and bank["order"]["limited_day"] == "2009-02-17" and bank["start"] == "2009-02-21"
            and bank["extent"] == "E+W+S+N.I." and bank["listed_correction_slips"] == 0
            and bank["print"]["pdf_page"] == 23, "Review Banking Act numbering and commencement")
    add(banking, bank["address"], "The transfer provision and the reference to section 15(1)(b) both carry (a)",
        bank["print"]["url"] + "#page=23", group="duplicateLabels2009", check="provides for the transfer of securities")
    health = "primary-2009/ni-numbering/sources.json"
    reform = receipt(health)
    require(ni_numbering_2009.verify(sources) == reform and reform["as_of"] == str(AS_OF)
            and reform["address"] == "nia/2009/1/schedule/6/paragraph/3" and reform["dated"]["labels"] == [9, 9]
            and reform["include"] is True and reform["occurrences"] == 1 and reform["print"]["pdf_page"] == 48
            and reform["appointment"]["day"] == "2009-04-01", "Review NI health amendments and commencement")
    add(health, reform["address"], "Two subparagraphs carry (9), one amending Article 18 and one omitting Article 19",
        reform["print"]["url"] + "#page=48", group="duplicateLabels2009", check="Omit Article 19 (joint committees).")
    insertion = "primary-2010/consumer-insert/sources.json"
    consumer = receipt(insertion)
    samples = consumer["receiving"]["425A_7"]
    require(json.loads(json.dumps(consumer_insert_2010.verify(sources))) == consumer
            and consumer["address"] == "ukpga/2010/28/schedule/2/paragraph/32"
            and consumer["review_day"] == str(AS_OF) and consumer["print"]["pdf_page"] == 60
            and consumer["listed_correction_slips"] == 0 and consumer["phrase"] == "or if does not have one"
            and consumer["phrase"] in consumer["dated"]["wording"] and samples[0]["contains_phrase"]
            and samples[0]["day"] == consumer["start"] == "2010-04-08"
            and samples[-1]["day"] == str(AS_OF) and not samples[-1]["contains_phrase"],
            "Check the insertion and the later removal from section 425A(7)")
    add(insertion, consumer["address"], "“or if does not have one” lacks a subject. The inserted definition was later omitted",
        consumer["print"]["url"] + "#page=60", group="spentInsertion", check=consumer["phrase"])
    fuel = "primary-2009/ni-financial-assistance/sources.json"
    example = receipt(fuel)
    payment = example["wording"]
    fragment = "link to the Northern Ireland,"
    require(ni_financial_assistance_2009.verify(sources) == example
            and payment["address"] == "nisr/2025/23/schedule/1/paragraph/2/3/c"
            and payment["dated_day"] == str(AS_OF) and payment["day"] == "2025-03-18"
            and payment["last_receipt"] == "2025-06-30" and payment["qualification"] == "historicalPaymentWindow"
            and fragment in payment["after"] and fragment in payment["literal"]
            and "link to the United Kingdom" in payment["before"] and not payment["revocations"]
            and payment["explicit_sunset"] is False, "Review the fuel payment substitution and dates")
    add(fuel, payment["address"], "The substitution leaves “link to the Northern Ireland”. The 2025 claims window has closed",
        payment["address"] + "/" + str(AS_OF), group="historicalPaymentWindow", check=fragment)
    building_review = "primary-2009/ni-timing/coverage.json"
    building = receipt(building_review)
    rebuilt = ni_timing_2009.verify(OfficialSources(CACHE / "official", offline=True))
    printed = building["prints"]["nia_20090004_en.pdf"]
    clauses = building["building"]["clauses"]
    require(json.loads(json.dumps(rebuilt)) == {k: v for k, v in building.items() if k != "outputs"}
            and building["as_of"] == str(AS_OF) and printed["pdf_page"] == 8
            and building["acts"]["nia/2009/4"]["day"] == "2009-03-02" and len(clauses) == 2,
            "Check the building repeal references and the commencement of section 15")
    for limb, article in (("1", 8), ("3", 22)):
        phrase = "the Schedule to this Order"
        require(all(c[limb].count(phrase) == 1 and f"Article {article} of the principal Order" in c[limb]
                    for c in clauses.values()), "Review the reference in section 15")
        add(building_review, f"nia/2009/4/section/15/{limb}",
            f"“{phrase}” refers to the Article {article} repeals listed in the Act’s own Schedule",
            printed["url"] + "#page=8", group="orderReference", check=phrase)
    taxes = "primary-2009/tax-appointments/sources.json"
    evidence = receipt(taxes)
    interest, business = evidence["wording"], evidence["business_wording"]
    require(tax_appointments_2009.verify(OfficialSources(CACHE / "official", offline=True)) == evidence
            and evidence["as_of"] == str(AS_OF) and interest["whole_start"] is None
            and interest["bank_payroll_start"] == "2010-08-31" and interest["land_gains_start"] == "2019-04-06"
            and business["default_start"] == "2022-02-24" and business["window_first"] == "2022-01-28"
            and business["window_end_exclusive"] == "2024-04-30", "Review the scope of the Finance Act dates")
    general = general_interest_order(sources)
    for item, phrase, page, group, note in (
        (interest, "is or is not to be take place", 60, "generalOrder",
         "General start on 6 October 2011 with an income tax qualification"),
        (business, "capitals gains tax", 183, "closedTaxPeriod", "The special measures window has closed"),
    ):
        require(item["phrase"] == phrase and item["print"]["pdf_page"] == page
                and all(item[k].count(phrase) == 1 for k in ("enacted", "dated"))
                and item["correction_linked_in_xml"] is False, "Revisit the Finance Act wording")
        add(taxes, item["address"], f"“{phrase}”. {note}", item["print"]["url"] + f"#page={page}",
            group=group, check=phrase)
        if item is interest:
            rows[-1]["general_commencement"] = general
    local = "primary-2009/local-wording/sources.json"
    local_evidence = receipt(local)
    observed = local_wording_2009.verify(OfficialSources(CACHE / "official", offline=True))
    require(observed == {k: v for k, v in local_evidence.items() if k != "outputs"},
            "Recheck the printed and dated local democracy wording")
    retained, removed = (observed["cases"][n] for n in ("67", "85"))
    require(retained["original_text"] == retained["day_text"] == "4 " + local_wording_2009.SENTENCE
            and retained["print"]["pdf_page"] == 59 and retained["status"] == "retained"
            and retained["basis"] == "uksi/2009/3318/article/4/n" and retained["start"] == removed["start"] == "2010-04-01"
            and removed["status"] == "repealed" and removed["repeal"] == "2011-11-15",
            "Review which occurrence remains in the dated Act")
    add(local, retained["path"], "“A order” should read “An order”. The same words in section 85(4) were repealed.",
        retained["print"]["url"] + "#page=59", group="indefiniteArticle", check="A order")
    publication = "tax-publications/coverage.json"
    repeated = receipt(publication)["wording"]
    require(repeated == tax_publications.repetition(OfficialSources(CACHE / "official", offline=True))
            and repeated["occurrences"] == 1 and repeated["receiving_address"] == tax_publications.TARGET,
            "Check the single insertion and both correction slips")
    add(publication, repeated["address"], "The deadline clause repeats “instead” on either side of 30 June 2026.",
        repeated["print"]["url"] + "#page=176", group="filingDeadline", check=tax_publications.PHRASE)
    rates = "income-tax-rates/coverage.json"
    singular = receipt(rates)["wording"]
    require(singular == income_tax_rates.wording(OfficialSources(CACHE / "official", offline=True))
            and singular["receiving_address"] == "ukpga/2007/3/section/11D/1/a",
            "Review the basic rate clause and defined term")
    add(rates, singular["address"], "The basic rate clause says “saving income”. The definition and parallel clauses use “savings income”.",
        singular["print"]["url"] + "#page=21", group="savingsIncome", check=income_tax_rates.PHRASE)
    finance = "primary-2021/finance-followup/coverage.json"
    notice = receipt(finance)["financial_notices"]
    require(notice == finance_followup_2021.verify(OfficialSources(CACHE / "official", offline=True))["financial_notices"]
            and notice["reporting_period_start"] is None and notice["first_end"] == "2022-03-31",
            "Review reporting period language and avoid inferring a start")
    add(finance, notice["path"], "A standalone section uses “this Schedule” to define the start of the first reporting period.",
        notice["print"]["url"] + "#page=85", group="financialNotices", check="this Schedule comes into force")
    marketing = "primary-2017/marketing-wording/coverage.json"
    registration = receipt(marketing)
    viewed = marketing_wording_2017.verify(OfficialSources(CACHE / "official", offline=True))
    require(viewed == {k: v for k, v in registration.items() if k != "outputs"}
            and viewed["whole_by"] == "2018-01-01" and not viewed["listed_correction_slips"],
            "Review printed marketing definition and correction listing")
    add(marketing, viewed["address"], "“Meaning give by” lacks the final n of “given” in the adjacent definition.",
        viewed["print"]["url"] + "#page=652", group="marketingContact", check=viewed["phrase"])
    markets = "primary-2024/digital-markets/coverage.json"
    for site, observation, source, phrase in digital_titles(receipt(markets)):
        add(markets, site, observation, source, group="digitalMarketsTitle", check=phrase)
    financial = "primary-2023/financial-markets/coverage.json"
    site, observation, source, phrase = financial_reference(receipt(financial))
    add(financial, site, observation, source, group="financialServicesReference", check=phrase)
    for row in rows:
        row["label"] = INITIAL_LABELS[row["review_id"]] if "review_id" in row else LATER_LABELS[row["address"]]
    validate(rows)
    return rows, inputs


def generate(output, expect):
    if expect is not None:
        prior = json.loads(expect.read_bytes())
        for artifact, key in (("occurrences.json", "register_sha256"), ("Checked.lean", "proof_sha256"),
                              ("REPORT.md", "report_sha256")):
            require(digest(expect.parent / artifact) == prior[key], f"Published register changed at {artifact}")
    rows, inputs = collect()
    groups = dict(Counter(r["group"] for r in rows))
    instruments = {"/".join(r["address"].split("/")[:3]) for r in rows}
    keys = [(r["address"], r["occurrence"], r["group"]) for r in rows]
    lean = ["import UKLaw.Interpretation.Commencement", "", "namespace WordingRegister", "open UKLaw UKLaw.Interpretation", "",
            "def sites : List (String × Nat × String) := ["]
    lean.append(",\n".join(f'  ("{a}", {i}, "{g}")' for a, i, g in keys))
    lean.extend(["]", "", "def addresses := sites.map (fun p => (p.1, p.2.1))",
                 "set_option maxHeartbeats 0", "example : addresses.Nodup := by decide +kernel",
                 f"example : sites.length = {len(rows)} := by decide +kernel",
                 'example : addresses[61]? = some ("ukpga/2024/13/section/116/6/a", 1) := by decide +kernel',
                 'example : addresses[62]? = some ("ukpga/2024/13/section/317", 1) := by decide +kernel',
                 'example : addresses[63]? = some ("uksi/2023/1382/regulation/15/2", 1) := by decide +kernel'])
    for group, n in groups.items():
        lean.append(f'example : (sites.filter (fun p => p.2.2 == "{group}")).length = {n} := by decide +kernel')
    lean.extend(["def instrument : Nat → List Char → List Char",
                 "  | _, [] => []", "  | 0, '/' :: _ => []", "  | n+1, '/' :: cs => '/' :: instrument n cs",
                 "  | n, c :: cs => c :: instrument n cs",
                 f'example : (addresses.map (fun p => instrument 2 p.1.toList)).eraseDups.length = {len(instruments)} := by decide +kernel',
                 '-- Section 116 excludes itself. Assume the Scottish regime applies without displacement.',
                 f'example : commencementFor .scottishParliamentAct .established (some {day_term("2011-04-12")}) .noProvision =',
                 f'  .established (.beginningOfDay {day_term("2011-04-13")}) := by decide +kernel',
                 '-- Reviewed premise for Finance Act 2014 s.18(5) alone. The 2015 order covers (2)–(4).',
                 f'example : commencement1978 .parliamentAct (some {day_term("2014-07-17")}) .noProvision =',
                 f'  .established (.beginningOfDay {day_term("2014-07-17")}) := by decide +kernel'])
    lean.append("end WordingRegister\n")
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        path = Path(temp)
        proof = path / "Checked.lean"
        proof.write_text("\n".join(lean))
        subprocess.run(["lake", "build", "UKLaw.Interpretation.Commencement"], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        register = path / "occurrences.json"
        manifest_write(register, rows)
        report = path / "REPORT.md"
        report.write_text(render(rows, instruments))
        result = {"as_of": str(AS_OF), "occurrences": len(rows), "instruments": len(instruments), "groups": groups,
                  "source_sha256": inputs, "register_sha256": digest(register), "proof_sha256": digest(proof),
                  "report_sha256": digest(report), "reader_sha256": digest(Path(__file__)),
                  "commencement_model_sha256": digest(Path("UKLaw/Interpretation/Commencement.lean"))}
        require(expect is None or result == json.loads(expect.read_bytes()), "Register replay changed")
        manifest_write(path / "coverage.json", result)
        for file in path.iterdir():
            file.replace(output / file.name)
    print(len(rows), len(instruments), groups)


def render(rows, instruments):
    lines = ["# Reviewed statutory wording on 11 December 2026", "",
             (f"**{len(rows)} occurrences across {len(instruments)} Acts and instruments** appear in the reviewed "
             "wording of provisions commenced for at least one purpose. Each row links to the official text and the local evidence. "
             "Several occurrences share one drafting cause. An exercised power may have no further practical effect."), "",
             ("This selected register excludes online-only transcription mistakes, catalogue headings, feed dates, "
             "footnotes, contested interpretations and the conflicting road order schedule labels. The Welsh shipping "
             "formula heading is included because its own text contains a spelling mistake in both editions."), "",
             ("Lean checks distinct address and occurrence pairs, instrument counts, groups and the conditional "
             "start dates of Finance Act 2014 section 18(5) and Reservoirs (Scotland) Act 2011 section 116. "
             "A [separate proof](../primary-2011/education-print/Checked.lean) checks the Education order’s "
             "transposed title and the scope of its later revocation. The [2010 numbering review](../primary-2010/numbering/REPORT.md) "
             "checks three duplicate labels against the original print and dated editions. Two more appear in the "
             "[Banking Act](../primary-2009/banking-numbering/README.md) and the [Northern Ireland health amendments]"
             "(../primary-2009/ni-numbering/REPORT.md). The latter have already changed the target legislation. "
             "The [2010 insertion](../primary-2010/consumer-insert/REPORT.md) survives in the amending text after "
             "removal of the definition from the receiving Act. The [fuel payment wording]"
             "(../primary-2009/ni-financial-assistance/REPORT.md) concerns a closed claims window. "
             "The [Northern Ireland review](../primary-2009/ni-timing/REPORT.md) treats the two references "
             "to a Schedule as one drafting issue. The [Finance Acts review](../primary-2009/tax-appointments/REPORT.md) "
             "distinguishes purpose-specific commencement from the period a tax covers. "
             "For entry 55, [S.I. 2011/2401 article 2](https://www.legislation.gov.uk/uksi/2011/2401/article/2/made) "
             "also supplies a general start on 6 October 2011, subject to paragraph (2). "
             "The [local democracy comparison](../primary-2009/local-wording/REPORT.md) counts only "
             "the occurrence retained in section 67(4). "
             "The [filing deadline](../tax-publications/REPORT.md) counts once across the instruction and "
             "the resulting insertion. The Patent Box formula discrepancy is separate. "
             "Entries 62 and 63 count the [two singular title references](../primary-2024/digital-markets/REPORT.md) "
             "at their source. Both receiving Acts reproduce them on 1 January 2025 and 11 December 2026. "
             "Entry 64 concerns a [transitional reference](../primary-2023/financial-markets/REPORT.md) "
             "in the printed and as-made text. Its application in a particular case remains open. "
             "Editorial review determines which words are defective. "
             "The proofs establish neither invalidity nor a UK-wide error rate. "
             "[Case notes](../../../research/confirmed-errors-in-force-2026-12-11.md) · "
             "[Dataset](occurrences.json) · [Lean checks](Checked.lean) · [Receipts](coverage.json)"), "",
             "| No. | Official source | Observation | Evidence |", "| ---: | --- | --- | --- |"]
    for n, r in enumerate(rows, 1):
        lines.append(f'| {n} | [{r["label"]}]({r["url"]}) | {r["observation"]} | '
                     f'[Review](../{r["receipt"]}) |')
    lines.extend(["", "## Replay", "", "Run from the project root using the pinned source cache and Poppler’s pdftotext.", "",
                  "```bash", ("uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.wording_register "
                  "--expect results/2026-12-11/wording-register/coverage.json --output .audit-cache/wording-replay"), "```", ""])
    return "\n".join(lines)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    generate(args.output, args.expect)
