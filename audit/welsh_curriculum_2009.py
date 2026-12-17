"""Reconcile the Welsh and English publication flags and the staged 2022 curriculum amendments."""

import argparse
import subprocess
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import editions_2009 as editions
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_span import read
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = editions.ROOT / "welsh-curriculum"
EDITION = editions.OUTPUT / "dated-sources.json"
MODEL = "UKLaw.Legislation.WelshCurriculum2009"
LEARNING, LOCAL, CURRICULUM = "mwa/2009/1", "mwa/2009/2", "wsi/2022/744"
DATES = [f"{i}-09-01" for i in range(2022, 2027)]
FEEDS = {LEARNING: 164, LOCAL: 280, CURRICULUM: 95, "wsi/2009/3174": 4, "wsi/2011/97": 0, "wsi/2016/86": 0}
TARGETS = {"s. 35": "(2)", "s. 43(2)(a)": "(3)", "Sch. para. 21 cross-heading": "(4)(a)",
           "Sch. para. 21": "(4)(b)", "Sch. para. 22": "(4)(b)"}
FILES = (EDITION, Path(MODEL.replace(".", "/") + ".lean"), *map(Path, (
    "audit/welsh_curriculum_2009.py", "audit/editions_2009.py", "audit/remote_gambling_2014.py",
    "audit/primary_cohort_sources.py", "audit/recovered_appointments.py", "audit/provision_versions.py",
)))


def node(doc, label):
    found, = [e for e in doc.root.iter() if e.get("id") == label]
    return found


def clause(doc, label, *terms):
    words = text(node(doc, label))
    require(all(t in words for t in terms), f"Review {doc.url} {label}")
    return words


def schedule(doc, welsh):
    groups = (("addysg feithrin", "blwyddyn derbyn", "1 i 6", "7 y darperir cwricwlwm perthnasol"),
              ("7 ac 8",), ("mlwyddyn 9",), ("mlwyddyn 10",), ("11 i 13",)) if welsh else (
                  ("nursery education", "reception year", "years 1 to 6", "year 7 who are provided with a relevant curriculum"),
                  ("7 and 8",), ("year 9",), ("year 10",), ("11 to 13",))
    phases = {}
    for letter, day, terms in zip("abcde", DATES, groups, strict=True):
        prefix = "1 Medi " if welsh else "1 September "
        phases[day] = clause(doc, "regulation-1-3-" + letter, prefix + day[:4], *terms)
    reference = "adran 116E(1) o Ddeddf Addysg 2002 neu" if welsh else "section 116E(1) of the Education Act 2002 or"
    omit = "hepgorer" if welsh else "omit"
    label = "schedule-2-paragraph-11-"
    return {"phases": phases, "instructions": [
        clause(doc, label + "1", "Mesur Dysgu a Sgiliau (Cymru) 2009" if welsh else "Learning and Skills (Wales) Measure 2009"),
        clause(doc, label + "2", "35", "33N(1)", omit, "fourth key stage"),
        clause(doc, label + "3", "43", "(2)", "(a)", omit, reference),
        clause(doc, label + "4-a", omit, "21"),
        clause(doc, label + "4-b", omit, "21 a 22" if welsh else "21 and 22")], "reference": reference}


def feed_evidence(sources):
    rows, counts = {}, {}
    for owner, expected in FEEDS.items():
        feed = feed_for(sources, owner)
        rows[owner] = changes(sources, feed, owner)
        require(len(rows[owner]) == expected, f"Check changed feed at {owner}")
        counts[owner] = {"effects": expected, "pages": [p["url"] for p in feed["pages"]]}
    require(all(e["type"] == "coming into force" for e in rows[CURRICULUM])
            and sorted(stage["day"] for e in rows[CURRICULUM] if e["affected_label"] == "Sch. 2 para. 11"
                       and e["affecting_label"] == "reg. 1(3)" for stage in e["stages"]) == DATES,
            "Check commencement of the amending regulations")
    require([(e["affected_label"], e["type"]) for e in rows["wsi/2009/3174"]
             if e["type"] != "coming into force"] == [("art. 3", "words substituted")],
            "Recheck the original appointment under article 2")
    selected = [e for e in rows[LEARNING] if e["affecting_act"] == CURRICULUM]
    require(Counter(e["affected_label"] for e in selected) == Counter(TARGETS.keys()), "Changed amendment targets")
    for e in selected:
        require(e["affecting_label"] == "Sch. 2 para. 11" + TARGETS[e["affected_label"]]
                and e["type"] in ("words omitted", "omitted")
                and [stage["day"] for stage in e["stages"]] == DATES
                and all(stage["attributes"]["WelshApplied"] == stage["attributes"]["Applied"] == "true"
                        for stage in e["stages"]), "Check the five published stages")
    child, = [e for e in rows[LEARNING] if e["affecting_act"] == "asc/2025/3" and e["affected_label"] == "Sch. para. 22(c)"]
    repeal, = [e for e in rows[LOCAL] if e["affected_label"] == "Sch. 3" and e["type"] == "repealed"]
    require(child["type"] == "omitted" and child["stages"][-1]["day"] == "2025-09-10"
            and repeal["affecting_act"] == "anaw/2015/2" and repeal["stages"][-1]["day"] == "2016-04-01",
            "Review independent omissions")
    return {"controls": counts, "curriculum": selected, "independent_child": child, "local_repeal": repeal}


def chronology(sources):
    first, second = [sources.document(k, "made") for k in ("wsi/2009/3174", "wsi/2011/97")]
    later = sources.document("asc/2025/3", "enacted")
    authority = sources.document("anaw/2015/2", "enacted")
    order = sources.document("wsi/2016/86", "made")
    stamp, = later.root.iter(META + "EnactmentDate")
    require(stamp.get("Date") == "2025-07-10", "Check July assent")
    return {"2009-12-07": [clause(first, "article-2-1", "come into force on 7 December 2009")[:80],
                           clause(first, "article-2-1-n", "section 43"), clause(first, "article-2-1-r", "11 to 22")],
            "2011-01-19": [clause(second, "article-2-1", "19 January 2011")[:120], clause(second, "article-2-1-j", "section 35")],
            "2016-04-01": [clause(authority, "schedule-4-paragraph-20", "Local Government (Wales) Measure 2009"),
                           clause(authority, "schedule-4-paragraph-23", "Schedule 3 is repealed"),
                           clause(authority, "section-56-2", "by order appoint"),
                           clause(order, "article-3", "1 April 2016", "Schedule 4", "save for paragraph 34")[-110:]],
            "2025-09-10": [stamp.get("Date"), clause(later, "section-9-2", "two months beginning with"),
                           clause(later, "section-9-2-d", "Schedule 1"), clause(later, "section-9-3", "paragraph 22(2)(a)(i)"),
                           clause(later, "schedule-1-paragraph-60", "in paragraph 22, omit paragraph (c)")]}


def omitted(node, label):
    return "".join(text(node).split()).removeprefix(label).strip(".") == "" and "." in text(node)


def reconcile(owner, sources, record):
    docs = [editions.audit.pinned(sources, record["editions"][owner][key]) for key in ("dated", "dated_cy")]
    indexes = [editions.audit.publication(d, owner, True) for d in docs]
    result = editions.bilingual(*indexes)
    require(result == record["details"][owner]["dated_pair"], "Different bilingual index")
    en, cy = docs
    parents = {child: parent for parent in cy.root.iter() for child in parent}
    flags = {}
    for address, pair in result["different_publication_flags"].items():
        label = address.removeprefix(owner + "/").replace("/", "-")
        other = node(cy, label)
        reading = pair["cy"][0][0]
        if reading == "inactive":
            ancestor = other
            while ancestor.get("Match") != "false" and ancestor in parents:
                ancestor = parents[ancestor]
            require(ancestor.get("Match") == "false", "Check Welsh Match attribute")
            flags[address] = "matchFalse"
        elif reading == "repealed":
            require(owner == LOCAL and label == "schedule-3" and other.get("Status") == "Repealed"
                    and node(en, label).get("Status") is None, "Check Schedule 3 marker")
            flags[address] = "repealedSchedule"
        else:
            require(owner == LEARNING and reading == "retainedWording" and
                    any(e.get("RetainText") == "true" for e in other.iter(LEG + "Repeal")), "Check retained text")
            flags[address] = "retainedRepeal"
    if owner == LOCAL:
        require(not result["only_cy"] and not result["only_en"], "Missing language pair")
        for d in docs:
            bodies = list(node(d, "schedule-3").iter(LEG + "P1"))
            require(len(bodies) == 9 and all(omitted(e, str(i)) for i, e in enumerate(bodies, 1)),
                    "Schedule 3 has body text to check")
    else:
        require(not result["only_en"] and result["only_cy"] ==
                [owner + "/schedule/paragraph/22/" + a for a in "abc"], "Review the three Welsh addresses")
        for n in (21, 22):
            require(omitted(node(en, f"schedule-paragraph-{n}"), str(n)), "Check English omission marker")
        require(omitted(node(cy, "schedule-paragraph-22-c"), "c"), "Review independent child marker")
    return flags, docs


def annotations(sources, docs, measures, record):
    in_both = ("section-35", "section-43-2-a", "schedule-paragraph-21", "schedule-paragraph-22")
    result = {}
    for i, lang in enumerate(("en", "cy")):
        orig = read(editions.INTAKE)["originals"][LEARNING]["original" + ("_cy" if i else "")]
        require(record["sources"][orig["url"]] == orig["sha256"], "Different original edition")
        original = editions.audit.pinned(sources, orig)
        current = docs[i]
        for label, phrase in zip(in_both, ["fourth key stage", measures[lang]["reference"], None, None], strict=True):
            original_words = text(node(original, label))
            element = node(current, label)
            if phrase:
                require(phrase in original_words and (phrase in text(element)) == bool(i), "Check the target words")
            if i:
                retained = list(element.iter(LEG + "Repeal"))
                require(retained and all(n.get("RetainText") == "true" for n in retained)
                        and (not phrase or any(phrase in text(n) for n in retained)), "Missing repeal markup")
                notes = {n.get("CommentaryRef") for n in retained}
                note, = [text(node(current, k)) for k in notes if "2022/744" in text(node(current, k))]
                require(all(f"1.9.{year}" in note for year in range(2022, 2026)) and "1.9.2026" not in note,
                        "Check the Welsh stage annotations")
                result[label] = {"retained_fragments": len(retained), "welsh_note": note}
            else:
                notes = [text(node(current, n.get("Ref"))) for n in element.iter(LEG + "CommentaryRef")]
                require(any("2022/744" in t and "1.9.2026" in t for t in notes), "Check English note")
    return result


def verify(sources):
    record = read(EDITION)
    require(record["as_of"] == str(AS_OF) and record["dependencies"]["audit/editions_2009.py"] ==
            digest(Path("audit/editions_2009.py")), "Stale edition receipt")
    instructions = {lang: schedule(sources.document(CURRICULUM, selector), lang == "cy")
                    for lang, selector in (("en", "made"), ("cy", "made/welsh"))}
    flags, docs = reconcile(LEARNING, sources, record)
    flags.update(reconcile(LOCAL, sources, record)[0])
    counts = dict(Counter(flags.values()))
    require(counts == {"matchFalse": 24, "retainedRepeal": 3, "repealedSchedule": 1}
            and len(flags) == record["bilingual_dated"]["different_publication_flags"], "Recheck Welsh flags")
    result = {"as_of": str(AS_OF), "flags": flags, "flag_counts": counts, "instructions": instructions,
              "annotations": annotations(sources, docs, instructions, record),
              "chronology": chronology(sources), "effects": feed_evidence(sources)}
    return {**result, "sources": dict(sorted(sources.used.items())), "dependencies": {str(k): digest(k) for k in FILES}}


def proof(data):
    lines = [f"import {MODEL}", "", "open UKLaw " + MODEL, ""]
    counts = data["flag_counts"]
    cases = {}
    for day, labels in zip(DATES, ([".nursery", ".reception", ".oneToSix", "(.seven .established)"],
                                   ["(.seven .ruledOut)", ".eight"], [".nine"], [".ten"], [".elevenToThirteen"]), strict=True):
        prior = str(date.fromisoformat(day) - timedelta(days=1))
        require(all(day in v["phases"] for v in data["instructions"].values()), "Bilingual phase missing")
        for group in labels:
            cases[group] = day
            for point, expected in ((prior, "ruledOut"), (day, "established")):
                lines.append(f"example : phase {day_term(point)} {group} = .{expected} := by decide +kernel")
    for group in [*cases, "(.seven .unverified)"]:
        lines.append(f"example : phase {day_term(str(AS_OF))} {group} = .established := by decide +kernel")
    for day in DATES:
        lines.append(f"example : phase {day_term(day)} .unspecified = .unverified := by decide +kernel")
    lines += [(f'example : separateDay = {day_term(data["effects"]["independent_child"]["stages"][-1]["day"])} '
               ':= by decide +kernel'),
              f'example : {" + ".join(str(n) for n in sorted(counts.values()))} = {len(data["flags"])} := by decide +kernel',
              ""]
    return "\n".join(lines)


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(exist_ok=True, parents=True)
    subprocess.run(["lake", "build", MODEL], check=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        json_file(work / "sources.json", {**data, "proof_sha256": digest(lean)})
        if expected:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        if expected != output:
            output.mkdir(exist_ok=True)
            for file in work.iterdir():
                file.replace(output / file.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["flag_counts"])
