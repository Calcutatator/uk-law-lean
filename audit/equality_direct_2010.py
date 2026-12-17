"""Reconstruct selected Equality Act provisions, verify Seldon and replay the recruitment model."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, OfficialSources
from .uksc_catalogue import RESULT as CATALOGUE
from .uksc_catalogue import SOURCE as DOCKETS
from .uksc_catalogue import read_docket
from .uksc_judgments import RESULT as COURT
from .uksc_judgments import SOURCE as JUDGMENTS
from .uksc_judgments import Publication

ACT, MARRIAGE = "ukpga/2010/15", "ukpga/2013/30"
FIRST, ORDER, POSITIVE, SAME_SEX, CIVIL, AMEND = INSTRUMENTS = (
    "uksi/2010/2279", "uksi/2010/2317", "uksi/2011/96", "uksi/2014/93", "uksi/2019/1458", "uksi/2023/1425")
DAY = str(AS_OF)
OUTPUT = Path("results/2026-12-11/primary-2010/equality-direct")
MODULE = "UKLaw.Legislation.EqualityDirect2010"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
KEY, NEUTRAL = "uksc-2010-0201", "[2012] UKSC 16"
PART = ("section/4", "section/13", "section/18", "section/23", "section/24", "section/25/5")
SCOPES = {"part/2": PART, "section/39": ("section/39/1",), "section/217": ("section/217",),
          "section/81": ("section/81",), "section/83": ("section/83/2",),
          "section/159": ("section/159",), "schedule/9": ("schedule/9/paragraph/1",)}


def hashed(value):
    return sha256(value.encode("utf-8")).hexdigest()


def normalize(value):
    return " ".join(value.replace("’", "'").split()).replace(" ,", ",")


def clauses(doc, item):
    return {key: normalize(" ".join(parts)) for key, parts in source_words(doc, item).items()}


def select(all_words, prefixes):
    selected = {k: v for k, v in all_words.items() if any(k == p or k.startswith(p + "/") for p in prefixes)}
    require(all(any(k == p or k.startswith(p + "/") for k in selected) for p in prefixes), "Missing provision")
    return selected


def require_phrases(words, expected):
    for key, phrase in expected.items():
        require(phrase in words[key], f"Review {key} for {phrase}")


def dated(sources, scope, day):
    doc = sources.document(f"{ACT}/{scope}", day)
    base = "http://www.legislation.gov.uk/"
    require(doc.root.get("DocumentURI") == f"{base}{ACT}/{day}", "Edition changed")
    for prefix in SCOPES[scope]:
        key = "/".join(prefix.split("/")[:2]) if prefix.startswith("section") else prefix
        candidates = [e for e in doc.root.iter() if e.get("IdURI") == f"{base}id/{ACT}/{key}"]
        require(len(candidates) == 1 and candidates[0].get("DocumentURI") == f"{base}{ACT}/{key}/{day}",
                "Missing, duplicate or wrong dated address " + key)
    words = select(clauses(doc, ACT), SCOPES[scope])
    if scope == "part/2" and day == DAY:
        # The edition marks the reg. 1(2), Sch. 3 para. 32(2)(a) omission with three dots.
        wording = words["section/23/3"]
        require("married ... is not a material difference" in wording, "Review s.23(3) omission marker")
        words["section/23/3"] = wording.replace("married ... is", "married is", 1)
    return words


def chronology(original, instruments, marriage):
    require_phrases(original, {"section/216/1/b": "this Part (except sections 202",
                               "section/216/3": "as a Minister of the Crown may by order appoint"})
    w = {i: clauses(doc, i) for i, doc in instruments.items()}
    require_phrases(w[FIRST], {"article/1/1": "Consequential Amendments, Saving and Supplementary Provisions"})
    require_phrases(w[ORDER], {
        "article/1/2": "immediately after the commencement of the 2010 Order",
        "article/1/3": "“the 2010 Act” means the Equality Act 2010",
        "article/2/1": "Subject to articles 3 to 25", "article/2/2/a": "sections 4 and 5",
        "article/2/2/c": "sections 7 to 13", "article/2/2/d": "sections 15 to 21",
        "article/2/2/f": "sections 23 to 27", "article/2/5/a": "sections 39 to 60",
        "article/2/5/e": "sections 80 to 83 in so far as they are not already in force",
        "article/2/5/i": "Schedule 9 in so far as it is not already in force",
        "article/2/11/b": "section 159(3) for the purposes of section 158(4)(a) only",
        "article/15": "occurs wholly before 1st October 2010"})
    require(w[FIRST]["article/1/1"].split("cited as the ")[1][:-1] in w[ORDER]["article/1/3"],
            "Order sequencing changed")
    require_phrases(w[POSITIVE], {"article/1/2": "Equality Act 2010", "article/3": "Section 159 of the Act"})
    require("in so far as it is not already in force" in w[POSITIVE]["article/3"], "Check full s.159 date")
    require_phrases(marriage, {"section/21/3": "as the Secretary of State may by order appoint",
                               "schedule/7/paragraph/42": "Equality Act 2010",
                               "schedule/7/paragraph/43/1": "Section 23",
                               "schedule/7/paragraph/43/2": "after “married” insert “to a person of the opposite sex”",
                               "schedule/7/paragraph/43/3": "After subsection (3) insert"})
    require_phrases(w[SAME_SEX], {"article/1/2": "Marriage (Same Sex Couples) Act 2013",
                                  "article/3/k": "following paragraphs of Schedule 7",
                                  "article/3/k/iv": "paragraphs 35 to 45"})
    require_phrases(w[CIVIL], {"regulation/1/2": "later of", "regulation/2/4": "same extent as the provision",
                               "schedule/3/paragraph/32/1": "Equality Act 2010", "schedule/3/paragraph/32/2": "section 23",
                               "schedule/3/paragraph/32/2/a": "omit “to a person of the opposite sex”",
                               "schedule/3/paragraph/32/2/b": "in both places it occurs, insert “, or the civil partner of,”"})
    require(all("32" not in v for k, v in w[CIVIL].items() if k.startswith("regulation/2/5/")),
            "Check civil partnership extent")
    require_phrases(w[AMEND], {
        "regulation/1/3": "England and Wales and Scotland", "regulation/2/1": "Equality Act 2010",
        "regulation/2/2/a": "for “or childbirth” substitute “, childbirth or maternity”",
        "regulation/2/2/b": "omit subsection (7)", "regulation/2/4/a": "insert “or after”",
        "regulation/2/4/b": "in that protected period as a result of the pregnancy",
        "regulation/2/5": "or on equivalent compulsory maternity leave",
        "regulation/2/6": "or a right to equivalent maternity leave", "regulation/2/7": "Omit subsection (5)",
        "regulation/2/8/a": "after paragraph (a) insert", "regulation/2/8/b": "paragraph (a) or (aa)",
        "regulation/2/9": "After subsection (6), insert", "regulation/2/10": "insert “or after”",
        "regulation/2/11": "apply in relation to treatment occurring on or after 1st January 2024",
        "regulation/3/3": "for “or 19” substitute “19 or 19A”",
        "regulation/4/6/a": "in paragraph 1(2), after paragraph (g) insert"})

    def day(item, key):
        value, = printed_date(w[item][key])
        return value

    start = day(ORDER, "article/2/1")
    require(start == day(ORDER, "article/1/2") == day(FIRST, "article/1/2"), "Orders out of sequence")
    made, = [date.fromisoformat(e.get("Date")) for e in instruments[CIVIL].root.iter(META + "Made")]
    require("day after the day on which they are made" in w[CIVIL]["regulation/1/2"], "Check later of two dates")
    days = {"appointed": start, "positiveActionFull": day(POSITIVE, "article/3"),
            "marriageChange": day(SAME_SEX, "article/3"),
            "civilPartnerChange": max(str(made + timedelta(days=1)), day(CIVIL, "regulation/1/2")),
            "maternityChange": day(AMEND, "regulation/1/2"), "reviewed": DAY}
    require(list(days.values()) == sorted(set(days.values())) and days["maternityChange"] == day(AMEND, "regulation/2/11"),
            "Check timeline and application date")
    require([text(e) for e in instruments[FIRST].root.iter(LEG + "ComingIntoForce")] ==
            ["Coming into force in accordance with Article 1"], "Check first order timing reference")
    for item, name in [(ORDER, "appointed"), (AMEND, "maternityChange")]:
        stamp, = [e.get("Date") for n in instruments[item].root.iter(META + "ComingIntoForce")
                  for e in n.iter() if e.get("Date")]
        require(stamp == days[name], "Check commencement metadata " + item)
    return days


def inserted(doc, label):
    values = [normalize(text(e)) for e in doc.root.iter(LEG + "BlockAmendment")]
    value, = [v for v in values if v.startswith(label)]
    return value.split(" ", 1)[1]


def revise(original, marriage, amend):
    """Rebuild the selected dated clauses from the enacted reading and the specified amendments."""
    w = dict(original)
    s23 = "section/23/"
    w[s23 + "3"] = w[s23 + "3"].replace("is married is", "is married to a person of the opposite sex is")
    w[s23 + "4"] = inserted(marriage, "4 If the protected characteristic is sexual orientation")
    w[s23 + "3"] = w[s23 + "3"].replace(" to a person of the opposite sex", "")
    require(w[s23 + "4"].count("married to") == 2, "Check both s.23(4) occurrences")
    w[s23 + "4"] = w[s23 + "4"].replace("married to", "married to, or the civil partner of,")
    w[s23 + "1"] = w[s23 + "1"].replace("or 19", "19 or 19A")
    w["section/13/6/b"] = w["section/13/6/b"].replace(" or childbirth", ", childbirth or maternity")
    require("does not apply for the purposes of Part 5" in w.pop("section/13/7"), "Review prior work carve-out")
    s18 = "section/18/"
    for key in ["2", "7/a"]:
        w[s18 + key] = w[s18 + key].replace("in the protected period", "in or after the protected period", 1)
    w[s18 + "2/b"] = w[s18 + "2/b"].replace("as a result of it", "in that protected period as a result of the pregnancy")
    w[s18 + "3"] = w[s18 + "3"][:-1] + " or on equivalent compulsory maternity leave."
    w[s18 + "4"] = w[s18 + "4"][:-1] + " or a right to equivalent maternity leave."
    del w[s18 + "5"]
    w[s18 + "6/aa"] = inserted(amend, "aa if she does not have that right")
    w[s18 + "6/b"] = w[s18 + "6/b"].replace("that right", "a right as described in paragraph (a) or (aa)")
    w[s18 + "6A"] = inserted(amend, "6A For the purposes of this section")
    w["schedule/9/paragraph/1/2/g"] = "section 51(1);"
    w["schedule/9/paragraph/1/2/h"] = inserted(amend, "h section 60A(1)")
    return w


def cross_check(reconstructed, dated_words):
    changed = sorted(k for k in set(reconstructed) | set(dated_words) if reconstructed.get(k) != dated_words.get(k))
    require(not changed, f"Dated text differs at {changed}")
    require_phrases(dated_words, {
        "section/13/1": "because of a protected characteristic", "section/13/2": "A can show",
        "section/13/3": "only because", "section/13/4": "it is B who is married or a civil partner",
        "section/13/5": "segregating B", "section/13/6/a": "because she is breast-feeding",
        "section/13/8": "sections 17(6) and 18(7)", "section/18/7/a": "in or after the protected period",
        "section/23/1": "no material difference", "section/23/2": "abilities", "section/24/1": "does not matter whether A",
        "section/25/5": "within section 17 or 18", "section/39/1/c": "by not offering B employment",
        "section/83/2/a": "contract of employment", "section/159/4/b": "does not have a policy",
        "section/217/1": "England and Wales", "section/217/2": "Scotland",
        "schedule/9/paragraph/1/2/a": "section 39(1)(a) or (c)", "schedule/9/paragraph/1/4": "particular sex"})
    require({k for k in dated_words if k.startswith("section/217/3/")} ==
            {"section/217/3/a", "section/217/3/b", "section/217/3/c"}, "Review NI extent")
    for letter, suffix in zip("abc", ["82", "105(3) and (4)", "199"], strict=True):
        require(dated_words["section/217/3/" + letter].startswith("section " + suffix + " ("), "Check NI exceptions")


def controls(sources, days):
    expected = {ORDER: [("art. 10", "excluded", "uksi/2013/425", "reg. 10"),
                        ("art. 11(5)", "inserted", "uksi/2010/2337", "art. 2")],
                CIVIL: [("Sch. 3 para. 58", "revoked", "uksi/2024/869", "Sch. 2")]}
    changes = {}
    for item in INSTRUMENTS:
        feed = feed_for(sources, item)
        require(feed["complete"], "Incomplete instrument changes search " + item)
        rows = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
        require(all(r["affected_act"] == item for r in rows), "Effect identity changed")
        others = sorted((r["affected_label"], r["type"], r["affecting_act"], r["affecting_label"])
                        for r in rows if r["type"] != "coming into force")
        require(others == expected.get(item, []), "Review amendment of " + item)
        starts = [r for r in rows if r["type"] == "coming into force"]
        if item in (ORDER, CIVIL):
            provision, by, date_key, count = (("art. 2", "art. 1(2)", "appointed", 40) if item == ORDER else
                                              ("Sch. 3 para. 32", "reg. 1(2)", "civilPartnerChange", 164))
            require(len(starts) == count and provision in [r["affected_label"] for r in starts] and
                    all(r["affecting_act"] == item and r["affecting_label"] == by and len(r["stages"]) == 1
                        and r["stages"][0]["qualification"] == "whole" and r["stages"][0]["day"] == days[date_key]
                        for r in starts), "Review instrument commencement")
        else:
            require(not starts, "Review newly indexed commencement")
        changes[item] = {"self_commencements": len(starts), "other_effects": [list(r) for r in others]}
    return changes


def judgment():
    catalogue = json.loads((CATALOGUE / "catalogue.json").read_bytes())
    indexed, = (r for r in catalogue["dockets"] if r["key"] == KEY)
    docket = read_docket(DOCKETS, "/cases/" + KEY, set(catalogue["sitemap"]["judgment_paths"]))
    require(indexed == docket and docket["neutral_citations"] == [NEUTRAL], "Court index changed")
    url, = [r["url"] for r in docket["judgment_links"] if r["label"] == "judgment-pdf"]
    row, = (r for r in map(json.loads, (COURT / "publications.jsonl").read_text().splitlines()) if r["url"] == url)
    path = Publication(url, "pdf", (KEY,)).path(JUDGMENTS)
    require(row["dockets"] == [KEY] and row["matching_uksc"] == [NEUTRAL] and
            row["sha256"] == digest(path), "Court publication differs")
    raw = subprocess.check_output(["pdftotext", "-layout", "-enc", "UTF-8", str(path), "-"], text=True)
    pages = [re.sub(r" Page \d+$", "", " ".join(p.split())) for p in raw.split("\f")]
    require(docket["title"] in pages[0] and NEUTRAL in pages[0] and "JUDGMENT GIVEN ON 25 April 2012" in pages[0]
            and pages[2].startswith("LADY HALE (WITH WHOM LORD BROWN, LORD MANCE AND LORD KERR AGREE)"),
            "Review cover and judgment")
    findings = {}
    for n, first, last, key_phrase in [
            (1, 3, 3, "Employment Equality (Age) Regulations 2006"),
            (51, 22, 22, "equivalent in section 13(2) of the Equality Act 2010"),
            (55, 23, 23, "consistent with the social policy aims of the state"),
            (59, 24, 24, "in fact the aim being pursued"),
            (60, 24, 24, "has to be the actual objective"),
            (61, 24, 24, "legitimate in the particular circumstances"),
            (62, 24, 25, "means chosen have to be both appropriate and necessary"),
            (68, 26, 27, "difference between justifying a retirement age and justifying this retirement age"),
            (69, 27, 27, "I would dismiss this appeal"),
            (70, 27, 27, "I too would dismiss this appeal")]:
        passage = " ".join(pages[first-1:last]).split(f"{n}. ", 1)[1]
        passage = passage.split("LORD HOPE" if n == 69 else f" {n + 1}. ", 1)[0].strip()
        require(key_phrase in passage, f"Review Seldon [{n}]")
        findings[str(n)] = {"pdf_pages": list(range(first, last+1)), "text_sha256": hashed(passage)}
    return {"docket": docket["url"], "docket_sha256": docket["sha256"], "citation": NEUTRAL,
            "url": url, "sha256": row["sha256"], "day": "2012-04-25", "paragraphs": findings,
            "result": "Appeal dismissed. Specific proportionality of age 65 left open on remittal.",
            "scope": "2006 Regulations. Paragraph 51 expressly relates the approach to s.13(2)."}


def evidence(sources):
    original = clauses(sources.document(ACT, "enacted"), ACT)
    marriage = sources.document(MARRIAGE, "enacted")
    instruments = {i: sources.document(i, "made") for i in INSTRUMENTS}
    days = chronology(original, instruments, clauses(marriage, MARRIAGE))
    initial = dated(sources, "part/2", days["appointed"])
    require(initial == select(original, PART), "Initial Part 2 differs")
    selected = select(original, sum(SCOPES.values(), ()))
    changed = revise(selected, marriage, instruments[AMEND])
    current = {k: v for scope in SCOPES for k, v in dated(sources, scope, DAY).items()}
    cross_check(changed, current)
    return {"dates": days, "judgment": judgment(), "instruments": controls(sources, days),
            "initial_part_2_clauses": len(initial),
            "enacted_clause_sha256": {k: hashed(v) for k, v in selected.items()},
            "reviewed_clause_sha256": {k: hashed(v) for k, v in current.items()},
            "changed_addresses": sorted(k for k in set(selected) | set(current) if selected.get(k) != current.get(k)),
            "official_source_hashes": dict(sorted(sources.used.items()))}


def source_pins(result):
    case = result["judgment"]
    return {**result["official_source_hashes"], case["url"]: case["sha256"], case["docket"]: case["docket_sha256"]}


def proof_source(result):
    tests = [f"{term} = {day_term(day)}" for term, day in result["dates"].items()]
    tests.extend([
        "direct age = .justifiedAge",
        "direct {age with age := {aim with reasonablyNecessary := .ruledOut}} = .direct",
        "direct {age with age := {aim with publicInterestObjective := .ruledOut}} = .direct",
        "direct {age with age := {aim with legitimateInContext := .unverified}} = .needEvidence",
        "direct {age with becauseOfGround := .ruledOut} = .noDirectOnThisBasis",
        "direct {age with becauseOfGround := .unverified} = .needEvidence",
        "direct {age with comparison := {like with lessFavourable := .ruledOut}} = .noDirectOnThisBasis",
        "direct {age with comparison := {like with otherMaterialDifference := .established}} = .needComparison",
        "direct belief = .direct",
        "direct {belief with actorShares := .established} = .direct",
        "direct {belief with comparison := {like with hypothetical := true}} = .direct",
        "direct {belief with ground := .genderReassignment} = .direct",
        "direct {belief with ground := .marriage} = .needEvidence",
        "direct {belief with ground := .marriage, becauseOfOwnMarriageOrCivilPartnership := .ruledOut} = .noDirectOnThisBasis",
        "direct {belief with ground := .marriage, becauseOfOwnMarriageOrCivilPartnership := .established} = .direct",
        "direct {belief with ground := .pregnancyMaternity} = .separatePregnancyRoute",
        "direct {belief with ground := .sexualOrientation, comparison := unionContrast} = .direct",
        "direct {belief with comparison := unionContrast} = .needComparison",
        "direct {disability with comparison := abilityContrast} = .needComparison",
        "direct {disability with nonDisabledAndOnlyDisabledPreference := .established} = .noDirectOnThisBasis",
        "direct disability = .direct",
        "direct {belief with ground := .race, segregated := .established, comparison := noLess} = .direct",
        "direct {belief with ground := .race, segregated := .ruledOut, comparison := noLess} = .noDirectOnThisBasis",
        "direct {belief with ground := .race, comparison := noLess} = .needEvidence",
        "direct {sex with sexReason := .manRelyingOnlyOnSpecialTreatment} = .noDirectOnThisBasis",
        "direct {sex with sexReason := .womanMaternityLeaveUnder18} = .separatePregnancyRoute",
        "direct {sex with sexReason := .womanPregnancyOrQualifyingIllness .established} = .separatePregnancyRoute",
        "direct {sex with sexReason := .womanPregnancyOrQualifyingIllness .unverified} = .needEvidence",
        "direct {sex with sexReason := .womanBreastfeeding, becauseOfGround := .ruledOut} = .direct",
        "direct {sex with sexReason := .womanBreastfeeding, comparison := noLess} = .noDirectOnThisBasis",
        "assess offer age = .definitionResult .justifiedAge",
        "assess offer belief = .prohibitedUnder39",
        "assess {offer with place := .scotland} sex = .prohibitedUnder39",
        "assess {offer with place := .wales} disability = .prohibitedUnder39",
        "assess {offer with place := .northernIreland} belief = .outside",
        "assess {offer with day := reviewed.addDays (-1)} belief = .outside",
        "assess {offer with day := reviewed.addDays 1} belief = .outside",
        "assess {offer with otherExceptionsExcluded := .unverified} belief = .unresolved",
        "assess {offer with coveredDomesticEmployment := .ruledOut} belief = .outside",
        "assess {offer with refusalToOffer := .ruledOut} belief = .outside",
        "assess {offer with occupational := .unknown} belief = .unresolved",
        "assess {offer with occupational := .raised requirement} belief = .exceptionApplies",
        "assess {offer with occupational := .raised requirement} sex = .prohibitedUnder39",
        "assess {offer with occupational := .raised unmet} sex = .exceptionApplies",
        "requirement.shown .marriage = .ruledOut",
        "negative.shown .marriage = .established",
        "negative.shown .genderReassignment = .established",
        "assess {offer with positiveAction := .unknown} belief = .unresolved",
        "assess {offer with positiveAction := .raised tie} belief = .exceptionApplies",
        "assess {offer with positiveAction := .raised policy} belief = .prohibitedUnder39",
        "assess {offer with positiveAction := .raised weak} belief = .unresolved",
        "Preference.permitted {tie with asQualified := .ruledOut} = .ruledOut",
        "Preference.permitted {tie with disadvantageAndAim := .ruledOut} = .ruledOut",
        "Preference.permitted {tie with disadvantageAndAim := .ruledOut, lowParticipationAndAim := .established} = .established"])
    code = f"import {MODULE}\n\nopen {MODULE}\n\nnamespace UKLaw.CheckedEqualityDirect2010\n"
    code += """
def aim : AgeCase := ⟨.established, .established, .established, .established, .established, .established⟩
def like : Comparison := ⟨false, .ruledOut, .ruledOut, .ruledOut, .established⟩
def noLess : Comparison := {like with lessFavourable := .ruledOut}
def unionContrast : Comparison := {like with materialUnionDifference := .established}
def abilityContrast : Comparison := {like with materialAbilityDifference := .established}
def age : Claim := {ground := .age, actorShares := .unverified, becauseOfGround := .established,
                    comparison := like, age := aim}
def belief : Claim := {age with ground := .religionBelief}
def sex : Claim := {belief with ground := .sex, sexReason := .independent}
def disability : Claim := {belief with ground := .disability, nonDisabledAndOnlyDisabledPreference := .ruledOut}
def offer : Refusal := ⟨reviewed, .england, .established, .established, .established, .absent, .absent⟩
def requirement : Requirement := ⟨false, .established, .established, .ruledOut, .established⟩
def unmet : Requirement := {requirement with actuallyUnmet := .established}
def negative : Requirement := {unmet with negativeForm := true}
def tie : Preference := ⟨.established, .ruledOut, .established, .established, .established, .established⟩
def policy : Preference := {tie with noPreferentialPolicy := .ruledOut}
def weak : Preference := {tie with proportionate := .unverified}

"""
    for i, test in enumerate(tests, 1):
        code += f"theorem check{i:03} : {test} := by decide +kernel\n"
    return code + "\nend UKLaw.CheckedEqualityDirect2010\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true", help="Allow missing legislation XML to be fetched")
    args = parser.parse_args()
    result = evidence(OfficialSources(CACHE / "official", offline=not args.download, timeout=40))
    capture = OUTPUT / "capture.json"
    require(json.loads(capture.read_bytes()) == source_pins(result), "Official source pins differ")
    result["capture_sha256"] = digest(capture)
    paths = [MODEL, Path("UKLaw/Core.lean")]
    paths.extend(Path("audit") / f"{name}.py" for name in (
        "equality_direct_2010", "commencement_catalogue", "primary_scope", "collect_effects", "primary_cohort_sources",
        "recovered_appointments", "provision_assessment", "provision_commencement", "uksc_catalogue",
        "uksc_judgments", "sources"))
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        manifest_write(draft / "sources.json", result)
        require(args.expect is None or (draft / "sources.json").read_bytes() == args.expect.read_bytes(),
                "Equality review replay differs")
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, {len(result['official_source_hashes'])} legislation sources and {NEUTRAL}.")


if __name__ == "__main__":
    main()
