"""Initial English and UK appointments for the Apprenticeships, Skills, Children and Learning Act 2009."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import late_timing_2009 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .effects_2009 import OUTPUT as EFFECTS
from .primary_cohort_sources import feed_for
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources

OUTPUT = ROOT / "education-appointments"
ACT = "ukpga/2009/22"
MODEL = Path("UKLaw/Legislation/StudyTraining2009.lean")
FILES = (ROSTER, MODEL, timing.OUTPUT / "timing.jsonl.gz", timing.OUTPUT / "coverage.json",
         EFFECTS / "changes.jsonl.gz", EFFECTS / "coverage.json",
         *map(Path, ("audit/education_appointments_2009.py", "audit/primary_cohort_sources.py", "audit/late_timing_2009.py",
             "audit/provision_assessment.py", "audit/remote_gambling_2014.py", "audit/commencement_catalogue.py",
             "audit/sources.py", "UKLaw/Interpretation/EventCommencement.lean", "UKLaw/Legislation/HolidayPayClaims.lean",
             "UKLaw/Interpretation/Periods.lean")))
ORDERS = {
    "uksi/2009/3317": "e570a9b9f0fce53efdafa3e3c3223baa69b27d115e571b0f91c740841bc79a7c",
    "uksi/2010/303": "eb38d55ff8969113fd860eea2c2e8572468dceb5ab32dc973e78bbecb9b45ada",
    "uksi/2010/1151": "c90829b5d0775aa554f6401ab995bcce956da73b31b4f6cfb1c2342162334aa0",
    "uksi/2010/2374": "48d378c34ed8113bf697c13497b72d8d501895eaf98938f66fc7741a4b29998a",
    "uksi/2011/200": "efb007aa0c696b622ecdf0b5018e85f71dce49703348974719dbe2a962d190d7",
    "uksi/2010/1891": "008bb558b24a168c007016a24c2d168155af51ae499f7215ceff7106a01d6fbf",
    "uksi/2011/882": "223b05c9d79fd09d042fa7b8fed94e04a9247859a38bcc71520ff802cc3ae4d2",
    "uksi/2010/1702": "bf9761b61531727b78eda09f791bab73736c761c2ff210642db23bcd73cbd088",
}
FIRST, SECOND, THIRD, FOURTH, FIFTH, AMEND, OMIT, REVOKE = ORDERS
JAN, APR, SEP = "2010-01-12", "2010-04-01", "2010-09-01"


def subject(path):
    unit, number, *tail = path.split("/")
    n = int(number)
    if unit == "section":
        split = {112, 148, 158, 159, 160, 178, 193, 202, 249}
        sub = int(tail[0]) if n in split and tail else 0
        limb = tail[1] if (n, sub) in ((148, 1), (193, 2)) and len(tail) > 1 else ""
        return "body", n, sub, limb
    require(unit == "schedule", "Review the original label")
    p = int(tail[1]) if tail and n in (2, 3, 6, 8, 12) else 0
    i = int(tail[2]) if (n, p) == (3, 13) and len(tail) > 2 else 0
    return "schedule", n, p, i


def routes():
    rules = {}

    def add(when, basis, sections=(), others=(), by=False):
        for p in [*(f"section/{n}" for n in sections), *others]:
            require(p not in rules, f"Contradictory date for {p}")
            rules[p] = ("by" if by else "exact", when, basis)

    def paras(n, *numbers):
        return [f"schedule/{n}/paragraph/{a}" for a in numbers]

    add(JAN, FIRST + "/article/2", [55, 56, 126, 195, 203, 204, 226, *range(227, 242), *range(251, 256), 257, 258, 261],
        ["section/" + p for p in ("112/1", "112/2", "112/3", "178/2", "193/1", "193/2/a",
                                  "193/3", "193/4", "193/5", "202/1", "202/2")]
        + [*paras(2, 10), *paras(8, 12, 13, 14), "schedule/13", "schedule/15"])
    add(APR, SECOND + "/article/3",
        [41, 42, 43, 44, 46, 47, 53, 54, 57, *range(60, 91), *range(100, 105),
         *range(106, 112), *range(113, 125), 196, 197, 256],
        ["section/193/2/b", *paras(2, 2, 3, 4, 5), *paras(3, *range(1, 13), "13/1", "13/3", "13/4", *range(14, 23)),
         "schedule/4", "schedule/5", *paras(6, *range(1, 54), *range(57, 63)), "schedule/7"])
    add(APR, SECOND + "/article/3 (remainder)", [112, 125, 193, 194, 225], [*paras(2, 7, 8, 9), "schedule/8"], True)
    add(SEP, SECOND + "/article/6 (remainder)", [59], ["schedule/2"], True)
    add(SEP, SECOND + "/article/6 with " + AMEND + "/article/2", [242, 243, 244, 245], ["section/249/3"])
    add(APR, THIRD + "/article/2", [*range(127, 145), 147, *range(149, 155), 156, 157, *range(161, 174),
                                  175, 176, 177, 179, *range(181, 192)],
        ["section/" + p for p in ("148/1/a", "148/1/b", "148/2", "158/2", "159/1", "159/2", "160/1", "160/2")]
        + ["schedule/9", "schedule/10", "schedule/11",
           *paras(12, *range(1, 11), 12, *range(20, 27), 28, *range(30, 44))])
    add(APR, THIRD + "/article/2 (remainder)", [178], by=True)
    add("2010-09-30", FOURTH + "/article/2", [23, 24, 25, 26, 27])
    add("2011-02-28", FOURTH + "/article/3", others=["section/202/3"])
    add("2011-02-28", FIRST + "/article/2 and " + FOURTH + "/article/3", [202], by=True)
    add("2011-03-01", FIFTH + "/article/2", [13, 14, 15, 16, 38])
    add("2011-04-06", FIFTH + "/article/3", [1, 3, 4, 5, 6, 17, 37, 105])
    add("2011-08-01", FIFTH + "/articles/3-4 (England then Wales)", [32, 33, 34, 35, 36], by=True)
    return rules


def lookup(path, rules):
    labels = path.split("/")
    for i in range(len(labels), 1, -1):
        p = "/".join(labels[:i])
        if p in rules:
            return rules[p]
    return "open", None, None


def check_orders(sources):
    out = {}
    for key, sha in ORDERS.items():
        doc = sources.document(key, "made")
        preamble, citations = enabling_sources(doc)
        require(doc.digest == sha and ACT in citations and "269" in preamble, f"Check order identity {key}")
        feed = feed_for(sources, key)
        history = changes(sources, feed, key)
        edits = [r for r in history if r["type"] != "coming into force" or r["affecting_act"] != key]
        if key == SECOND:
            require(Counter((r["affecting_act"], r["affected_label"]) for r in edits) == Counter([
                ("uksi/2010/1172", "art. 11(1)"), ("uksi/2010/1172", "art. 11(3)"), ("uksi/2010/1172", "art. 12(2)"),
                (THIRD, "art. 13 14"), (AMEND, "Sch. 5 Table"), (AMEND, "Sch. 5 Table"),
                (OMIT, "art. 7"), (OMIT, "Sch. 6")]), "Review changes to the second order")
            for row in edits:
                if row["affecting_act"] in {AMEND, OMIT}:
                    expected = "2010-07-26" if row["affecting_act"] == AMEND else "2011-03-21"
                    require([s["day"] for s in row["stages"]] == [expected], "Check timing of the change")
        elif key == THIRD:
            require("has consulted the Department for Employment and Learning in Northern Ireland" in preamble
                    and len(edits) == 6 and all((r["affecting_act"] == REVOKE and r["affected_label"] == "art. 3")
                    or (r["affecting_act"] == "uksi/2016/642" and r["affected_label"] in
                        {"art. 7", "art. 9", "art. 15(1)(b)", "art. 16", "art. 16(1)(b)"}) for r in edits),
                    "Check third order changes or NI consultation")
        else:
            require(not edits, f"Unexpected changes to {key}")
        tables = {x.get("id"): [[text(c) for c in r] for r in x.iter() if r.tag.endswith("}tr")]
                  for x in doc.root.iter(LEG + "Schedule") if x.get("id")}
        out[key] = {"url": doc.url, "sha256": sha, "preamble": preamble, "tables": tables,
                    "body": text(next(doc.root.iter(LEG + "Body"))), "feed": feed, "edits": edits}
    require("omit article 7" in out[OMIT]["body"] and "omit Schedule 6" in out[OMIT]["body"]
            and "Sections 242 to 245Section 249(3)" in out[AMEND]["body"] and "Omit “section 250”" in out[AMEND]["body"]
            and "Article 3" in out[REVOKE]["body"] and "is revoked" in out[REVOKE]["body"]
            and "fewer than 250 employees" in out[SECOND]["tables"]["schedule-3"][1][1]
            and "dividing the number by 12" in out[SECOND]["tables"]["schedule-3"][1][1],
            "Review the training, appointment and amendment terms")
    require("paragraphs 7 to 9 of Schedule 2" in out[FIRST]["body"] and "2010-2011 academic year" in out[FIRST]["body"]
            and all(w in out[SECOND]["body"] for w in ("paragraph (ca) in section 509AB(6)", "sections 508G and 508I",
                                                          "2011-2012 academic year")), "Review the savings for transport")
    return out


def training(sources, original):
    body = text(timing.element(original, "section-40"))
    phrases = ("A qualifying employee may make an application", "the performance of the employer’s business",
               "must state that it is an application under this section", "an agency worker",
               "need not be intended to lead to the award of a qualification", "the relevant 12 month period",
               "may refuse part", "planned structural changes", "inability to recruit additional staff")
    require(all(p in body for p in phrases), "Review study and training requirements")
    controls = {}
    for k, expected in {
        "uksi/2010/800": ("6th April 2010", "continuously employed for a period of not less than 26 weeks",
                          "Chapter 1 of Part 14"),
        "uksi/2010/156": ("6th April 2010", "date on which the employee’s last section 63D application",
                          "method by which that application was submitted", "be made in writing", "be dated", "8 weeks’ pay"),
    }.items():
        doc = sources.document(k, "made")
        words = text(next(doc.root.iter(LEG + "Body")))
        feed = feed_for(sources, k)
        require(not changes(sources, feed, k) and all(t in words for t in expected), f"Check training regulation {k}")
        controls[k] = {"url": doc.url, "sha256": doc.digest, "body": words, "feed": feed}
    def norm(e):
        return "".join(text(e).replace("’", "'").split())

    for number, src in (("63D", "p10543"), ("63E", "p10566")):
        k = "ukpga/1996/18/section/" + number
        doc = sources.document(k, str(AS_OF))
        require(norm(timing.element(original, src)) == norm(timing.element(doc, "section-" + number)),
                "Check the inserted words and later receiving Act")
        controls[k] = {"url": doc.url, "sha256": doc.digest, "source_id": src}
    procedure, change = "uksi/2010/155", "uksi/2026/473"
    old = sources.document(procedure, "made")
    dated = sources.document(procedure, str(AS_OF))
    revised = sources.document(change, "made")
    history = feed_for(sources, procedure)
    edits = [r for r in changes(sources, history, procedure) if r["affecting_act"] != procedure]
    require(len(edits) == 4 and {(r["affecting_act"], r["affected_label"], r["stages"][0]["day"]) for r in edits} == {
        ("uksi/2014/431", "reg. 17(2A)", "2014-04-06"), ("uksi/2014/431", "reg. 17A", "2014-04-06"),
        (change, "reg. 17(2)(a)", "2026-10-01"), (change, "reg. 17(2)(b)", "2026-10-01")}, "Review time limit edits")
    for n in (*range(1, 17), 18, 19, 20):
        ref = f"regulation-{n}"
        require(norm(timing.element(old, ref)) == norm(timing.element(dated, ref)), f"Review procedure reg.{n}")
    before, after = (norm(timing.element(d, "regulation-17-2")) for d in (old, dated))
    need = ("at an employee’s request", "beyond the employee’s control", "attributable to the employee’s own conduct",
            "too early by mistake", "within 28 days after", "within 14 days after", "a single companion",
            "seven days beginning with the first day after", "not exceeding two weeks’ pay")
    require(all(t in text(next(old.root.iter(LEG + "Body"))) for t in need) and before.count("three") == 2
            and before.replace("three", "six") == after and "for “three” substitute “six”" in text(timing.element(revised, "regulation-2"))
            and "occurs before 1st October 2026" in text(timing.element(revised, "regulation-3"))
            and "day after Day A and ending with Day B" in text(timing.element(dated, "regulation-17A"))
            and "one month after Day B" in text(timing.element(dated, "regulation-17A")), "Review training procedure")
    change_feed = feed_for(sources, change)
    require(not changes(sources, change_feed, change), "Review amendment order")
    postal = text(timing.element(dated, "regulation-2-3-b"))
    require("a notice sent by post" in postal and "the section 63D application would be delivered" in postal
            and all(t in text(next(dated.root.iter(LEG + "Body"))) for t in
                    ("written evidence of the employee’s agreement", "written notice of the withdrawal",
                     "failed to attend a meeting", "more than once")), "Review notice or withdrawal wording")
    controls[procedure] = {"url": old.url, "dated": dated.url, "feed": history, "edits": edits,
                           "postal": postal, "sha256": old.digest, "dated_sha256": dated.digest}
    controls[change] = {"url": revised.url, "feed": change_feed, "transition": text(timing.element(revised, "regulation-3"))}
    return controls


def verify(sources, emit=None):
    original = sources.document(ACT, "enacted")
    require(original.digest == read(ROSTER)["acts"][ACT]["original"]["sha256"], "Unexpected original")
    orders = check_orders(sources)
    clauses = {k: text(timing.element(original, "section-" + k)) for k in ("268", "269")}
    require(all(t in clauses["269"] for t in ("paragraphs 54 to 56 of Schedule 6", "paragraphs 11, 13 and 27",
                                              "paragraphs 14 to 19 and 29", "Secretary of State may by order appoint"))
            and "extends to England and Wales only" in clauses["268"], "Check division of appointment powers")
    controls = training(sources, original)
    plan = text(timing.element(original, "schedule-3-paragraph-13"))
    require(all(t in plan for t in ("must be published before the start", "section 60 comes into force",
                                    "following 31 August", "each successive period of 12 months"))
            and "academic year commencing on 1st September 2010" in str(orders[SECOND]["tables"]["schedule-2"]),
            "Review YPLA academic years")
    clauses["schedule-3-paragraph-13"] = plan
    for artifact, record in ((timing.OUTPUT / "timing.jsonl.gz", timing.OUTPUT / "coverage.json"),
                             (EFFECTS / "changes.jsonl.gz", EFFECTS / "coverage.json")):
        require(digest(artifact) == read(record)["outputs"][artifact.name], "Different upstream result")
    with gzip.open(timing.OUTPUT / "timing.jsonl.gz") as stream:
        prior = {r["path"]: r for r in map(json.loads, stream) if r["act"] == ACT}
    with gzip.open(EFFECTS / "changes.jsonl.gz") as stream:
        records = [r for x in map(json.loads, stream) if (r := x["record"])["affected_act"] == ACT
                   and r["type"] == "coming into force" and r["affecting_act"] in ORDERS]
    cancelled = [r for r in records if r["affecting_act"] == SECOND and r["affecting_label"] == "art. 7 Sch. 6"]
    require(len(cancelled) == 17 and all([t["day"] for t in r["stages"]] == ["2011-04-06"] for r in cancelled)
            and {r["affected_label"] for r in cancelled} == {"s. 40", *(f"Sch. 1 para. {i}" for i in range(1, 17))},
            "Check the proposed extension to small employers")
    index = publication(original, ACT, False)
    rules = routes()
    require(len(index) == 3351 and set(index) == set(prior) and {ACT + "/" + p for p in rules} <= set(index),
            "Check coverage or order targets")
    groups, counts = Counter(), Counter()
    for path, entries in sorted(index.items()):
        p = path.removeprefix(ACT + "/")
        kind, day, basis = lookup(p, rules)
        if prior[path]["kind"] != "open":
            require(kind == "open", f"Duplicating a direct start {path}")
            continue
        category = subject(p)
        groups[category, kind, day] += 1
        if kind == "open":
            continue
        ids = [e["uri"] for e in entries]
        require(ids == prior[path]["source_ids"], "Changed source mapping")
        if emit:
            emit({"act": ACT, "path": path, "source_ids": ids, "kind": kind, "day": day,
                  "basis": basis, "subject": category})
        counts[kind] += 1
    require(len(groups) == len({s for s, _, _ in groups}) and groups.total() == 3243, "Review the split subjects")
    return {"as_of": str(AS_OF), "act": ACT, "original_open": groups.total(), "counts": dict(counts),
            "remaining": groups.total() - counts.total(), "in_force_denominator": None, "orders": orders,
            "clauses": clauses, "training": controls, "withdrawn_expansion": cancelled, "primary_entries": len(records),
            "groups": [{"subject": list(s), "kind": k, "day": d, "count": n} for (s, k, d), n in sorted(groups.items())],
            "sources": dict(sorted(sources.used.items())), "inputs": {str(p): digest(p) for p in FILES}}


def proof(data):
    lines = ["import UKLaw.Legislation.StudyTraining2009", "open UKLaw UKLaw.Legislation.StudyTraining2009",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "",
             "private def check (values : List (Subject × Reading × Nat)) (total : Nat) : Bool :=",
             "  values.all (fun (t, r, n) => n > 0 && decide (initial t = r)) &&",
             "    decide ((values.map (fun x => x.2.2)).sum = total)", ""]
    groups = data["groups"]
    for i in range(0, len(groups), 45):
        rows = []
        batch = groups[i:i + 45]
        for group in batch:
            target = "." + group["subject"][0] + " " + " ".join(map(json.dumps, group["subject"][1:]))
            r = {"by": ".startedBy", "exact": ".exactStart", "open": ".reserved"}[group["kind"]]
            if group["day"]:
                r += " " + day_term(group["day"])
            rows.append(f"  ({target}, {r}, {group['count']})")
        lines.extend(["example : check [", ",\n".join(rows),
                      f"] {sum(g['count'] for g in batch)} = true := by decide +kernel", ""])
    lines += ["private def eligible : Request := ⟨.established, some 26, .ruledOut, .established, .established,",
              "  .established, .established, .established, .established, .established, .ruledOut, .unverified, .established⟩",
              "example : request (covered spring 12 (List.replicate 12 250)) eligible = .established := by decide +kernel",
              "example : request (covered spring 12 (List.replicate 12 249)) eligible = .ruledOut := by decide +kernel",
              "example : request .established {eligible with continuousWeeks := some 25} = .ruledOut := by decide +kernel",
              "example : request .established {eligible with previousApplication := .established} = .unverified := by decide +kernel",
              "example : request .established {eligible with improveBusiness := .ruledOut} = .ruledOut := by decide +kernel",
              "example : handlingDuty .established .established .ruledOut = .ruledOut := by decide",
              "example : awardCap 500 = 4000 := by decide",
              "example : academicYearCondition .section55 2010 = .established ∧",
              "    academicYearCondition .insertion509AB6ca 2010 = .ruledOut := by decide",
              "example : academicYearCondition (.scheduleTwo 7) 2010 = .established ∧",
              "    academicYearCondition .insertion508I 2010 = .ruledOut ∧",
              "    academicYearCondition .insertion508G 2011 = .established ∧",
              "    academicYearCondition .other 2010 = .unverified := by decide",
              "example : ordinaryAppealEnd (.post april sep) = none := by decide +kernel",
              "example : decisionNotice .splitDecision .established .established .ruledOut .established",
              "    .ruledOut .unverified .unverified .established = .ruledOut := by decide",
              "example : decisionNotice .fullGrant .established .established .unverified .unverified",
              "    .established .established .ruledOut .established = .ruledOut := by decide",
              "example : readAsPupilReferralUnit sep .ruledOut = .established := by decide +kernel",
              "example : readAsPupilReferralUnit sep .unverified = .unverified := by decide +kernel", ""]
    return "\n".join(lines)


def report(data):
    return f"""# Apprenticeships, Skills, Children and Learning Act 2009

Of the 3,243 [previously open addresses](../late-timing/REPORT.md), the first five commencement
orders and three changes establish **{data['counts']['exact']:,} exact days** and **{data['counts']['by']:,} upper bounds**.
Another {data['remaining']:,} stay open. The 108 direct answers are unchanged.
These are dates for the original addresses. A later repeal or an exception can change the practical result.

## From the orders to each provision

[Sections 268 and 269](https://www.legislation.gov.uk/ukpga/2009/22/section/269/enacted) split the powers.
The [ledger](timing.jsonl.gz) assigns dates to complete units only. The [receipt](coverage.json)
includes the instrument bodies, tables, changes, source hashes and group sizes.

* [Order 1](https://www.legislation.gov.uk/uksi/2009/3317/made) starts provisions on 12 January 2010.
  Its saving for amendments by sections 55 and 56 and Schedule 2 paragraphs 7–9 preserves earlier academic years.
  [Order 2](https://www.legislation.gov.uk/uksi/2010/303/article/8/made) defers the effect of the
  insertions of section 509AB(6)(ca) and sections 508G and 508I until the 2011–12 academic year.
  That saving does not cover every amendment in section 57.
* [The agency’s plan](https://www.legislation.gov.uk/ukpga/2009/22/schedule/3/paragraph/13/enacted)
  has a different year. Its first year runs from 1 April to 31 August 2010. The duty to publish
  **before** the year begins first applies to the year opening on 1 September 2010 under
  [Schedule 2 to Order 2](https://www.legislation.gov.uk/uksi/2010/303/schedule/2/made).
* [The July amendment](https://www.legislation.gov.uk/uksi/2010/1891/made) narrows the September
  appointment for sections 242–250 to sections 242–245 and 249(3). The special reading of references
  to short stay schools in the inserted paragraph 3A lasts until section 249(1) starts.
* [Order 3](https://www.legislation.gov.uk/uksi/2010/1151/made) initially named 1 July for section 155.
  [Article 3 was revoked](https://www.legislation.gov.uk/uksi/2010/1702/made) in advance.
  [Order 4](https://www.legislation.gov.uk/uksi/2010/2374/made) completes section 202 in February 2011.
  [Order 5](https://www.legislation.gov.uk/uksi/2011/200/made) covers sections 32–36 in England in April
  and Wales in August. That yields an August upper bound. England-only starts do not establish whole dates
  for sections 11, 12 or 39. Separately appointed Welsh provisions stay open.

## A request to study or train

The model checks the text inserted by [section 40](https://www.legislation.gov.uk/ukpga/2009/22/section/40/enacted)
against Employment Rights Act 1996 sections 63D and 63E in the dated XML, ignoring whitespace and apostrophe style.
[Order 2 Schedule 3](https://www.legislation.gov.uk/uksi/2010/303/schedule/3/made) excludes small employers
from the 6 April 2010 start. Count each person employed during each relevant month, even for part of it.
The test compares the sum to 250 times the number of months, normally twelve. Two months with 249 and
250 employees fall short. With 249 and 251 they qualify. Missing monthly data stays unresolved.

The published records contain **17** April 2011 entries for the proposed expansion to small employers.
[The amending order](https://www.legislation.gov.uk/uksi/2011/882/article/2/made) omitted article 7 and
Schedule 6 on 21 March. Those entries cannot supply a whole date for section 40 or Schedule 1.

The [26 weeks of continuous employment](https://www.legislation.gov.uk/uksi/2010/800/made)
are supplied after the statutory continuity rules. [The other requirements](https://www.legislation.gov.uk/uksi/2010/156/made)
include writing, dating and previous submission details where applicable. A valid application and a duty
to consider it are distinct. The model tests prior requests, mandatory disregard, ordinary meeting and appeal
periods, decision contents, permissible grounds, accompaniment, postponement and withdrawal. Eligibility,
facts about excluded workers, justified absence, actual belief and evidence of agreement remain inputs.
Agreed extensions, special absences, detriment and dismissal need separate analysis.

**Postal notices need interpretation.** [Regulation 2(3)(b)](https://www.legislation.gov.uk/uksi/2010/155/regulation/2/2026-12-11)
uses delivery of the section 63D application when describing a posted notice. The
[printed text on page 2](https://www.legislation.gov.uk/uksi/2010/155/pdfs/uksi_20100155_en.pdf#page=2)
agrees. Lean leaves the appeal deadline unresolved when the two delivery dates differ.

[Regulation 17](https://www.legislation.gov.uk/uksi/2010/155/regulation/17/2026-12-11) concerns failures or threats
under regulation 16(2), (3) or (5). [The 2026 amendment](https://www.legislation.gov.uk/uksi/2026/473/made)
preserves the three-month period for earlier events. In examples without adjustments, an event on
30 September 2026 gives 29 December 2026 and one on 1 October gives 31 March 2027. Under regulation 17A,
conciliation dates of 28 March and 2 April in the latter example give 2 May. A tribunal’s further discretion
is separate. The two-week cap here differs from the eight-week limit for a section 63J award.
These are conditional examples. No individual filing deadline or present entitlement is established.

[Lean rules](../../../../UKLaw/Legislation/StudyTraining2009.lean) · [Generated checks](Checked.lean) ·
[Source reader](../../../../audit/education_appointments_2009.py)

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.education_appointments_2009 --expect {OUTPUT}
~~~
"""


def run(output=OUTPUT, expected=None, online=False):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=not online, timeout=80), emit)
        path = work / "Checked.lean"
        path.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.collect and args.expect:
        parser.error("Replay only reads cached sources")
    print(run(args.output, args.expect, args.collect)["counts"])
