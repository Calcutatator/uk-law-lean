"""Check the first Welsh Remuneration Board notice against both original texts."""

import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from . import originals_2010 as inventory
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require

ACT = "mwa/2010/4"
URL = "https://senedd.wales/media/xkxcrlny/gen-ld8227-e-english.pdf"
PDF = inventory.WORK / "2010/board" / URL.split("/")[-1]
SHA256 = "7547db2241390931ca41a63982ad666c349b244841ea3958cc5682a3174d9282"
MODEL = Path("UKLaw/Legislation/RemunerationBoard2010.lean")
# Check both languages at every selected limb before instantiating the rules.
PASSAGES = {
    "6/2": ("on two occasions", "ddwy waith"),
    "7/d": ("not less than two thirds of the total", "yn llai na dwy ran o dair o gyfanswm"),
    "13/3": ("may not make more than", "ni chaiff y Bwrdd wneud mwy nag"),
    "13/3/a": ("one determination", "un penderfyniad"),
    "13/3/b": ("one determination", "un penderfyniad"),
    "13/4": ("exceptional circumstances", "amgylchiadau eithriadol"),
    "13/5": ("state in writing its reasons", "ddatgan mewn ysgrifen ei resymau"),
    "13/6": ("at the same time", "yr un pryd"),
    "13/7": ("from the beginning of that term", "o ddechrau'r tymor hwnnw"),
    "13/8": ("from the beginning of that term", "o ddechrau'r tymor hwnnw"),
    "13/9": ("so far as is reasonably practicable", "cyn belled ag y bo'n rhesymol ymarferol"),
    "13/9/a": ("continue to make payments", "barhau i wneud taliadau"),
    "13/9/b": ("recover any over-payment", "adennill unrhyw ordaliadau"),
    "20/2": ("and this section come into force on the day after", "a'r adran hon i rym drannoeth"),
    "20/3": ("on the day after that on which notice", "drannoeth y diwrnod y gosodir hysbysiad"),
    "20/4": ("a Chair and four other members", "Cadeirydd a phedwar aelod arall"),
    "20/4/a": ("appointments in question have been made", "penodiadau o dan sylw wedi'u gwneud"),
    "20/4/b": ("names of the persons appointed", "enwau'r personau a benodwyd"),
    "20/4/c": ("the day after that on which the notice is laid", "drannoeth y diwrnod y gosodir yr hysbysiad"),
}


def read_notice(text):
    flat = " ".join(text.split())
    require("In accordance with section 20(4) of that Measure I hereby give notice" in flat
            and "National Assembly for Wales Commission has now appointed the members" in flat
            and "By reason of the laying of this notice all provisions" in flat
            and "other than those already in force" in flat, "Different laying notice")
    names = re.findall(r"^\s*o\s+(.+?)\s*$", text, re.MULTILINE)
    require(len(names) == len(set(names)) == 5 and names[0].endswith("– Chairman")
            and all("Chairman" not in name for name in names[1:]), "Check five appointments")
    day = re.search(r"Claire Clancy Chief Executive and Clerk of the Assembly (\d+) September 2010$", flat)
    start = re.search(r"come into force on the (\d+) September 2010 \(the day after that on which this notice was laid\)", flat)
    require(day and start, "Missing Clerk or notice dates")
    laid = date(2010, 9, int(day[1]))
    following = laid + timedelta(days=1)
    require(following == date(2010, 9, int(start[1])), "Contradictory dates in notice")
    return {"laid": laid.isoformat(), "commencement": following.isoformat(), "appointments": names}


def verify(sources, row, capture):
    require(digest(PDF) == SHA256, "Check the archived GEN-LD8227 PDF")
    page = subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "1", str(PDF), "-"]).decode()
    notice = read_notice(page)
    docs = [pinned(sources, capture[k]) for k in ("original", "original_cy")]
    for i, doc in enumerate(docs):
        words = authority_passages(doc, ACT)[0]
        for suffix, fragments in PASSAGES.items():
            require(fragments[i] in words["section/" + suffix], f"Review {suffix} in {doc.url}")
        explicit = list(map(int, re.findall(r"\d+", words["section/20/2"])))
        require(explicit == [1, 4, 5, 6, 7, 8, 9, 12, 17, 18], "Check initial section list")
        require({int(p.split('/')[1]) for p in words if p.startswith("section/")} == set(range(1, 21)),
                "Review section range")
    day = row["day"]
    require(all(row["welsh"]["editions"][k]["preamble_dates"]["approved_in_council"] == day
                for k in ("original", "original_cy")) and day == "2010-07-21" and notice["laid"] > day,
            "Unverified Measure approval")
    early = explicit + [20]
    return {**notice, "approval": day, "initial": (date.fromisoformat(day) + timedelta(days=1)).isoformat(),
            "initial_sections": early, "remaining_sections": sorted(set(range(1, 21)) - set(early)),
            "url": URL, "sha256": SHA256, "page": 1, "bilingual_limbs": list(PASSAGES),
            "edition": "enacted", "scope": "Section starts, s6(2), s7(d) and selected duties in s13(3)-(9)"}


def proof(evidence):
    approval = day_term(evidence["approval"])
    checks = []
    for key, field in (("initial", "initial_sections"), ("commencement", "remaining_sections")):
        for i in evidence[field]:
            day = day_term(evidence[key])
            checks.append(f"start approved (some record) {i} = some {day}")
            missing = "none" if key == "commencement" else f"some {day}"
            checks.append(f"start approved none {i} = {missing}")
    checks.extend(("start approved (some { record with chairAndFourOthersNamed := .unverified }) 13 = none",
                   "start approved (some record) 21 = none"))
    return f"""import UKLaw.Legislation.RemunerationBoard2010
open UKLaw.Legislation.RemunerationBoard2010
private def approved : Std.Time.PlainDate := {approval}
private def record : Notice :=
  ⟨{day_term(evidence["laid"])}, .established, .established, .established, .established⟩
set_option maxHeartbeats 0
theorem noticeAndApproval :\n  """ + " ∧\n  ".join(checks) + " := by decide +kernel\n"
