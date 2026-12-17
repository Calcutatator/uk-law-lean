"""Compare editorial anomalies in the Church Instruments' SLD records and print listings."""

import argparse
import json
from pathlib import Path

from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort_events import reference
from .primary_cohort_sources import manifest_write
from .recovered_appointments import require, text
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources

MISSION, CARE, FEES = "ukci/2012/1", "ukci/2011/2", "ukci/2011/1"
PINS = {
    MISSION: "bff75eea98ffd53f9ec6767c0b0cab43da81d03d076bfd086db7ee315892ad49",
    CARE: "382806db52c1429abfac9b7c7037231392b555ee58a86e347f67e490548831ae",
    FEES: "41f1ffcc868478c716ad7086d88ccebdd9362718866a8982825bf65c35f7841c",
}
OUTPUT = Path("results/2026-12-11/primary-2011/church-print")


def listings(doc, page, item):
    alternate = [e.get("href", "").replace("http:", "https:") for e in doc.root.iter(ATOM + "link")
                 if e.get("rel") == "alternate" and e.get("type") == "application/pdf"]
    links = {e.get("href") for e in page.root.iter() if e.get("href", "").endswith(".pdf")}
    require(not any(e.tag in {META + "Alternative", META + "CorrectionSlip"} for e in doc.root.iter())
            and alternate == [f"{TNA}/{item}/sld/made/data.pdf"] and links == {f"/{item}/data.pdf"}
            and "There are no associated documents for this legislation." in text(page.root),
            f"Review independent print or correction evidence for {item}")
    return {**reference(page), "sld_pdf_link": alternate[0], "separate_original_print_listed": False}


def citation(doc, other):
    para = doc.root.find(f".//*[@id='section-1']/{LEG}P1para")
    require(para is not None and [e.tag for e in para] == [LEG + "P2", LEG + "Text", LEG + "P2"]
            and [para[i].get("id") for i in (0, 2)] == ["section-1-1", "section-1-2"],
            "Check the unnumbered citation's position")
    words = source_words(doc, MISSION)
    require(words["section/1"] == (para[1].text,) == source_words(other, FEES)["section/1"]
            and "Ecclesiastical Fees (Amendment) Measure 2011" in para[1].text
            and all("Mission and Pastoral Measure 2011" in words[k][0] for k in ("section/1/1", "section/1/2")),
            "Check the duplicated Fees citation")
    return {"numbered": words["section/1/1"][0], "unnumbered": para[1].text,
            "definition": words["section/1/2"][0], "matches": FEES + "/section/1"}


def absent_list(doc):
    secondary = doc.root.find(LEG + "Secondary")
    body = secondary.find(LEG + "Body")
    second = body.find(".//*[@id='section-2']")
    require([e.tag for e in secondary] == [LEG + "SecondaryPrelims", LEG + "Body", LEG + "ExplanatoryNotes"]
            and [e.tag for e in body] == [LEG + "P1group", LEG + "P1group", LEG + "SignedSection"]
            and list(body[1])[-1] is second
            and [n.tag for n in second.iter()] == [LEG + k for k in ("P1", "Pnumber", "P1para", "Text")],
            "Review possible list or schedule")
    sentence = second[1][0].text
    note = text(secondary[2])
    require("the following provisions of the Care of Cathedrals Measure 2011" in sentence
            and sentence.endswith("1st September 2011.")
            and "This note is not part of the Instrument" in note
            and "the whole of the Care of Cathedrals Measure 2011." in note, "Review the note and appointment")
    return {"section_2": sentence, "following_element": "SignedSection", "note_only": note.split(". ")[0] + "."}


def verify(sources):
    docs = {item: sources.document(item, "made") for item in PINS}
    for item, doc in docs.items():
        require(doc.digest == PINS[item] and doc.root.get("DocumentURI") ==
                f"http://www.legislation.gov.uk/{item}/sld/made", f"SLD source changed at {item}")
    return {"made": {k: reference(d) for k, d in docs.items()},
            "listings": {k: listings(docs[k], sources.read(f"{TNA}/{k}/resources"), k) for k in (MISSION, CARE)},
            MISSION: citation(docs[MISSION], docs[FEES]), CARE: absent_list(docs[CARE]),
            "reader_sha256": digest(Path(__file__))}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=not args.download))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Church evidence differs")
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "sources.json", result)
