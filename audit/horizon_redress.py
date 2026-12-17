"""Replay the source evidence for the three 2024 Horizon Acts."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .judgment_sources import VisibleHTML, plain
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, clean, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

PARLIAMENT = "ukpga/2024/14"
SCOTLAND = "asp/2024/6"
FUNDING = "ukpga/2024/1"
OUTPUT = Path("results/2026-12-11/primary-2024")
EVIDENCE = WORK / "2024" / "horizon"
MODEL = Path("UKLaw/Legislation/HorizonRedress.lean")
DOCUMENTS = {
    "hamilton-2021.pdf": "https://www.judiciary.uk/wp-content/uploads/2022/07/Hamilton-Others-v-Post-Office-judgment-230421.pdf",
    "scottish-minutes-20260310.pdf": "https://www.parliament.scot/-/media/files/chamber-office/minutes-of-proceedings/march-2026/chamber_minutes_20260310.pdf",
    "scottish-report-20260306.html": "https://www.gov.scot/publications/implementation-post-office-horizon-system-offences-scotland-act-2024-statutory-report-scottish-parliament-under-section-6-act/pages/6/",
}
COMMON = {
    "section/1/1": ("Every conviction to which this Act applies is quashed on the coming into force",),
    "section/2/2/a": ("23 September 1996", "31 December 2018"),
    "section/2/2/b": ("falls wholly or partly within the period",),
    "section/2/4/b": ("whether under a contract of employment or otherwise",),
    "section/2/5": ("in connection with carrying on, or working for the purposes of, the post office business",),
    "section/2/6/a": ("at the time of the alleged offence", "used for the purposes of the post office business"),
    "section/2/6/b": ("the whole or part of that period",),
}


def acts(sources):
    requirements = {
        PARLIAMENT: {**COMMON,
            "section/1/2/b": ("Post Office or the Crown Prosecution Service",),
            "section/1/3/b": ("Police Service of Northern Ireland", "Director of Public Prosecutions", "Public Prosecution Service"),
            "section/3/2": ("dismissed an appeal against the conviction",),
            "section/3/3": ("refused to give leave to appeal",),
            "section/3/4/a": ("a single judge of the Court of Appeal",),
            "section/3/4/b": ("not subsequently given leave",),
            "section/4/1": ("all reasonable steps to identify",),
            "section/4/4": ("after receiving notification", "a record that the conviction was quashed"),
            "section/5/1": ("must direct the appropriate chief officer of police", "UK criminal records database"),
            "section/6/5": ("Northern Ireland criminal records database", "UK criminal records database"),
            "section/7/2": ("does not apply for the purposes of paragraph 6(9)",),
            "section/7/3": ("section 133", "on an appeal out of time"),
            "section/8/5": ("each House of Parliament", "amend any provision of primary legislation"),
            "section/9/2/b": ("requiring the consent of the Secretary of State",),
            "section/9/6": ("amend any provision of primary legislation", "approved by a resolution of, the Northern Ireland Assembly"),
            "section/10/1": ("other than the version referred to as HNG-A", "conditional caution", "person has admitted"),
            "section/11/2": ("on the day on which it is passed",),
        },
        SCOTLAND: {**COMMON,
            "section/1/2": ("This Act applies to a conviction in Scotland",),
            "section/1/2/b": ("before the coming into force of this Act",),
            "section/2/3/a": ("embezzlement",), "section/2/3/b": ("fraud",),
            "section/2/3/c": ("theft",), "section/2/3/d": ("uttering",),
            "section/2/7/b": ("inciting a person to commit a specified offence",),
            "section/3/5": ("whether or not made by that person",),
            "section/4/1": ("If it appears to the Scottish Ministers", "must direct the chief constable"),
            "section/4/5/b": ("accepted, or is deemed to have accepted",),
            "section/4/5/b/i": ("section 302",), "section/4/5/b/ii": ("section 302A",),
            "section/4/5/c": ("section 303ZA",),
            "section/5": ("by notice in writing",), "section/5/a": ("the person holds",),
            "section/5/b": ("necessary for the carrying out of their functions",),
            "section/6/1": ("as soon as reasonably practicable", "one year beginning with the day after Royal Assent"),
            "section/6/1/a": ("prepare and publish a report",),
            "section/6/1/b": ("lay a copy of the report before the Scottish Parliament",),
            "section/6/2/a/i": ("given notification to a convicting court",),
            "section/6/2/a/ii": ("given notification to a person",),
            "section/7/1": ("quashed by the High Court on an appeal by the convicted person",),
            "section/7/2": ("section 133", "on an appeal out of time"),
            "section/8/3/a": ("affirmative procedure", "add to, replace or omit any part of the text of an Act"),
            "section/9/1": ("other than the version referred to as HNG-A", "premises or vehicle in Scotland"),
            "section/10": ("on the day after Royal Assent",),
        },
        FUNDING: {
            "section/1/1": ("may be paid out of money provided by Parliament", "expenditure incurred by the Secretary of State"),
            "section/1/1/a": ("compensate persons affected by the Horizon system",),
            "section/1/1/b": ("other matters identified in High Court judgments",),
            "section/1/2": ("means previous versions", "used by Post Office Limited"),
        },
    }
    results = {}
    for item, passages in requirements.items():
        original = sources.document(item, "enacted")
        dated = sources.document(item, str(AS_OF))
        old = {p: clean(" ".join(blocks)) for p, blocks in source_words(original, item).items()}
        current = {p: clean(" ".join(blocks)) for p, blocks in source_words(dated, item).items()}
        for path, phrases in passages.items():
            require(old[path] == current[path] and all(s in old[path] for s in phrases), f"Horizon wording differs at {item}/{path}")
        results[item] = {"original": reference(original), "dated": reference(dated), "assent": read_assent(original)["day"],
                         "passages": {p: old[p] for p in passages}}
    return results


def local_capture(directory, name):
    path = directory / name
    raw = path.read_bytes()
    if path.suffix == ".pdf":
        require(raw.startswith(b"%PDF-"), f"Expected a PDF at {path}")
        body = subprocess.run(["pdftotext", "-layout", "-", "-"], input=raw, stdout=subprocess.PIPE, check=True).stdout.decode()
    else:
        parser = VisibleHTML()
        parser.feed(raw.decode())
        body = "".join(parser.content)
    return plain(body), {"url": DOCUMENTS[name], "file": name, "sha256": digest(path)}


def hamilton(directory):
    text, source = local_capture(directory, "hamilton-2021.pdf")
    require("[2021] ewca crim 577" in text[:1300] and "23/04/2021" in text[:1600], "Unexpected Hamilton case heading")
    outcomes = re.search(r"447\. for those reasons: i\) the appeals of (.*?) fail and are dismissed; "
                         r"ii\) the appeals of (.*?) are allowed on both grounds\. accordingly, "
                         r"all of their respective convictions are quashed\.", text)
    require(outcomes is not None, "Missing Hamilton disposition at paragraph 447")
    dismissed, quashed = (len(re.split(r", | and ", names)) for names in outcomes.groups())
    return {"source": source, "citation": "[2021] EWCA Crim 577", "day": "2021-04-23", "paragraph": 447,
            "dismissed_appeals": dismissed, "allowed_appeals_with_convictions_quashed": quashed}


def scottish_report(directory):
    report, source = local_capture(directory, "scottish-report-20260306.html")
    minutes, laying = local_capture(directory, "scottish-minutes-20260310.pdf")
    require("6 march 2026" in report and "laid before the parliament on 6 march 2026" in minutes
            and "(sg/2026/46) laid under section 6(1) (b)" in minutes, "The report or laying date needs review")
    amounts = re.search(r"all (\d+) of these cases have been assessed, with (\d+) convictions identified as quashed, "
                        r"one alternative to prosecution deleted, and (\d+) convictions identified as not quashed", report)
    notices = re.search(r"of the (\d+) individuals with convictions identified as quashed \((\d+)\) and an alternative "
                        r"to prosecution deleted \(one\), (\d+) individuals", report)
    require(amounts is not None and notices is not None, "The reported operation of the Scottish Act needs review")
    assessed, quashed, unquashed = map(int, amounts.groups())
    covered, notice_quashed, notified = map(int, notices.groups())
    require(quashed == notice_quashed and quashed + 1 == covered and assessed == covered + unquashed,
            "Scottish report totals disagree")
    return {"report": source, "laying_record": laying, "laid": "2026-03-06", "published": "2026-03-06",
            "cases_assessed": assessed, "quashed_convictions": quashed, "deleted_alternatives": 1,
            "unquashed_convictions": unquashed, "notified_in_either_category": notified,
            "quashed_notifications_range": [notified - 1, notified]}


def verify(output, directory):
    statutes = acts(OfficialSources(CACHE / "official", offline=True))
    judgment, report = hamilton(directory), scottish_report(directory)
    parliament = statutes[PARLIAMENT]["assent"]
    scotland = (date.fromisoformat(statutes[SCOTLAND]["assent"]) + timedelta(days=1)).isoformat()
    d = day_term
    output.mkdir(parents=True, exist_ok=True)
    path = output / "Horizon.lean"
    path.write_text(f"""import UKLaw.Legislation.HorizonRedress
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw UKLaw.HorizonRedress UKLaw.Interpretation.PrimaryCommencement

example : Act.commencement .parliament = {d(parliament)} ∧
    readTiming .parliamentAct {d(parliament)} .commencement (.daysFromAssent 0) = .dated .commencement (Act.commencement .parliament) ∧
    Act.commencement .scottishParliament = {d(scotland)} ∧
    readTiming .scottishParliamentAct {d(statutes[SCOTLAND]['assent'])} .commencement (.daysFromAssent 1) = .dated .commencement (Act.commencement .scottishParliament) ∧
    readTiming .parliamentAct {d(statutes[FUNDING]['assent'])} .commencement .statutoryDefault = .dated .commencement {d(statutes[FUNDING]['assent'])} := by decide +kernel

example : {judgment['dismissed_appeals']} + {judgment['allowed_appeals_with_convictions_quashed']} = 42 ∧
    consideredByCourtOfAppeal ⟨.established, .unverified, .unverified, .unverified⟩ = .established ∧
    compare ({d(judgment['day'])} : PlainDate) (Act.commencement .parliament) = .lt := by decide +kernel

example (quashing alternative : Nat) (h : quashing + alternative = {report['notified_in_either_category']})
    (ha : alternative ≤ {report['deleted_alternatives']}) :
    {report['quashed_notifications_range'][0]} ≤ quashing ∧ quashing ≤ {report['quashed_notifications_range'][1]} := by omega

example : {report['quashed_convictions']} + {report['deleted_alternatives']} + {report['unquashed_convictions']} = {report['cases_assessed']} ∧
    scottishReportDuty {d(report['laid'])} = .preparePublishAndLayAsSoonAsReasonablyPracticable ∧
    compare ({d(report['laid'])} : PlainDate) {d(report['published'])} = .eq := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return {"as_of": str(AS_OF), "statutes": statutes, "hamilton": judgment, "scottish_report": report,
            "lean_model_sha256": digest(MODEL), "lean_proof_sha256": digest(path)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--sources", type=Path, default=EVIDENCE)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(args.output, args.sources)
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "Horizon source replay differs")
    json_file(args.output / "horizon-sources.json", receipt)


if __name__ == "__main__":
    main()
