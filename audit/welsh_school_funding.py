"""Reconcile the early 2010 amendments, replacement dates and bilingual funding rules."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .secondary_effects import BASE, json_gzip
from .sources import CACHE, META, OfficialSources

EARLIER = "wsi/2010/824"
FIRST = "wsi/2026/66"
SECOND = "wsi/2026/111"
DAY = str(AS_OF)
WORK = CACHE / "secondary-cohort-effects/welsh-school-2026"
PARENT = BASE / "2026-effects"
MODEL = Path("UKLaw/Legislation/WelshSchoolFunding.lean")
MODULE = "UKLaw.Legislation.WelshSchoolFunding"


def one(words, key):
    line, = words[key]
    return line


def amended_text(before, after, snapshot):
    changed = {k for k in before.keys() | after.keys() if before.get(k) != after.get(k)}
    require(changed == {"regulation/3/1", "regulation/13/2/a", "regulation/19/2/a", "schedule/1/paragraph/20/w"}
            and after == snapshot, "Reassess the changes to the 2010 regulations")
    for key in ("regulation/13/2/a", "regulation/19/2/a"):
        require(one(before, key).replace("section 36 of the 2000 Act", "section 101 of the 2022 Act")
                == one(after, key), "Grant reference differs")
    key = "schedule/1/paragraph/20/w"
    require(one(before, key).replace("at the request of", "at the request of the Commission,")
            == one(after, key), "Schedule insertion differs")
    new = sorted(set(after["regulation/3/1"]) - set(before["regulation/3/1"]))
    require(len(new) == 2 and any("Commission for Tertiary Education and Research" in x for x in new)
            and any("2022 Act" in x for x in new) and set(before["regulation/3/1"]) <= set(after["regulation/3/1"]),
            "Recheck the definitions")
    return {"definitions_added": new, "changed": sorted(changed)}


def table(english, welsh):
    words = english["schedule/1/paragraph/1"][1:]
    cymraeg = welsh["schedule/1/paragraph/1"][1:]
    require(len(words) == len(cymraeg) == 24, "Check the eight revocations again")
    result = []
    for i in range(0, len(words), 3):
        title, ref, extent = words[i:i + 3]
        other_title, other_ref, other_extent = cymraeg[i:i + 3]
        number, = re.findall(r"\d{4}/\d+", ref)
        require(re.findall(r"\d{4}/\d+", other_ref) == [number]
                and (extent == "Fully") == (other_extent == "Yn llwyr"), "The versions disagree on number or scope")
        result.append({"title": title, "number": number, "extent": extent,
                       "welsh_title": other_title, "welsh_extent": other_extent})
    require([r["number"] for r in result if r["extent"] == "Fully"]
            == ["2002/122", "2003/873", "2010/824", "2026/66"], "Full revocations changed")
    return result


def print_pages(sources, doc, file, numbers):
    urls = [e.get("URI", "").replace("http:", "https:") for tag in ("Alternative", "CorrectionSlip")
            for e in doc.root.iter(META + tag) if e.get("URI", "").endswith("/" + file)]
    url, = urls
    require(url.startswith("https://www.legislation.gov.uk/"), "Unrecognised official print")
    path = WORK / file
    if not sources.offline:
        path.parent.mkdir(parents=True, exist_ok=True)
        download_pdf(url, path, sources)
    pages = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True).split("\f")
    selected = [plain(pages[n - 1].replace("\u200b", "")) for n in numbers]
    return {"url": url, "sha256": digest(path), "pages": numbers}, selected


def evidence(sources):
    def get(item, edition=DAY):
        return source_words(sources.document(item, edition), "/".join(item.split("/")[:3]))

    old, new = (sources.document(k, "made") for k in (FIRST, SECOND))
    a, b = source_words(old, FIRST), source_words(new, SECOND)
    cy1, cy2 = get(FIRST, "made/welsh"), get(SECOND, "made/welsh")
    require(a == get(FIRST), "No. 66 differs at the cutoff")
    edits = amended_text(get(EARLIER, "2026-03-31"), get(EARLIER, "2026-04-01"), get(EARLIER))
    old_print, (opening,) = print_pages(sources, old, "wsi_20260066_mi.pdf", [63])
    new_print, (welsh_ref, welsh_word, new_opening, english_ref) = print_pages(
        sources, new, "wsi_20260111_mi.pdf", [10, 47, 65, 69])
    correction, (slip,) = print_pages(sources, new, "wsics_20260111_mi_001.pdf", [2])
    metadata, = new.root.iter(META + "CorrectionSlip")
    correction["metadata_date"] = metadata.get("Date")
    require("2026-12-01" <= correction["metadata_date"] <= DAY and "December 2026" in slip,
            "Correction timing requires review")
    for language in (a, b):
        require(one(language, "regulation/1/3") ==
                "These Regulations apply in relation to financial years beginning on or after 1 April 2027."
                and one(language, "regulation/1/4") == "These Regulations apply in relation to Wales.",
                "Year or territorial application changed")
    require(one(a, "regulation/1/2") in opening and one(b, "regulation/1/2") in new_opening and
            "except for regulation 2(2)" in opening and "School Funding (Wales) Regulations 2010" in one(a, "regulation/2/2")
            and one(a, "regulation/2/1") == one(b, "regulation/2")
            and "to the extent set out in that Schedule" in one(b, "regulation/2"), "The opening changed")
    require(one(cy1, "regulation/1/2") == "Daw’r Rheoliadau hyn i rym ar 1 Chwefror 2027 ac eithrio rheoliad 2(2) a ddaw i rym ar 1 Ebrill 2026."
            and one(cy2, "regulation/1/2") == "Daw’r Rheoliadau hyn i rym ar 31 Ionawr 2027."
            and one(cy1, "regulation/1/3") == one(cy2, "regulation/1/3") ==
            "Mae’r Rheoliadau hyn yn gymwys mewn perthynas â blynyddoedd ariannol sy’n dechrau ar neu ar ôl 1 Ebrill 2027."
            and one(cy1, "regulation/1/4") == one(cy2, "regulation/1/4") == "Mae’r Rheoliadau hyn yn gymwys o ran Cymru."
            and one(cy1, "regulation/2/1") == one(cy2, "regulation/2"), "Check Welsh opening")
    schedule = table(b, cy2)
    require(one(a, "regulation/1/1").casefold() == "the title of these regulations is " + schedule[-1]["title"].casefold() + "."
            and one(cy1, "regulation/1/1") == "Enw’r Rheoliadau hyn yw " + schedule[-1]["welsh_title"] + ".",
            "Wrong target in last revocation row")
    ordinary, exception = one(a, "regulation/1/2").split(" except for regulation 2(2) which comes into force on ")
    planned, = printed_date(ordinary)
    early, = printed_date(exception)
    replacement, = printed_date(one(b, "regulation/1/2"))
    first_year, = printed_date(one(b, "regulation/1/3"))
    dates = {"planned": planned, "early": early, "replacement": replacement, "firstYear": first_year}

    share, = [v for v in b["regulation/3/1"] if v.startswith("“school’s budget share”")]
    budget, = [v for v in b["regulation/3/1"] if v.startswith("“schools budget”")]
    cy_share, = [v for v in cy2["regulation/3/1"] if "“school’s budget share”" in v]
    cy_word = one(cy2, "schedule/4/paragraph/24")
    compact = "".join(slip.split())
    require("section 47(1)" in share and "section 45A(2)" in budget and budget in english_ref
            and share.replace("47(1)", "45A(2)") in english_ref and cy_share in welsh_ref and "47(1)" in cy_share
            and "corff llywodraeth wedi" in welsh_word and cy_word.replace("corff llywodraethu wedi", "corff llywodraeth wedi") in welsh_word
            and "corff llywodraethu wedi" in cy_word and "“corffllywodraeth”shouldread“corffllywodraethu”" in compact
            and "“section45A(2)”shouldread“section47(1)”" in compact, "Recheck the two print corrections")
    sections = {s: get("ukpga/1998/31/section/" + s) for s in ("47", "45A")}
    year = get("ukpga/1996/56/section/579")
    wales = get("anaw/2019/4")
    require("maintained school’s budget share" in one(sections["47"], "section/47/1")
            and "local authority’s “schools budget”" in " ".join(sections["45A"]["section/45A/2"])
            and "“financial year” means a period of twelve months ending with 31st March;" in year["section/579/1"]
            and "“funding period” (“cyfnod cyllido”) means a financial year;" in b["regulation/3/1"]
            and "have effect as part of that enactment" in one(wales, "section/32/2")
            and "affect the previous operation" in one(wales, "section/34/2/b"), "Check statutory definitions")
    keys = ["5/1", "5/1/a", "5/1/b", "9/1", "9/1/a", "9/1/b", "9/2/a", "9/2/b", "9/3",
            "37/1", "37/1/a", "37/1/b", "37/2", "38"]
    deadlines = {k: [one(w, "regulation/" + k) for w in (b, cy2)] for k in keys}
    require("on or before 14 February" in deadlines["5/1"][0] and "ar neu cyn 14 Chwefror" in deadlines["5/1"][1]
            and "on or before 31 March" in deadlines["9/1"][0] and "ar neu cyn 31 Mawrth" in deadlines["9/1"][1]
            and "following two funding periods" in deadlines["9/2/b"][0] and "not binding" in deadlines["9/3"][0]
            and "Welsh Ministers by email, and" in deadlines["37/1/a"][0] and "drwy e-bost" in deadlines["37/1/a"][1]
            and "available free of charge" in deadlines["37/1/b"][0] and "accessible to the public" in deadlines["37/1/b"][0]
            and "software" in deadlines["37/2"][0] and "before 31 July following" in deadlines["38"][0]
            and "cyn 31 Gorffennaf" in deadlines["38"][1], "Funding deadline changed")
    entries = [r for r in json_gzip(PARENT / "incoming-effects.jsonl.gz") if r["affected_act"] in {FIRST, SECOND}]
    counts = Counter((r["affected_act"], r["affecting_act"], r["type"], tuple(s["day"] for s in r["stages"])) for r in entries)
    require(counts == {(FIRST, FIRST, "coming into force", (planned,)): 200,
                       (FIRST, FIRST, "coming into force", (early,)): 1, (FIRST, SECOND, "revoked", (replacement,)): 1},
            "The Welsh feed dates or issuers changed")
    require([r["affected_label"] for r in entries if r["stages"][0]["day"] == early] == ["reg. 2(2)"]
            and any(r["stages"][0]["attributes"].get("OtherQualification") == "reg. 1(3)" for r in entries
                    if r["type"] == "revoked"), "Early provision or application qualification changed")
    records = {r["act"]: r for r in json_gzip(PARENT / "instruments.jsonl.gz") if r["act"] in {FIRST, SECOND}}
    require(all(records[i]["complete_published_effects_feed"] for i in (FIRST, SECOND))
            and records[SECOND]["incoming_count"] == 0, "Incomplete incoming effects search")
    return {"as_of": DAY, "dates": dates, "changes_in_2010_text": edits, "revocations": schedule,
            "prints": [old_print, new_print, correction], "definitions": [budget, share, cy_share, cy_word],
            "clauses": deadlines, "originals": sources.used, "incoming_effects": len(entries),
            "inputs": {p.as_posix(): digest(p) for p in (
                PARENT / "incoming-effects.jsonl.gz", PARENT / "instruments.jsonl.gz",
                MODEL, Path("audit/welsh_school_funding.py"), Path("UKLaw/Interpretation/Wales.lean"),
                Path("UKLaw/Interpretation/EventCommencement.lean"))}}


def proof_text(result):
    tests = [f"{k} = {day_term(v)}" for k, v in result["dates"].items()]
    tests.extend([
        f"startHistory .oldRegulationTwoTwo {day_term(DAY)} = .commencedByDay",
        f"startHistory .oldRemainder {day_term(DAY)} = .scheduled",
        f"startHistory .newRegulations {day_term(DAY)} = .scheduled",
        "financialYearCondition .oldRegulationTwoTwo .established early = .unverified",
        "financialYearCondition .newRegulations .established early = .ruledOut",
        "deadlines firstYear .unverified = none",
        "deadlines firstYear .ruledOut = none",
        "deadlines early .established = none",
        "deadlines (firstYear.addDays 1) .established = none",
    ])
    for year in (2027, 2028):
        first = day_term(f"{year}-04-01")
        budget = day_term(f"{year}-02-14")
        shares = day_term(f"{year}-03-31")
        last = day_term(f"{year + 1}-07-30")
        limit = day_term(f"{year + 1}-07-31")
        d = f"(⟨{budget}, {shares}, {limit}⟩ : Deadlines)"
        tests.extend([
            f"deadlines {first} .established = some {d}",
            f"initialBudget {d} (some {budget}) (some {budget}) (some {budget}) = .established",
            f"initialBudget {d} (some {budget}) (some {budget}) none = .unverified",
            f"initialBudget {d} (some {budget}) (some {budget}) (some {day_term(f'{year}-02-15')}) = .ruledOut",
            f"initialShares {d} (some {shares}) (some {shares}) .established .established .established = .established",
            f"initialShares {d} (some {shares}) (some {first}) .established .established .established = .ruledOut",
            f"initialShares {d} (some {shares}) (some {shares}) .established .established .ruledOut = .ruledOut",
            f"outturn {d} (some {last}) (some {last}) .established .established = .established",
            f"outturn {d} (some {last}) (some {limit}) .established .established = .ruledOut",
            f"outturn {d} (some {limit}) (some {last}) .established .established = .ruledOut",
            f"outturn {d} (some {last}) none .established .established = .unverified",
        ])
    code = [f"import {MODULE}", "", "open UKLaw UKLaw.Legislation.WelshSchoolFunding", ""]
    code.extend(f"example : {t} := by decide +kernel" for t in tests)
    return "\n".join(code) + "\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--output", type=Path, default=PARENT / "school-funding")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    facts = evidence(OfficialSources(CACHE / "official", offline=not args.download))
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        code, count = proof_text(facts)
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        facts.update(checks=count, proof_sha256=digest(proof))
        require(args.expect is None or facts == json.loads(args.expect.read_bytes()), "School funding review changed")
        manifest_write(draft / "sources.json", facts)
        for file in draft.iterdir():
            file.replace(args.output / file.name)
    print(f"Checked {count} date and application examples and {len(facts['originals'])} XML sources.")


if __name__ == "__main__":
    main()
