"""Reconcile the 2013 Church Measures with their three original instruments."""

import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import LEG

MODEL = Path("UKLaw/Legislation/ChurchAppointments2013.lean")
DIOCESE, CLERGY = "ukcm/2013/1", "ukcm/2013/2"
EUROPE, FIRST, SECOND = "ukci/2013/3", "ukci/2013/2", "ukci/2014/1"


def check(sources, acts, work):
    instruments = {}
    for item in (EUROPE, FIRST, SECOND):
        doc = sources.document(item, "made")
        preamble, _ = enabling_sources(doc)
        authority = ("section 3(2) of the Diocese in Europe Measure 2013" if item == EUROPE
                     else "section 10(2) of the Clergy Discipline (Amendment) Measure 2013")
        require("Archbishops of Canterbury and York" in preamble and authority in preamble,
                f"Check joint appointment at {item}")
        instruments[item] = {p: " ".join(blocks) for p, blocks in source_words(doc, item).items()}
    diocese = instruments[EUROPE]
    dates = {}
    for article, section in ((2, 1), (3, 2)):
        words = diocese[f"section/{article}"]
        require(f"coming into force of section {section} of the Measure" in words, "Diocese appointment changed")
        dates[section], = printed_date(words)
    require(dates == {1: "2014-01-01", 2: "2013-07-01"}, "Check the Diocese dates")
    row, = changes(sources, feed_for(sources, DIOCESE), DIOCESE)
    stage, = row["stages"]
    require((row["type"], row["affected_label"], row["affecting_act"], row["affecting_label"], stage["day"])
            == ("coming into force", "s. 2", EUROPE, "art. 2", dates[2]), "Check the Diocese changes feed")
    dated = sources.document(DIOCESE, str(AS_OF))
    note, = [plain("".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary")
             if "S. 2 in force" in "".join(n.itertext())]
    require("1.7.2013 by S.I. 2013/3, art. 2" in note, "The dated annotation has changed")
    early, last = (instruments[item]["section/2"] for item in (FIRST, SECOND))
    section9 = source_words(sources.document(CLERGY, "enacted"), CLERGY)["section/9/1"][0]
    require("minor amendments to the Measure set out in the Schedule have effect" in section9
            and "section 9(1)" in early and "so far as it relates to the provisions in paragraph 10" in early
            and "which have not previously been brought into force" in last, "Check the two clergy appointments")
    day1, = printed_date(early)
    day2, = printed_date(last)
    passed = acts[CLERGY]["assent"]["day"]
    require((passed, day1, day2) == ("2013-03-26", "2013-07-01", "2014-02-01"),
            "The clergy dates changed")
    first_section, second_section = day_term(dates[1]), day_term(dates[2])
    readings = f"[⟨2, 1, {first_section}⟩, ⟨3, 2, {second_section}⟩]"
    terms = [f"matchesAuthority {readings} ⟨2, 2, {day_term(stage['day'])}⟩ = false",
             f"matchesAuthority {readings} ⟨3, 2, {second_section}⟩ = true",
             f"matchesAuthority {readings} ⟨2, 1, {first_section}⟩ = true"]
    for part, day in (("sectionTen", passed), ("paragraphTen", day1), ("sectionNineOneForTen", day1),
                      ("sectionNineOneRest", day2), ("otherRemainder", day2)):
        terms.append(f"clergyDay {day_term(passed)} {day_term(day1)} {day_term(day2)} .{part} = {day_term(day)}")
    output = work / "ChurchAppointments.lean"
    output.write_text("import UKLaw.Legislation.ChurchAppointments2013\nopen UKLaw.Legislation.ChurchAppointments2013\n"
                      "theorem checkedChurchDays :\n    " + " ∧\n    ".join(terms) + " := by\n  decide +kernel\n")
    subprocess.run(["lake", "build", "UKLaw.Legislation.ChurchAppointments2013"], check=True)
    subprocess.run(["lake", "env", "lean", str(output)], check=True)
    return ({"as_made": instruments, "diocese_annotation": note, "diocese_feed_entry": row,
             "clergy_section_9": section9, "later_changes_verified": False},
            {"file": output.name, "sha256": digest(output), "checks": len(terms)})
