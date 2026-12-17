"""Verify the Fire Safety Act and residential fire safety model sources."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2021")
ACT = "ukpga/2021/24"
ORDER = "uksi/2005/1541"
ENGLAND_APPOINTMENT = "uksi/2022/544"
WALES_APPOINTMENT = "wsi/2021/1092"
ENGLAND_RULES = "uksi/2022/547"
EVACUATION = "uksi/2025/797"
BUILDING_SAFETY = "ukpga/2022/30"
MODELS = [Path(f"UKLaw/Legislation/{name}.lean") for name in ("FireSafety", "ResidentialFireSafety")]
WORKING = WORK / "2021"


def act_and_appointments(sources, feed, controls):
    original = sources.document(ACT, "enacted")
    dated = sources.document(ACT, str(AS_OF))
    old, new = source_words(original, ACT), source_words(dated, ACT)
    padding = {"section/1/a", "section/1/c"}
    require(old.keys() == new.keys() and all(
        values == new[path] or (path in padding
                                and values == tuple(re.sub(r"(?<=“) +| +(?=”)", "", line) for line in new[path]))
        for path, values in old.items()
    ), "The Fire Safety Act's operative text differs")
    operative = checked(original, ACT, {
        "section/1/a": ("insert “paragraph (1A) or”",),
        "section/2/5": ("must consult anyone that appears",),
        "section/2/7": ("approved by a resolution of each House of Parliament",),
        "section/2/8": ("approved by a resolution of Senedd Cymru",),
        "section/4/2/a": ("in relation to premises in England",),
        "section/4/2/b": ("in relation to premises in Wales",),
        "section/4/4": ("at the end of the period of two months beginning with the day",),
        "section/4/5": ("at the same time as section 1 comes fully into force in relation to premises in England",),
        "section/4/6": ("on the day on which this Act is passed",),
    })
    dates, appointments = {}, {}
    for territory, item, limb in (("england", ENGLAND_APPOINTMENT, "a"), ("wales", WALES_APPOINTMENT, "b")):
        order = sources.document(item, "made")
        words, enabling = enabling_sources(order)
        require(enabling == [ACT] and f"section 4(2)({limb}) of the Fire Safety Act 2021" in words,
                "The commencement regulations cite a different territorial power")
        clauses = {"regulation/2": ("The day appointed for the coming into force of section 1 of the Fire Safety Act 2021",)}
        if territory == "england":
            clauses["regulation/1/3"] = ("apply in relation to premises in England only",)
        wording = checked(order, item, clauses)
        dates[territory], = printed_date(wording["regulation/2"])
        require(not complete_changes(sources, controls[item]), f"The appointment at {item} has later changes")
        appointments[territory] = {"original": reference(order), "wording": wording, "effects": controls[item]}
    effects = complete_changes(sources, feed)
    observed = {(row["affected_label"], row["affecting_act"], row["affecting_label"], stage["day"])
                for row in effects if row["type"] == "coming into force" for stage in row["stages"]}
    require(observed == {("s. 1", WALES_APPOINTMENT, "reg. 2", dates["wales"]),
                         ("s. 1", ENGLAND_APPOINTMENT, "reg. 2", dates["england"]),
                         ("s. 3", ENGLAND_APPOINTMENT, "reg. 2", dates["england"])},
            "The Fire Safety Act commencement effects differ")
    return original, {"original": reference(original), "dated": reference(dated), "assent": read_assent(original)["day"],
                      "operative": operative, "effects": feed, "appointments": appointments, "dates": dates}


def article6_addresses(order, original):
    amending, = (node for node in original.root.iter() if node.get("id") == "section-1-b")
    insertion, = amending.iter(LEG + "BlockAmendment")
    article, = (node for node in order.root.iter(LEG + "P1") if node.get("id") == "article-6")
    siblings = list(article.find(LEG + "P1para"))
    imported = []
    addresses = []
    for label in ("1A", "1B"):
        position, = (i for i, node in enumerate(siblings) if node.get("id") == f"article-6-1-{label}")
        paragraph, *subparagraphs = siblings[position:position + 3]
        require(text(paragraph).startswith(label), f"The inserted paragraph is not labelled ({label})")
        require([node.tag for node in subparagraphs] == [LEG + "P4"] * 2, "The inserted sub-paragraph sequence changed")
        for root in (paragraph, *subparagraphs):
            imported.extend(words.replace("’", "'") for node in root.iter(LEG + "Text") if (words := text(node)))
        for node in subparagraphs:
            letter = text(node.find(LEG + "Pnumber"))
            addresses.append({"enacted_address": f"article/6/{label}/{letter}", "xml_id": node.attrib["id"],
                              "xml_id_uri": node.attrib["IdURI"],
                              "text": " ".join(words for block in node.iter(LEG + "Text") if (words := text(block)))})
    enacted = [text(node).replace("’", "'") for node in insertion.iter(LEG + "Text")]
    require(imported == enacted, "The amended Order does not reproduce the enacted article 6 paragraphs")
    require(Counter(row["xml_id"] for row in addresses) == {"article-6-1-an1": 2, "article-6-1-bn1": 2}
            and len({row["xml_id_uri"] for row in addresses}) == 2
            and {row["enacted_address"] for row in addresses} == {
                f"article/6/{number}/{letter}" for number in ("1A", "1B") for letter in ("a", "b")
            }, "The published address collisions changed")
    return addresses


def guidance(sources, order):
    bsa = sources.document(BUILDING_SAFETY, "enacted")
    change = checked(bsa, BUILDING_SAFETY, {
        "section/156/11/a": ("substitute “22B”",),
        "section/156/11/b/ii": ("omit “in relation to a relevant building (or part of the building)”",),
        "section/156/11/b/iii": ("omit “risk based”",), "section/156/11/b/iv": ("omit “risk based”",),
    })
    commencement = {}
    dates = set()
    for item, path in (("uksi/2023/362", "regulation/4"), ("wsi/2023/914", "regulation/3")):
        source = sources.document(item, "made")
        _, enabling = enabling_sources(source)
        require(BUILDING_SAFETY in enabling, f"The order bases its appointment on legislation other than {BUILDING_SAFETY}")
        terms = checked(source, item, {path: ("156", "comes into force")})
        observed, = printed_date(terms[path])
        dates.add(observed)
        commencement[item] = {**reference(source), "terms": terms}
    broadened, = dates
    require(broadened == "2023-10-01", "The English and Welsh guidance amendment dates differ")
    terms = checked(order, ORDER, {
        "article/3/a": ("the employer, if the workplace is to any extent under his control",),
        "article/3/b/i": ("the person who has control", "trade, business or other undertaking"),
        "article/3/b/ii": ("the owner, where the person in control",),
        "article/5/3": ("to any extent, control", "matters within his control"),
        "article/5/4": ("by virtue of any contract or tenancy", "to the extent that his obligation so extends"),
        "article/50/1A": ("articles 8 to 22B",),
        "article/50/1A/a": ("tending to establish that there was such a contravention",),
        "article/50/1A/b": ("tending to establish that there was no such contravention",),
        "article/50/2A": ("Before revising or withdrawing any risk based guidance", "must consult"),
        "article/50/4": ("means a building in England containing two or more sets of domestic premises",),
    })
    require(all("risk based" not in terms[p] for p in ("article/50/1A/a", "article/50/1A/b"))
            and "relevant building" not in terms["article/50/1A"], "The current guidance evidence differs")
    return {"BSA": reference(bsa), "amendment": change, "appointment": commencement, "start": broadened, "terms": terms}


def secondary_rules(sources, controls):
    editions = {item: {key: sources.document(item, selector) for key, selector in (("made", "made"), ("dated", str(AS_OF)))}
                for item in (ENGLAND_RULES, EVACUATION)}
    wording = {item: {key: source_words(capture, item) for key, capture in docs.items()} for item, docs in editions.items()}
    england = wording[ENGLAND_RULES]
    ev = wording[EVACUATION]
    altered = {p for p in england["made"].keys() | england["dated"].keys() if england["made"].get(p) != england["dated"].get(p)}
    require(altered == {"regulation/4/2/b"} and ev["made"] == ev["dated"],
            "The residential fire safety regulations have other textual changes")
    reg_14 = " ".join(ev["made"]["regulation/14"])
    added = " and the Fire Safety (Residential Evacuation Plans) (England) Regulations 2025"
    require(f'after “these Regulations” insert “{added.lstrip()}”' in reg_14
            and england["made"]["regulation/4/2/b"][0].replace("these Regulations", "these Regulations" + added)
            == england["dated"]["regulation/4/2/b"][0], "The secure box amendment differs")
    starts = {}
    for act in (ENGLAND_RULES, EVACUATION):
        starts[act], = printed_date(" ".join(wording[act]["made"]["regulation/1/2"]))
        require("apply in England only" in wording[act]["made"]["regulation/1/3"][0], "The regulations' application changed")
    tracked = [row for row in complete_changes(sources, controls[ENGLAND_RULES]) if row["affecting_act"] != ENGLAND_RULES]
    require({(row["affected_label"], row["type"], row["affecting_act"], row["affecting_label"],
              tuple(stage["day"] for stage in row["stages"])) for row in tracked} == {
                 ("reg. 4(2)(b)", "words inserted", EVACUATION, "reg. 14", (starts[EVACUATION],)),
                 ("reg. 4(3)-(5)", "applied", EVACUATION, "reg. 10(4)(b)", (starts[EVACUATION],)),
             } and all(row["affecting_act"] == EVACUATION for row in complete_changes(sources, controls[EVACUATION])),
            "The regulations have other published later effects")
    return {item: {"sources": {key: reference(c) for key, c in editions[item].items()}, "start": starts[item],
                   "effects": controls[item], "passages": wording[item]["dated"]} for item in starts}


def verify(output, act_effects, controls):
    sources = OfficialSources(CACHE / "official", offline=True)
    original, primary = act_and_appointments(sources, act_effects, controls)
    fire_order = sources.document(ORDER, str(AS_OF))
    addresses = article6_addresses(fire_order, original)
    guidance_evidence = guidance(sources, fire_order)
    secondary = secondary_rules(sources, controls)
    proof = output / "FireSafetyDates.lean"
    dates = {
        "assent": primary["assent"], "englandPremisesStart": primary["dates"]["england"],
        "walesPremisesStart": primary["dates"]["wales"], "guidanceReform": guidance_evidence["start"],
        "england2022Start": secondary[ENGLAND_RULES]["start"], "evacuationPlansStart": secondary[EVACUATION]["start"],
    }
    proof.write_text(
        "import UKLaw.Legislation.ResidentialFireSafety\n\n"
        "open Std.Time UKLaw.FireSafety UKLaw.ResidentialFireSafety\n\n"
        + "\n".join(f"example : {name} = {day_term(day)} := by decide +kernel" for name, day in dates.items())
        + "\n\nexample : commencement .england .amendmentPower = some " + day_term("2021-06-29") + " := by decide +kernel\n"
        + "\n"
        + f"example : (List.eraseDups {json.dumps([r['xml_id_uri'] for r in addresses])}).length = 2 := by decide +kernel\n",
        encoding="utf-8",
    )
    witnesses = OUTPUT / "FireSafetyCases.lean"
    for leaf in (proof, witnesses):
        subprocess.run(["lake", "env", "lean", str(leaf)], check=True)
    return {"as_of": str(AS_OF), "act": primary, "order": reference(fire_order), "article6_addresses": addresses,
            "guidance": guidance_evidence, "secondary": secondary, "models": {str(model): digest(model) for model in MODELS},
            "proofs": {leaf.name: digest(leaf) for leaf in (proof, witnesses)}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    previous = json.loads(args.expect.read_bytes()) if args.expect else None
    if previous:
        act = previous["act"]
        effects = act["effects"]
        controls = {ENGLAND_APPOINTMENT: act["appointments"]["england"]["effects"],
                    WALES_APPOINTMENT: act["appointments"]["wales"]["effects"],
                    **{item: row["effects"] for item, row in previous["secondary"].items()}}
    else:
        effects = json.loads((WORKING / "sources.json").read_bytes())["acts"][ACT]["effects"]
        controls = json.loads((WORKING / "fire-safety" / "affecting-orders.json").read_bytes())
    args.output.mkdir(parents=True, exist_ok=True)
    result = json.loads(json.dumps(verify(args.output, effects, controls)))
    require(previous is None or result == previous, "The Fire Safety verification replay differs")
    json_file(args.output / "fire-safety-sources.json", result)
    print("Verified the Act, its two commencement orders, the current Order and two sets of residential regulations")


if __name__ == "__main__":
    main()
