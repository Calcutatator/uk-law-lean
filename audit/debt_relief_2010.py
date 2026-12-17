"""Reconstruct the dated Debt Relief Act text and exercise the selected legal tests."""

import argparse
import subprocess
from collections import Counter
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_timing_2010 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

ACT = "ukpga/2010/22"
REGS = "uksi/2018/1311"
SAVING = "uksi/2020/1493"
AGREEMENT = "https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX%3A02020W%2FTXT-20240517"
HTML = timing.inventory.WORK / "2010/agreement.html"
HASH = "27f161fb62ad3bcea1d77a74d7cf1e46eff7a25a07879c9bbcea58f8ba4bff29"
OUTPUT = timing.ROOT / "debt-relief"
MODELS = set(map(Path, ("UKLaw/Legislation/DebtRelief2010.lean", "UKLaw/Legislation/DebtReliefScope2010.lean",
                        "UKLaw/Core.lean", "audit/debt_relief_2010.py", "audit/annual_timing_2010.py",
                        "audit/primary_cohort.py", "audit/commencement_catalogue.py")))
BEFORE = "European Union law, or by an international obligation of the United Kingdom,"
AFTER = "an international obligation of the United Kingdom"
OMITTED = {"section/7/2/a", "section/7/2/b"}


def agreement():
    require(digest(HTML) == HASH, "Check the consolidated agreement capture")
    parser, nodes = HTMLParser(), []
    parser.handle_data = nodes.append
    parser.feed(HTML.read_text(encoding="utf-8"))
    parser.close()
    text = " ".join("".join(nodes).split())
    start = text.index("certification as a European Enforcement Order")
    article = text[start - 5400:start + 1820]
    for fragment in ("Article 67", "judgments given in legal proceedings instituted before",
                     "court settlements approved or concluded and authentic instruments drawn up before",
                     "certification as a European Enforcement Order was applied for before",
                     "European payment orders applied for before", "small claims procedures for which the application was lodged before"):
        require(fragment in article, f"Check Article 67 at {fragment}")
    return {"url": AGREEMENT, "sha256": HASH, "limbs": ["67(2)(d)", "67(3)(d)", "67(3)(e)"]}


def normalize(text):
    return text.replace("’", "'").replace("“ ", "“").replace(" ”", "”")


def reconstruct(original, dated):
    require(original.keys() - dated.keys() == OMITTED and not dated.keys() - original.keys(),
            "Different set of omitted subparagraphs")
    require(original["section/7/1"].count(BEFORE) == 1, "Substitution is ambiguous")
    revised = {p: text for p, text in original.items() if p not in OMITTED}
    revised["section/7/1"] = revised["section/7/1"].replace(BEFORE, AFTER)
    require(all(normalize(t) == normalize(dated[p]) for p, t in revised.items()), "Unexplained dated wording")
    return {p: sha256(normalize(t).encode()).hexdigest() for p, t in sorted(revised.items())}


def verify(sources):
    old, new = (sources.document(ACT, v) for v in ("enacted", str(AS_OF)))
    require(old.digest == timing.read(timing.ORIGINALS)["acts"][ACT]["original"]["sha256"]
            and new.digest == timing.read(timing.ROOT / "editions/dated-sources.json")["by_act"][ACT]["sha256"],
            "Different Act editions")
    original, dated = (authority_passages(doc, ACT)[0] for doc in (old, new))
    stages = timing.debt_relief(sources, original, old, timing.read_assent(old)["day"])
    require(len(original) == 101 and len(dated) == 99 and {p.split('/')[1] for p in original}
            == set(map(str, range(1, 11))), "Review coverage of the ten sections")
    require("proved in those proceedings" in original["section/2/10"]
            and "if (and so far as) it replaces" in original["section/1/4"]
            and "if (and so far as) it replaces" in original["section/1/5"]
            and "more than a year before commencement" in original["section/2/4/a"]
            and "at the time that point was reached" in original["section/2/9/a"]
            and "permission to enforce" in original["section/6/3"], "Check selected eligibility tests")
    made, revised = (sources.document(REGS, v) for v in ("made", str(AS_OF)))
    saving = sources.document(SAVING, "made")
    exit_law = sources.document("ukpga/2020/1", "enacted")
    words, amended, rule, law = (source_words(d, k) for d, k in
                                 [(made, REGS), (revised, REGS), (saving, SAVING), (exit_law, "ukpga/2020/1")])
    require(BEFORE in words["regulation/3/2/b"][0] and f"substitute “{AFTER}”" in words["regulation/3/2/b"][0]
            and "omit paragraphs (a) and (b)" in words["regulation/3/2/c"][0]
            and all(normalize(" ".join(words[k])) == normalize(" ".join(amended[k])) for k in words if k.startswith("regulation/3/")),
            "Review section 7 amendment")
    substitution = " ".join(" ".join(saving.root.find('.//*[@id="regulation-3"]').itertext()).split())
    clause, = amended["regulation/16"]
    require("paragraphs 2(d), 3(d) and (e) of Article 67" in clause and clause in substitution
            and "For Part 5" in rule["regulation/3"][0]
            and "immediately before IP completion day" in rule["regulation/1/1"][0]
            and "on exit day" in words["regulation/1"][0]
            and "on IP completion day" in " ".join(law["schedule/5/paragraph/1/1"])
            and "31 December 2020 at 11.00 p.m" in " ".join(law["section/39/1"]),
            "Check the saving and commencement sequence")
    # Require the publication itself to attribute each legal edit and the permanent order.
    notes = [" ".join(" ".join(el.itertext()).split()) for el in new.root.iter(LEG + "Commentary")]
    require(any("Act continued (26.5.2011)" in n and "2011/1336" in n for n in notes)
            and sum("2018/1311" in n and "2020/1493" in n and "31.12.2020" in n for n in notes) == 3,
            "Review the publication annotations")
    return {"act": ACT, "as_of": str(AS_OF), "stages": stages, "treaty": agreement(),
            "original_passages": len(original), "dated_passages": len(dated),
            "original_by_section": dict(Counter(p.split("/")[1] for p in original)),
            "normalized_dated_hashes": reconstruct(original, dated), "omitted": sorted(OMITTED),
            "replaced": "section/7/1", "cutoff": "2020-12-31T23:00:00Z",
            "source_hashes": dict(sorted(sources.used.items())), "dependencies": {str(p): digest(p) for p in sorted(MODELS)},
            "all_legal_effects_established": False}


def proof():
    return """import UKLaw.Legislation.DebtReliefScope2010
open UKLaw UKLaw.Legislation.DebtRelief2010 UKLaw.Legislation.DebtRelief2010.Scope

private def state : Entity := ⟨.established, .ruledOut, .ruledOut⟩
private def country : CountryFacts := ⟨.ruledOut, .established, .ruledOut, .ruledOut, .unknown⟩
private def terms : Terms := ⟨.nonCash, .ruledOut, .ruledOut, .unverified, .unverified, .ruledOut⟩
private def debt : Debt :=
  ⟨country, .earlier, terms, state, ⟨.ruledOut, state, .unverified, .unverified⟩, .contested .ruledOut⟩
private def req : Request := ⟨debt, .potential, .debtClaim, .established, .ordinary,
  100, .claim .ruledOut, .timely 33, 33, ⟨.ruledOut, .ruledOut, .ruledOut, .outside⟩, false⟩

set_option maxHeartbeats 0

example : qualifying debt = .established ∧
    qualifying {debt with incurred := .later .established} = .established ∧
    qualifying {debt with incurred := .later .unverified} = .unverified ∧
    qualifying {debt with location := .contested .established} = .ruledOut ∧
    qualifying {debt with location := .ordinary .ruledOut .established} = .ruledOut ∧
    qualifying {debt with terms := {terms with onDeliveryOrProvision := .established}} = .ruledOut ∧
    qualifying {debt with terms := {terms with underOneYear := .established}} = .unverified ∧
    qualifying {debt with terms := {terms with underOneYear := .established, dueMoreThanYearBeforeStart := .established}} = .established := by decide +kernel

example : assess req = some 33 ∧
    assess {req with rate := .initiative 1 4} = none ∧
    assess {req with offer := .timely 32} = none ∧
    assess {req with offer := .noneBefore, process := .enforcementOnly} = some 33 ∧
    assess {req with claim := .judgmentOrAward 5} = none ∧
    assess {req with subject := .ukJudgment .ruledOut, claim := .judgmentOrAward 5} = none ∧
    assess {req with subject := .foreignJudgment, claim := .judgmentOrAward 5} = some 5 ∧
    assess {req with seekingRepayment := true} = none := by decide +kernel

private def savedPayment (t : CivilInstant) : Protection :=
  ⟨.ruledOut, .ruledOut, .established, .paymentOrder (some t)⟩

example : requiresFull (savedPayment ⟨⟨2020, 12, 31, by decide⟩, 82799⟩) = .established ∧
    requiresFull (savedPayment ⟨⟨2020, 12, 31, by decide⟩, 82800⟩) = .ruledOut ∧
    requiresFull ⟨.ruledOut, .ruledOut, .established, .unknown⟩ = .unverified := by decide +kernel
"""


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof())
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "sources.json", data)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Different debt relief evidence or proofs")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = run(args.output, args.expect)
    print(receipt["original_passages"], receipt["dated_passages"])
