"""Check the spelling of the appointing actor in Reservoirs (Scotland) Act 2011 s.116(1)."""

import argparse
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from . import scotland_orders_2011 as orders
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_commencement import Rule, expected_day, read_assent
from .provision_assessment import pinned
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ACT, ILR = "asp/2011/9", "asp/2010/10"
CLAUSE = "section/116/1"
OUTPUT = orders.OUTPUT / "reservoirs-print"
PRINT = CACHE / "primary-cohorts/2011/scotland-orders/asp_20110009_en.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
PRINT_SHA = "7b3f383550b8e5f132eaf798883f4e93ebabbc168b0cd02598008ced9b5d2844"
SLIP_PAGE = f"{TNA}/{ACT}/resources"
SCHEDULE = "key-c4e677cd4f6e8c243521586d446a0ece"
PINS = {
    f"{TNA}/{ACT}/enacted/data.xml": "83b48e528c50f667a8256e89e05213cd75fafc5dfac06626a20f4e0fbc0cea1a",
    f"{TNA}/{ACT}/2026-12-11/data.xml": "bcc00ac310824c382b8f02116f1925d10485efc85fd7072a79fc8531ab730967",
    f"{TNA}/{ILR}/enacted/data.xml": "eabab7ec9050c0653748fae684076fb993f50387e157cc22909246dab0cc7f3c",
    SLIP_PAGE: "1b538c575025c9700d98cb3a89f74cef73b71d958734a0f2479ecd8c88e31d2f",
}


def print_page(page, clause):
    line = " ".join(page.split())
    match = re.search(r"116 Commencement and short title \(1\) (.*?) \(2\) This Act may be cited as", line)
    require(line.startswith("62 Reservoirs (Scotland) Act 2011 (asp 9)") and match and match[1] == clause
            and "Scottish Minsters by order appoint." in clause, "Check the print and s.116(1)")
    return match[1]


def default(original, dated, law):
    originals = authority_passages(original, ACT)[0]
    current = authority_passages(dated, ACT)[0]
    words = authority_passages(law, ILR)[0]
    assent = read_assent(original)
    require(read_assent(law)["day"] == "2010-06-03" and assent["day"] == "2011-04-12"
            and assent["printed_dates"] == (assent["day"],)
            and "on or after" in words["section/1/1/a"]
            and "provides otherwise" in words["section/1/2/a"] and "otherwise requires" in words["section/1/2/b"]
            and "include references to a provision" in words["section/1/6"]
            and "where no provision is made" in words["section/2/1"]
            and all("at the beginning of the day after the day" in words[k] for k in ("section/2/2", "section/58/2"))
            and "Parts 2, 4 and 5, and, in Part 6, section 55(3)" in words["section/58/3"],
            "Review the statutory default and its scope")
    require(originals[CLAUSE] == current[CLAUSE] and "except this section" in current[CLAUSE]
            and "Scottish Ministers" in current["section/114/1"]
            and "section 116(1) (commencement orders)" in current["section/114/2/a"]
            and "Scottish Ministers" in current["section/114/2/a"], "Review the actor in sections 114 and 116")
    result = expected_day("scottishParliamentAct", assent["day"], Rule("commencement", "statutoryDefault"))
    require(result == ("dated", "commencement", "2011-04-13"), "Scottish default differs")
    leaf, = dated.root.findall(f".//{LEG}P2[@id='section-116-1']")
    parents = {child: node for node in dated.root.iter() for child in node}
    path = [leaf]
    while path[-1] in parents:
        path.append(parents[path[-1]])
    extent = next(n.get("RestrictExtent") for n in path if "RestrictExtent" in n.attrib)
    require(extent == "S" and [n.get("id") for n in path if n.tag == LEG + "P1"] == ["section-116"]
            and next(n for n in path if "RestrictStartDate" in n.attrib).tag == LEG + "P1group"
            and next(n.get("RestrictStartDate") for n in path if "RestrictStartDate" in n.attrib) == result[2]
            and not any(n.get("RestrictEndDate") or n.get("Status") in ("Dead", "Prospective") for n in path),
            "Review the dated s.116 extent, start or end")
    return {"text": current[CLAUSE], "assent": assent["day"], "default_day": result[2],
            "default_power": ILR + "/section/2/2", "published_extent": extent,
            "dated_section_start": result[2], "qualification": "assumingNoContraryProvisionOrContext"}


def exclusions(page, original, dated, effects):
    content = page.root.find('.//*[@id="content"]')
    links = [n.get("href") for n in content.iter() if n.get("href", "").endswith(".pdf")]
    words = " ".join("".join(content.itertext()).split())
    require(links == [PRINT_URL.removeprefix(TNA), "/asp/2011/9/pdfs/aspen_20110009_en.pdf"]
            and "Correction slips if issued will be listed separately" in words
            and "Associated DocumentsExplanatory Note" in words
            and all(not list(doc.root.iter(META + "CorrectionSlip")) for doc in (original, dated)),
            "Check the correction-slip index")
    outstanding, = dated.root.iter(META + "UnappliedEffect")
    effects_left = [r for r in effects if r["attributes"].get("Applied") != "true"]
    require(len(effects) == 167 and len(effects_left) == 1
            and effects_left[0]["id"] == outstanding.get("EffectId") == SCHEDULE
            and effects_left[0]["affected_label"] == "sch." and effects_left[0]["affecting_act"] == "ssi/2014/348"
            and "already in force at 13.4.2011" in outstanding.get("Notes", "")
            and all("116" not in r["affected_label"] and r["affected_label"].lower().startswith(("s. ", "sch."))
                    and "/section/116" not in (r["affected_path"] or "") for r in effects),
            "Review possible changes affecting s.116")
    return {"checked_effects": len(effects), "unapplied_effects": [SCHEDULE],
            "unapplied_effect_target": "schedule", "effects_identified_for_s116": 0, "listed_correction_slips": 0}


def verify(sources):
    docs = [pinned(sources, {"url": url, "sha256": sha}) for url, sha in PINS.items()]
    original, dated, law, page = docs
    details = default(original, dated, law)
    metadata, = [v for v in original.root.iter(META + "Alternative")
                 if v.get("URI", "").replace("http:", "https:") == PRINT_URL and not v.get("Title")]
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA and metadata.get("Date") == "2011-04-14", "Check original print")
    pdf = subprocess.check_output(["pdftotext", "-layout", "-f", "66", "-l", "66", str(PRINT), "-"], text=True)
    print_page(pdf, details["text"])
    refs = orders.review()
    effects = changes(sources, refs["acts"][ACT], ACT)
    findings = exclusions(page, original, dated, effects)
    items = sorted(k for k, v in refs["orders"].items() if v["owner"] == ACT)
    require(len(items) == 5, "Check Reservoirs appointment sources")
    for item in items:
        power, owners = enabling_sources(pinned(sources, refs["orders"][item]["original"]))
        require(owners == [ACT] and "The Scottish Ministers make" in power and "116(1)" in power,
                f"Check maker and power in {item}")
    return {"clause": ACT + "/" + CLAUSE, "classification": "corroboratedSpellingInPrintAndBothXmlEditions",
            "review_day": "2026-12-11", **details, **findings, "orders": items,
            "print": {"url": PRINT_URL, "sha256": PRINT_SHA, "pdf_page": 66, "printed_page": 62,
                      "metadata_bytes": int(metadata.get("Size")), "downloaded_bytes": PRINT.stat().st_size},
            "source_hashes": dict(sorted(sources.used.items())), "dependencies": {
                str(p): digest(p) for p in (orders.REVIEW, Path("audit/reservoirs_print_2011.py"),
                                            Path("audit/primary_commencement.py"), Path("audit/remote_gambling_2014.py"))}}


def report(record):
    return f"""# Reservoirs (Scotland) Act 2011, section 116(1)

**A spelling error appears in the original print and both captured electronic texts.** The
[printed Act, p. 62, PDF p. 66]({PRINT_URL}#page=66),
[enacted section](https://www.legislation.gov.uk/asp/2011/9/section/116/enacted) and
[11 December 2026 text](https://www.legislation.gov.uk/asp/2011/9/section/116/2026-12-11)
all read “Scottish Minsters”. [Section 114(1) and (2)(a)](https://www.legislation.gov.uk/asp/2011/9/section/114)
uses “Scottish Ministers” in relation to this power. All five captured appointment orders
cite section 116(1) and identify the Scottish Ministers. This comparison draws no conclusion
about the legal validity of the orders.

The appointment rule excludes section 116 itself. Royal Assent was 12 April 2011.
[Section 1(6)](https://www.legislation.gov.uk/asp/2010/10/section/1/enacted) of the Interpretation
and Legislative Reform (Scotland) Act 2010 extends references to an Act to its provisions. Under
[section 2](https://www.legislation.gov.uk/asp/2010/10/section/2/enacted), subject to section 1(2)
and assuming no contrary provision or context, section 116 started at the beginning of 13 April 2011.
The captured edition independently marks that start for section 116, gives Scotland as the extent
and supplies no end date on the path to subsection (1).

The [official resources page]({SLIP_PAGE}) lists the original print and explanatory note.
No correction slip was listed. The [changes feed](https://www.legislation.gov.uk/changes/affected/asp/2011/9)
contained {record['checked_effects']} effects, with none identified against section 116. Its single
unapplied item concerns the Schedule. An editor explains that the Schedule was already in force under
section 115 before [SSI 2014/348](https://www.legislation.gov.uk/ssi/2014/348/made). The scope reader
therefore withholds a whole commencement finding for that table entry.

The [receipt](sources.json) records the PDF hash, XML, resources page and changes captures.
The metadata reports {record['print']['metadata_bytes']:,} bytes for the PDF. The linked file served
{record['print']['downloaded_bytes']:,} bytes. The exact clause and page heading were checked in that
file and the rendered page inspected. The [wording register](../../../wording-register/REPORT.md) counts the spelling once.

Run `python -m audit.reservoirs_print_2011 --expect` with the captured cache and Poppler to
recheck the evidence and compare both outputs byte for byte.
"""


def run(output=OUTPUT, expect=False, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        for name in ("sources.json", "README.md"):
            raw = (work / name).read_bytes()
            if expect:
                require((OUTPUT / name).read_bytes() == raw, f"Reservoirs review changed at {name}")
            if not expect or output != OUTPUT:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(raw)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["classification"])
