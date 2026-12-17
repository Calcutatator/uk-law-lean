"""Replay the source evidence for the 1972 and 1977 Northern Ireland Rates Orders."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .judgment_sources import VisibleHTML, plain
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF, REPLAY
from .recovered_appointments import require
from .sources import CACHE, TNA, OfficialSources

CAPTURES = REPLAY / "ni-rates"
MODEL = Path("UKLaw/Legislation/NorthernIrelandRates.lean")
DATES = Path("UKLaw/Legislation/NorthernIrelandRatesSources.lean")
OUTPUT = Path("results/2026-12-11/published-inventory/expanded/northern-ireland-rates.json")
FORMER = "nisi/1972/1633"
LATER = "nisi/1977/2157"
INTERPRETATION = "apni/1954/33"
HANSARD = "https://api.parliament.uk/historic-hansard/commons/1973/jun/21/northern-ireland-assembly-election"

PRINTS = {
    "former": (REPLAY / "gap-mirror/official-prints/nisi-1972-1633--uksi_19721633_en.pdf",
               f"{TNA}/{FORMER}/pdfs/uksi_19721633_en.pdf",
               "454dc3defbf3d300430cc797a391a5adfe8241cf4c652047ae7dec40c10d5320"),
    "commencement": (CAPTURES / "commencement-1973.pdf", f"{TNA}/nisro/1973/47/pdfs/nisro_19730047_en.pdf",
                     "8385f2074cd12ca6234a7fdf216ed21a0c797b53bf3d73ed83beafa50484b679"),
    "modifications": (CAPTURES / "transitional-1973.pdf", f"{TNA}/nisro/1973/48/pdfs/nisro_19730048_en.pdf",
                      "bff7fe236c3be2f6d76eb713af3088f3c3ec756f0dacda5b0b91e10ac7c238ca"),
    "replacement": (CAPTURES / "rates-1977.pdf", f"{TNA}/{LATER}/pdfs/uksi_19772157_en.pdf",
                    "e9aa1b217c46f3e56ae94a62b8abac8db6426c95b4f501cfd22d5efc28bf81c1"),
}
TABLE_ROWS_BY_PAGE = {2: 10, 3: 10, 7: 13, 8: 18, 9: 8}


def extract(pdf: Path, page: int, scanned: bool = False) -> str:
    if not scanned:
        return plain(subprocess.check_output(
            ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(pdf), "-"], text=True
        ))
    with TemporaryDirectory(prefix="rates-print-", dir=CAPTURES) as work:
        prefix = Path(work) / "page"
        subprocess.run(["pdftoppm", "-r", "210", "-png", "-singlefile", "-f", str(page), "-l", str(page),
                        str(pdf), str(prefix)], check=True)
        return plain(subprocess.check_output(
            ["tesseract", str(prefix.with_suffix(".png")), "stdout", "-l", "eng", "--psm", "3"],
            text=True, stderr=subprocess.DEVNULL
        ))


def check_phrases(text: str, *phrases: str) -> None:
    for phrase in phrases:
        require(plain(phrase) in text, f"Could not locate checked wording {phrase!r}")


def pdf_phrases(work: str, page: int, *phrases: str, scanned: bool = False) -> None:
    check_phrases(extract(PRINTS[work][0], page, scanned), *phrases)


def print_receipts() -> dict:
    captures = {}
    for name, (path, url, expected) in PRINTS.items():
        require(digest(path) == expected, f"The checked official print differs at {url}")
        captures[name] = {"url": url, "sha256": expected, "file": str(path.relative_to(REPLAY))}
    return captures


def read_hansard() -> tuple[str, dict]:
    path = CAPTURES / "hansard-election.html"
    expected = "b60579ca1d44ab1b5084cb009e5e8bd972cf02a790f55e5d3fd3a44788388cae"
    require(digest(path) == expected, "The captured Hansard debate differs")
    parser = VisibleHTML()
    parser.feed(path.read_text(encoding="utf-8"))
    text = plain("".join(parser.content))
    match = re.search(r"holding the local elections, as we did, on (\d{1,2}(?:st|nd|rd|th) may)", text)
    require(match is not None, "Hansard does not report that the elections took place")
    day, = printed_date(match[1].removesuffix(" may") + " May 1973")
    # One constituency's postponed poll is a separate event.
    check_phrases(text, "the election for that area is to be held today")
    return day, {"url": HANSARD, "sha256": expected, "general_election": day, "debate_day": "1973-06-21"}


def read_xml() -> dict:
    source = OfficialSources(CACHE / "official", offline=True)
    dated = source.document(LATER, AS_OF.isoformat())
    words = source_words(dated, LATER)
    retained = {
        "article/63/2": "Schedule 16",
        "article/63/4": "the word “statutory”",
        "schedule/16/part/I/crossheading/commissioner-of-valuation-and-boundary-surveyor/paragraph/8":
            "the officer who, immediately before that commencement, was exercising the functions of Boundary Surveyor",
        "schedule/16/part/II/paragraph/1": "in force immediately before 1st October 1973",
        "schedule/16/part/II/paragraph/2": "as references to a rate under this Order",
        "schedule/16/part/II/paragraph/3": "in any other connection shall be construed as references to the Department and district councils",
        "schedule/16/part/II/paragraph/4": "a hereditament within the meaning of this Order",
        "schedule/16/part/II/paragraph/8": "except a reference to such an officer in relation to functions of the Boundary Surveyor",
        "schedule/16/part/III/crossheading/halfrents/paragraph/5":
            "which a landlord is required by that section to pay or allow",
    }
    for locator, wording in retained.items():
        check_phrases(plain(" ".join(words[locator])), wording)

    # This request falls before the first revised edition offered by the site.
    # Its DocumentURI records the 2006 editorial baseline.
    timing = source.read(f"{TNA}/{INTERPRETATION}/1978-01-22/data.xml")
    edition = timing.root.get("DocumentURI", "")
    require(edition == f"http://www.legislation.gov.uk/{INTERPRETATION}/2006-01-01",
            "The 1954 Act's returned edition differs")
    time_words = source_words(timing, INTERPRETATION)
    check_phrases(plain(" ".join(time_words["section/39/2"])), "that day shall not be included in the period")
    check_phrases(plain(" ".join(time_words["section/39/6/c"])), "a calendar month")
    return {
        "replacement_revised": {"url": dated.url, "sha256": dated.digest, "retained": retained},
        "time_computation": {"url": timing.url, "sha256": timing.digest, "returned_document_uri": edition,
                             "paths": ["section/39/2", "section/39/6/c"]},
    }


def build() -> tuple[dict, str]:
    prints = print_receipts()
    pdf_phrases("former", 7, "may by order appoint", "as it applies to an act", scanned=True)
    commencement = extract(PRINTS["commencement"][0], 1, scanned=True).replace("ist april", "1st april")
    check_phrases(commencement, "date of the making of this order", "first election of members of district councils",
                  "27th day of february 1973", "1st april 1973", "1st october 1973")
    pdf_phrases("commencement", 2, "Article 41(6)", "Article 61", "Schedule 18 Part I")
    pdf_phrases("commencement", 3, "police authority", "16A")
    pdf_phrases("commencement", 7, "first election", "Article 63(1)")
    pdf_phrases("commencement", 8, "SCHEDULE 4", "1st October", "Article 25")
    pdf_phrases("commencement", 9, "Article 44(3)", "Appendix")
    pdf_phrases("modifications", 1, "period of six months ending on 30th", "September 1973",
                "Schedule 18 to the Order shall have effect subject to the modifications")
    pdf_phrases("modifications", 3, "4A. Where", "16A.")
    pdf_phrases("modifications", 4, "3A. References")

    cover = extract(PRINTS["replacement"][0], 1, scanned=True)
    check_phrases(cover, "made 21st December 1977", "coming into operation 22nd January 1978")
    pdf_phrases("replacement", 7, "expiration of one month from the day on which it is made", scanned=True)
    pdf_phrases("replacement", 43, "statutory provisions specified in schedule 17 are hereby repealed",
                "shall have effect as if the word", "were omitted", scanned=True)
    pdf_phrases("replacement", 78, "S.I. 1972 No. 1633", "The whole Order", scanned=True)
    election_day, election_source = read_hansard()
    dates = {
        "appointingOrderMade": "1973-02-27", "aprilStart": "1973-04-01", "districtElectionDay": election_day,
        "septemberEnd": "1973-09-30", "octoberStart": "1973-10-01", "replacementMade": "1977-12-21",
        "replacementDayOnCover": "1978-01-22",
    }
    lean = ("-- Generated by python -m audit.northern_ireland_rates --write.\nimport UKLaw.Core\n\n"
            "namespace UKLaw.NorthernIrelandRatesSources\n\nopen Std.Time\n\n"
            + "\n".join(f"def {name} : PlainDate := {day_term(day)}" for name, day in dates.items())
            + "\n\nend UKLaw.NorthernIrelandRatesSources\n")
    data = {"as_of": AS_OF.isoformat(), "printed": prints, "election": election_source, "dates": dates,
            "reviewed_table_rows_by_pdf_page": TABLE_ROWS_BY_PAGE, "repeal_appendix_pages": {"april": [4, 6], "october": [10, 19]},
            "replacement_repeal": {"authority_page": 43, "schedule_row_page": 78, "entire": FORMER},
            "same_day_changes": {"order": "nisro/1973/48", "schedule": 2, "pages": [3, 4],
                                 "new_paragraphs": ["schedule/18/part/I/paragraph/4A", "schedule/18/part/I/paragraph/16A",
                                                    "schedule/18/part/III/paragraph/3A"]},
            **read_xml(), "model_sha256": digest(MODEL)}
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the source receipt and Lean dates")
    args = parser.parse_args()
    record, lean = build()
    if args.write:
        DATES.write_text(lean, encoding="utf-8")
    require(DATES.read_text(encoding="utf-8") == lean, "The Lean date facts differ from their checked sources")
    record["lean_facts_sha256"] = digest(DATES)
    if args.write:
        json_file(OUTPUT, record)
    else:
        require(json.loads(OUTPUT.read_bytes()) == json.loads(json.dumps(record)), "The Rates Order evidence has changed")
    print("Verified four appointments, the replacement date and the repeal and saving sources.")


if __name__ == "__main__":
    main()
