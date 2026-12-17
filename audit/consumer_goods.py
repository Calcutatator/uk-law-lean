"""Replay the consumer goods rules and the saved-contract examples."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .instrument_dates import DAY_PARSE, calendar_day
from .judgment_sources import caselaw_paragraphs
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_cohort_sources import manifest_write
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2015/consumer-goods")
WORK = CACHE / "consumer-goods"
MODEL = Path("UKLaw/Legislation/ConsumerGoods.lean")
CRA = "ukpga/2015/15"
START = "uksi/2015/1630"
AMENDMENT = "uksi/2016/484"
AS_OF = "2026-12-11"


def legislation(sources):
    documents = {}

    def review(item, version, tests, owner=None):
        capture = sources.document(item, version)
        passages = checked(capture, owner or item, tests)
        documents[f"{item}/{version}"] = {**reference(capture), "passages": passages}
        return passages

    start = review(START, "made", {
        "article/3": ("come into force on", "transitional provisions and savings"),
        "article/3/a": ("sections 1 to 47",),
        "article/6/1/a": ("any contract entered into before 1st October 2015", "Parts 1 or 2"),
        "article/6/3": ("Sale and Supply of Goods to Consumers Regulations 2002 continue to have effect",
                        "contract specified in paragraph (1)(a)"),
    })
    review(AMENDMENT, "made", {
        "article/2/2": ("In article 4", "substitute “1st October 2016”"),
        "article/2/3": ("in sub-section (2)", "substitute “1st October 2016”"),
    })
    review("ukpga/1979/54/section/35", "2015-09-30", {
        "section/35/6": ("deemed to have accepted", "merely because"),
        "section/35/6/a": ("asks for, or agrees to", "their repair"),
    }, owner="ukpga/1979/54")
    review("uksi/2002/3045", "made", {
        "regulation/5": ("After Part 5 of the Sale of Goods Act 1979 insert",),
    })
    tests = {
        "section/2/5/a": ("second hand goods sold at public auction",),
        "section/2/5/b": ("opportunity of attending the sale in person",),
        "section/2/6/a": ("sections 11(4) and (5), 12, 28 and 29",),
        "section/2/6/b": ("other provisions of Chapter 2 as they apply",),
        "section/3/3/a": ("coins or notes", "use as currency"),
        "section/3/3/d": ("England and Wales or Northern Ireland", "only consideration", "deed"),
        "section/3/3/e": ("Scotland", "gratuitous contract"),
        "section/9/2": ("reasonable person", "satisfactory",),
        "section/9/4/a": ("specifically drawn", "before the contract is made"),
        "section/9/4/b": ("examination ought to reveal",),
        "section/9/4/c": ("apparent on a reasonable examination of the sample",),
        "section/10/1": ("particular purpose",),
        "section/10/4": ("does not rely", "unreasonable",),
        "section/13/2/a": ("match the sample", "brought to", "attention before"),
        "section/13/2/b": ("free from any defect", "apparent on a reasonable examination"),
        "section/14/2": ("match the model", "brought to", "attention before"),
        "section/15/1/a": ("installation of the goods forms part of the contract",),
        "section/15/1/c": ("installed incorrectly",),
        "section/16/1/a": ("includes digital content",),
        "section/16/1/b": ("digital content does not conform to the contract",),
        "section/17/1": ("except one within subsection (4)",),
        "section/19/2": ("origin in materials supplied by the consumer",),
        "section/19/3": ("sections 9, 10, 11, 13 and 14", "section 16"),
        "section/19/4": ("under section 15", "requirements that are stated"),
        "section/19/5": ("amount of any costs incurred", "up to the amount of the price paid"),
        "section/19/6": ("section 17(1)", "right to reject"),
        "section/19/14": ("six months beginning with the day on which the goods were delivered",),
        "section/19/15/b": ("incompatible", "nature of the goods",),
        "section/20/6": ("clear enough to be understood by the trader",),
        "section/20/8": ("reasonable costs", "in person to the place",),
        "section/20/15": ("without undue delay", "14 days beginning with the day", "trader agrees"),
        "section/20/16": ("same means of payment", "expressly agrees otherwise"),
        "section/20/17": ("must not impose any fee",),
        "section/20/20": ("England and Wales and Northern Ireland",),
        "section/20/20/b": ("hire of goods", "hire-purchase", "transfer of goods"),
        "section/21/3": ("commercial unit", "without also rejecting the rest"),
        "section/21/4": ("materially impair", "value", "character"),
        "section/22/1": ("agree that it may be exercised later",),
        "section/22/2": ("lost before the time limit passes", "not binding"),
        "section/22/3": ("30 days beginning with the first day after",),
        "section/22/3/a": ("ownership", "possession",),
        "section/22/3/b": ("goods have been delivered",),
        "section/22/3/c": ("notified the consumer",),
        "section/22/4": ("expected to perish after a shorter period",),
        "section/22/5": ("before something mentioned",),
        "section/22/6": ("stops running", "waiting period"),
        "section/22/7/a": ("7 days after the waiting period ends",),
        "section/22/7/b": ("if later", "extended by the waiting period"),
        "section/22/8/a": ("begins with the day the consumer requests or agrees",),
        "section/22/8/b": ("ends with the day on which the consumer receives",),
        "section/23/2/a": ("reasonable time", "without significant inconvenience"),
        "section/23/2/b": ("bear any necessary costs",),
        "section/23/3/a": ("impossible",),
        "section/23/3/b": ("disproportionate compared to the other",),
        "section/23/6": ("without giving the trader a reasonable time", "significant inconvenience"),
        "section/23/7": ("without giving the trader a reasonable time", "significant inconvenience"),
        "section/24/2": ("full amount of the price",),
        "section/24/4/a": ("cannot be divided",),
        "section/24/4/b": ("cannot be given back in its original state",),
        "section/24/5/a": ("after one repair or one replacement", "do not conform"),
        "section/24/5/b": ("neither repair nor replacement",),
        "section/24/5/c": ("within a reasonable time", "without significant inconvenience"),
        "section/24/6/b": ("delivered goods", "made goods available"),
        "section/24/7": ("premises", "trader indicates"),
        "section/24/9": ("failed to collect them at an agreed time",),
        "section/24/10": ("first 6 months",),
        "section/24/10/a": ("motor vehicle",),
        "section/24/10/b": ("description specified by order",),
        "section/24/11": ("beginning with the first day after",),
        "section/24/13": ("constructed or adapted",),
        "section/24/13/b": ("one such person at any one time",),
        "section/25/1": ("less than", "contract rate"),
        "section/25/2": ("larger than", "reject the rest", "reject all"),
        "section/26/2": ("stated instalments", "separately paid"),
        "section/26/5": ("does not include", "section 28"),
        "section/28/3/b": ("not more than 30 days after the day",),
        "section/28/7": ("period that is appropriate",),
        "section/28/8": ("not delivered within that period",),
        "section/29/2": ("remain at the trader", "risk until", "physical possession"),
        "section/29/3/a": ("commissioned by the consumer",),
        "section/29/3/b": ("not a carrier the trader named",),
        "section/30/2": ("without extra charge", "acting in the course", "business"),
        "section/30/3": ("at the time the goods are delivered", "contractual obligation"),
        "section/30/4/c": ("United Kingdom", "written in English"),
        "section/31/4": ("agreement in writing", "arbitration",),
        "section/31/5": ("do not apply to a term of a contract for the hire of goods",),
        "section/31/6": ("unless it is inconsistent", "section 62"),
    }
    original = review(CRA, "enacted", tests)
    current = review(CRA, AS_OF, tests)
    changed = [p for p in tests if comparable_wording((original[p],)) != comparable_wording((current[p],))]
    require(not changed, f"The reviewed goods provisions have changed at {changed}")
    date_text, = DAY_PARSE.finditer(start["article/3"])
    return documents, calendar_day(date_text[0])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    documents, commencement = legislation(sources)
    durkin = caselaw_paragraphs(WORK, "durkin", "uksc/2014/21", "2014-03-26", {
        "1": ("purchased a laptop computer from PC World in Aberdeen", "28 December 1998"),
        "26": ("tied into a specific supply transaction", "conditional upon the survival of the supply agreement"),
        "27": ("entitled to rescind the credit agreement",),
        "31": ("HFC had notice of his asserted rescission",),
    }, args.download)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "SourceDate.lean"
    proof.write_text("import UKLaw.Legislation.ConsumerGoods\n\n"
                     "open UKLaw.Legislation.ConsumerGoods Std.Time\n\n"
                     f"example : commencement = {day_term(commencement)} := by decide +kernel\n", encoding="utf-8")
    cases = OUTPUT / "Cases.lean"
    subprocess.run(["lake", "build", "UKLaw.Legislation.ConsumerGoods"], check=True)
    for file in (proof, cases):
        subprocess.run(["lake", "env", "lean", str(file)], check=True)
    receipt = {"as_of": AS_OF, "legislation": documents, "commencement": commencement,
               "durkin": durkin, "model_sha256": digest(MODEL),
               "lean_proofs": {p.name: digest(p) for p in (proof, cases)}}
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The consumer-goods replay differs from the accepted sources")
    manifest_write(args.output / "sources.json", receipt)


if __name__ == "__main__":
    main()
