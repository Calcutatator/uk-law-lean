"""Verify source evidence for the 2024 treaty and hospital parking rules."""

import argparse
import json
import re
import subprocess
from datetime import date, datetime, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .judgment_sources import VisibleHTML, plain
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import effect_record, raw_effects
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ROOT = WORK / "2024"
OUTPUT = Path("results/2026-12-11/primary-2024")
MODEL = Path("UKLaw/Legislation/Primary2024Events.lean")
HOSPITAL = ("nia/2022/24", "nia/2024/2", "nia/2026/4")
RWANDA, REPEAL = "ukpga/2024/8", "ukpga/2025/31"
TRADE, PROCUREMENT = "ukpga/2024/6", "ukpga/2023/54"
EARLY, REMAINDER, AMENDMENT = "uksi/2024/361", "uksi/2024/716", "uksi/2024/959"
UNCRC, UNCRC_ORDER, UNCRC_AMENDMENT = "asp/2024/1", "ssi/2024/13", "asp/2026/9"
UNCRC_MODEL = Path("UKLaw/Legislation/ScottishUNCRC.lean")
UNCRC_ASSENT_EXCEPTIONS = ("section/42", "section/45", "section/46", "section/47", "section/48")
UNCRC_APPOINTED_EXCEPTIONS = ("section/1", "section/2", "section/13", "section/20", "section/44", "schedule")
TRADE_EXCLUSIONS = (
    "section/1", "section/2", "section/3/1", "section/3/2", "section/3/3", "section/5/1",
    "section/5/3", "section/5/7", "section/6", "section/7", "section/8",
)
DOCUMENTS = {
    "hospital-report.html": "https://www.health-ni.gov.uk/publications/report-costs-arising-delayed-implementation-hospital-parking-charges-act",
    "rwanda-treaty.pdf": "https://assets.publishing.service.gov.uk/media/662f6eb4ce557c60ed19ad14/TS_20.2024_UK_Rwanda_Agreement_Provision_Asylum_Partnership_Shared_International_Commitments_Protection_Refugees_Migrants.pdf",
    "border-notes.html": "https://www.legislation.gov.uk/ukpga/2025/31/notes/division/7/index.htm",
    "cptpp-protocol.pdf": "https://assets.publishing.service.gov.uk/media/65d32ad20f4eb1ec90a98121/MS_2.2024_Protocol_Accession_UK_CPTPP_v1.pdf",
    "cptpp-entry.html": "https://www.mfat.govt.nz/en/trade/free-trade-agreements/free-trade-agreements-in-force/cptpp/cptpp-accession",
    "depositary-table.html": "https://www.mfat.govt.nz/en/about-us/who-we-are/treaties/comprehensive-and-progressive-agreement-for-tpp",
    "cptpp-uk-parties.html": "https://www.gov.uk/government/publications/the-uks-accession-to-cptpp-for-small-and-medium-sized-enterprises-smes/the-uks-accession-to-cptpp-for-smes",
    "procurement-716.pdf": "https://www.legislation.gov.uk/uksi/2024/716/pdfs/uksi_20240716_en.pdf",
    "procurement-959.pdf": "https://www.legislation.gov.uk/uksi/2024/959/pdfs/uksi_20240959_en.pdf",
    "jh-2025.pdf": "https://www.scotcourts.gov.uk/media/fryhm1b0/2025hcjac2-references-by-hma-in-summary-prosecutions-by-pf-dundee-against-jh-and-ll.pdf",
    "jh-supplement-2025.pdf": "https://www.scotcourts.gov.uk/media/peef0gtm/2025hcjac12-references-by-hma-in-summary-prosecutions-by-pf-dundee-against-jh-and-ll.pdf",
    "mh-2026.pdf": "https://www.scotcourts.gov.uk/media/d2qinp2f/2026saccrim8-mh-against-procurator-fiscal-glasgow.pdf",
    "stringfellow-2026.pdf": "https://www.scotcourts.gov.uk/media/zygc3i4r/2026csoh19-glasgow-city-council-against-james-j-r-stringfellow-and-others.pdf",
}


def local_capture(directory, name):
    path = directory / name
    data = path.read_bytes()
    if path.suffix == ".pdf":
        require(data.startswith(b"%PDF-"), f"Expected a PDF at {path}")
        body = subprocess.run(["pdftotext", "-layout", "-", "-"], input=data,
                              stdout=subprocess.PIPE, check=True).stdout.decode()
    else:
        parser = VisibleHTML()
        parser.feed(data.decode())
        body = "".join(parser.content)
    return body, {"url": DOCUMENTS[name], "file": name, "sha256": digest(path)}


def complete_changes(sources, feed):
    require(feed["complete"], f"A complete changes feed is required at {feed['path']}")
    changes = [effect_record(element, AS_OF) for *_, element in raw_effects(sources, feed)]
    require(len(changes) == feed["unique_entries"], f"The number of effects changed at {feed['path']}")
    return changes


def hospital_parking(sources, directory, feed):
    first, postponement, later = HOSPITAL
    requirements = {
        first: {
            "section/1/1": ("No person may impose or recover a monetary charge", "in a relevant capacity"),
            "section/1/1/a/i": ("work or employment at the hospital",),
            "section/1/1/a/ii": ("providing services at the hospital",),
            "section/1/1/b": ("as a patient",), "section/1/1/c": ("as a visitor",),
            "section/1/2/a": ("merely because the person parks a vehicle",),
            "section/1/2/b": ("transport to or from the hospital", "attending the hospital in a relevant capacity"),
            "section/1/3/a/i": ("Article 2(2) of the Health and Personal Social Services",),
            "section/1/3/a/ii": ("a Health and Social Care Trust has responsibility",),
            "section/1/3/b": ("part of the premises or facilities", "made available for use"),
            "section/1/3/c": ("whatever reasonable conditions (including restrictions) apply",),
            "section/2": ("2 years beginning with the day on which it receives Royal Assent",),
        },
        postponement: {
            "section/1/2": ("on or before 12 May 2024", "takes effect on 12 May 2026"),
            "section/1/3": ("after 12 May 2024",),
            "section/1/3/a": ("ceases having effect when this Act comes into operation",),
            "section/1/3/b": ("resumes having effect on 12 May 2026",),
            "section/2/1": ("on the day after receiving Royal Assent",),
        },
        later: {
            "section/1/2": ("remains of no effect until taking effect on the specified date",),
            "section/1/3/a": ("ceases having effect immediately",),
            "section/1/3/b": ("resumes having effect on the specified date",),
            "section/1/4": ("no later than 12 May 2029", "Department of Health may by regulations specify"),
            "section/1/5": ("laid before, and approved by a resolution of, the Assembly",),
            "section/2/1": ("within the period of 6 months beginning with the day", "prepare a report"),
            "section/2/2": ("For each complete financial year thereafter",),
            "section/2/3": ("after preparing a report",),
            "section/2/3/a": ("lay a copy of the report before the Assembly",),
            "section/2/3/b": ("publish the report",),
            "section/2/4": ("expires on the date mentioned in section 1(4)",),
            "section/3/1": ("on the day after receiving Royal Assent",),
        },
    }
    acts = {}
    for item, passages in requirements.items():
        original = sources.document(item, "enacted")
        dated = sources.document(item, str(AS_OF))
        wording = checked(original, item, passages)
        require(wording == checked(dated, item, passages), f"The hospital parking wording changed at {item}")
        acts[item] = {"original": reference(original), "dated": reference(dated),
                      "assent": read_assent(original)["day"], "passages": wording}
    old_assent, first_assent, second_assent = (date.fromisoformat(acts[item]["assent"]) for item in HOSPITAL)
    ban = old_assent.replace(year=old_assent.year + 2)
    suspension, deferral = (day + timedelta(days=1) for day in (first_assent, second_assent))
    require((ban, suspension, deferral) == (date(2024, 5, 12), date(2024, 5, 17), date(2026, 5, 7)),
            "The hospital parking chronology needs review")
    changes = complete_changes(sources, feed)
    require(all(r["affecting_act"] == later and r["type"] == "coming into force" for r in changes),
            "A later effect on the hospital parking deferral was recorded")
    report, publication = local_capture(directory, "hospital-report.html")
    shown = re.search(r"published:\s*(\d{1,2} \w+ \d{4})", plain(report))
    require(shown is not None and "prepared in accordance with section 2" in plain(report),
            "The hospital parking cost report needs review")
    return {"acts": acts, "ban_start": ban.isoformat(), "suspension": suspension.isoformat(),
            "scheduled_resumption": "2026-05-12", "deferral": deferral.isoformat(), "days_of_initial_ban": (suspension - ban).days,
            "specification_limit": "2029-05-12", "first_report_preparation_last_day": "2026-11-06",
            "report": publication, "report_publication_day": datetime.strptime(shown[1], "%d %B %Y").date().isoformat(),
            "preparation_day": None, "appointment_day": None, "2026_changes_feed": feed}


def rwanda(sources, directory, feed):
    act = sources.document(RWANDA, "enacted")
    terms = checked(act, RWANDA, {
        "section/2/1": ("must conclusively treat the Republic of Rwanda as a safe country",),
        "section/2/3": ("must not consider a review of, or an appeal against",),
        "section/2/4/a": ("send a person to another State in contravention",),
        "section/2/4/b": ("will not receive fair and proper consideration",),
        "section/2/4/c": ("will not act in accordance with the Rwanda Treaty",),
        "section/4/1/b": ("compelling evidence relating specifically to the person’s particular individual circumstances",),
        "section/4/2": ("does not permit a decision-maker to consider", "send the person in question to another State"),
        "section/4/4": ("before the review or appeal is determined", "real, imminent and foreseeable risk of serious and irreversible harm"),
        "section/5/2": ("only a Minister of the Crown",),
        "section/5/3": ("must not have regard to the interim measure",),
        "section/5/4/a": ("does not include the Illegal Migration Act 2023",),
        "section/5/4/b": ("a Minister of the Crown acting in person",),
        "section/9/1": ("extends to England and Wales, Scotland and Northern Ireland, subject as follows",),
        "section/9/2": ("Any amendment made by this Act has the same extent",),
        "section/10/1": ("on the day on which the Rwanda Treaty enters into force",),
        "section/10/2": ("made on or after the day", "irrespective of when the person arrived"),
    })
    amending_sections = [e.get("id") for e in act.root.iter(LEG + "P1") if list(e.iter(LEG + "BlockAmendment"))]
    require(amending_sections == ["section-7"], "The sections needing separate extent review changed")
    treaty, instrument = local_capture(directory, "rwanda-treaty.pdf")
    entry = re.search(r"agreement entered into force (\d{1,2} \w+ \d{4})", plain(treaty)[:2000])
    require(entry is not None and "cp 1078" in plain(treaty)[:2000], "Treaty Series confirmation of entry is missing")
    start = datetime.strptime(entry[1], "%d %B %Y").date().isoformat()
    later = sources.document(REPEAL, "enacted")
    dated = sources.document(REPEAL, str(AS_OF))
    repeal_tests = {
        "section/40": ("The Safety of Rwanda (Asylum and Immigration) Act 2024 is repealed.",),
        "section/41/1": ("provisions of the Illegal Migration Act 2023 are repealed",),
        "section/65/3": ("on the day on which this Act is passed",),
        "section/65/3/a": ("sections 40 to 42",),
    }
    repeal_terms = checked(later, REPEAL, repeal_tests)
    require(repeal_terms == checked(dated, REPEAL, repeal_tests), "The repeal or commencement wording changed")
    ending = read_assent(later)["day"]
    repeals = [r for r in complete_changes(sources, feed) if r["type"] != "coming into force"]
    require(len(repeals) == 1, "The Safety of Rwanda Act has an unexpected later effect")
    rule, = repeals
    require((rule["type"], rule["affected_label"], rule["affecting_act"], rule["affecting_label"])
            == ("repealed", "Act", REPEAL, "s. 40") and [s["day"] for s in rule["stages"]] == [ending],
            "The full repeal effects record needs review")
    notes, note_source = local_capture(directory, "border-notes.html")
    swap = re.search(r"repeal of the provisions of the illegal migration act 2023 \(section (\d+)\).*?"
                     r"the repeal of the safety of rwanda \(asylum and immigration\) act 2024 \(section (\d+)\)",
                     plain(notes))
    require(swap is not None and tuple(map(int, swap.groups())) == (40, 41), "The explanatory notes no longer show the transposition")
    return {"act_xml": reference(act), "passages": terms, "treaty": instrument, "start_day": start, "repeal_day": ending,
            "repeal_source": reference(later), "dated_repeal_source": reference(dated), "repeal_passages": repeal_terms,
            "repeal_effect_uri": rule["attributes"]["URI"], "amending_sections": ["section/7"],
            "notes": note_source, "note_paragraph": 286,
            "repeal_sections_in_notes": {"illegal_migration": 40, "rwanda": 41},
            "operative_repeal_sections": {"illegal_migration": 41, "rwanda": 40}}


def procurement_appointments(sources, directory):
    early, rest, amendment = (sources.document(i, "made") for i in (EARLY, REMAINDER, AMENDMENT))
    revised = sources.document(REMAINDER, str(AS_OF))
    require(all(PROCUREMENT in enabling_sources(c)[1] for c in (early, rest, amendment)),
            "A procurement commencement instrument cites a different enabling Act")
    terms = checked(early, EARLY, {
        "regulation/2": ("come into force the day after the day on which these Regulations are made",),
        "regulation/2/s": ("Schedule 2", "paragraphs 2(6), 3(3) and 6(4) and (5)"),
        "regulation/2/u": ("Schedule 9",),
    })
    _, anchors = official_evidence(sources, {early.url: early.digest}, AS_OF)
    made, basis = verified_making_day(anchors[EARLY], AS_OF)
    require(made is not None, "The original order's printed making date is unresolved")
    appointed = made + timedelta(days=1)
    old_term = checked(rest, REMAINDER, {"regulation/2/2": ("28th October 2024",)})
    new_term = checked(revised, REMAINDER, {"regulation/2/2": ("24th February 2025",)})
    change = checked(amendment, AMENDMENT, {"regulation/2/2": ("28th October 2024", "24th February 2025")})
    for c in (rest, revised):
        require("Schedule 2, to the extent that it is not already in force." in source_words(c, REMAINDER)["schedule"],
                f"The remaining scope of Schedule 2 changed at {c.url}")
    typo = "Section 53 (contract details notices and publiction of contracts)."
    require(all(typo in source_words(c, REMAINDER)["schedule"] for c in (rest, revised)),
            "The printed section 53 description needs review")
    title = sources.document(PROCUREMENT, "enacted")
    require("Contract details notices and publication of contracts" in "".join(title.root.itertext()),
            "The Procurement Act heading needs review")
    notes = []
    for name in ("procurement-716.pdf", "procurement-959.pdf"):
        pdf, captured = local_capture(directory, name)
        rows = re.findall(r"^\s*((?:Section|Schedule) \d+(?: \(partially\))?)\s+(\d+\.\d+\.\d{4})\s+2024/361\s*$",
                          pdf, re.MULTILINE)
        require(len(rows) == 21 and len({label for label, _ in rows}) == 21
                and {label for label, _ in rows if label.startswith("Schedule")} == {
                    "Schedule 1", "Schedule 2 (partially)", "Schedule 4 (partially)", "Schedule 9"},
                f"The explanatory table needs review in {name}")
        dates = {datetime.strptime(d, "%d.%m.%Y").date() for _, d in rows}
        require(dates == {made} and made != appointed, f"The table's date discrepancy changed in {name}")
        notes.append({"source": captured, "day_shown": made.isoformat(), "labels": [label for label, _ in rows]})
        if name == "procurement-716.pdf":
            require(plain(typo) in plain(pdf), "The original print differs from the schedule's description")
    return {"no_2": reference(early), "no_2_passages": terms, "making_day": made.isoformat(), "making_day_basis": basis,
            "schedule_9_day": appointed.isoformat(), "schedule_2_partial_day": appointed.isoformat(),
            "schedule_2_remainder_day": "2025-02-24", "schedule_2_early_parts": ["2(6)", "3(3)", "6(4)", "6(5)"],
            "no_3": reference(rest), "dated_no_3": reference(revised), "no_3_original_appointment": old_term,
            "no_3_revised_appointment": new_term, "amending_order": reference(amendment), "amendment": change,
            "explanatory_tables": notes, "statutory_description": typo, "parent_act": reference(title)}


def trade_accession(sources, directory):
    original = sources.document(TRADE, "enacted")
    dated = sources.document(TRADE, str(AS_OF))
    terms = {
        "section/4/10/a": ("submitted on or after the day on which those amendments come into force",),
        "section/4/10/b": ("name-change application", "submitted on or after that day"),
        "section/4/11/a": ("generic name should not have been registered", "before or after"),
        "section/4/11/b": ("conflict with trade mark", "only in a case where"),
        "section/5/4": ("performances taking place before, on or after the commencement date",),
        "section/5/5/a": ("before the commencement date",),
        "section/5/5/b": ("in pursuance of arrangements made before that date",),
        "section/5/6/a": ("agreement that purports to exclude or restrict the right",),
        "section/5/6/b": ("exclusion, restriction or prevention is of no effect",),
        "section/5/8": ("“commencement date” means the date on which subsection (2) comes into force",),
        "section/7/1": ("the day on which the CPTPP enters into force for the United Kingdom", "subject as follows"),
        "section/7/2": ("on the day on which this Act is passed",),
        "section/7/2/a": ("section 1",), "section/7/2/b": ("section 2",),
        "section/7/2/c": ("section 5(3) and (7)", "section 5(1) so far as it relates to section 5(3)"),
        "section/7/2/d": ("section 6",), "section/7/2/e": ("this section",), "section/7/2/f": ("section 8",),
        "section/7/3": ("Section 3(2)", "section 3(1) so far as it relates to that provision", "Schedule 2 to the Procurement Act 2023"),
        "section/7/4": ("Section 3(3)", "section 3(1) so far as it relates to that provision", "Schedule 9 to the Procurement Act 2023"),
    }
    passages = checked(original, TRADE, terms)
    require(passages == checked(dated, TRADE, terms), "The treaty-linked and substantive clauses changed")
    protocol, protocol_source = local_capture(directory, "cptpp-protocol.pdf")
    entry_clause = plain(protocol).split("article 21: entry into force", 1)[1]
    require(all(s in entry_clause for s in ("within a period of 15 months", "at least six parties", "60 days after the expiry of that period",
                                           "60 days after the date on which that party has notified the depositary")),
            "Article 21 of the UK accession protocol needs review")
    entry, entry_source = local_capture(directory, "cptpp-entry.html")
    found = re.search(r"on (\d{1,2} \w+ \d{4}), the protocol on the accession.*?\(the protocol\) entered into force", plain(entry))
    require(found is not None, "The Depositary's announcement of UK entry is missing")
    start = datetime.strptime(found[1], "%d %B %Y").date().isoformat()
    table, table_source = local_capture(directory, "depositary-table.html")
    accession_table = plain(table).split("accession protocol of the united kingdom to cptpp", 1)[1]
    start_table = accession_table.split("list of participating states", 1)[1].split("the english, french and spanish texts", 1)[0]
    parties = ("australia", "brunei darussalam", "canada", "chile", "japan", "malaysia", "mexico", "new zealand",
               "peru", "singapore", "united kingdom", "viet nam")
    rows = {}
    for party in parties:
        shown = re.search(rf"{party} (\d{{2}}/\d{{2}}/\d{{4}}) (\d{{2}}/\d{{2}}/\d{{4}}) (\d{{2}}/\d{{2}}/\d{{4}})", start_table)
        require(shown is not None, f"The Depositary's row for {party} is missing")
        rows[party] = dict(zip(("signed", "ratified", "entry_shown"),
                               (datetime.strptime(d, "%d/%m/%Y").date().isoformat() for d in shown.groups())))
    days = sorted(row["ratified"] for party, row in rows.items() if party != "united kingdom")
    signatures = {r["signed"] for r in rows.values()}
    require(signatures == {"2023-07-16"} and days[5] < "2024-10-16" < days[-1], "The Article 21 trigger evidence needs review")
    commercial, dbt = local_capture(directory, "cptpp-uk-parties.html")
    dates = {}
    for party in parties:
        if party == "united kingdom":
            continue
        display = {"brunei darussalam": "brunei", "viet nam": "vietnam"}.get(party, party)
        reported = re.search(rf"{display}: (\d{{1,2}} \w+ \d{{4}})", plain(commercial))
        require(reported is not None, f"The UK dates omit {display}")
        dates[party] = datetime.strptime(reported[1], "%d %B %Y").date().isoformat()
    differences = {p: {"dbt_or_entry_announcement": day, "nz_general_treaties_table": rows[p]["entry_shown"]}
                   for p, day in {**dates, "united kingdom": start}.items() if rows[p]["entry_shown"] != day}
    return {"act_xml": reference(original), "dated_act_xml": reference(dated), "passages": passages,
            "assent_day": read_assent(original)["day"], "start_day": start, "ordinary_exclusions": list(TRADE_EXCLUSIONS),
            "protocol": protocol_source, "nz_announcement": entry_source, "nz_table": table_source,
            "uk_trade_guidance": dbt, "deposited_day_shown": rows["united kingdom"]["ratified"],
            "sixth_party_day_shown": days[5], "all_party_route_cannot_apply_by_cutoff": days[-1] > "2024-10-16",
            "nz_table_rows": rows, "dbt_party_dates": dates, "published_date_disagreements": differences,
            "procurement": procurement_appointments(sources, directory)}


def scottish_uncrc(sources, directory, feed, order_feed, amendment_feed):
    original = sources.document(UNCRC, "enacted")
    dated = sources.document(UNCRC, str(AS_OF))
    statements = {
        "section/1/2": ("rights and obligations", "set out in the schedule"),
        "section/1/3": ("subject to any reservations, objections or interpretative declarations",),
        "section/6/1": ("unlawful (subject to subsection (4))", "in connection with a relevant function"),
        "section/6/2/a": ("within the legislative competence of the Scottish Parliament",),
        "section/6/2/b/i": ("an Act of the Scottish Parliament",),
        "section/6/2/b/ii": ("originally made wholly under a relevant enabling power",),
        "section/6/2/b/iii/A": ("originally made under the relevant enabling power",),
        "section/6/2/b/iii/B": ("inserted into the instrument by an Act of the Scottish Parliament", "subordinate legislation made under a relevant enabling power"),
        "section/6/2/b/iv": ("a rule of law not created by an enactment",),
        "section/6/3": ("unless the provision was inserted by an enactment of a kind that is not mentioned",),
        "section/6/4": ("required or entitled to act in that way by words",),
        "section/6/4/a": ("are not contained in an enactment of a kind mentioned in subsection (2)(b)",),
        "section/6/4/b": ("inserted into it by an enactment of a kind that is not mentioned",),
        "section/6/5/a/ii": ("a court or tribunal",),
        "section/6/5/b": ("does not include the Scottish Parliament",),
        "section/6/6": ("contract or other arrangement with a public authority",),
        "section/6/7": ("solely because they are not publicly funded",),
        "section/6/8": ("if the nature of the act is private",),
        "section/7/4": ("whenever the act took place", "brought by or at the instigation of a public authority"),
        "section/7/9": ("before the end of the period of 1 year",),
        "section/7/10": ("stricter time limit",),
        "section/7/11": ("under the age of 18 is to be disregarded",),
        "section/7/12": ("if it considers it equitable to do so",),
        "section/8/1": ("within its powers", "effective, just and appropriate"),
        "section/8/2": ("power to award damages in civil proceedings",),
        "section/8/3": ("must consider whether the award of damages", "necessary to provide just satisfaction"),
        "section/8/5": ("no award of damages is to be made to the Commissioner",),
        "section/9/1/a": ("in so far as it is practicable to do so",),
        "section/9/1/a/i": ("the manner that the child prefers",),
        "section/9/1/b": ("taking into account the child’s age and maturity",),
        "section/9/3": ("presumed to be capable of forming a view",),
        "section/42/2": ("regarded as conferred only by the modified enactment",),
        "section/47/1": ("on the day after Royal Assent",),
        **{f"section/47/1/{letter}": (p.replace("/", " "),) if p != "section/47" else ("this section",)
           for letter, p in zip("abcde", UNCRC_ASSENT_EXCEPTIONS, strict=True)},
        "section/47/2": ("The other provisions of this Act come into force",),
        "section/47/2/a": ("end of a period of 6 months beginning with the day of Royal Assent",),
        "section/47/2/b": ("on such earlier day as the Scottish Ministers may by regulations appoint",),
    }
    words = checked(original, UNCRC, statements)
    require(words == checked(dated, UNCRC, statements), "The displayed Scottish UNCRC passages changed")
    order = sources.document(UNCRC_ORDER, "made")
    require(UNCRC in enabling_sources(order)[1], "The UNCRC commencement instrument cites a different enabling Act")
    require(not complete_changes(sources, order_feed), "The UNCRC commencement instrument has recorded later effects")
    appointment = checked(order, UNCRC_ORDER, {
        "regulation/2": ("31 January 2024 is the appointed day",),
        **{f"regulation/2/{letter}": (p.replace("/", " ") if p != "schedule" else "the schedule",)
           for letter, p in zip("abcdef", UNCRC_APPOINTED_EXCEPTIONS, strict=True)},
    })
    changes = complete_changes(sources, feed)
    earlier = [r for r in changes if r["type"] == "coming into force" and r["affecting_act"] != UNCRC]
    require({(r["affecting_act"], r["affecting_label"], r["affected_label"], tuple(s["day"] for s in r["stages"]))
             for r in earlier} == {(UNCRC_ORDER, "reg. 2", p.replace("section/", "s. ") if p != "schedule" else "sch.",
                                     ("2024-01-31",)) for p in UNCRC_APPOINTED_EXCEPTIONS} and len(earlier) == 6,
            "The UNCRC earlier-appointment records changed")
    labelled = {r["affected_label"]: r for r in changes if r["type"] == "coming into force"
                and r["affecting_act"] == UNCRC and r["affecting_label"] == "s. 47(2)(a)"}
    require(all([s["day"] for s in labelled[f"s. {n}"]["stages"]] == ["2024-07-16"] for n in (6, 7, 8, 9)),
            "The July commencement entries differ")
    amendment = sources.document(UNCRC_AMENDMENT, "enacted")
    amendment_terms = checked(amendment, UNCRC_AMENDMENT, {
        "section/3/2/a": ("for “subsection (4)” insert “sections 6A and 6B”",),
        "section/3/2/b": ("subsection (4) is repealed",),
        "section/5/2": ("Sections 1 and 3", "Scottish Ministers may by regulations appoint"),
        "section/5/3/b": ("different provision for different purposes",),
    })
    inserted, = (text(node) for node in amendment.root.iter(LEG + "BlockAmendment")
                 if text(node).startswith("No unlawfulness where incompatible action or failure to act relies on UK enactment"))
    require(all(s in inserted for s in ("No unlawfulness where incompatible action or failure to act relies on Scottish enactment",
                                       "Act of the Scottish Parliament to which section 29 applies",
                                       "Scottish statutory instrument to which section 30 applies",
                                       "disregarding any possibility of revocation", "prevents removal of the incompatibility")),
            "The prospective Scottish exceptions need review")
    amend_stages = [r for r in complete_changes(sources, amendment_feed) if r["affected_label"] == "s. 3"]
    require(len(amend_stages) == 1 and all(not s["day"] for s in amend_stages[0]["stages"])
            and "section/6A" not in source_words(dated, UNCRC), "An appointment of the new exceptions needs review")

    case_requirements = {
        "jh-2025.pdf": ("[2025] hcjac 2", "17 january 2025", "[46]",
                        ("advocate when deciding whether or not to prosecute a child", "there is no such dictation in the present context")),
        "jh-supplement-2025.pdf": ("[2025] hcjac 12", "20 february 2025", "[2]",
                                   ("error related to the definition of a “child”", "section 307 of the 1995 act")),
        "mh-2026.pdf": ("[2026] sac (crim) 8", "2 april 2026", "[68]",
                        ("nhos are a creation of the 1995 act", "neither exercising a discretion nor carrying out a relevant function")),
        "stringfellow-2026.pdf": ("[2026] csoh 19", "5 march 2026", "[108]",
                                  ("as a housing authority the pursuer is acting in connection with a relevant function",
                                   "common law declarator and order removal of the defenders",
                                   "public authority acting in connection with a relevant function")),
    }
    judgments = {}
    for name, (citation, judgment_day, paragraph, fragments) in case_requirements.items():
        body, receipt = local_capture(directory, name)
        document = plain(body)
        start = document.index(paragraph)
        require(citation in document[:2000] and judgment_day in document[:2000]
                and all(part in document[start:start+6200] for part in fragments), f"The judicial reading needs review in {name}")
        judgments[name] = dict(receipt, citation=citation, paragraph=int(paragraph.strip("[]")),
                               judgment_day=datetime.strptime(judgment_day, "%d %B %Y").date().isoformat())
    return {"act_xml": reference(original), "dated_act_xml": reference(dated), "assent": read_assent(original)["day"],
            "passages": words, "early_order": reference(order), "early_terms": appointment, "early_order_changes": order_feed,
            "assent_exceptions": list(UNCRC_ASSENT_EXCEPTIONS), "appointed_exceptions": list(UNCRC_APPOINTED_EXCEPTIONS),
            "ordinary_day": "2024-07-16", "appointment_day": "2024-01-31", "judgments": judgments,
            "later_amendment": reference(amendment), "amendment_terms": amendment_terms, "new_exceptions": inserted,
            "amendment_feed": amendment_feed, "replacement_appointment_day": None, "model_sha256": digest(UNCRC_MODEL)}


def verify(output, directory, manifest, order_changes, commencement):
    sources = OfficialSources(CACHE / "official", offline=True)
    feed = next(f for f in commencement["feed_intake"] if f["path"] == f"/changes/affected/{HOSPITAL[-1]}/data.feed")
    hospital = hospital_parking(sources, directory, feed)
    safety = rwanda(sources, directory, manifest["acts"][RWANDA]["effects"])
    trade = trade_accession(sources, directory)
    amendment_feed = next(f for f in commencement["feed_intake"] if f["path"] == f"/changes/affected/{UNCRC_AMENDMENT}/data.feed")
    uncrc = scottish_uncrc(sources, directory.parent / "uncrc", manifest["acts"][UNCRC]["effects"],
                           order_changes["orders"][UNCRC_ORDER], amendment_feed)
    procurement = trade["procurement"]
    d = day_term
    output.mkdir(parents=True, exist_ok=True)
    proof = output / "StatutoryEvents.lean"
    proof.write_text(f"""import UKLaw.Legislation.Primary2024Events
import UKLaw.Legislation.ScottishUNCRC

open Std.Time UKLaw UKLaw.Primary2024Events

example : HospitalParking.originalAssent = {d(hospital['acts'][HOSPITAL[0]]['assent'])} ∧
    HospitalParking.originalBanDay = {d(hospital['ban_start'])} ∧
    HospitalParking.firstAssent = {d(hospital['acts'][HOSPITAL[1]]['assent'])} ∧
    HospitalParking.firstPostponementDay = {d(hospital['suspension'])} ∧
    HospitalParking.originalBanDay.addDays {hospital['days_of_initial_ban']} = HospitalParking.firstPostponementDay ∧
    HospitalParking.secondAssent = {d(hospital['acts'][HOSPITAL[2]]['assent'])} ∧
    HospitalParking.secondPostponementDay = {d(hospital['deferral'])} ∧
    HospitalParking.firstCostReportPreparationLastDay = {d(hospital['first_report_preparation_last_day'])} ∧
    compare HospitalParking.firstCostReportPreparationLastDay {d(hospital['report_publication_day'])} = .lt := by decide +kernel

example : SafetyOfRwanda.treatyEntry = {d(safety['start_day'])} ∧
    SafetyOfRwanda.repealDay = {d(safety['repeal_day'])} ∧
    ({safety['repeal_sections_in_notes']['rwanda']} : Nat) ≠ {safety['operative_repeal_sections']['rwanda']} ∧
    ({safety['repeal_sections_in_notes']['illegal_migration']} : Nat) ≠ {safety['operative_repeal_sections']['illegal_migration']} := by decide +kernel

example : TradeAccession.tradeActAssent = {d(trade['assent_day'])} ∧
    TradeAccession.ukEntryDay = {d(trade['start_day'])} ∧
    TradeAccession.entryAfterSixNotifications TradeAccession.signingDay {d(trade['deposited_day_shown'])}
      {d(trade['sixth_party_day_shown'])} = TradeAccession.ukEntryDay ∧
    TradeAccession.laterPartyEntry {d(trade['nz_table_rows']['mexico']['ratified'])} = TradeAccession.ukPublishedPartyEntry .mexico ∧
    TradeAccession.laterPartyEntry {d(trade['nz_table_rows']['canada']['ratified'])} = TradeAccession.ukPublishedPartyEntry .canada := by decide +kernel

example : ({d(procurement['making_day'])} : PlainDate).addDays 1 = TradeAccession.procurementSchedule9Day ∧
    TradeAccession.procurementSchedule9Day = {d(procurement['schedule_9_day'])} ∧
    TradeAccession.procurementSchedule2PartialDay = {d(procurement['schedule_2_partial_day'])} ∧
    TradeAccession.procurementSchedule2RemainderDay = {d(procurement['schedule_2_remainder_day'])} ∧
    TradeAccession.procurementSchedule9Day ≠ {d(procurement['explanatory_tables'][0]['day_shown'])} ∧
    TradeAccession.procurementSchedule9Day ≠ {d(procurement['explanatory_tables'][1]['day_shown'])} := by decide +kernel

open UKLaw.ScottishUNCRC

example : assent2024 = {d(uncrc['assent'])} ∧ definitionsDay = {d(uncrc['appointment_day'])} ∧
    ordinaryDay = {d(uncrc['ordinary_day'])} := by decide +kernel

example : sectionSixUnlawfulness {d(uncrc['judgments']['jh-2025.pdf']['judgment_day'])}
      .originalException .otherPublicAuthority .established .unverified .ruledOut .unverified = .established .unverified ∧
    sectionSixUnlawfulness {d(uncrc['judgments']['mh-2026.pdf']['judgment_day'])} .originalException .courtOrTribunal
      (relevantFunction .established (conferralByInsertedWords .unitedKingdomParliament .scottishParliament))
      .unverified .unverified .unverified = .established .ruledOut ∧
    relevantFunction .established .nonStatutoryRule = .established ∧
    compare ordinaryDay {d(uncrc['judgments']['stringfellow-2026.pdf']['judgment_day'])} = .lt := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"as_of": str(AS_OF), "hospital": hospital, "rwanda": safety, "cptpp": trade, "uncrc": uncrc,
            "model_sha256": digest(MODEL), "proof_sha256": digest(proof), "parser_sha256": digest(Path(__file__))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=ROOT / "sources.json")
    parser.add_argument("--order-changes", type=Path, default=ROOT / "order-changes.json")
    parser.add_argument("--directory", type=Path, default=ROOT / "events")
    parser.add_argument("--commencement", type=Path, default=OUTPUT.parent / "primary-commencement" / "commencements.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(args.output, args.directory, json.loads(args.capture.read_bytes()), json.loads(args.order_changes.read_bytes()),
                     json.loads(args.commencement.read_bytes()))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The 2024 event source replay differs")
    json_file(args.output / "statutory-event-sources.json", receipt)


if __name__ == "__main__":
    main()
