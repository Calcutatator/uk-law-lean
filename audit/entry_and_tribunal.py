"""Recheck the source readings for the 2026 football entry and Welsh tribunal Acts."""

import argparse
import json
import re
from collections import defaultdict
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import BLOCKS, EXCLUDED, PROVISIONS, plain, render
from .commencement_catalogue import source_words
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources, identifier

FOOTBALL = "ukpga/2026/1"
OFFENCES = "ukpga/1991/19"
SPECTATORS = "ukpga/1989/37"
TRIBUNAL = "asc/2026/1"
MENTAL_HEALTH = "ukpga/1983/20"
MEMBERSHIP = "schedule/2/paragraph/1"
SOURCE_MODEL = Path("UKLaw/Legislation/EntryAndTribunalSources.lean")
OUTPUT = Path("results/2026-12-11/primary-substantive/source-receipt.json")


def blocks(source, owner: str) -> dict[str, str]:
    return {path: " ".join(parts) for path, parts in source_words(source, owner).items()}


def inserted_words(source, parent: str) -> dict[str, str]:
    """Address the Pnumbers within the quoted amendment under their receiving provision."""
    amendment, = source.root.iter(LEG + "BlockAmendment")
    result = defaultdict(list)

    def visit(node, path):
        if node.tag in EXCLUDED:
            return
        if node.tag in PROVISIONS:
            number, = node.findall(LEG + "Pnumber")
            label = plain(render(number)[0]).strip("(). ")
            require(bool(re.fullmatch(r"[a-zA-Z0-9]+", label)), f"Invalid insertion label at {source.url}")
            path = f"{path}/{label}"
        if node.tag in BLOCKS:
            result[path].append(plain(render(node)[0]))
        for child in node:
            visit(child, path)

    for child in amendment:
        visit(child, parent)
    return {path: " ".join(parts) for path, parts in result.items()}


def checked(sources, path, owner, edition, clauses):
    source = sources.document(path, edition)
    wording = blocks(source, owner)
    for clause, fragments in clauses.items():
        require(all(fragment in wording.get(clause, "") for fragment in fragments),
                f"The modeled wording for {clause} needs review at {source.url}")
    return source, wording


def football(sources: OfficialSources) -> tuple[str, dict]:
    path = "section/1A"
    edition = str(AS_OF)
    owner, act = checked(sources, FOOTBALL, FOOTBALL, "enacted", {
        "section/1": ("after section 1 (designated football matches) insert",),
        "section/2/1": ("extends to England and Wales only",),
        "section/2/2": ("Secretary of State may by regulations made by statutory instrument appoint",),
        "section/2/3": ("may be cited as the Unauthorised Entry to Football Matches Act 2026",),
    })
    order, order_text = checked(sources, "uksi/2026/288", "uksi/2026/288", "made", {
        "regulation/2": ("The Unauthorised Entry to Football Matches Act 2026 comes into force on",),
    })
    start, = printed_date(order_text["regulation/2"])
    section, wording = checked(sources, f"{OFFENCES}/{path}", OFFENCES, edition, {
        f"{path}/1/a": ("enters, or attempts to enter", "for the purpose of attending a designated football match"),
        f"{path}/1/b": ("at the time of entry or attempted entry", "does not have a match ticket",
                        "that P is eligible to use"),
        f"{path}/2": ("It is a defence to prove", "lawful authority or lawful excuse"),
        f"{path}/3/a": ("through an entry point normally used by spectators",),
        f"{path}/3/b": ("at the time of entry or attempted entry", "reasonably believed was a match ticket"),
        f"{path}/3/c/i": ("was not a match ticket for the match",),
        f"{path}/3/c/ii": ("was a match ticket for the match but P was not eligible to use it",),
        f"{path}/4": ("whether in physical or electronic form", "authorises a person to enter premises",
                      "“premises” includes any place"),
    })
    inserted = inserted_words(owner, "section")
    require(inserted == wording, "The amended section 1A differs from the original insertion")
    require(any({f"{FOOTBALL}/section/1", "uksi/2026/288/regulation/2"} <=
                {identifier(node.get("URI", "")) for node in note.iter()}
                for note in section.root.iter(LEG + "Commentary")),
            "The revised section no longer annotates the insertion and appointment together")
    _, basis = checked(sources, f"{OFFENCES}/section/1", OFFENCES, edition, {
        "section/1/1": ("an association football match designated, or of a description designated",
                        "by order of the Secretary of State"),
    })
    _, designation = checked(sources, "uksi/2004/2410", "uksi/2004/2410", edition, {
        "article/3/1": ("specified in paragraphs (2) or (3)", "for the purposes of the Football (Offences) Act 1991"),
        "article/3/2": (
            "one or both of the participating teams",
            "whether a full or associate member",
            "the Football League, the Football Association Premier League, the National League",
            "the Women’s Super League, the Women’s Super League 2, the Scottish Professional Football League",
            "the Cymru Premier", "whose home ground is for the time being situated outside England and Wales",
            "represents a country or territory",
        ),
        "article/3/3": ("in competition for the Football Association Cup", "other than in a preliminary or qualifying round"),
    })
    _, renaming = checked(sources, "uksi/2025/876", "uksi/2025/876", "made", {
        "article/2/a": ("substitute “National League”",),
        "article/2/b": ("substitute “Women’s Super League”",),
        "article/2/c": ("substitute “Women’s Super League 2”",),
        "article/2/d": ("substitute “Cymru Premier”",),
    })
    renamed_from, = printed_date(renaming["article/1/1"])
    require(renamed_from < start, "The league-name amendment begins after the offence")
    _, relevant = checked(sources, f"{SPECTATORS}/schedule/1", SPECTATORS, edition, {
        "schedule/1/paragraph/1/p": ("any offence under the Football (Offences) Act 1991",),
    })
    _, ban = checked(sources, f"{SPECTATORS}/section/14A", SPECTATORS, edition, {
        "section/14A/1": ("is convicted of a relevant offence",),
        "section/14A/2": ("must make a banning order", "particular circumstances", "make it unjust"),
        "section/14A/3": ("must state in open court the reasons",),
        "section/14A/4/a": ("in addition to a sentence imposed in respect of the relevant offence",),
        "section/14A/4/b": ("in addition to an order discharging him conditionally",),
    })
    return start, {"act_clauses": act, "insertion": inserted, "commencement": order.url,
                   "designation_power": basis["section/1/1"], "designation": designation,
                   "designation_names_from": renamed_from, "relevant_offence": relevant["schedule/1/paragraph/1/p"],
                   "banning_order": {path: ban[path] for path in ("section/14A/1", "section/14A/2", "section/14A/3",
                                                                 "section/14A/4/a", "section/14A/4/b")}}


def tribunal(sources: OfficialSources) -> tuple[str, int, tuple[str, str], dict]:
    act, original = checked(sources, TRIBUNAL, TRIBUNAL, "enacted", {
        "section/1/1": ("Paragraph 1 of Schedule 2 to the Mental Health Act 1983",),
        "section/1/2": ("The existing provision becomes sub-paragraph (1)",),
        "section/1/3": ("After sub-paragraph (1) insert",),
        "section/2/1": ("The Welsh Ministers must carry out a review", "training arrangements",
                        "maintained by the President of Welsh Tribunals", "section 60(5)(a)",
                        "for medical members of the Mental Health Review Tribunal for Wales who do not hold licences"),
        "section/3": ("comes into force on the day after the day on which it receives Royal Assent",),
        "section/4": ("This Act may be referred to as",),
    })
    now = sources.document(TRIBUNAL, str(AS_OF))
    require(original == blocks(now, TRIBUNAL), "The revised Welsh Act's operative words changed")
    deadline = re.fullmatch(r"The Welsh Ministers must publish a report of the review no later than (\d+) "
                            r"months after the day on which this Act comes into force\.", original["section/2/2"])
    require(deadline is not None, "The report deadline requires review")
    assent = read_assent(act)["day"]
    before = sources.document(f"{MENTAL_HEALTH}/{MEMBERSHIP}", assent)
    prior = blocks(before, MENTAL_HEALTH)
    _, revised = checked(sources, f"{MENTAL_HEALTH}/{MEMBERSHIP}", MENTAL_HEALTH, str(AS_OF), {
        f"{MEMBERSHIP}/b": ("the medical members", "registered medical practitioners appointed by the Lord Chancellor"),
        f"{MEMBERSHIP}/2": ("a fully registered person within the meaning of the Medical Act 1983",
                           "whether or not that person holds a licence to practise under that Act"),
        f"{MEMBERSHIP}/3": ("before the coming into force of sub-paragraph (2)",
                           "whether at the time of appointment or at any other time",
                           "that fact does not affect the validity of"),
        f"{MEMBERSHIP}/3/a": ("the person’s appointment to the Mental Health Review Tribunal for Wales",),
        f"{MEMBERSHIP}/3/b": ("the person’s membership of that tribunal during that period",),
    })
    inserted = inserted_words(act, MEMBERSHIP)
    require(all(revised.get(path) == wording and path not in prior for path, wording in inserted.items()),
            "The Welsh Act's inserted words differ from the before/after editions")
    require(prior[MEMBERSHIP] == revised[f"{MEMBERSHIP}/1"], "The existing membership rule was not renumbered")
    _, arrangements = checked(sources, "ukpga/2017/4/section/60", "ukpga/2017/4", str(AS_OF), {
        "section/60/5/a": ("maintenance of appropriate arrangements for the training, guidance and welfare",),
    })
    titles = (original["section/4/a"].removeprefix("the ").removesuffix(", or"),
              original["section/4/b"].removesuffix("."))
    return assent, int(deadline[1]), titles, {"act_clauses": original, "insertion": inserted,
                                              "earlier_membership": prior, "revised_membership": revised,
                                              "training_arrangements": arrangements["section/60/5/a"]}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    football_start, football_rules = football(sources)
    assent, months, titles, tribunal_rules = tribunal(sources)
    namespace = "UKLaw.Legislation.EntryAndTribunalSources"
    lean = (f"import UKLaw.Core\n\nnamespace {namespace}\n\nopen Std.Time\n\n"
            f"def reviewedDay : PlainDate := {day_term(str(AS_OF))}\n"
            f"def footballEntryStart : PlainDate := {day_term(football_start)}\n"
            f"def welshTribunalAssent : PlainDate := {day_term(assent)}\n"
            f"def reportDueMonths : Nat := {months}\n"
            f"def tribunalEnglishTitle : String := {json.dumps(titles[0], ensure_ascii=False)}\n"
            f"def tribunalWelshTitle : String := {json.dumps(titles[1], ensure_ascii=False)}\n"
            f"\nend {namespace}\n")
    require(SOURCE_MODEL.read_text(encoding="utf-8") == lean, "The Lean constants differ from the source readings")
    receipt = {"as_of": str(AS_OF), "sources": sources.used, "football": football_rules, "tribunal": tribunal_rules,
               "constants_sha256": digest(SOURCE_MODEL),
               "models": {name: digest(SOURCE_MODEL.with_name(name)) for name in
                          ("FootballEntry.lean", "WelshTribunalMembership.lean")}}
    if args.expect:
        require(json.loads(args.expect.read_bytes()) == receipt, "Replay differs from the reviewed source receipt")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    json_file(args.output, receipt)
    print(f"Checked {len(sources.used)} official XML captures for the two Acts")


if __name__ == "__main__":
    main()
