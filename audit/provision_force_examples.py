"""Replay the source readings for the dissolution and criminal-libel models."""

import json
from collections import Counter
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .provision_versions import AS_OF, OUTPUT, index_variants
from .recovered_appointments import require
from .sources import ATOM, CACHE, LEG, META, OfficialSources

FIXED_TERM = "ukpga/2011/14"
DISSOLUTION = "ukpga/2022/11"
DEFAMATION = "ukpga/1996/31"
CORONERS = "ukpga/2009/25"
SCOTTISH = "asp/2010/13"
REUL = "ukpga/2023/28"
SOURCE_MODEL = Path("UKLaw/Legislation/ProvisionForceSources.lean")
HANSARD = ("https://hansard.parliament.uk/Commons/2024-07-09/debates/"
           "A2DFC339-91FC-45F9-B71D-D2D4C78DFB7F/HouseOfCommons")
HTML = "{http://www.w3.org/1999/xhtml}"


def text(node) -> str:
    return plain("".join(node.itertext()))


def words(sources: OfficialSources, act: str, suffix: str, phrases: tuple[str, ...],
          version: str = "enacted"):
    capture = sources.document(act + suffix, version)
    wording = " ".join(block for blocks in source_words(capture, act).values() for block in blocks)
    for phrase in phrases:
        require(phrase in wording, f"The expected rule phrase changed in {capture.url}: {phrase}")
    return capture


def assent(capture) -> str:
    dated = capture.root.find(f"{META}Metadata/{META}PrimaryMetadata/{META}EnactmentDate")
    printed = capture.root.find(f"{LEG}Primary/{LEG}PrimaryPrelims/{LEG}DateOfEnactment")
    require(dated is not None and bool(dated.get("Date")), f"No enactment date at {capture.url}")
    if printed is not None:
        require(dated.get("Date") in printed_date(text(printed)),
                f"Enactment metadata and printed date disagree for {capture.url}")
    return dated.attrib["Date"]


def check_dissolution_effects(sources: OfficialSources, commencement: str, omission: str) -> dict:
    feed = collect_feed(sources, f"/changes/affected/{DISSOLUTION}/data.feed")
    require(feed["complete"], "The changes feed for the 2022 Act is incomplete")
    rows = [effect for page in feed["pages"] for entry in sources.read(page["url"]).root.findall(ATOM + "entry")
            for effect in effects_in_entry(entry)]

    def effect_key(effect):
        dates = tuple(node.get("Date") for node in effect.iter(META + "InForce"))
        return (effect.get("AffectedProvisions"), effect.get("Type"), effect.get("AffectingURI"),
                effect.get("AffectingProvisions"), dates)

    targets = [f"s. {n}" for n in range(1, 7)] + [f"Sch. para. {n}" for n in range(1, 36)]
    expected = Counter((target, "coming into force", f"http://www.legislation.gov.uk/id/{DISSOLUTION}",
                        "s. 6(3)", (commencement,)) for target in targets)
    for target in ("Sch. para. 27 cross-heading", "Sch. para. 27-31"):
        expected[target, "omitted", f"http://www.legislation.gov.uk/id/{REUL}", "s. 18(5)(d)", (omission,)] = 1
    require(Counter(map(effect_key, rows)) == expected, "A 2022 Act effect needs review")
    return feed


def check_defamation_effects(sources: OfficialSources) -> tuple[dict, list[dict]]:
    feed = collect_feed(sources, f"/changes/affected/{DEFAMATION}/data.feed")
    require(feed["complete"], "The changes feed for the 1996 Act is incomplete")
    section = []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for effect in effects_in_entry(entry):
                if effect.get("AffectedProvisions", "").startswith("s. 20"):
                    section.append({"scope": effect.get("AffectedProvisions"), "type": effect.get("Type"),
                                    "extent": effect.get("AffectingEffectsExtent"), "authority": effect.get("AffectingURI"),
                                    "stages": [dict(n.attrib) for n in effect.iter(META + "InForce")]})
    repeals = {(row["extent"], row["authority"], tuple(n["Date"] for n in row["stages"] if n.get("Date"))) for row in section
               if row["scope"] == "s. 20(2)" and row["type"] == "repealed"}
    require(len(section) == 2 and repeals == {("E+W", f"http://www.legislation.gov.uk/id/{CORONERS}", ("2010-01-12",)),
                                              ("S", f"http://www.legislation.gov.uk/id/{SCOTTISH}", ("2011-03-28",))},
            f"The authority record for the saving differs: {section}")
    return feed, section


def main() -> None:
    sources = OfficialSources(CACHE / "official", offline=True)
    words(sources, FIXED_TERM, "/section/7", ("comes into force on the day it is passed",))
    fixed_term = sources.document(FIXED_TERM, "2022-03-23")
    dissolution = words(sources, DISSOLUTION, "", (
        "The Fixed-term Parliaments Act 2011 is repealed.", "are exercisable again", "writs of summons",
        "exercise or purported exercise", "fifth anniversary of the day on which it first met",
        "does not affect the amendments and repeals made by the Schedule", "on the day on which it is passed"))
    defamation = words(sources, DEFAMATION, "/section/19", ("Sections 18 to 20", "come into force on Royal Assent"))
    coroners = words(sources, CORONERS, "/section/182", ("2 months beginning with the day", "Defamation Act 1996"))
    words(sources, CORONERS, "/section/73", ("common law of England and Wales", "common law of Northern Ireland",
                                            "the offence of defamatory libel"))
    schedule = sources.document(CORONERS + "/schedule/23/part/2", "enacted")
    notes = [text(node) for node in schedule.root.iter(LEG + "Text")]
    require(any("Defamation Act 1996" in wording and "Section 20(2)" in wording
                for row in schedule.root.iter(HTML + "tr") if (wording := text(row))),
            "The repeal row for the Defamation Act is missing")
    for territory in ("Scotland", "Northern Ireland"):
        require(any("section 20(2) of the Defamation Act 1996" in line and f"do not extend to {territory}" in line
                    for line in notes), f"The repeal exception for {territory} is missing")
    words(sources, SCOTTISH, "/schedule/7/paragraph/64", ("section 20(2) is repealed",))
    order = sources.document("ssi/2011/178", "made")
    table = [[text(cell) for cell in row] for row in order.root.iter(HTML + "tr")]
    appointment, = [first[2] for first, following in zip(table, table[1:])
                    if first and first[0].startswith("The following paragraphs of Schedule 7")
                    and len(following) > 1 and "64" in following[1].replace(" and ", ", ").split(", ")]
    scottish_date, = printed_date(appointment)

    words(sources, REUL, "/section/18", ("paragraphs 27 to 31", "the italic heading before paragraph 27"))
    reul = sources.document(REUL, "enacted")
    commencement = " ".join(source_words(reul, REUL)["section/22/2"])
    require("Section 18 comes into force at the end of the period of two months beginning with the day"
            in commencement, "The 2023 Act commencement clause differs")
    dissolution_feed = check_dissolution_effects(sources, assent(dissolution), "2023-08-29")
    defamation_feed, saving_effects = check_defamation_effects(sources)

    published = sources.document(DEFAMATION + "/section/20", str(AS_OF))
    rows, _ = index_variants(published.root, DEFAMATION, "")
    saving, = [annotations for path, _, _, _, annotations in rows if path == DEFAMATION + "/section/20/2"]
    links = {node.get("id"): text(node) for node in published.root.iter(LEG + "Commentary")}
    require(any("12.1.2010" in links.get(link, "") and "28.3.2011" in links.get(link, "")
                for _, link in saving), "The retained wording no longer links to both repeals")

    dates = {"fixedTermAssent": assent(fixed_term), "dissolutionAssent": assent(dissolution),
             "defamationAssent": assent(defamation), "coronersAssent": assent(coroners),
             "scottishRepealAppointment": scottish_date, "retainedEULawActAssent": assent(reul),
             "firstMeeting2024": "2024-07-09", "reviewDay": str(AS_OF)}
    namespace = "UKLaw.Legislation.ProvisionForceSources"
    generated = (f"import UKLaw.Core\n\nnamespace {namespace}\n\nopen Std.Time\n\n"
                 + "".join(f"def {name} : PlainDate := {day_term(day)}\n" for name, day in dates.items())
                 + f"\nend {namespace}\n")
    require(SOURCE_MODEL.read_text() == generated, "The Lean dates differ from the checked source readings")
    receipt = {"dates": dates, "xml_sources": dict(sorted(sources.used.items())),
               "hansard_review": {"url": HANSARD, "first_meeting": dates["firstMeeting2024"]},
               "effects": {"dissolution": dissolution_feed, "criminal_libel_saving": defamation_feed},
               "saving_effects": saving_effects, "retained_repeal_annotations": saving,
               "lean_sources_sha256": digest(SOURCE_MODEL)}
    OUTPUT.mkdir(parents=True, exist_ok=True)
    json_file(OUTPUT / "legal-examples.json", receipt)
    print(f"Checked {len(sources.used)} official XML captures for the dissolution and criminal-libel models")


if __name__ == "__main__":
    main()
