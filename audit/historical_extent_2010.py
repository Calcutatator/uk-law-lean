"""Recover 2010 territorial evidence without overwriting dated or unpaired publication evidence."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_extent as prior
from . import editions_2010 as editions
from . import historical_extent_2011 as history
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_cohort_sources import WORK, document, manifest_write
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication, within
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources, xml_url

OUTPUT = editions.ROOT / "historical-extent"
DATES = editions.OUTPUT / "dated-sources.json"
ORIGINALS = editions.ROOT / "originals/coverage.json"
INTAKE = WORK / "2010/historical-extent/history.json"
FILES = (Path("audit/historical_extent_2010.py"), Path("audit/historical_extent_2011.py"),
         Path("audit/annual_extent.py"), prior.MODEL, Path("audit/provision_versions.py"),
         Path("audit/primary_cohort_events.py"), Path("audit/primary_cohort.py"), Path("audit/commencement_catalogue.py"),
         Path("audit/provision_assessment.py"), Path("UKLaw/Interpretation/ProvisionVersions.lean"),
         Path("audit/editions_2010.py"), Path("audit/sources.py"), ORIGINALS, DATES)

ALL = prior.ALL
EW, GB, S, NI = ALL[:2], ALL[:3], ALL[2:3], ALL[3:]
UK_TEXT = "England and Wales, Scotland and Northern Ireland"
DIRECT = {
    2: ("section/3/3", f"This Act extends to {UK_TEXT}.", ALL),
    18: ("section/2/1", "This Act extends to England and Wales only.", EW),
    20: ("section/14/3", "This Act extends to England and Wales.", EW),
    24: ("section/46/1", f"This Act extends to {UK_TEXT}.", ALL),
    28: ("section/25", f"This Act extends to {UK_TEXT}.", ALL),
}
NO_EDITION_NEEDED = {f"ukpga/2010/{n}" for n in (2, 18, 20, 28, 29, 38)}
INITIAL = {
    "asp": {17: "2012-12-31", 11: "2011-04-01", 13: "2011-12-31", 6: "2011-04-01", 5: "2012-12-31",
            15: "2010-10-30", 3: "2011-12-31", 2: "2010-04-05", 4: "2010-03-10", 18: "2011-10-01", 8: "2011-01-31"},
    "mwa": {2: "2011-03-18", 1: "2011-12-31", 5: "2012-01-01", 4: "2010-09-24", 7: "2012-12-31", 8: "2011-03-04"},
    "nia": {13: "2011-06-20", 6: "2010-03-12", 2: "2012-07-01", 11: "2010-06-28", 8: "2010-03-26"},
    "ukcm": {1: "2010-09-01"},
    "ukpga": {4: "2010-04-01", 8: "2010-04-01", 15: "2010-10-01", 9: "2010-05-25", 26: "2011-12-31",
              17: "2011-12-31", 33: "2011-01-01", 32: "2011-01-01", 24: "2010-06-08", 31: "2010-07-27",
              3: "2010-02-10", 13: "2010-04-08", 7: "2014-08-01", 25: "2011-12-31", 10: "2016-08-01"},
}
RETRY = {"ukpga/2010/13": ["2011-07-19"], "asp/2010/13": ["2012-06-25"], "asp/2010/17": ["2013-04-01"],
         "nia/2010/2": ["2012-06-22"], "asp/2010/5": ["2010-07-01"], "asp/2010/8": ["2011-08-15"]}


def read(path):
    return json.loads(path.read_bytes())


def plan():
    return {f"{series}/2010/{n}": [day, *RETRY.get(f"{series}/2010/{n}", [])]
            for series, values in INITIAL.items() for n, day in values.items()}


def capture(source=INTAKE):
    """Populate only the approved selectors. One first date and at most one alternate."""
    source.parent.mkdir(parents=True, exist_ok=True)
    data = read(source) if source.is_file() else {}
    sources = OfficialSources(CACHE / "official", offline=False, timeout=50)
    for owner, days in plan().items():
        require(len(days) <= 2, "Too many historical dates")
        entries = data.setdefault(owner, {})
        for day in days:
            if day not in entries:
                entries[day] = document(sources, owner, day)
                manifest_write(source, data)
    return data


def part_members(doc, part):
    node, = [e for e in doc.root.iter(LEG + "Part") if e.get("id") == f"part-{part}"]
    return {int(e.get("id")[8:]) for e in node.iter(LEG + "P1") if re.fullmatch(r"section-\d+", e.get("id", ""))}


def specific(owner, path, words, doc):
    """An extent rule applies to these original addresses only, within the four UK territories."""
    if not owner.startswith("ukpga/2010/"):
        return None, None
    n = int(owner.split("/")[-1])
    section = int(m[1]) if (m := re.match(r"section/(\d+)(?:/|$)", path)) else None
    if n in DIRECT:
        key, expected, areas = DIRECT[n]
        require(words[key] == expected, "Review direct extent " + owner)
        return key, areas
    if n in (4, 8):
        key, exception, schedules = (("section/1183", "Schedule 1 or 3", (1, 3)) if n == 4 else
                                    ("section/380", "Schedule 7, 8 or 10", (7, 8, 10)))
        require(words[key + "/1"] == f"This Act extends to {UK_TEXT} (but see subsection (2))."
                and words[key + "/2"] == f"An amendment, repeal or revocation contained in {exception} "
                "has the same extent as the provision amended, repealed or revoked.", "Check inherited extent")
        if not any(within(f"schedule/{i}", path) for i in schedules):
            return key + "/1", ALL
    if n == 7 and section in (1, 4):
        require("Sections 5 and 6 extend to Northern Ireland" in words["section/8/4"]
                and "Channel Islands" in words["section/8/5"]
                and words["section/8/6"] == "Subject to subsections (4) and (5), the provisions of this Act "
                "extend to Great Britain only.", "Review sections 1 and 4")
        return "section/8/6", GB
    if n == 9:
        key = "section/30/"
        require(words[key + "1"] == f"Except as provided by subsections (2) to (4), the provisions of this Act extend to {UK_TEXT}."
                and words[key + "2"] == "Section 11 extends to Scotland only."
                and words[key + "3"] == "Section 12 extends to Northern Ireland only."
                and words[key + "4"] == "Part 2 and section 26 extend to England and Wales only."
                and part_members(doc, 2) == set(range(19, 26)), "Review Child Poverty Act Part 2 and exceptions")
        if section == 11:
            return key + "2", S
        if section == 12:
            return key + "3", NI
        if section in range(19, 27):
            return key + "4", EW
        return key + "1", ALL
    if n == 10:
        key = "section/21/"
        require(words[key + "3"] == f"This Act extends to {UK_TEXT}, subject as follows."
                and words[key + "4"] == "Section 2 and paragraphs 3 and 4 of Schedule 1 do not extend to Scotland."
                and words[key + "5"] == "Section 3 extends to Scotland only."
                and "same extent as the provision" in words[key + "6"], "Review third-party rights extent")
        if any(within(f"schedule/1/paragraph/{k}", path) for k in (3, 4)):
            return key + "4", EW + NI
        if section in (6, 19):
            return key + "3", ALL
    if n == 15:
        key = "section/217/"
        require(words[key + "1"] == "This Act forms part of the law of England and Wales."
                and words[key + "2"] == "This Act, apart from section 190 (improvements to let dwelling houses) "
                "and Part 15 (family property), forms part of the law of Scotland."
                and part_members(doc, 15) == set(range(198, 202))
                and words[key + "3"] == "Each of the following also forms part of the law of Northern Ireland—"
                and [words[key + "3/" + k] for k in "abc"] == [
                    "section 82 (offshore work);",
                    "section 105(3) and (4) (expiry of Sex Discrimination (Election Candidates) Act 2002);",
                    "section 199 (abolition of presumption of advancement)."]
                and {p for p in words if p.startswith(key + "3/")} == {key + "3/" + k for k in "abc"},
                "Check Equality Act exceptions")
        if section not in (82, 105, 190, 198, 199, 200, 201):
            return "section/217/1+2", GB
    if n == 17:
        for sections, sub, areas in [((14,), 4, EW), ((16,), 6, S), ((17, 18), 7, ALL),
                                     (range(20, 24), 9, ALL), (range(24, 42), 10, EW), ((55,), 15, EW), ((56,), 16, ALL)]:
            if section in sections:
                key = "section/58/" + str(sub)
                target = {4: "Section 14", 6: "Section 16", 7: "Sections 17 and 18", 9: "Sections 20 to 23",
                          10: "Sections 24 to 41", 15: "Section 55", 16: "Section 56"}[sub]
                end = {EW: "England and Wales only.", S: "Scotland only.", ALL: UK_TEXT + "."}[areas]
                require(words[key].startswith(target + " (") and words[key].endswith(" to " + end),
                        "Check listed sections at " + key)
                return key, areas
    if n == 26 and (section in range(11, 22) or section == 29 or within("schedule/1", path)
                    or within("schedule/2", path)):
        require(words["section/28/1"] == "This Act does not extend to Scotland or (subject to subsection (2)) "
                "to Northern Ireland." and words["section/28/2"] == "An amendment or repeal by this Act of a "
                "provision that extends to Northern Ireland has the same extent as the provision amended or repealed."
                and words["schedule/1/paragraph/1"] == "This Part of this Act is amended as follows.", "Check Part 2 extent")
        return "section/28/1", EW
    if n == 29 and section == 26:
        key = "section/49/5"
        require(words[key] == "This Act extends only to England and Wales, except that—" and
                [words[key + "/" + k] for k in "abcd"] == [
                    "section 46(1) extends to Scotland only,",
                    "the amendments in section 46(2) to (5) have the same extent as the provisions amended,",
                    "paragraph 43 of Schedule 4 extends to England and Wales and Scotland, and",
                    ("section 48 and this section extend to Scotland in their application to a provision mentioned "
                    "in paragraphs (a) to (c).")], "Review flood extent exceptions")
        return key, EW
    if n == 32 and (section == 1 or within("schedule/1", path)):
        require(words["section/18/1"] == "This Act extends to England and Wales only, subject to subsection (2)."
                and "same extent as the provision" in words["section/18/2"], "Review academies extent")
        return "section/18/1", EW
    if n == 38:
        key = "section/53/"
        require(words[key + "1"] == f"Subject as follows, this Act extends to {UK_TEXT}."
                and "also extend to the Channel Islands" in words[key + "2"]
                and "section 28(1)" in words[key + "3"] and "paragraph 5 of Schedule 1" in words[key + "3"]
                and words[key + "3"].endswith("extend to England and Wales only.")
                and "paragraphs 1 to 4 of Schedule 1" in words[key + "4"]
                and words[key + "4"].endswith("extend to Northern Ireland only."), "Review s.53 exceptions")
        if within("section/28/1", path) or within("schedule/1/paragraph/5", path):
            return key + "3", EW
        if any(within(f"schedule/1/paragraph/{p}", path) for p in range(1, 5)):
            return key + "4", NI
        if path not in {"section/28", "schedule/1"}:
            return key + "1", ALL
    return None, None


def history_rows(sources, owner, original, snapshots):
    dates = []
    for day, ref in sorted(snapshots.items()):
        require(original["day"] <= day < str(AS_OF) and ref["url"] == xml_url(owner, day),
                "Check historical date and owner " + owner)
        if "sha256" in ref:
            pinned(sources, ref)
            dates.append(day)
        else:
            require(bool(ref.get("error")), "Missing historical source status")
    return dates, list(prior.history(sources, owner, dates))


def resolve(trials, express):
    observed = prior.recover(False, trials)
    if express:
        require(all(prior.observed(*t) in (None, express) for t in trials), "Conflicting territorial evidence")
    if observed:
        return "displayedEarlier", observed
    if express:
        return "expressClause", express
    return "unresolved", None


def why_unknown(trials):
    if not trials:
        return "noUniqueEarlierAddress"
    if not any(t[2] for t in trials):
        return "unmatchedWordingOrIdentity"
    if not any(prior.observed(*t) for t in trials):
        return "notDisplayedAtMatchedDate"
    return "conflictingEarlierExtents"


def review(sources, owner, original, dated, snapshots, counts, cases):
    doc = pinned(sources, original["original"])
    require(doc.url == xml_url(owner, "enacted"), "Wrong owner of enacted text")
    old = publication(doc, owner, False)
    now = publication(pinned(sources, dated), owner, True)
    words = authority_passages(doc, owner)[0]
    dates, editions_used = history_rows(sources, owner, original, snapshots)
    absent = sorted(old.keys() - now.keys())
    recovered, clauses, unresolved, typographic, reasons = {}, {}, [], [], {}
    for full in absent:
        path = full.removeprefix(owner + "/")
        if len(old[full]) != 1 or old[full][0]["extent"] is not None:
            counts["originalRequiresReview"] += 1
            unresolved.append(full)
            reasons[full] = "originalRequiresReview"
            continue
        trials = tuple(history.observations(full, old[full][0], words, editions_used))
        clause, express = specific(owner, path, words, doc)
        basis, result = resolve(trials, express)
        counts[basis] += 1
        cases[trials, prior.recover(False, trials)] += 1
        if basis == "unresolved":
            reasons[full] = why_unknown(trials)
            unresolved.append(full)
            continue
        recovered[full] = result
        if basis == "expressClause":
            clauses[full] = clause
        elif not any(words[path] == previous.get(path) and prior.observed(*trial) == result
                     for day, _, previous in editions_used for trial in trials if trial[0] == day):
            typographic.append(full)
    require(set(recovered).isdisjoint(unresolved) and set(recovered) | set(unresolved) == set(absent),
            "Incomplete extent decisions")
    if owner in NO_EDITION_NEEDED:
        require(len(clauses) == len(absent), "An express clause no longer covers the selected addresses")
    return {"absent_addresses": len(absent), "clauses": clauses, "editions": dates, "recovered": recovered,
            "unresolved": unresolved, "unresolved_reason": reasons, "typographic_matches": typographic,
            "comparison": "dated"}


def unpaired(sources, owner, original, dated, fallback):
    require(owner.startswith("ukla/2010/") and editions.local_fallback(sources, owner, dated) == fallback,
            "Unpaired local Act has different fallback")
    doc = pinned(sources, original["original"])
    require(doc.url == xml_url(owner, "enacted"), "Wrong unpaired original")
    old = publication(doc, owner, False)
    require(all(len(v) == 1 and v[0]["extent"] is None for v in old.values()), "Review enacted extent evidence")
    w = authority_passages(doc, owner)[0]
    require(not any(re.search(r"\bthis Act (?:extends?|shall extend|forms part of the law)\b", t, re.IGNORECASE)
                    for t in w.values()), "Review possible enacted extent clause")
    return {"absent_addresses": len(old), "clauses": {}, "editions": [], "recovered": {},
            "unresolved": sorted(old), "typographic_matches": [], "comparison": "noComparison",
            "unresolved_reason": {p: "noDatedEdition" for p in sorted(old)}}


def inventory():
    dates, original = read(DATES), read(ORIGINALS)
    require(dates["year"] == original["year"] == 2010 and dates["as_of"] == original["as_of"] == str(AS_OF)
            and dates["dependencies"][str(ORIGINALS)] == digest(ORIGINALS)
            and original["source_sha256"] == digest(ORIGINALS.with_name("sources.json"))
            and dates["by_act"].keys() == original["acts"].keys() == dates["address_counts"].keys()
            and len(dates["by_act"]) == 91, "Review original and dated cohort identity")
    need = {k for k, v in dates["address_counts"].items() if v["only_original"]}
    local = {k for k, v in dates["address_counts"].items() if v["no_comparison"]}
    require(need == plan().keys() | NO_EDITION_NEEDED and not plan().keys() & NO_EDITION_NEEDED
            and local == set(dates["without_dated"]) == {f"ukla/2010/{n}" for n in range(1, 6)}
            and not need & local, "Review original-only and unpaired roster")
    return dates, original["acts"], need, local


def derive(captures):
    sources = OfficialSources(CACHE / "official", offline=True)
    dates, originals, need, local = inventory()
    require(captures.keys() == plan().keys() and all(set(captures[k]) == set(days) and len(days) <= 2
            for k, days in plan().items()), "Historical selector roster differs")
    counts, cases, acts = Counter(), Counter(), {}
    for owner in sorted(need | local):
        ref = dates["by_act"][owner]
        expected = dates["address_counts"][owner]
        if owner in local:
            row = unpaired(sources, owner, originals[owner], ref, dates["unqualified_sources"][owner])
        else:
            require(ref["url"] == xml_url(owner, str(AS_OF)), "Review comparison edition date")
            row = review(sources, owner, originals[owner], ref, captures.get(owner, {}), counts, cases)
        require(row["absent_addresses"] == expected["only_original"] + expected["no_comparison"],
                "Review absent addresses at " + owner)
        acts[owner] = row
    unpaired_count = sum(acts[k]["absent_addresses"] for k in local)
    require(sum(counts.values()) == dates["totals"]["only_original"] == 5576 and
            unpaired_count == dates["totals"]["no_comparison"] == 248, "Review incomplete")
    return {"year": 2010, "as_of": str(AS_OF), "counts": dict(counts), "acts": acts, "proof_cases": len(cases),
            "no_comparison": unpaired_count, "no_comparison_acts": sorted(local),
            "source_hashes": dict(sorted(sources.used.items())), "proof_rows": sum(cases.values()),
            "dependencies": {str(p): digest(p) for p in FILES}}, cases


def theorem(result, cases):
    # The extent of an express clause remains a legal reading outside Lean.
    counts = result["counts"]
    yes = sum(n for (_, answer), n in cases.items() if answer)
    no = sum(n for (_, answer), n in cases.items() if not answer)
    locals_ = " + ".join(str(result["acts"][k]["absent_addresses"]) for k in result["no_comparison_acts"])
    return prior.theorem(cases) + f"""
-- Counts tie the earlier-edition observations to their separate dispositions.
example : ({yes} : Nat) = {counts["displayedEarlier"]} ∧
    ({no} : Nat) = {counts["expressClause"]} + {counts["unresolved"]} ∧
    {yes} + {no} + {counts["originalRequiresReview"]} = 5576 ∧
    {locals_} = {result["no_comparison"]} := by decide +kernel
"""


def verify(work, source=OUTPUT / "sources.json"):
    captures = read(source)
    json_file(work / "sources.json", {a: dict(sorted(captures[a].items())) for a in sorted(captures)})
    result, cases = derive(captures)
    path = work / "Checked.lean"
    path.write_text(theorem(result, cases))
    subprocess.run(["lake", "build", "UKLaw.Interpretation.HistoricalExtent"], check=True)
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
    result.update(proof_sha256=digest(path), capture_sha256=digest(work / "sources.json"))
    json_file(work / "coverage.json", result)
    return result


def run(source, output, expected=None):
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        result = verify(work, source)
        require(not expected or all(f.read_bytes() == (expected / f.name).read_bytes() for f in work.iterdir()),
                "Historical proof or inventory changed")
        for f in work.iterdir():
            f.replace(output / f.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path)
    parser.add_argument("--download", action="store_true", help="Collect missing approved selectors into the local cache")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    if args.download:
        capture()
    selected = args.source or (INTAKE if args.download else OUTPUT / "sources.json")
    print(run(selected, args.output, args.expect)["counts"])
