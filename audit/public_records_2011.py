"""Public Records (Scotland) Act 2011. Appointments, plan duties and special NCF rule."""

import argparse
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .annual_timing_2011 import ROOT
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_assessment import pinned
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, xml_url

ACT, VICTIMS, REDRESS = "asp/2011/12", "asp/2014/1", "asp/2021/15"
FIRST, FIX, SECOND = "ssi/2012/21", "ssi/2012/42", "ssi/2012/247"
NCF, END = "ssi/2014/117", "ssi/2021/234"
OUTPUT = ROOT / "public-records"
MODEL = Path("UKLaw/Legislation/PublicRecords2011.lean")
AS_OF = "2026-12-11"
PINS = {
    ACT: "9d7117768e5523c0a8ed79a55368ee407e9824c2334c9eaf415947f5d75d671c",
    VICTIMS: "824c1dc4a9085d17847c9a7fa63e551085c7b058c1459d864a4917ffa51b2b7c",
    REDRESS: "aab34dbc750af12983f17c01cdeb16dbecb49ddc39ac2723d422d7f3c5bb0004",
    FIRST: "f926e0baf6aff9477d6e74b94f243ec20b98768778cfbd2e91b35f1f9d7a9462",
    FIX: "fe750c7ca4043d6330ef72f94b4bff24103fd274b7f3dbfaca9a121161e603e4",
    SECOND: "7012d0fdbfd1151575dbd18e2880180a09bad71bd8ad56cfbf75eb1fdd24ea6d",
    NCF: "82cb6acac1686f65b41950ef886f3fc769b9be0b6fc76f19f4d72600a2c3d43d",
    END: "1562535508c2bfb1b75d9f8752f7d40b3c27129087afb20d4e043c53505e29c4",
}
DATED = {
    ACT: "9ea1c57f5589c880fb0b973fdd1eb9e05ca2c40fff55672985f4a477dbdfe3bb",
    FIRST: "231b7aff556061c556a545fc0700859289ba42b695f75ad5ed0e27621874f0a1",
}
FEEDS = {
    ACT: "9550d2552930586b038186fb45bc00a0e1e2b6bd74ca68c517287ab8304e4ea9",
    FIRST: "1f445ac2e154635ea796bc189bdb09d405a81b7a6c1e93cacf50088fdefb5c40",
    FIX: "bbc54caf800fc79addfcaf809c5dae6706e221fa4946cd43c2569ae15c555123",
    SECOND: "9db622f716381d519a7afcf7d189fcee0810833707e1212e1f7983dffbd13a28",
    NCF: "809a1ab80af7bb9456449152296683918b4b1aee0633d080a2e0b65f2a243e9a",
    END: "3f18e85347060a1014219462ef37df243aa1ac984c5581a9a40764488cbb0c06",
}
DAYS = {FIX: "2012-02-23", FIRST: "2012-02-24", SECOND: "2013-01-01",
        NCF: "2014-07-01", END: "2021-06-28"}


def selected(doc):
    return {k: " ".join(v).replace("’", "'") for k, v in source_words(doc, ACT).items()
            if k.split("/")[:1] == ["section"] and k.split("/")[1] in {"1", "2", "3", "4", "8", "13", "16"}}


def appointment_text(original, fix, revised):
    insertion = ", and the schedule (authorities to which Part1 applies) to,"
    require(f'after “(interpretation) of” insert “{insertion}”' in fix and original.count("(interpretation) of") == 1
            and revised == original.replace("(interpretation) of", "(interpretation) of " + insertion)
            and "sections 1(4) to (6)" in revised and "8(1) and (2)" in revised,
            "Check how SSI 2012/42 added the Schedule")


def verify():
    sources = OfficialSources(CACHE / "official", offline=True)
    docs = {k: pinned(sources, {"url": xml_url(k, "made" if k.startswith("ssi") else "enacted"), "sha256": sha})
            for k, sha in PINS.items()}
    revised = {k: pinned(sources, {"url": xml_url(k, AS_OF), "sha256": sha}) for k, sha in DATED.items()}
    feeds = {}
    for item, sha in FEEDS.items():
        feed = feed_for(sources, item)
        require([p["sha256"] for p in feed["pages"]] == [sha], f"Different feed for {item}")
        feeds[item] = changes(sources, feed, item)
    require(all(not feeds[item] for item in (FIX, SECOND, NCF, END)), "Recheck later order effects")
    edits = [r for r in feeds[FIRST] if r["type"] != "coming into force"]
    edit, = edits
    require(edit["type"] == "words inserted" and edit["affecting_path"] == FIX + "/article/2"
            and edit["affected_path"] == FIRST + "/article/2" and edit["stages"][0]["day"] == DAYS[FIX],
            "Unexpected change to the first order")
    clauses = selected(docs[ACT])
    require(clauses == selected(revised[ACT]) and revised[ACT].root.get("RestrictExtent") == "S"
            and read_assent(docs[ACT])["day"] == "2011-04-20" and "Parts 1 and 2" in clauses["section/16/1"]
            and "day following" in clauses["section/16/2"] and "section/4" in provisions(docs[ACT]).parts["part/1"],
            "Recheck the Act, extent and selected clauses")
    for doc in (docs[ACT], revised[ACT]):
        schedule, = doc.root.iter(LEG + "Schedule")
        require("Mental Welfare Commission for Scotland" in [text(n) for n in schedule.iter(LEG + "ListItem")],
                "Review Schedule membership")
    words = {k: source_words(doc, k) for k, doc in docs.items()}
    for item, day in DAYS.items():
        power, owners = enabling_sources(docs[item])
        owner, clause = {NCF: (VICTIMS, "34(2)"), END: (REDRESS, "109(2)")}.get(item, (ACT, "16(1)"))
        path = {NCF: "article/3", END: "regulation/2", FIX: "article/1"}.get(item, "article/2")
        made, = [v.get("Date") for v in docs[item].root.iter(META + "Made")]
        value = re.sub(r"(th|st|rd|nd)(?=[A-Z])", r"\1 ", words[item][path][0])
        require(owners == [owner] and clause in power and made < day and printed_date(value) == (day,),
                f"Check Scottish appointment {item}")
    revised_first = source_words(revised[FIRST], FIRST)["article/2"][0]
    appointment_text(words[FIRST]["article/2"][0], words[FIX]["article/2/2"][0], revised_first)
    require("Parts 1 and 2" in words[SECOND]["article/2"][0]
            and "in so far as they are not then in force" in words[SECOND]["article/2"][0], "Check remainder")
    phase = {FIRST: {"s. 1(4)-(6)", "s. 2", "s. 3", "s. 8(1)(2)", "s. 13", "sch."},
             SECOND: {"s. 1(1)-(3)(7)-(9)", "s. 4", "s. 8(3)-(6)"}}
    for item, labels in phase.items():
        selected_rows = [r for r in feeds[ACT] if r["affected_label"] in labels and r["type"] == "coming into force"]
        require({r["affected_label"] for r in selected_rows} == labels and all(r["affecting_act"] == item and
                [stage["day"] for stage in r["stages"]] == [DAYS[item]] for r in selected_rows), "Recheck dates")
    special = [e for e in feeds[ACT] if e["affected_label"] == "s. 1"]
    require(len(special) == 2 and {(e["affecting_act"], e["stages"][-1]["day"]) for e in special} ==
            {(VICTIMS, DAYS[NCF]), (REDRESS, DAYS[END])}, "Recheck non-textual modifications")
    require("4ZA" in words[VICTIMS]["section/34/1"][0] and "4ZD" not in words[VICTIMS]["section/34/1"][0]
            and "sections 30 (National Confidential Forum)" in words[NCF]["article/3"][0]
            and "4ZD 1" in text(docs[VICTIMS].root.find(".//*[@id='section-30']"))
            and "must have a separate records management plan" in text(docs[VICTIMS].root.find(".//*[@id='section-30']"))
            and "is dissolved" in words[REDRESS]["section/103/1"][0]
            and "must continue to have a separate records management plan" in
            text(docs[REDRESS].root.find(".//*[@id='schedule-2-paragraph-2']"))
            and "4ZA to 4ZD are repealed" in words[REDRESS]["schedule/2/paragraph/4/2"][0]
            and all(k in text(next(docs[END].root.iter(LEG + "Schedule"))) for k in ("Section 103", "Schedule 2")),
            "Check the separate plan and dissolution")
    return {"as_of": AS_OF, "extent": "S", "normalized_clauses": clauses, "days": DAYS,
            "early_appointment": revised_first, "order_edit": edit["id"], "labels": {k: sorted(v) for k, v in phase.items()},
            "special_effects": [e["id"] for e in special], "effects": dict(Counter(e["type"] for e in feeds[ACT])),
            "source_hashes": dict(sorted(sources.used.items())), "model_sha256": digest(MODEL),
            "reader_sha256": digest(Path(__file__))}


def witness():
    lines = ["import UKLaw.Legislation.PublicRecords2011", "open UKLaw UKLaw.Legislation.PublicRecords2011"]
    for symbol, item in (("correction", FIX), ("first", FIRST), ("remainder", SECOND),
                         ("forum", NCF), ("dissolution", END)):
        y, m, d = map(int, DAYS[item].split("-"))
        lines.append(f"example : {symbol} = ⟨{y}, {m}, {d}, by decide +kernel⟩ := by decide +kernel")
    return "\n".join(lines) + """
example : power = ⟨2011, 4, 21, by decide +kernel⟩ := by decide +kernel
example : authorityDuty ⟨2012, 12, 31, by decide +kernel⟩ .established = .outsideScope := by decide +kernel
example : deadline remainder .established none .outstanding = .unknown := by decide +kernel
example : deadline remainder .established (some remainder) .outstanding = .late := by decide +kernel
example : deadline remainder .established (some remainder) (.filed remainder) = .timely := by decide +kernel
example : deadline remainder .unverified (some remainder) .outstanding = .unknown := by decide +kernel
example : preparation ⟨.established, .established, .established, .ruledOut,
    .established, .established, .established, .established, .established⟩ = .established := by decide +kernel
example : preparation ⟨.established, .established, .ruledOut, .ruledOut,
    .established, .established, .established, .established, .established⟩ = .ruledOut := by decide +kernel
example : forumBasis ⟨2014, 6, 30, by decide +kernel⟩ = .none := by decide +kernel
example : forumBasis forum = .original := by decide +kernel
example : forumBasis ⟨2021, 6, 27, by decide +kernel⟩ = .original := by decide +kernel
example : forumBasis dissolution = .continuing := by decide +kernel
example : planForFunctions ⟨2026, 12, 11, by decide +kernel⟩ .established .established
  .established .ruledOut .ruledOut = .required := by decide +kernel
example : commonPlan 2 .ruledOut .established = .permitted := by decide +kernel
"""


REPORT = """# Scottish public records and the Keeper’s duties

The [Lean model](../../../../UKLaw/Legislation/PublicRecords2011.lean) checks selected duties in
the [Public Records (Scotland) Act 2011](https://www.legislation.gov.uk/asp/2011/12/enacted).
It separates a duty from the evidence that a person or authority has met it.

- The appointment power in section 16 started on 21 April 2011, the day after Royal Assent.
  [SSI 2012/42](https://www.legislation.gov.uk/ssi/2012/42/made) added the Schedule to
  [SSI 2012/21](https://www.legislation.gov.uk/ssi/2012/21/article/2) before the appointed day.
- From 24 February 2012 the Keeper had to issue guidance and prepare and publish a model plan.
  Guidance requires consultation on a draft with authorities the Keeper considers affected.
  For the first model plan the test covers every authority. Both require consulting other persons
  considered appropriate and considering responses. A revised model uses the affected-authority test.
- [SSI 2012/247](https://www.legislation.gov.uk/ssi/2012/247/made) commenced the remaining provisions
  of Parts 1 and 2 on 1 January 2013. A covered authority must prepare its plan, submit it for agreement
  and manage its public records under the agreed plan. Preparing a plan requires regard to the guidance
  and model. The same individual can be responsible for records management and compliance.
- [Section 4](https://www.legislation.gov.uk/asp/2011/12/section/4) lets the Keeper set the submission
  date, form and manner. Only a qualifying filing counts as submitted. A filing on the deadline is timely.
  Missing evidence of a date cannot establish lateness. A request for more time establishes no new date.
  Considering return triggers notice, reasons and an opportunity to make representations, even if the
  Keeper ultimately agrees the plan. Actual return requires reasons and resubmission by a date the Keeper sets.
- The Mental Welfare Commission must keep a separate plan for public records created in exercising
  National Confidential Forum functions. [Section 30 of the 2014 Act](https://www.legislation.gov.uk/asp/2014/1/section/30/enacted)
  introduced the rule through section 4ZD(2) from [1 July 2014](https://www.legislation.gov.uk/ssi/2014/117/made).
  [Schedule 2 of the 2021 Act](https://www.legislation.gov.uk/asp/2021/15/schedule/2/enacted) replaced that
  route on [28 June 2021](https://www.legislation.gov.uk/ssi/2021/234/made). The Forum dissolved, while the
  separate plan duty continued for its earlier records. A general discretionary agreement cannot override it.

The [receipt](sources.json) compares 101 passages from sections 1–4, 8, 13 and 16 of the original and
11 December 2026 texts after apostrophe normalization. It checks the Commission’s Schedule entry in both.
Other Schedule membership on a particular date, delegation, proper arrangements and actual compliance
require independent evidence. The checks do not determine individual cases, enforcement, later plan
reviews or all amendments to the authorities list. The [examples](Checked.lean) and universal theorems
test the encoded rules. Human interpretation connects the wording to the model.

Run `python -m audit.public_records_2011 --expect` with the captured cache to replay the checks offline.
"""


def run(output=OUTPUT, expect=False):
    data = verify()
    with TemporaryDirectory() as temp:
        work = Path(temp)
        proof = work / "Checked.lean"
        proof.write_text(witness(), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.PublicRecords2011"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
        data["proof_sha256"] = digest(proof)
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(REPORT, encoding="utf-8")
        for name in ("sources.json", "README.md", "Checked.lean"):
            raw = (work / name).read_bytes()
            if expect:
                require((OUTPUT / name).read_bytes() == raw, f"Public Records review changed at {name}")
            if not expect or output != OUTPUT:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(raw)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect)["days"])
