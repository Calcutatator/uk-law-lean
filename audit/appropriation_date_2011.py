"""Reproduce the original XML and print discrepancy in Appropriation Act 2011 s. 5(5)(b)."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK, manifest_write
from .recovered_appointments import require
from .sources import CACHE, LEG, META, TNA, OfficialSources

ACT, CLAUSE = "ukpga/2011/2", "section/5/5/b"
PRINT = WORK / "2011/appropriation-date/ukpga_20110002_en.pdf"
PRINT_URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
OUTPUT = Path("results/2026-12-11/primary-2011/appropriation-date")
ORIGINAL_SHA = "4bffd3c9e4fbc57711ecdf83660de053fa9d0f1b2f0a8b0f00b8cd9f01d43d99"
PRINT_SHA = "7c173f001b7e9ab18a38457c4c0a316068b19229c8fc79d036a66f5151e6878f"
XML_DATE, PRINT_DATE = "14 February 201 ,", "14 February 2011,"


def original_text(doc):
    limb, = doc.root.findall(f".//{LEG}P3[@id='section-5-5-b']")
    node, = limb.findall(f"./{LEG}P3para/{LEG}Text")
    require(len(node) == 0 and limb.get("IdURI") == f"http://www.legislation.gov.uk/id/{ACT}/{CLAUSE}"
            and node.text and node.text.count(XML_DATE) == 1, "Review the original XML node")
    return node.text


def check_resources(original, page):
    title = page.root.find('.//*[@id="pageTitle"]')
    content = page.root.find('.//*[@id="content"]')
    require(title is not None and title.text == "Appropriation Act 2011" and content is not None,
            "Incorrect resources page")
    links = [n.get("href") for n in content.iter() if n.get("href", "").endswith(".pdf")]
    words = " ".join("".join(content.itertext()).split())
    require(links == [PRINT_URL.removeprefix(TNA)] and not list(original.root.iter(META + "CorrectionSlip"))
            and "Correction slips if issued will be listed separately" in words
            and "There are no associated documents for this legislation." in words,
            "Review possible correction slips")


def compare(xml, readings, page):
    require(readings[CLAUSE] == xml and "from 23 November 2010" in readings["section/5/3"]
            and "does not affect the validity" in readings["section/5/4"]
            and "year ending with 31 March 2011" in readings["section/5/5"],
            "Review the authority reader or surrounding clauses")
    line = " ".join(page.split())
    match = re.search(r"\(5\) This subsection applies .*? \(a\) (.*?) \(b\) (.*?) \(6\) The payment", line)
    require(line.startswith("2 Appropriation Act 2011 (c. 2 ) 5 Appropriation of amounts")
            and match and match[1] == readings["section/5/5/a"], "Review the print page and preceding limb")
    printed = match[2]
    require(printed.count(PRINT_DATE) == 1 and xml.count(XML_DATE) == 1
            and xml.replace(XML_DATE, PRINT_DATE) == printed, "Difference outside the year or changed date")
    return printed


def verify(sources):
    doc = sources.document(ACT, "enacted")
    require(doc.digest == ORIGINAL_SHA, "Original XML changed")
    metadata, = doc.root.iter(META + "Alternative")
    require(metadata.get("URI", "").replace("http:", "https:") == PRINT_URL and metadata.get("Date") == "2011-03-18",
            "Review the original print link")
    resources = sources.read(f"{TNA}/{ACT}/resources")
    check_resources(doc, resources)
    if not sources.offline:
        download_pdf(PRINT_URL, PRINT, sources)
    require(digest(PRINT) == PRINT_SHA, "Original PDF changed")
    page = subprocess.check_output(["pdftotext", "-layout", "-f", "2", "-l", "2", str(PRINT), "-"], text=True)
    xml = original_text(doc)
    wording = authority_passages(doc, ACT)[0]
    printed = compare(xml, wording, page)
    return {"clause": f"{ACT}/{CLAUSE}", "classification": "originalXmlPrintDiscrepancy",
            "xml": {**reference(doc), "text": xml, "authority_reader_matches": True},
            "print": {"url": PRINT_URL, "sha256": PRINT_SHA, "pdf_page": 2, "printed_page": 2, "text": printed,
                      "metadata_bytes": int(metadata.get("Size")), "downloaded_bytes": PRINT.stat().st_size},
            "resources": {**reference(resources), "listed_correction_slips": 0},
            "reader_sha256": digest(Path(__file__))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=not args.download))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Publication comparison differs")
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "sources.json", result)
    print(result["clause"], result["classification"])


if __name__ == "__main__":
    main()
