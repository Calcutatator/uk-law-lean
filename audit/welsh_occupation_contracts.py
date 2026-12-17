"""Verify the Welsh occupation-contract transition and the first electrical report rules."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .judgment_sources import verify_judgment
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ACT = "anaw/2016/1"
APPOINTMENT, CONVERSION_AMENDMENT, STATEMENTS = "wsi/2022/906", "wsi/2022/795", "wsi/2023/556"
POSSESSION_AMENDMENT = "asc/2021/3"
CARE, FITNESS, FITNESS_AMENDMENT, SUPPLEMENT = "wsi/2018/195", "wsi/2022/6", "wsi/2022/1076", "wsi/2022/23"
OUTPUT = Path("results/2026-12-11/primary-2016/occupation-contracts")
COURT = CACHE / "primary-cohorts" / "2016" / "occupation-judgments"
AMENDMENT_PRINT = COURT.parent / "occupation-wsi-2022-795-mi.pdf"
POSSESSION_PRINT = COURT.parent / "occupation-asc-2021-3-mi.pdf"
MODEL = Path("UKLaw/Legislation/WelshOccupationContracts.lean")

JUDGMENTS = (
    {
        "file": "coastalTna.html", "citation": "[2024] EWHC 2831 (Ch)",
        "date": "2024-11-08", "printed_date": "8 November 2024",
        "url": "https://caselaw.nationalarchives.gov.uk/ewhc/ch/2024/2831",
        "sha256": "60165e34a1b498edf7e8c1431f6b1f81554a03b5492eb235556e7f3f730059de",
        "pins": [
            {"location": "para 127", "phrase": "by 14 December 2023, which was the deadline set by the legislation"},
            {"location": "para 160", "phrase": "not required to pay rent until the date when the ECRs were, eventually, provided"},
            {"location": "para 249", "phrase": "directly or indirectly served Flat 1 (which seems to be accepted)"},
        ],
    },
    {
        "file": "beaconTna.html", "citation": "[2025] EWHC 2477 (Ch)",
        "date": "2025-10-02", "printed_date": "2 October 2025",
        "url": "https://caselaw.nationalarchives.gov.uk/ewhc/ch/2025/2477",
        "sha256": "bcd40f9230551dd7e0a9b67a0ad2fc443ea102d74143918979937fdbe50fed40",
        "pins": [
            {"location": "para 34", "phrase": "Mrs Mitchell would have paid her rent even if she had known of her mistake"},
            {"location": "para 71", "phrase": "the mistake in this case was not causative of the defendants' payment of rent"},
        ],
    },
)

ENGLISH = {
    "section/7/1/b": ("rent or other consideration is payable",),
    "section/7/2/b": ("the individual the right to occupy a dwelling as a home",),
    "section/7/3/b": ("one or more of them", "right to occupy a dwelling as a home"),
    "section/7/6": ("has not reached the age of 18",),
    "section/9/1/b": ("other than a fully mutual housing association or a co-operative housing association",),
    "section/9/1/c": ("private registered provider of social housing",),
    "section/9/3": ("comprised in a housing co-operative agreement",),
    "section/11/1": ("is a secure contract unless",),
    "section/11/2/b": ("before or at the time the contract is made", "section 13"),
    "section/12/1": ("continues as a secure contract",),
    "section/12/2": ("transfer under section 62 or 66", "continues as a standard contract"),
    "section/12/3/b": ("replaced with a secure contract",),
    "section/13/2": ("right to apply for a review under section 14",),
    "section/17/1": ("is a standard contract unless, before or at the time",),
    "section/31/1": ("period of 14 days starting with the occupation date",),
    "section/31/2/b": ("if later", "becomes aware that the identity of the contract-holder has changed"),
    "section/91/1": ("fixed term standard contract made for a term of less than seven years",),
    "section/94/3/b": ("treated as if it were unfit for human habitation",),
    "section/239/1": ("On and after the appointed day", "tenancy or licence (whenever made)"),
    "section/240/1": ("existed immediately before the appointed day", "as if it were made on the appointed day"),
    "section/240/5/a": ("incompatible with a fundamental provision incorporated",),
    "section/240/5/b": ("because of an enactment repealed or revoked under this Act",),
    "section/240/6": ("except to the extent that they are incompatible with the existing terms",),
    "section/242": ("the day appointed under section 257 as the day on which section 239 comes into force",),
    "section/245": ("entitled to begin occupying the dwelling",),
    "section/246/1": ("means a dwelling which is", "in Wales"),
    "section/246/1/a": ("does not include any structure or vehicle which is capable of being moved",),
    "section/257/1": ("the day after the day on which this Act receives Royal Assent",),
    "section/257/2": ("a day appointed by the Welsh Ministers",),
    "schedule/2/paragraph/1/1/a": ("other than the person with whom it is made",),
    "schedule/2/paragraph/1/2": ("because no rent or other consideration is payable",),
    "schedule/2/paragraph/1/3": ("before or at the time when the tenancy or licence is made",),
    "schedule/2/paragraph/3/1": ("not an occupation contract unless the notice condition is met",),
    "schedule/2/paragraph/7/2": ("if all the persons with whom it is made are excluded",),
    "schedule/2/paragraph/7/3/k/i": ("section 4 (accommodation) or Part 6",),
    "schedule/2/paragraph/11": ("unless the authority is satisfied that it owes a duty", "section 75(1)"),
    "schedule/2/paragraph/12/2": ("until immediately after the end of the notification period",),
    "schedule/2/paragraph/12/3": ("before the end of the notification period", "notice that it is an occupation contract"),
    "schedule/2/paragraph/12/4": ("period of 12 months starting with",),
    "schedule/2/paragraph/13/1": ("landlord intends", "not to be subject to an occupation contract"),
    "schedule/2/paragraph/13/2": ("immediately after the end of that period",),
    "schedule/2/paragraph/14/5/a/ii": ("taking the earliest of those dates",),
    "schedule/2/paragraph/15/2": ("not be extended by more than three months",),
    "schedule/12/paragraph/1/1": ("period of two months starting with the appointed day",),
    "schedule/12/paragraph/2/1": ("as if paragraphs 3(2)(b) and 4 (care institutions) were omitted",),
    "schedule/12/paragraph/2/2": ("as if paragraphs 3(2)(c) and 5 (temporary expedients) were omitted",),
    "schedule/12/paragraph/2/2A": ("as if paragraph 7(3)(k)(i) of that Schedule were omitted",),
    "schedule/12/paragraph/2/3": ("before the end of the initial notice period",),
    "schedule/12/paragraph/2/4": ("as having become an occupation contract on the appointed day",),
    "schedule/12/paragraph/2/5/a": ("a tenancy which existed immediately before the appointed day",),
    "schedule/12/paragraph/2/6/a": ("subsection (1)(b)", "were omitted"),
    "schedule/12/paragraph/2A/1/a": ("the licensee was aged 16 or 17",),
    "schedule/12/paragraph/2A/1/b/ii": ("an assured agricultural occupancy",),
    "schedule/12/paragraph/3/1": ("as if the landlord were a community landlord",),
    "schedule/12/paragraph/4/1": ("before the end of the initial notice period",),
    "schedule/12/paragraph/4/3": ("notice under section 17(1)", "before the end of the initial notice period"),
    "schedule/12/paragraph/11/1": ("period of six months starting with the appointed day",),
    "schedule/12/paragraph/11/1A": ("before 1 June 2023", "there were substituted “1 June 2023”"),
    "schedule/12/paragraph/11/3": ("does not apply in relation to a substitute contract",),
    "schedule/12/paragraph/11A/1/a": ("for “the occupation date” there were substituted “1 June 2023”",),
    "schedule/12/paragraph/11A/1/b": ("section 31(2) is to be read as if",),
    "schedule/12/paragraph/11A/2": ("on or after 1 June 2023",),
    "schedule/12/paragraph/11A/2/a": ("entitled to begin occupying the dwelling under the substitute contract",),
    "schedule/12/paragraph/25B/1": ("applies to a fixed term standard contract",),
    "schedule/12/paragraph/25B/1/a": ("immediately before the appointed day", "tenancy or licence for a fixed term"),
    "schedule/12/paragraph/25B/1/b": ("not within Schedule 9B",),
    "schedule/12/paragraph/25B/1A": ("does not include a reference to an assured tenancy that was not an assured shorthold tenancy",),
    "schedule/12/paragraph/25B/2": ("before or on the last day of the term",),
    "schedule/12/paragraph/25B/3": ("may not be less than six months after",),
    "schedule/12/paragraph/25B/3/b": ("entitled to occupy the dwelling under the original tenancy or licence",),
    "schedule/12/paragraph/25B/4/a": ("may not be before the last day of the term",),
    "schedule/12/paragraph/25B/4/b": ("may not be less than two months after",),
    "schedule/12/paragraph/25B/7": ("may not make a possession claim on that ground before the end",),
    "schedule/12/paragraph/25C": ("Where paragraph 25B applies, this Act applies as if",),
    "schedule/12/paragraph/32/3": ("the same (or substantially the same) dwelling",),
    "schedule/12/paragraph/32/5": ("ends under section 12(3)(a)", "under section 12(3)(b)"),
    "schedule/12/paragraph/32/6": ("section 220 (abandonment)", "suitable alternative accommodation"),
    "schedule/12/paragraph/32/7": ("section 210 (estate management grounds)", "suitable alternative accommodation"),
}
WELSH = {
    "section/7/1/b": ("rhent neu gydnabyddiaeth arall",),
    "section/246/1": ("annedd sydd yng Nghymru",),
    "schedule/12/paragraph/2/6/a": ("yn gymwys fe pe bai", "rhaid i rent neu gydnabyddiaeth arall fod yn daladwy"),
    "schedule/12/paragraph/2/6/b": ("yn gymwys fel pe bai",),
    "schedule/12/paragraph/2A/1/a": ("yn 16 neu 17 oed",),
    "schedule/12/paragraph/11/1": ("cyfnod o chwe mis", "diwrnod penodedig"),
    "schedule/12/paragraph/11/1A": ("cyn 1 Mehefin 2023",),
    "schedule/12/paragraph/11A/2/a": ("hawl i ddechrau meddiannu", "annedd o dan y contract"),
    "schedule/12/paragraph/25C": ("yn gymwys fel be bai",),
}


def element(capture, id_value):
    node, = (node for node in capture.root.iter() if node.get("id") == id_value)
    return node


def lettered_paragraphs(nodes):
    return [(text(node.find(f"{LEG}Pnumber")), comparable_wording([text(node.find(f".//{LEG}Text"))]))
            for node in nodes]


def care_institution_publication(sources, original, dated, welsh):
    def published(capture):
        return list(element(capture, "schedule-2-paragraph-4").iter(f"{LEG}P3"))

    def amendment(version):
        order = sources.document(CARE, version)
        block, = element(order, "regulation-56").iter(f"{LEG}BlockAmendment")
        return reference(order), lettered_paragraphs(block.findall(f"{LEG}P3"))

    original_labels = [label for label, _ in lettered_paragraphs(published(original))]
    english, welsh_nodes = published(dated), published(welsh)
    current_en, current_cy = lettered_paragraphs(english), lettered_paragraphs(welsh_nodes)
    source_en, new_en = amendment("made")
    source_cy, new_cy = amendment("made/welsh")
    require(original_labels == ["a", "b", "c"], "Unexpected original definition of care institution")
    require([label for label, _ in new_en] == [label for label, _ in new_cy] == ["b", "c", "d", "e"],
            "The made amendment has different paragraph labels")
    require(current_en[1:] == [*new_en[:2], new_en[1], *new_en[2:]] and current_cy[1:] == new_cy
            and current_en[0][0] == current_cy[0][0] == "a",
            "The current bilingual care-institution publication differs")
    substitutions = [n.find(f"{LEG}Pnumber/{LEG}Substitution").get("ChangeId") for n in english[2:4]]
    require(len(set(substitutions)) == 1 and substitutions[0], "The duplicated rows have different substitution identities")
    return {"english_amendment": source_en, "welsh_amendment": source_cy, "original_labels": original_labels,
            "english_labels": [n for n, _ in current_en], "welsh_labels": [n for n, _ in current_cy],
            "amending_labels": [n for n, _ in new_en], "repeated_english_text": new_en[1][1],
            "substitution": substitutions[0], "english_addresses": [n.get("id") for n in english[2:4]]}


def effect(rows, affected, affecting, label, day, qualification="whole"):
    row, = (row for row in rows if (row["affected_label"], row["affecting_act"], row["affecting_label"])
            == (affected, affecting, label))
    require(any(stage["day"] == day and stage["qualification"] == qualification for stage in row["stages"]),
            f"The recorded source or date differs for {affected} by {affecting} {label}")
    return row


def printed_page(printed, fingerprint, page):
    require(digest(printed) == fingerprint, f"The bilingual original print fingerprint differs at {printed}")
    pages = subprocess.run(["pdftotext", "-layout", str(printed), "-"], capture_output=True, check=True).stdout.decode()
    return " ".join(pages.split("\f")[page - 1].split())


def welsh_amendment_defects(welsh, conversion_print, possession_print):
    conversion_hash = "4038eed0378b635f813dc9f433b8b7d232c76892255ebf6912d9fd6281c7ee0d"
    possession_hash = "1e23217d492ce4f6d16b5677d9502def654ebb885a40f8e81aa9c7122a6361c7"
    page = printed_page(conversion_print, conversion_hash, 7)
    possession_page = printed_page(possession_print, possession_hash, 76)
    opening = text(element(welsh, "schedule-12-paragraph-2A-1").find(f".//{LEG}Text"))
    require("yn gymwys fe pe bai" in page and "yn gymwys fel pe bai" in page and "2A.—(1) ) Nid yw" in page
            and opening.startswith(")Nid yw adran 7(6)"), "The printed or operative Welsh wording differs")
    require("yn gymwys fel be bai" in possession_page and "yn gymwys fel pe bai" in possession_page,
            "The printed Welsh possession provision differs")
    return {
        "conversion_print": {"pdf": "https://www.legislation.gov.uk/wsi/2022/795/pdfs/wsi_20220795_mi.pdf",
                             "sha256": conversion_hash, "page": 7},
        "possession_print": {"pdf": "https://www.legislation.gov.uk/asc/2021/3/pdfs/asc_20210003_mi.pdf",
                             "sha256": possession_hash, "page": 76},
        "paragraph_2_6_a": "fe pe bai", "paragraph_2_6_b": "fel pe bai", "paragraph_2A_1_opening": opening,
        "paragraph_25C": "fel be bai",
    }


def verify(sources, feed, instrument_feeds, court, amendment_print, possession_print):
    original, dated, welsh = (sources.document(ACT, version) for version in ("enacted", str(AS_OF), f"{AS_OF}/welsh"))
    english = checked(dated, ACT, ENGLISH)
    welsh_clauses = checked(welsh, ACT, WELSH)
    appoint = sources.document(APPOINTMENT, "made")
    appointed = checked(appoint, APPOINTMENT, {
        "article/2": ("the coming into force of the Act in so far as it is not already in force",),
        "article/3": ("Renting Homes (Fitness for Human Habitation)", "the day on which section 239 of the Act comes into force"),
        "article/5": ("Renting Homes (Supplementary Provisions)", "the day on which section 239 of the Act comes into force"),
    })
    conversion, = printed_date(appointed["article/2"])
    schedule_amendment = sources.document(CONVERSION_AMENDMENT, "made")
    schedule_checks = checked(schedule_amendment, CONVERSION_AMENDMENT, {
        "regulation/4/a": ("after sub-paragraph (2) insert",),
        "regulation/4/b": ("at the end insert",),
        "regulation/5": ("After paragraph 2 insert",),
    })
    statements = sources.document(STATEMENTS, "made")
    statement_checks = checked(statements, STATEMENTS, {
        "regulation/1": ("come into force on",),
        "regulation/4/a": ("for sub-paragraph (1A) substitute",),
        "regulation/4/b": ("after sub-paragraph (2) insert",),
        "regulation/5": ("After paragraph 11 insert",),
        "regulation/9": ("or where express provision is made to the contrary",),
    })
    statement_day, = printed_date(statement_checks["regulation/1"])
    substitution = text(element(statements, "regulation-5"))
    require("substitute contract that has come into existence before 1 June 2023" in substitution
            and "on or after 1 June 2023" in substitution, "The substitute contract amendment differs")
    care = care_institution_publication(sources, original, dated, welsh)
    drafting = welsh_amendment_defects(welsh, amendment_print, possession_print)
    require(feed["path"] == f"/changes/affected/{ACT}/data.feed", "Wrong Act effects-feed identity")
    rows = complete_changes(sources, feed)
    act_effects = [
        effect(rows, f"s. {section}", APPOINTMENT, "art. 2", conversion)
        for section in (7, 9, 11, 12, 13, 17, 31, 91, 239, 240, 242)
    ] + [
        effect(rows, "s. 94", APPOINTMENT, "art. 2", conversion, "remainder"),
        effect(rows, "s. 94", "wsi/2016/813", "art. 2(a) Sch. Pt. 1", "2016-08-05", "qualified"),
        effect(rows, "s. 245", ACT, "s. 257(1)", "2016-01-19"),
        effect(rows, "s. 246", ACT, "s. 257(1)", "2016-01-19"),
        effect(rows, "Sch. 2 para. 4", APPOINTMENT, "art. 2", conversion),
        effect(rows, "Sch. 2 para. 4(b)-(e)", CARE, "reg. 56", conversion),
        effect(rows, "Sch. 12 para. 2", APPOINTMENT, "art. 2", conversion),
        effect(rows, "Sch. 12 para. 2(5)(6)", CONVERSION_AMENDMENT, "reg. 4(b)", "2022-07-14"),
        effect(rows, "Sch. 12 para. 2A", CONVERSION_AMENDMENT, "reg. 5", "2022-07-14"),
        effect(rows, "Sch. 12 para. 2A", APPOINTMENT, "art. 2", conversion),
        effect(rows, "Sch. 12 para. 11", APPOINTMENT, "art. 2", conversion),
        effect(rows, "Sch. 12 para. 11(1A)", STATEMENTS, "reg. 4(a)", statement_day),
        effect(rows, "Sch. 12 para. 11A", STATEMENTS, "reg. 5", statement_day),
        effect(rows, "Sch. 12 para. 25C", APPOINTMENT, "art. 2", conversion),
        effect(rows, "Sch. 12 para. 25B 25C", POSSESSION_AMENDMENT, "Sch. 6 para. 27(6)", "2021-06-07"),
    ]
    fitness = sources.document(FITNESS, str(AS_OF))
    fitness_words = checked(fitness, FITNESS, {
        "regulation/1": ("come into force on", "the day on which section 239 of the Act comes into force"),
        "regulation/6/3": ("before the end of the period of 14 days starting with the occupation date",),
        "regulation/6/3/a": ("copy of the most recent electrical condition report",),
        "regulation/6/6": ("treated as unfit for human habitation", "not in compliance with a requirement"),
        "regulation/6/7/b": ("from the time the contract-holder is given a copy",),
        "regulation/6/8": ("directly or indirectly serves the dwelling", "owned by the landlord or is under", "control"),
        "regulation/7/4": ("the day which is 12 months after the conversion date",),
        "regulation/7/6": ("became an occupation contract under section 240",),
    })
    require(tuple(printed_date(fitness_words["regulation/1"])) == (conversion,), "The electrical rules have a different start")
    amended_fitness = sources.document(FITNESS_AMENDMENT, "made")
    amended_words = checked(amended_fitness, FITNESS_AMENDMENT, {
        "regulation/1/2": ("come into force on",),
        "regulation/2/2/a": ("for “7 days”, substitute “14 days”",),
        "regulation/2/3": ("for “7 days”, substitute “14 days”",),
    })
    electrical_amendment_day, = printed_date(amended_words["regulation/1/2"])
    require(electrical_amendment_day < conversion, "The fourteen-day amendment came into force after the regime")
    supplement = sources.document(SUPPLEMENT, str(AS_OF))
    rent_words = checked(supplement, SUPPLEMENT, {
        "regulation/1": ("come into force on",),
        "regulation/11": ("not required to pay rent in respect of any day or part day", "unfit for human habitation"),
    })
    require(tuple(printed_date(rent_words["regulation/1"])) == (conversion,), "The rent rules have a different start")
    require(set(instrument_feeds) == {FITNESS, SUPPLEMENT}, "Wrong instrument feeds")
    for instrument, instrument_feed in instrument_feeds.items():
        require(instrument_feed["path"] == f"/changes/affected/{instrument}/data.feed", "Wrong instrument feed identity")
    fitness_rows = complete_changes(sources, instrument_feeds[FITNESS])
    rent_rows = complete_changes(sources, instrument_feeds[SUPPLEMENT])
    instrument_effects = [
        effect(fitness_rows, "reg. 6(3)", FITNESS_AMENDMENT, "reg. 2(2)(a)", electrical_amendment_day),
        effect(fitness_rows, "reg. 7", FITNESS_AMENDMENT, "reg. 2(3)", electrical_amendment_day),
        effect(rent_rows, "reg. 11", SUPPLEMENT, "", conversion, "qualified"),
        effect(rent_rows, "reg. 11", SUPPLEMENT, "reg. 1", conversion, "unspecified"),
    ]
    for judgment in JUDGMENTS:
        verify_judgment(judgment, court)
    return {
        "as_of": str(AS_OF), "assent": read_assent(original)["day"], "appointed_day": conversion,
        "statement_amendment_day": statement_day,
        "original": reference(original), "dated": reference(dated), "dated_welsh": reference(welsh),
        "english_clauses": english, "welsh_clauses": welsh_clauses, "care_publication": care, "welsh_drafting": drafting,
        "appointment": {**reference(appoint), "clauses": appointed},
        "conversion_amendment": {**reference(schedule_amendment), "clauses": schedule_checks},
        "statements": {**reference(statements), "clauses": statement_checks},
        "fitness": {**reference(fitness), "clauses": fitness_words},
        "fitness_amendment": {**reference(amended_fitness), "clauses": amended_words, "day": electrical_amendment_day},
        "supplement": {**reference(supplement), "clauses": rent_words},
        "act_effect_records": len(rows), "reviewed_act_effects": act_effects,
        "instrument_effect_records": {FITNESS: len(fitness_rows), SUPPLEMENT: len(rent_rows)},
        "reviewed_instrument_effects": instrument_effects, "judgments": list(JUDGMENTS),
    }


def proof_source(result):
    appointed, transition = (day_term(result[key]) for key in ("appointed_day", "statement_amendment_day"))
    care_counts = result["care_publication"]
    english, welsh, amended = (json.dumps(care_counts[key]) for key in ("english_labels", "welsh_labels", "amending_labels"))
    return f"""import UKLaw.Legislation.WelshOccupationContracts

open Std.Time UKLaw UKLaw.WelshOccupationContracts

example : appointedDay = {appointed} ∧ statementTransitionDay = {transition} ∧
    lastInitialNoticeDay = ⟨2023, 1, 31, by decide +kernel⟩ ∧
    lastInformationDay = ⟨2023, 5, 31, by decide +kernel⟩ := by decide +kernel

-- Schedule 2 paragraph 4. Both made language editions prescribe one limb (c).
private def englishCareLabels : List String := {english}
private def welshCareLabels : List String := {welsh}
private def substitutedLabels : List String := {amended}

example : (englishCareLabels.filter (· == "c")).length = 2 ∧
    (welshCareLabels.filter (· == "c")).length = 1 ∧
    (substitutedLabels.filter (· == "c")).length = 1 := by decide +kernel
""" + WORKED_CASES


WORKED_CASES = """
private def ordinary : Agreement :=
  { welshDwellingWithinSection246 := .established
    individualPartyEntitledToOccupyAsHome := .established
    otherIndividualEntitledToOccupyAsHome := .ruledOut
    rentOrOtherConsiderationPayable := .established
    parties := [.individual 22]
    holidayAccommodation := .ruledOut
    careInstitution := .ruledOut
    temporaryExpedient := .ruledOut
    sharedAccommodationException := .ruledOut
    excludedByParagraph7ApartFromAgeAndAsylumSupport := .ruledOut
    asylumSupportAccommodation := .ruledOut }

private def made : CivilInstant := ⟨appointedDay, 3600⟩

example : newOccupationContract appointedDay made ordinary .absent .ordinary = .established ∧
    newOccupationContract (appointedDay.addDays (-1)) made ordinary .absent .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made
      { ordinary with welshDwellingWithinSection246 := .ruledOut } (.given made) .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made
      { ordinary with excludedByParagraph7ApartFromAgeAndAsylumSupport := .established }
      (.given made) .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made
      { ordinary with parties := [.individual 17, .individual 19] } .absent .ordinary = .established ∧
    newOccupationContract appointedDay made
      { ordinary with parties := [.individual 17] } .absent .ordinary = .ruledOut := by decide +kernel

private def holiday : Agreement := { ordinary with holidayAccommodation := .established }

example : newOccupationContract appointedDay made holiday (.given made) .ordinary = .established ∧
    newOccupationContract appointedDay made holiday (.given ⟨appointedDay, 3601⟩) .ordinary = .ruledOut ∧
    newOccupationContract appointedDay made holiday .unverified .ordinary = .unverified ∧
    newOccupationContract appointedDay made
      { ordinary with rentOrOtherConsiderationPayable := .ruledOut } (.given made) .ordinary = .established ∧
    newOccupationContract appointedDay made
      { ordinary with
        individualPartyEntitledToOccupyAsHome := .ruledOut
        otherIndividualEntitledToOccupyAsHome := .established
        parties := [.organisation] } (.given made) .ordinary = .established := by decide +kernel

private def assured : Conversion := ⟨.established, .tenancy, .assured, .ruledOut⟩
private def agricultural : Conversion := ⟨.established, .licence, .assuredAgricultural, .ruledOut⟩
private def lastNotice : Notice := .given ⟨lastInitialNoticeDay, 86399⟩
private def lateNotice : Notice := .given ⟨lastInitialNoticeDay.addDays 1, 0⟩

example : convertedOccupationContract holiday assured lastNotice .ordinary = .established ∧
    convertedOccupationContract holiday assured lateNotice .ordinary = .ruledOut ∧
    convertedOccupationContract { ordinary with careInstitution := .established } assured .absent .ordinary =
      .established ∧
    newOccupationContract appointedDay made { ordinary with careInstitution := .established } .absent .ordinary =
      .ruledOut ∧
    convertedOccupationContract
      { ordinary with
        rentOrOtherConsiderationPayable := .ruledOut
        parties := [.individual 16] } agricultural .absent .ordinary = .established ∧
    convertedOccupationContract { ordinary with parties := [.individual 15] } agricultural .absent .ordinary =
      .ruledOut ∧
    convertedOccupationContract { ordinary with asylumSupportAccommodation := .established } assured .absent
      .ordinary = .established := by decide +kernel

private def supported : ScheduleTwoTiming :=
  .supportedAccommodation .established (some lastInformationDay)

example : timingAllowsOccupationContract appointedDay (.localAuthorityHomelessness .unverified) = .unverified ∧
    timingAllowsOccupationContract appointedDay (.localAuthorityHomelessness .established) = .established ∧
    timingAllowsOccupationContract appointedDay (.arrangedHomelessness (some appointedDay) .absent) = .ruledOut ∧
    timingAllowsOccupationContract appointedDay (.arrangedHomelessness (some appointedDay) (.given made)) =
      .established ∧
    timingAllowsOccupationContract (appointedDay.addMonthsClip 12)
      (.arrangedHomelessness (some appointedDay) .absent) = .established ∧
    timingAllowsOccupationContract lastInformationDay supported = .ruledOut ∧
    timingAllowsOccupationContract statementTransitionDay supported = .established ∧
    convertedOccupationContract ordinary assured .absent supported = .established ∧
    convertedOccupationContract ordinary agricultural .absent supported = .ruledOut := by decide +kernel

private def community : LandlordContractFacts := ⟨.established, .established, .absent, .ruledOut, .absent⟩
private def privateLandlord : LandlordContractFacts := { community with communityLandlord := .ruledOut }

example : isCommunityLandlord .ruledOut .established .established .ruledOut = .ruledOut ∧
    isCommunityLandlord .ruledOut .ruledOut .ruledOut .established = .established ∧
    secureAtFormation made community = .established ∧
    secureAtFormation made { community with noticeUnderSectionThirteen := .given made } = .ruledOut ∧
    secureAtFormation made privateLandlord = .ruledOut ∧
    secureAtFormation made { privateLandlord with noticeOfSecureContract := .given made } = .established ∧
    secureOnConversion privateLandlord { assured with previousTenure := .secure } .established .ruledOut =
      .established ∧
    secureOnConversion { community with noticeUnderSectionThirteen := lastNotice } assured .ruledOut .ruledOut =
      .ruledOut ∧
    secureOnConversion { community with noticeUnderSectionThirteen := lateNotice } assured .ruledOut .ruledOut =
      .established ∧
    communityAdoption .ruledOut .ruledOut .ruledOut = .replacedWithSecure ∧
    communityAdoption .ruledOut .established .ruledOut = .continuesAsStandard ∧
    communityAdoption .established .ruledOut .ruledOut = .continuesAsSecure := by decide +kernel

example : existingTermSurvives .established .ruledOut = .established ∧
    existingTermSurvives .established .established = .ruledOut ∧
    supplementaryTermIncorporated .established .ruledOut = .ruledOut ∧
    substituteContract .established .established .established .established .ruledOut .ruledOut .ruledOut =
      .established ∧
    substituteContract .established .established .ruledOut .established .ruledOut .ruledOut .ruledOut = .ruledOut ∧
    substituteContract .established .ruledOut .ruledOut .ruledOut .established .ruledOut .ruledOut =
      .established := by decide +kernel

example : initialStatementLastDay (.ordinary appointedDay) = ⟨2022, 12, 14, by decide +kernel⟩ ∧
    initialStatementLastDay .converted = lastInformationDay ∧
    initialStatementLastDay (.substitute lastInformationDay lastInformationDay) =
      ⟨2023, 6, 14, by decide +kernel⟩ ∧
    initialStatementLastDay (.substitute statementTransitionDay (statementTransitionDay.addDays 1)) =
      ⟨2023, 6, 15, by decide +kernel⟩ ∧
    newHolderStatementLastDay .converted lastInformationDay lastInformationDay =
      ⟨2023, 6, 14, by decide +kernel⟩ ∧
    newHolderStatementLastDay .converted lastInformationDay (statementTransitionDay.addDays 6) =
      ⟨2023, 6, 20, by decide +kernel⟩ := by decide +kernel

private def reportDeadline := firstElectricalReportLastDay appointedDay (some appointedDay)

private def termEnd : PlainDate := ⟨2027, 1, 31, by decide +kernel⟩

example : convertedFixedTermEndRoute .established .established .ruledOut .ruledOut = .established ∧
    convertedFixedTermEndRoute .established .established .established .ruledOut = .ruledOut ∧
    datesAllowConvertedFixedTermNotice ⟨2026, 11, 30, by decide +kernel⟩ termEnd termEnd appointedDay none = true ∧
    datesAllowConvertedFixedTermNotice ⟨2026, 12, 1, by decide +kernel⟩ termEnd termEnd appointedDay none = false ∧
    datesAllowConvertedFixedTermNotice (termEnd.addDays 1) (termEnd.addMonthsClip 3) termEnd appointedDay none =
      false := by decide +kernel

-- [2024] EWHC 2831 (Ch). Receipt of the report cures the failure from delivery.
-- Regulation 6(8) applies to an installation only if the service and estate
-- or control facts are satisfied. The case treats service of Flat 1 conditionally.
example : reportDeadline = ⟨2023, 12, 14, by decide +kernel⟩ ∧
    deemedUnfitForLateInitialReport reportDeadline reportDeadline .ruledOut = .ruledOut ∧
    deemedUnfitForLateInitialReport (reportDeadline.addDays 1) reportDeadline .ruledOut = .established ∧
    rentObligationDuringUnfitness .established .established
      (deemedUnfitForLateInitialReport (reportDeadline.addDays 1) reportDeadline .ruledOut) = .ruledOut ∧
    rentObligationDuringUnfitness .established .established
      (deemedUnfitForLateInitialReport ⟨2024, 4, 4, by decide +kernel⟩ reportDeadline .established) =
      .established ∧
    communalInstallationCovered .established .established .ruledOut = .established ∧
    communalInstallationCovered .unverified .established .ruledOut = .unverified ∧
    restitutionOnMistakeGround .established .established .unverified = .ruledOut := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--feed", type=Path, default=OUTPUT / "effects-feed.json")
    parser.add_argument("--instrument-feeds", type=Path, default=OUTPUT / "instrument-effects.json")
    parser.add_argument("--court", type=Path, default=COURT)
    parser.add_argument("--amendment-print", type=Path, default=AMENDMENT_PRINT)
    parser.add_argument("--possession-print", type=Path, default=POSSESSION_PRINT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=True), json.loads(args.feed.read_bytes()),
                    json.loads(args.instrument_feeds.read_bytes()), args.court, args.amendment_print, args.possession_print)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "WelshOccupationCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {**result, "effects_feed_sha256": digest(args.feed), "instrument_feeds_sha256": digest(args.instrument_feeds),
               "model_sha256": digest(MODEL), "script_sha256": digest(Path(__file__)),
               "proof": {"file": proof.name, "sha256": digest(proof)}}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The occupation-contract receipt differs")
    json_file(args.output / "sources.json", receipt)
    print("Verified the Welsh transition, electrical report and rent rules, and four text findings")


if __name__ == "__main__":
    main()
