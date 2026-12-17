"""Specific commencement, application and savings evidence for multi-instrument revocations."""

import re
from datetime import date, timedelta

from .clml import plain
from .commencement_catalogue import source_words
from .instrument_dates import title_key
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .recovered_appointments import require
from .removal_scopes import footnote_target, only
from .sources import LEG, META

ANNOTATED = {"uksi/2024/824": "reg. 2", "uksi/2025/1064": "reg. 2", "uksi/2026/356": "reg. 3(b)"}


def preserve_application(row, words):
    """Keep opening application clauses even where the feed calls a revocation unqualified."""
    authority = row["source_authority"]
    if not authority or row["authority"] == row["subject"]:
        return
    constraints = {p: text for p, values in words.items() if re.fullmatch(r"(article|regulation|rule)/1/\d+", p)
                   for text in values if re.match(r"^(This Order|These (Regulations|Rules)) (shall |only )?"
                                                   r"(have effect|has effect|apply |applies )", text)}
    if constraints:
        authority["opening_application"] = constraints
    if row["authority"] in {"ssi/2026/97", "ssi/2025/41"}:
        text = constraints["article/1/2"]
        day, = printed_date(text)
        require(text.startswith("This Order has effect in relation to taxable disposals made, or treated as made, on or after ")
                and day == row["source_boundary"]["day"], "Taxable disposal threshold changed")
        authority["disposals_from"] = day
    if row["authority"] == "wsi/2026/111":
        text = constraints["regulation/1/3"]
        day, = printed_date(text)
        require(text.startswith("These Regulations apply in relation to financial years beginning on or after ")
                and constraints["regulation/1/4"] == "These Regulations apply in relation to Wales."
                and day > row["source_boundary"]["day"], "Financial year or application changed")
        authority["financial_years_from"] = day


def making_assumption(row, sources):
    """A conditional practice reading, independent of the revised annotation."""
    counts = {"uksi/2024/824": 2, "uksi/2025/1064": 2, "uksi/2026/356": 3, "uksi/2026/953": 7}
    item = row["authority"]
    if item not in counts or row["source_boundary"]:
        return
    doc = sources.document(item, "made")
    body = doc.root.find(LEG + "Secondary/" + LEG + "Body")
    ids = [node.get("id") for node in body.iter(LEG + "P1")]
    require(ids == [f"regulation-{n}" for n in range(1, counts[item] + 1)] and
            row["source_authority"]["clause"].split("/")[1] == str(counts[item]) and
            doc.digest == row["original"]["sha256"] and row["original"]["making_day"],
            "The reviewed body, revocation address or making evidence differs")
    words = source_words(doc, item)
    timings = {k: v for k, v in words.items() if k.startswith("regulation/") and
               re.search(r"comes? into (?:force|operation)|takes? effect", " ".join(v), re.IGNORECASE)}
    if item == "uksi/2026/356":
        require(list(timings) == ["regulation/2"] and "of the Finance (No. 2) Act 2017 come into force."
                in only(words, "regulation/2"), "The appointed day may apply to regulation 3")
    elif item == "uksi/2026/953":
        require(set(timings) == {"regulation/2", "regulation/3/1", "regulation/4", "regulation/5", "regulation/6"}
                and "the following provisions of the Act come into force" in only(words, "regulation/2")
                and all("regulation 2" in only(words, k) for k in ("regulation/3/1", "regulation/4", "regulation/5"))
                and only(words, "regulation/6").startswith("Section 23(10) of the Act"),
                "The appointed days may apply to regulation 7")
    else:
        require(not timings and set(words) == {"regulation/1/1", "regulation/1/2", "regulation/2"}
                and only(words, "regulation/1/2").startswith("These Regulations extend to "),
                "The commencement review needs repeating")
    row["practice_assumption"] = {"making_day": row["original"]["making_day"],
                                  "reviewed_body": ids, "timing_of_other_provisions": timings,
                                  "reference": "https://www.legislation.gov.uk/pdfs/StatutoryInstrumentPractice_5th_Edition.pdf#page=11"}


def receipt(doc):
    return {"url": doc.url, "sha256": doc.digest}


def annotation(sources, item):
    doc = sources.document(item, str(AS_OF))
    comments = [plain("".join(n.itertext())) for n in doc.root.iter(LEG + "Commentary") if n.get("Type") == "F"]
    require(len(comments) == 1, "The expected sole revocation annotation is missing")
    m = re.match(r"(Order|Regulations) revoked \((\d+)\.(\d+)\.(\d{4})\) by ", comments[0])
    require(m, "The dated annotation does not record a whole revocation")
    return {**receipt(doc), "annotation": comments[0], "day": str(date(int(m[4]), int(m[3]), int(m[2])))}


def secondary_dates(row, sources, words):
    owner, subject = row["authority"], row["subject"]
    if owner in ANNOTATED:
        note = annotation(sources, subject)
        suffix = f"(S.I. {owner.split('/', 1)[1]}), {ANNOTATED[owner]}"
        require(note["annotation"].endswith(suffix) and note["day"] == row["original"]["making_day"]
                and row["source_authority"] and not row["source_boundary"], "Unsupported inferred making day")
        row["dated_edition"] = note
        row["finding"] = "making_day_corroborated_by_dated_annotation"
        row["corroborated_date_agreement"] = "sameNamedDay" if note["day"] == row["publisher_ending_day"] else "differentDay"
    if owner == "uksi/2024/1211" and subject == "uksi/2024/1150":
        original = sources.document(subject, "made")
        prior = only(source_words(original, subject), "article/1/b")
        note = annotation(sources, subject)
        timing = only(words, "article/1/b/i")
        require(only(words, "article/1/b") == "comes into force—" and
                timing == "as regards articles 1 and 14, immediately before 4th December 2024;"
                and row["source_authority"]["clause"] == "article/14" and
                prior == "comes into force on 4th December 2024; and" and
                "(S.I. 2024/1211), arts. 1(b)(i), 14" in note["annotation"], "Fishery sequence changed")
        scheduled, = printed_date(prior)
        last = str(date.fromisoformat(scheduled) - timedelta(days=1))
        require(last == note["day"], "The editorial day differs from the day before commencement")
        row["dated_edition"] = {**note, "subject_original": receipt(original), "scheduled": scheduled,
                                "scheduled_wording": prior}
        row["source_authority"]["qualification"] = [only(words, p) for p in ("article/12", "article/13/1")]
        row["source_boundary"] = {"source": "immediately_before_named_day", "day": last, "boundary": "endsDay",
                                  "clause": "article/1/b/i", "wording": timing, "anchor_day": scheduled, "offset": -1}
        row["finding"] = "immediately_before_scheduled_start"


def fiscal(row, effect, sources, words, titles):
    subject = row["subject"]
    if subject == "uksi/2024/348":
        original = sources.document("ukpga/2025/8", "enacted")
        paired = sources.document("ukpga/2025/8", str(AS_OF))
        revised = source_words(paired, "ukpga/2025/8")
        paths = {r["path"] for r in effect["affecting_refs"]}
        operative = only(words, "section/29/6")
        application = only(words, "section/29/9")
        require(paths == {"ukpga/2025/8/section/29/6", "ukpga/2025/8/section/29/9"} and
                operative.endswith(" are revoked.") and title_key(operative.removesuffix(" are revoked.")) == titles[subject]
                and application == "The amendments and revocation made by this section have effect in relation to claims made on or after 30 October 2024."
                and all(revised[p] == words[p] for p in ("section/29/6", "section/29/9")),
                "Finance Act revocation or application differs")
        assent, = original.root.iter(META + "EnactmentDate")
        text, = original.root.iter(LEG + "DateOfEnactment")
        day, = printed_date(plain("".join(text.itertext())))
        cutoff, = printed_date(application)
        require(assent.get("Date") == day and cutoff < day, "Assent or retrospective application changed")
        row["publisher_addresses"] = sorted(paths)
        row["source_authority"] = {"clause": "section/29/6", "wording": operative, "shape": "named_revocation",
                                   "qualification": "section/29/9", "claims_from": cutoff, "application": application,
                                   "dated": receipt(paired)}
        row["source_boundary"] = {"day": day, "boundary": "beginsDay", "source": "assent_with_distinct_claims_cutoff"}
        row["finding"] = "assent_and_claims_condition"
    elif subject == "uksi/2024/1204":
        instrument = sources.document("uksi/2025/1078", "made")
        wrong = sources.document("uksi/2024/620", "made")
        original = sources.document(subject, "made")
        power, = (plain("".join(n.itertext())) for n in original.root.iter(LEG + "EnactingText"))
        require("powers conferred by section 3 of the Financial Services and Markets Act 2023" in power
                and only(words, "schedule/1/paragraph/a/iii") == "subordinate legislation made under section 3, or"
                and only(words, "section/86/4") == "Different days may be appointed for different purposes.",
                "Missing financial power or scope")
        appointments = source_words(instrument, "uksi/2025/1078")
        separate = only(source_words(wrong, "uksi/2024/620"), "regulation/2/d")
        wording = only(appointments, "regulation/7/e")
        opening = only(appointments, "regulation/7")
        common = only(appointments, "regulation/7/a")
        saving = only(words, "section/1/4")
        prefix = "in Part 5 (other EU-derived legislation) of Schedule 1, the revocation of "
        require(only(words, "section/1/1") == "The legislation referred to in Schedule 1 is revoked." and
                only(words, "section/86/3") == "The rest of this Act comes into force on such day as the Treasury may by regulations appoint."
                and "does not affect the continued effect of any amendments" in saving
                and common == "section 1(1), so far as it relates to the provisions in paragraphs (b) to (e) of this regulation;"
                and wording.startswith(prefix) and title_key(wording.removeprefix(prefix)) == titles[subject]
                and footnote_target(instrument.root, "regulation/7/e", subject)
                and "Risk Margin" in separate and "SI0620" in effect["attributes"]["Comments"],
                "The financial appointment or conflicting note differs")
        note = annotation(sources, subject)
        day, = printed_date(opening)
        require(note["day"] == day and "S.I. 2025/1078, reg. 7(e)" in note["annotation"], "Financial appointment changed")
        row["dated_edition"] = note
        row["source_authority"] = {"clause": "section/1/1", "shape": "named_by_appointment", "wording": only(words, "section/1/1"),
                                   "qualification": saving, "schedule": words["schedule/1/part/5"][0],
                                   "power": power, "subject_original": receipt(original),
                                   "appointment": receipt(instrument), "appointment_scope": [common, wording],
                                   "contrary_feed_comment": effect["attributes"]["Comments"],
                                   "other_instrument": receipt(wrong), "other_provision": separate}
        row["source_boundary"] = {"day": day, "boundary": "onDay", "source": "specific_appointment",
                                  "clause": "regulation/7", "wording": opening}
        row["finding"] = "appointment_with_preserved_amendments"


def sentence_timing(row, sources, words):
    subject = row["subject"]
    if subject not in {"uksi/2025/833", "uksi/2024/844"}:
        return
    recall = subject == "uksi/2025/833"
    path = "section/33/13/f" if recall else "section/23/10"
    order = "uksi/2026/86" if recall else "uksi/2026/953"
    doc = sources.document(order, "made")
    w = source_words(doc, order)
    require(row["source_authority"]["clause"] == path and "is revoked." in only(words, path)
            and "Secretary of State may by regulations appoint" in only(words, "section/49/1")
            and "Different days may be appointed" in only(words, "section/49/2")
            and only(w, "regulation/1/2") == "These Regulations extend to England and Wales.",
            "The trigger, jurisdiction or operative provision differs")
    if recall:
        opening = "regulation/3"
        require(only(w, "regulation/3/b") == "save as set out in regulation 4—" and
                only(w, "regulation/3/b/iv").startswith("section 33 (") and
                w["regulation/4/1"] == ("Subject to paragraph (2), in relation to a person who—",
                                        "the provisions in regulation 3(b) come into force on the relevant day.") and
                only(w, "regulation/4/1/a") == "has been recalled before 31st March 2026, and" and
                only(w, "regulation/4/1/b") == "immediately before 31st March 2026 is being detained in custody as the result of having been so recalled," and
                only(w, "regulation/4/2") == (
                    "Where a person who falls within paragraph (1) is being detained as a result of the Parole Board "
                    "having decided, following a reference under section 255C(4) of the Criminal Justice Act 2003, "
                    "that the person is unsuitable for release, the provisions in regulation 3(b) come into force "
                    "in relation to that person on the later of—") and
                only(w, "regulation/4/2/a") == "the day after the end of the period of 56 days beginning with the day after the day the decision is served on the Secretary of State, and"
                and only(w, "regulation/4/2/b") == "the relevant day." and
                "the longest of those sentences" in only(w, "regulation/4/4"), "Recall conditions changed")
        bands = []
        for label in "abcdef":
            sentence = only(w, "regulation/4/3/" + label)
            lower = re.search(r"greater than (\d+) days", sentence)
            upper = re.search(r"less than (\d+) days", sentence)
            first = int(lower[1]) + 1 if lower else 1
            last = int(upper[1]) - 1 if upper else None
            day, = printed_date(sentence)
            require(first == (bands[-1]["last"] + 1 if bands else 1) and (last is None or first <= last),
                    "Non-contiguous recall bands")
            bands.append({"first": first, "last": last, "day": day, "wording": sentence})
        require(bands[-1]["last"] is None, "A new upper limit requires review")
        application = {k: v for k, v in words.items() if k.startswith("section/33/14")}
        require("recalled before that day except where" in only(words, "section/33/14")
                and "is in custody or detention" in only(words, "section/33/14/a")
                and "is not being dealt with in accordance with section 255C" in only(words, "section/33/14/b"),
                "Recall application exception changed")
        row["source_authority"]["application"] = application
        row["recall_bands"] = bands
    else:
        opening = "regulation/2"
        require("(10)" in only(w, "regulation/2/b") and "save as set out in regulations 3 to 6" in only(w, "regulation/2/b")
                and "on licence subject to a curfew condition" in only(w, "regulation/4")
                and "does not come into force" in only(w, "regulation/6") and "section 250" in only(w, "regulation/6"),
                "Phased release exception changed")
        application = {k: v for k, v in words.items() if re.match(r"section/23/1[2-5](?:/|$)", k)}
        passages = {"12": "imposed before that day if, immediately before that day",
                    "12/a": "pursuant to the sentence, or", "12/b": "curfew condition within the meaning of section 253",
                    "13": "if subsection (14) or (15) applies to the sentence",
                    "14/a": "Part 3 of Schedule 13", "14/b": "not imposed under section 91",
                    "15/a": "section 244 of the Criminal Justice Act 2003 applies",
                    "15/b": "life imprisonment could have been imposed (in the case of an offender aged 21 or over)",
                    "15/c": "subsection (4) or (5) of section 244ZA", "15/c/i": "(date of sentence) were omitted",
                    "15/c/ii": "at date of imposition of sentence) were omitted", "15/c/iii": "section 96"}
        require(all(fragment in only(application, "section/23/" + k) for k, fragment in passages.items())
                and "section 209" in only(application, "section/23/14/b")
                and "section 250" in only(application, "section/23/14/b"), "Earlier sentence application changed")
        row["source_authority"]["application"] = application
    revised = sources.document(subject, str(AS_OF))
    notes = [plain("".join(n.itertext())) for n in revised.root.iter(LEG + "Commentary")
             if n.get("Type") == "F" and order.removeprefix("uksi/") in "".join(n.itertext())]
    require(len(notes) == 1 and "Order revoked" in notes[0], "Different qualified revocation in revised edition")
    row["source_authority"]["revised_subject"] = {**receipt(revised), "note": notes[0]}
    day, = printed_date(only(w, opening))
    row["source_authority"].update(qualification="person_specific", appointment=receipt(doc),
                                   applicability={k: v for k, v in w.items() if k.startswith("regulation/")})
    row["source_boundary"] = {"day": day, "boundary": "onDay", "source": "ordinary_case_only",
                              "clause": opening, "wording": only(w, opening)}
    row["finding"] = "ordinary_date_with_individual_exceptions"
