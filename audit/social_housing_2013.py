"""Replay the original territorial appointments and section 3 periods for 2013 c. 3."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources, identifier

ACT, INTERPRETATION = "ukpga/2013/3", "ukpga/1978/30"
ENGLISH, WELSH = "uksi/2013/2622", "wsi/2013/2861"
OUTPUT = Path("results/2026-12-11/primary-2013/social-housing")
PRIMARY = OUTPUT.parent / "primary-sources.json"
MODULE = "UKLaw.Legislation.SocialHousing2013"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
PINS = {
    INTERPRETATION: "77221f238b94e6eec43d39a0d37e38434296af8ced2d0b571cd943be11a34c9a",
    ENGLISH: "9df61a6b4eaa5952465ac31488cf15a72d178811638b15a6bdd227011cc0a36e",
    WELSH: "c11e9121bc00a4c03b5877850a370fde10e5c45f4935d146ee6ba09b6cef441e",
}
ORDERS = {
    ENGLISH: ("england", "The Secretary of State makes", "in England only"),
    WELSH: ("wales", "The Welsh Ministers make", "in relation to Wales"),
}
TEXT = {
    "section/3/1": ("an offence under section 1(1) or 2(1)", "evidence sufficient in the opinion of the prosecutor",
                    "to warrant the proceedings came to the prosecutor’s knowledge."),
    "section/3/2": ("But no such proceedings may be brought more than three years—",),
    "section/3/2/a": ("after the commission of the offence, or",),
    "section/3/2/b": ("in the case of continuous contravention, after the last date on which the offence was committed.",),
    "section/3/3": ("A certificate signed by the prosecutor", "is conclusive evidence of that fact",
                    "purporting to be so signed is to be treated as being so signed unless the contrary is proved."),
    "section/3/4": ("Subsections (1) to (3) also apply in relation to an associated offence which is a summary offence",
                    "to the extent that they would not otherwise apply to that offence"),
    "section/3/5": ("A local authority may prosecute an offence under section 1 or 2 in relation to a dwelling-house",),
    "section/3/5/a": ("whether or not", "the local authority is or was the landlord",),
    "section/3/5/b": ("whether or not the dwelling-house is located in the local authority’s area.",),
    "section/3/6": ("Subsection (5) also applies in relation to an associated offence",),
    "section/10": ("The Schedule (consequential amendments) has effect.",),
    "section/11/8": ("“local authority” means a county council", "the Council of the Isles of Scilly.",),
    "section/11/10": ("“associated offence”, in relation to an offence, means",),
    "section/11/10/a": ("aiding, abetting, counselling or procuring",),
    "section/11/10/b": ("attempting or conspiring",),
    "section/11/10/c": ("Part 2 of the Serious Crime Act 2007",),
    "section/12/1": ("This Act extends to England and Wales only, subject to subsection (2).",),
    "section/12/2": ("An amendment of an Act made by this Act has the same extent as the provision to which it relates.",),
    "section/12/3": ("The provisions of this Act, apart from this section, come into force—",),
    "section/12/3/a": ("in relation to England, on such day as the Secretary of State may by order appoint",),
    "section/12/3/b": ("in relation to Wales, on such day as the Welsh Ministers may by order appoint.",),
    "section/12/4": ("An order under subsection (3) is to be made by statutory instrument.",),
    "section/12/5": ("An order under subsection (3) may",),
    "section/12/5/a": ("appoint different days for different purposes",),
    "section/12/5/b": ("make transitional, transitory or saving provision.",),
    "section/12/6": ("This Act may be cited as the Prevention of Social Housing Fraud Act 2013.",),
}


def appointments_text(item, preamble, article):
    area, maker, scope = ORDERS[item]
    title = "Prevention of Social Housing Fraud Act 2013"
    require(preamble == f"{maker} the following Order in exercise of the powers conferred by section 12(3) of the {title}.",
            f"Different maker or power at {item}")
    require(article == f"The {title} (apart from section 12) comes into force {scope} "
            "on the day after the day on which this Order is made.", f"Changed appointment at {item}")
    return area


def making_day(root):
    metadata = [n.get("Date") for n in root.iter(META + "Made")]
    printed = [d for n in root.iter(LEG + "MadeDate") for d in printed_date(plain(" ".join(n.itertext())))]
    signed = [n.get("Date") for n in root.iter(LEG + "DateSigned")]
    signature = [d for n in root.iter(LEG + "DateSigned") for d in printed_date(plain(" ".join(n.itertext())))]
    require(len(metadata) == 1 and metadata == printed == signed == signature,
            "The order's printed, metadata and signed dates differ")
    return date.fromisoformat(metadata[0])


def order(doc, item):
    preamble, powers = enabling_sources(doc)
    require(powers == [ACT], f"Different enabling legislation at {item}")
    clauses = source_words(doc, item)
    require(set(clauses) == {"article/1", "article/2"}, f"Extra or missing provision at {item}")
    article = plain(" ".join(clauses["article/2"]))
    area = appointments_text(item, preamble, article)
    made = making_day(doc.root)
    return {"area": area, "instrument": item, "enabling_words": preamble, "article/2": article,
            "made": str(made), "appointed": str(made + timedelta(days=1))}


def subjects(root):
    # Inserted provisions such as 15A of the Housing Act 1985 belong to another Act.
    inserted = {node for block in root.iter(LEG + "BlockAmendment") for node in block.iter(LEG + "P1")}
    nodes = [node for node in root.iter(LEG + "P1") if node not in inserted]
    ids = [node.get("id") for node in nodes]
    sections = [f"section-{n}" for n in range(1, 13)]
    paragraphs = [f"schedule-paragraph-{n}" for n in range(1, 32)]
    require(ids == sections + paragraphs and [s.get("id") for s in root.iter(LEG + "Schedule")] == ["schedule"],
            "Review the enacted section and Schedule structure")
    for node, label in zip(nodes, ids, strict=True):
        require(node.findtext(LEG + "Pnumber") == label.split("-")[-1] and
                identifier(node.get("IdURI", "")) == ACT + "/" + label.replace("-", "/"),
                f"Conflicting number or owner at {label}")
    return [p.replace("-", "/") for p in ids if p != "section-12"]


def limits(clauses):
    inner = re.fullmatch(r"Proceedings for an offence under section 1\(1\) or 2\(1\) may be brought within the "
                         r"period of (\d+) months beginning with the date on which evidence sufficient in the opinion "
                         r"of the prosecutor to warrant the proceedings came to the prosecutor’s knowledge\.",
                         clauses["section/3/1"])
    require(inner and int(inner[1]) == 6 and
            clauses["section/3/2"] == "But no such proceedings may be brought more than three years—",
            "The special time limits changed")
    return {"knowledge_months": int(inner[1]), "outer_years": 3}


def evidence(collect=False):
    sources = OfficialSources(CACHE / "official", offline=not collect)
    original = sources.document(ACT, "enacted")
    require(reference(original) == json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"],
            "The source does not match the primary 2013 receipt")
    documents = {}
    for item, pin in PINS.items():
        doc = sources.document(item, "enacted" if item == INTERPRETATION else "made")
        require(doc.digest == pin, f"Source bytes changed for {item}")
        documents[item] = doc
    act = checked(original, ACT, TEXT)
    assent = read_assent(original)
    require(assent["printed_dates"] == (assent["day"],), "Missing printed assent")
    interpretation = documents[INTERPRETATION]
    construction = checked(interpretation, INTERPRETATION, {
        "section/4": ("An Act or provision of an Act comes into force",),
        "section/4/a": ("on a particular day, at the beginning of that day",),
        "section/4/b": ("where no provision is made", "the beginning of the day on which the Act receives the Royal Assent",),
        "section/5": ("unless the contrary intention appears", "Schedule 1",),
        "section/22/1": ("to any Act passed after the commencement of this Act",),
        "section/26": ("This Act shall come into force on 1st January 1979.",),
    })
    month, = (text for text in source_words(interpretation, INTERPRETATION)["schedule/1/crossheading/definitions"]
              if "calendar month" in text)
    require(month == '" Month " means calendar month. [1850]', "Changed meaning of month")
    construction["schedule/1/month"] = month
    orders = [order(documents[item], item) for item in ORDERS]
    require("1979-01-01" < assent["day"] < orders[0]["made"] < orders[0]["appointed"]
            < orders[1]["made"] < orders[1]["appointed"], "Different commencement sequence")
    return {"scope": "Original day-level commencement and section 3 only. Later changes and individual cases excluded.",
            "sources": sources.used, "assent": assent["day"], "act": act, "interpretation": construction,
            "orders": orders, "appointed_subjects": subjects(original.root), "limits": limits(act),
            "model_sha256": digest(MODEL),
            "rules_sha256": {name: digest(Path(f"UKLaw/Interpretation/{name}.lean")) for name in ("Commencement", "Periods")}}


def proof_source(result):
    lines = []
    for path in result["appointed_subjects"]:
        part, number = path.rsplit("/", 1)
        constructor = {"section": "section", "schedule/paragraph": "paragraph"}[part]
        lines.append(f'(.{constructor} {int(number) - 1}, "{path}")')
    roots = ",\n  ".join(lines)
    facts = [f"royalAssent = {day_term(result['assent'])}"]
    for row in result["orders"]:
        area = row["area"]
        facts.extend([f"made .{area} = {day_term(row['made'])}", f"appointedDay .{area} = {day_term(row['appointed'])}"])
    facts.extend([f"knowledgeMonths = {result['limits']['knowledge_months']}",
                  f"outerYears = {result['limits']['outer_years']}"])
    equalities = " ∧\n    ".join(facts)
    return f"""import {MODULE}

open Std.Time UKLaw {MODULE}

example : {equalities} := by decide +kernel

private def enacted : List (Appointed × String) := [
  {roots}
]

example : enacted.length = 42 ∧ enacted.all (fun (p, label) => p.citation == label) = true := by
  decide +kernel

example : extent .scotland .ordinary = .ruledOut ∧ extent .scotland (.amendment .established) = .established ∧
    extent .wales (.amendment .unverified) = .unverified ∧ extent .england .ordinary = .established := by decide +kernel

private def first : PlainDate := {day_term(result['orders'][0]['appointed'])}
private def second : PlainDate := {day_term(result['orders'][1]['appointed'])}

example : timing .england .section1_1 (.single first) first .absent (some first) = .withinBoth ∧
    timing .wales .section1_1 (.single first) first .absent (some first) = .beforeCommencement ∧
    timing .wales .section2_1 (.continuous first second) second .absent (some second) = .spansCommencement ∧
    timing .wales .section2_1 (.single second) second .absent none = .needsKnowledge := by decide +kernel

example : Charge.section1_2.specialTimeLimit = .ruledOut ∧ Charge.section2_2.specialTimeLimit = .ruledOut ∧
    (Charge.associated .attemptOrConspire .established).specialTimeLimit = .established ∧
    (Charge.associated .aidAbetCounselProcure .ruledOut).specialTimeLimit = .ruledOut ∧
    (Charge.associated .seriousCrimeAct2007Part2 .unverified).specialTimeLimit = .unverified ∧
    localAuthorityPower (.associated .attemptOrConspire .ruledOut) .established .ruledOut .ruledOut =
      .established := by decide +kernel

example : timing .england .section1_2 (.single first) first (.signed first) none = .outsideSpecialLimit ∧
    timing .england (.associated .attemptOrConspire .unverified) (.single first) first (.signed first) none =
      .needsClassification ∧
    timing .england (.associated .attemptOrConspire .established) (.single first) first (.signed first) none =
      .withinBoth ∧
    timing .england .section1_1 (.single first) first (.purportsSigned first true) none = .needsKnowledge := by
  decide +kernel

private def evidenceDay : PlainDate := ⟨2014, 8, 31, by decide +kernel⟩
private def feb : PlainDate := ⟨2015, 2, 28, by decide +kernel⟩

example : periods first feb (some evidenceDay) = .withinBoth ∧
    periods first (feb.addDays 1) (some evidenceDay) = .outsideKnowledgeWindow ∧
    periods first (first.addMonthsClip 6) (some first) = .outsideKnowledgeWindow ∧
    periods first ((first.addMonthsClip 6).addDays (-1)) (some first) = .withinBoth := by decide +kernel

example : timing .england .section1_1 (.single first) feb (.purportsSigned evidenceDay false) (some first) =
      .withinBoth ∧
    timing .england .section1_1 (.single first) feb (.purportsSigned evidenceDay true) (some first) =
      .outsideKnowledgeWindow ∧
    knowledge (.signed first) (some evidenceDay) = some first := by decide +kernel

private def threeYears : PlainDate := ⟨2016, 10, 15, by decide +kernel⟩
private def next : PlainDate := ⟨2016, 10, 16, by decide +kernel⟩

example : timing .england .section1_1 (.single first) threeYears (.signed threeYears) none = .withinBoth ∧
    timing .england .section1_1 (.single first) next (.signed threeYears) none = .pastThreeYears ∧
    timing .england .section1_1 (.continuous first second) next (.signed threeYears) none = .withinBoth ∧
    timing .england .section1_1 (.continuous second first) next .absent none = .invalidChronology ∧
    periods ⟨2016, 2, 29, by decide +kernel⟩ ⟨2019, 2, 28, by decide +kernel⟩ none = .needsAnniversary := by
  decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true", help="Allow the rate-limited collector to fill missing XML")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(args.collect)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", MODULE], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The social housing replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Checked 42 appointed provisions in both territories, section 12 and the original section 3 periods.")


if __name__ == "__main__":
    main()
