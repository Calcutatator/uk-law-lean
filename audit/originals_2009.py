"""Verify original English and Welsh editions in the 2009 UK primary catalogue."""

import argparse
import json
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import welsh_measures as welsh
from .bulk import json_file
from .bulk_inputs import digest
from .local_act_prints import download_pdf
from .primary_cohort_sources import (
    CATALOGUE,
    WORK,
    catalogue,
    collect_original,
    document,
    manifest_write,
)
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .provision_versions import index_variants
from .published_inventory import catalogue_entries, read_pages
from .recovered_appointments import require
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources, xml_url

OUTPUT = Path(f"results/{AS_OF}/primary-2009/originals")
INTAKE = WORK / "2009/originals/intake.json"
FEED = f"{TNA}/primary/2009/data.feed?results-count=200"
COUNTS = {"ukpga": 27, "ukla": 1, "asp": 12, "nia": 9, "ukcm": 2, "mwa": 5}
TYPES = {"ukpga": "UnitedKingdomPublicGeneralAct", "ukla": "UnitedKingdomLocalAct",
         "asp": "ScottishAct", "nia": "NorthernIrelandAct", "ukcm": "UnitedKingdomChurchMeasure",
         "mwa": "WelshAssemblyMeasure"}
DEPENDENCIES = (*welsh.DEPENDENCIES, Path("audit/originals_2009.py"), Path("audit/local_act_prints.py"),
                Path("audit/provision_versions.py"), Path("audit/clml.py"))
PRINTS = {
    ("mwa/2009/2", "en"): ("mwa_20090002_en.pdf", 4, "Local Government (Wales) Measure 2009 (nawm 2)"),
    ("mwa/2009/5", "en"): ("mwa_20090005_en.pdf", 3, "Education (Wales) Measure 2009 (nawm 5)"),
    ("mwa/2009/5", "cy"): ("mwa_20090005_we.pdf", 3, "Mesur Addysg (Cymru) 2009 (mccc 5)"),
    ("nia/2009/1", "en"): ("nia_20090001_en.pdf", 48, "Health and Social Care (Reform) Act (Northern-Ireland) 2009"),
    ("ukpga/2009/1", "en"): ("ukpga_20090001_en.pdf", 23, "Banking Act 2009 (c. 1)"),
    ("ukpga/2009/20", "en"): ("ukpga_20090020_en.pdf", 120, "Local Democracy, Economic Development and Construction Act 2009 (c. 20)"),
    ("ukpga/2009/23", "en"): ("ukpga_20090023_en.pdf", 270, "Marine and Coastal Access Act 2009 (c. 23)"),
}
DOUBLE = "nia/2009/1/schedule/6/paragraph/3/9"
BANK = "ukpga/2009/1/section/26/3/a"
LOCAL = "ukpga/2009/20/schedule/4/paragraph/28"
DISCLOSURE = ("Nothing in this paragraph authorises", "This paragraph does not affect a power")
PAIRS = {
    LOCAL: (3, (120, 121), ("For paragraphs (a) and (b) substitute", "In the words after paragraph (b)")),
    "ukpga/2009/23/schedule/7/paragraph/6": (2, (270, 270), (
        "In sub-paragraph (1) the references to costs", "Provision under this paragraph must secure that, in any case")),
    "ukpga/2009/23/schedule/7/paragraph/13": (5, (274, 274), DISCLOSURE),
    "ukpga/2009/23/schedule/10/paragraph/9": (5, (289, 290), DISCLOSURE),
}


def read(path):
    return json.loads(path.read_bytes())


def registrations(sources):
    official = catalogue_entries(read_pages(sources, FEED), "primary", 2009, AS_OF)
    records = {**welsh.registrations(sources, 2009), **{v["act"]: v for v in catalogue(2009)}}
    expected = {f"{kind}/2009/{n}" for kind, count in COUNTS.items() for n in range(1, count + 1)}
    require(official.keys() == records.keys() == expected, "Review the 2009 primary catalogue")
    for item, entry in official.items():
        fields = asdict(entry)
        require(all(records[item][field] == fields[field] for field in (
            "act", "year", "series", "catalogue", "identifier_kind", "title", "date", "source_url", "source_sha256"
        )), f"Registration differs at {item}")
    return records


def intake_header():
    return {"year": 2009, "as_of": str(AS_OF), "catalogue_sha256": digest(CATALOGUE)}


def selectors(item):
    return {"original": "enacted", "original_cy": "enacted/welsh"} if item.startswith("mwa/") else {"original": "enacted"}


def collect():
    sources = OfficialSources(CACHE / "official", timeout=45)
    roster = registrations(sources)
    INTAKE.parent.mkdir(exist_ok=True, parents=True)
    initial = {**intake_header(), "originals": {item: {} for item in roster}}
    state = read(INTAKE) if INTAKE.exists() else initial
    require(dict(state, originals={item: {} for item in state["originals"]}) == initial, "Review 2009 intake")
    for item, record in state["originals"].items():
        for key, version in selectors(item).items():
            if record.get(key, {}).get("sha256"):
                continue
            result = collect_original(sources, item) if key == "original" else document(sources, item, version)
            record[key] = result
            manifest_write(INTAKE, state)
            print(item, key, result.get("error", "captured"), flush=True)
            require(not result.get("error", "").startswith(("HTTP Error 403", "HTTP Error 429")),
                    "Publisher declined access")
    for (item, _), (name, _, _) in PRINTS.items():
        download_pdf(f"{TNA}/{item}/pdfs/{name}", INTAKE.parent / name, sources)
    sources.document(LOCAL, str(AS_OF))


def identity(doc, reg, version):
    item = reg["act"]
    kind, year, n = item.split("/")
    lang = "cy" if version.endswith("welsh") else "en"
    url = xml_url(item, version)
    require(year == "2009" and version in selectors(item).values() and doc.url == url
            and doc.root.tag == LEG + "Legislation", f"Wrong selector at {url}")
    metadata, = doc.root.findall(META + "Metadata")
    primary, = metadata.findall(META + "PrimaryMetadata")
    classification, = primary.findall(META + "DocumentClassification")
    for parent, key, expected in ((classification, "DocumentCategory", "primary"),
                                  (classification, "DocumentMainType", TYPES[kind]),
                                  (classification, "DocumentStatus", "final"),
                                  (primary, "Year", year), (primary, "Number", n)):
        tag, = parent.findall(META + key)
        require(tag.get("Value") == expected, f"Wrong {key} at {url}")
    for value, expected in ((doc.root.get("IdURI", ""), f"{TNA}/id/{item}"),
                            (doc.root.get("DocumentURI", ""), url.removesuffix("/data.xml")),
                            (metadata.findtext(welsh.DC + "identifier", ""), url.removesuffix("/data.xml"))):
        require(value.replace("http:", "https:", 1) == expected, f"Wrong identity at {url}")
    require(doc.root.get(welsh.LANG, "en") == lang and metadata.findtext(welsh.DC + "language", lang) == lang,
            f"Wrong language at {url}")
    title, = metadata.findall(welsh.DC + "title")
    label = welsh.normal(title.text or "")
    official = reg["title"].split(" / ")[int(lang == "cy")]
    require(label == welsh.normal(official).removesuffix(" (repealed)"), f"Wrong title at {url}: {label}")
    stamp, = primary.findall(META + "EnactmentDate")
    return {"title": label, "language": lang, "metadata_enactment_date": date.fromisoformat(stamp.attrib["Date"]).isoformat()}


def measure_dates(item, lang, raw):
    # The English XML of Measure 2 inserts a colon after the bracketed date.
    # Record the full source string and allow that exact exception only here.
    if (item, lang) == ("mwa/2009/2", "en"):
        require(raw.count("[10 June 2009]:,") == 1, "Review the Measure 2 date punctuation")
        raw = raw.replace("[10 June 2009]:,", "[10 June 2009],")
    if item == "mwa/2009/5":
        match = re.fullmatch(welsh.PREAMBLES[lang], welsh.normal(raw).rstrip(" :—–-"))
        require(match is not None, "Review Measure 5 preamble")
        passed, fragment = match.groups()
        require(fragment == {"en": "9 December", "cy": "9 Rhagfyr"}[lang], "Review Measure 5 approval")
        day, month = fragment.split()
        return {"passed": welsh.parse_day(passed, lang), "approved_in_council": None,
                "approval_fragment": fragment, "month_day": [welsh.MONTHS[lang].index(month) + 1, int(day)]}
    dates = welsh.preamble_dates(raw, lang, item)
    require(dates["approved_in_council"].startswith("2009-"), "Wrong approval year")
    return dates


def printed_preamble(page, item, lang):
    heading = PRINTS[item, lang][2]
    normalized = welsh.normal(page)
    require(heading in normalized, "Wrong original print")
    matches = list(re.finditer(welsh.PREAMBLES[lang], normalized))
    require(len(matches) == 1, "Missing or ambiguous printed preamble")
    dates = welsh.preamble_dates(matches[0].group(), lang)
    require(dates["approved_in_council"].startswith("2009-"), "Wrong print year")
    return dates


def print_page(doc, item, lang, page_number=None):
    name, page, _ = PRINTS[item, lang]
    page = page_number or page
    url = f"{TNA}/{item}/pdfs/{name}"
    links = [node.get("href", "").replace("http:", "https:", 1)
             for node in doc.root.findall(f"{META}Metadata/{ATOM}link")
             if node.get("type") == "application/pdf" and node.get("title") == "Print Version"]
    require(links.count(url) == 1, f"Original print link differs at {doc.url}")
    path = INTAKE.parent / name
    content = subprocess.check_output(["pdftotext", "-f", str(page), "-l", str(page), "-layout",
                                       str(path), "-"], text=True, timeout=60)
    return content, {"url": url, "sha256": digest(path), "pdf_page": page}


def print_control(doc, item, lang, text_dates):
    content, receipt = print_page(doc, item, lang)
    dates = printed_preamble(content, item, lang)
    if item == "mwa/2009/5":
        date_on_paper = date.fromisoformat(dates["approved_in_council"])
        require(text_dates["approved_in_council"] is None
                and text_dates["month_day"] == [date_on_paper.month, date_on_paper.day]
                and text_dates["passed"] == dates["passed"], "Measure 5 dates differ")
    else:
        require(text_dates == dates, "Measure 2 dates differ")
    return {**receipt, "dates": dates}


def repeated_nine(root, page):
    heading = PRINTS["nia/2009/1", "en"][2]
    normalized = welsh.normal(page)
    require(heading in normalized and "SCH. 6" in normalized and normalized.endswith(" 46"), "Wrong print page")
    numbers = re.findall(r"^\s*\((\d+)\) (In Article \d+|Omit Article \d+)", page, re.MULTILINE)
    require(numbers[-4:] == [("8", "In Article 17"), ("9", "In Article 18"),
                             ("9", "Omit Article 19"), ("10", "In Article 21")], "Review printed numbering")
    parent, = [e for e in root.iter(LEG + "P1") if e.get("IdURI", "").replace("http:", "https:", 1)
               == f"{TNA}/id/nia/2009/1/schedule/6/paragraph/3"]
    children = parent.findall(f"{LEG}P1para/{LEG}P2")
    labels = [int(x.findtext(LEG + "Pnumber")) for x in children]
    require(labels == [*range(1, 10), *range(9, 51)], "Review XML numbering")
    refs = []
    for i, marker in enumerate(("In Article 18 (schemes)", "Omit Article 19 (joint committees)."), 1):
        x = children[7 + i]
        uri = x.attrib["IdURI"]
        expected = f"{TNA}/id/nia/2009/1/schedule/6/crossheading/the-order-of-1972/paragraph/3/9n{i}"
        require(uri.replace("http:", "https:", 1) == expected
                and x.findtext(f"{LEG}P2para/{LEG}Text", "").startswith(marker)
                and normalized.count("(9) " + marker) == 1, "Review duplicate subparagraph")
        refs.append({"uri": uri, "label": labels[7 + i], "opening": marker})
    return {"address": DOUBLE, "entries": refs, "paragraph_labels": labels, "unique_target": None}


def repeated_letter(root, page):
    normalized = welsh.normal(page)
    require(normalized.startswith(PRINTS["ukpga/2009/1", "en"][2] + " 13 Part 1"), "Wrong Banking Act page")
    top = normalized.split("(4) Sections 7 and 8", 1)
    require(len(top) == 2 and top[0].count("(a)") == 2, "Review Banking Act print")
    parent, = [e for e in root.iter(LEG + "P2") if e.get("IdURI", "").replace("http:", "https:", 1)
               == f"{TNA}/id/ukpga/2009/1/section/26/3"]
    children = parent.findall(f"{LEG}P2para/{LEG}P3")
    labels = [x.findtext(LEG + "Pnumber") for x in children]
    require(labels == ["a", "a"], "Review XML lettering")
    entries = []
    for i, marker in enumerate(("provides for the transfer", "makes provision of a kind"), 1):
        x = children[i - 1]
        uri = x.attrib["IdURI"]
        expected = f"{TNA}/id/ukpga/2009/1/part/1/crossheading/transfer-of-securities/section/26/3/an{i}"
        require(uri.replace("http:", "https:", 1) == expected
                and x.findtext(f"{LEG}P3para/{LEG}Text", "").startswith(marker)
                and top[0].count("(a) " + marker) == 1, "Review duplicate paragraph")
        entries.append({"uri": uri, "label": labels[i - 1], "opening": marker})
    return {"address": BANK, "entries": entries, "paragraph_labels": labels, "unique_target": None}


def part_labels(uris):
    parts = [*range(1, 55), 56, 57]
    expected = {f"ukpga/2009/9/schedule/2/{letter}": [
        f"http://www.legislation.gov.uk/id/ukpga/2009/9/schedule/2/part/{part}/paragraph/{letter}"
        for part in parts] for letter in "abc"}
    require(uris == expected, "Review Appropriation Schedule 2 Parts")
    return parts


def original_pairs(doc, item, uris):
    results = {}
    for parent, (number, pages, markers) in PAIRS.items():
        if not parent.startswith(item + "/"):
            continue
        key = f"{parent}/{number}"
        elements = []
        for i, (page, marker) in enumerate(zip(pages, markers, strict=True)):
            text, receipt = print_page(doc, item, "en", page)
            printed = welsh.normal(text)
            require(PRINTS[item, "en"][2] in printed and printed.count(f"({number + i}) " + marker) == 1,
                    f"Review printed numbering at {key}")
            uri = f"http://www.legislation.gov.uk/id/{key}n{i + 1}"
            node, = [e for e in doc.root.iter(LEG + "P2") if e.get("IdURI") == uri]
            require(uris[key][i] == uri and node.findtext(LEG + "Pnumber") == str(number)
                    and node.findtext(f"{LEG}P2para/{LEG}Text", "").startswith(marker), f"Review labels at {key}")
            elements.append({"uri": uri, "opening": marker, "xml": number, "print": number + i, "pdf_page": page})
        results[key] = elements
    require(len(results) == (1 if item == "ukpga/2009/20" else 3), "Incomplete print comparison")
    return results, {"url": receipt["url"], "sha256": receipt["sha256"],
                     "pdf_pages": sorted({e["pdf_page"] for pair in results.values() for e in pair})}


def paragraph_check(sources, original):
    dated = sources.document(LOCAL, str(AS_OF))
    require(dated.root.get("DocumentURI") == f"http://www.legislation.gov.uk/ukpga/2009/20/{AS_OF}",
            "Wrong dated edition of paragraph 28")

    def marked(doc):
        paragraph, = [n for n in doc.root.iter(LEG + "P1") if n.get("IdURI") == f"http://www.legislation.gov.uk/id/{LOCAL}"]
        nodes = [n for n in paragraph.findall(f"{LEG}P1para/{LEG}P2") if n.findtext(LEG + "Pnumber") == "3"]
        require(len(nodes) == 2 and all(n.get("IdURI", "").endswith(f"/3n{i}") for i, n in enumerate(nodes, 1)),
                "Check paragraph 28 numbering")
        # Compare words and punctuation, ignoring only XML whitespace.
        return [re.findall(r"\w+|[^\w\s]", " ".join(n.itertext())) for n in nodes]

    require(marked(original) == marked(dated), "Review dated paragraph 28 wording")
    return {"url": dated.url, "sha256": dated.digest, "same_word_and_punctuation_tokens": True,
            "labels": [3, 3], "commencement_assessed": False}


def edition(sources, reg, version, ref):
    item = reg["act"]
    doc = sources.document(item, version)
    require(ref == {"url": doc.url, "sha256": doc.digest}, f"Changed source at {doc.url}")
    meta = identity(doc, reg, version)
    entries, diagnostics = index_variants(doc.root, item, "")
    identifiers = [(entry[0], entry[1]) for entry in entries]
    paths = Counter(p for p, uri in identifiers)
    repeated = {p: n for p, n in paths.items() if n > 1}
    uris = {p: [uri for path, uri in identifiers if path == p] for p in repeated}
    require(paths and all(p.startswith(item + "/") for p in paths), f"Invalid address set at {doc.url}")
    evidence = {**meta, "address_count": len(paths), "address_sha256": sha256(
        "".join(p + "\n" for p in sorted(paths)).encode()
    ).hexdigest(), "extra_variants": sum(paths.values()) - len(paths), "index_diagnostics": dict(diagnostics),
                "repeated_addresses": repeated, "repeated_address_uris": uris,
                "source_identifier_count": len({uri for path, uri in identifiers if uri}),
                "entries_without_id": sum(not uri for path, uri in identifiers)}
    if item in ("nia/2009/1", "ukpga/2009/1"):
        page, receipt = print_page(doc, item, "en")
        reader = repeated_nine if item == "nia/2009/1" else repeated_letter
        issue = reader(doc.root, page)
        require(uris == {issue["address"]: [e["uri"] for e in issue["entries"]]}, "Review duplicate identifiers")
        evidence.update(print=receipt, duplicate_label=issue)
    elif item == "ukpga/2009/9":
        evidence.update(parts_with_repeated_letters=part_labels(uris))
    elif item in ("ukpga/2009/20", "ukpga/2009/23"):
        evidence["xml_only_repeats"], evidence["print"] = original_pairs(doc, item, uris)
        if item == "ukpga/2009/20":
            evidence["dated_paragraph_28"] = paragraph_check(sources, doc)
    if item.startswith("mwa/"):
        prelims, = doc.root.findall(f"{LEG}Primary/{LEG}PrimaryPrelims")
        label = welsh.normal(prelims.findtext(LEG + "Number", ""))
        n = item.rsplit("/", 1)[1]
        require(label in {f"2009 nawm {n}", f"2009 mccc {n}"}, f"Wrong Measure number at {doc.url}")
        preamble, = prelims.findall(LEG + "PrimaryPreamble")
        text = " ".join("".join(preamble.itertext()).split())
        evidence.update(clml_number=label, preamble=text, preamble_dates=measure_dates(item, meta["language"], text))
        if (item, meta["language"]) in PRINTS:
            evidence["print"] = print_control(doc, item, meta["language"], evidence["preamble_dates"])
    else:
        evidence.update(read_assent(doc))
        require(evidence["printed_dates"] == (evidence["day"],) and reg["date"] == evidence["day"],
                f"Review assent at {doc.url}")
    return evidence, set(paths)


def original(sources, registration, captured):
    item = registration["act"]
    versions = selectors(item)
    require(captured.keys() == versions.keys(), f"Review originals at {item}")
    en, paths = edition(sources, registration, versions["original"], captured["original"])
    row = {"catalogue_date": registration["date"], "original": captured["original"], **en}
    if "original_cy" in versions:
        cy, other = edition(sources, registration, versions["original_cy"], captured["original_cy"])
        full = en["preamble_dates"]["approved_in_council"] is not None
        if full:
            require(en["preamble_dates"] == cy["preamble_dates"], f"Different passage or approval dates at {item}")
            day = en["preamble_dates"]["approved_in_council"]
        else:
            require(item == "mwa/2009/5" and en["print"]["dates"] == cy["print"]["dates"],
                    "Different original print dates for Measure 5")
            day = en["print"]["dates"]["approved_in_council"]
        row.update(day=day, approval_source="bilingual_xml" if full else "bilingual_print",
                   welsh={"editions": {"original": en, "original_cy": cy}, "both_passage_dates": True,
                          "shared_addresses": len(paths & other), "english_only": sorted(paths - other),
                          "welsh_only": sorted(other - paths)})
    return row


def originals(sources, captures):
    records = registrations(sources)
    require(dict(captures, originals={}) == {**intake_header(), "originals": {}}
            and captures["originals"].keys() == records.keys(), "Review 2009 intake")
    return {item: original(sources, records[item], captures["originals"][item]) for item in sorted(records)}


def totals(rows):
    welsh_rows = [v["welsh"] for v in rows.values() if "welsh" in v]
    all_editions = [*rows.values(), *(v["editions"]["original_cy"] for v in welsh_rows)]
    return {"registrations": len(rows), "editions": len(rows) + len(welsh_rows),
            "extra_variants": sum(e["extra_variants"] for e in all_editions),
            "unidentified_provision_elements": sum(e["index_diagnostics"].get("unidentified_provision_elements", 0)
                                                   for e in all_editions),
            "original_english_addresses": sum(r["address_count"] for r in rows.values()),
            "english_source_identifiers": sum(r["source_identifier_count"] for r in rows.values()),
            "english_entries_without_id": sum(r["entries_without_id"] for r in rows.values()),
            "original_welsh_addresses": sum(r["editions"]["original_cy"]["address_count"] for r in welsh_rows),
            "shared_addresses": sum(r["shared_addresses"] for r in welsh_rows),
            "english_only": sum(len(r["english_only"]) for r in welsh_rows),
            "welsh_only": sum(len(r["welsh_only"]) for r in welsh_rows),
            "catalogue_differences": [k for k, v in rows.items() if v["catalogue_date"] != v["day"]]}


PRELUDE = """import Std
open Std.Time
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- These are tests of the supplied date evidence. A failed test says
-- nothing about the legal validity of an Act or Measure.
def assent (printed metadata : PlainDate) : Option PlainDate :=
  if printed = metadata then some printed else none

theorem assent_iff (p m d : PlainDate) :
    assent p m = some d ↔ p = m ∧ p = d := by
  unfold assent
  split <;> simp_all

def council (passedEN passedCY approvedEN approvedCY : PlainDate) : Option PlainDate :=
  if passedEN = passedCY ∧ approvedEN = approvedCY ∧ compare passedEN approvedEN ≠ .gt
  then some approvedEN else none

theorem council_iff (p q a b d : PlainDate) :
    council p q a b = some d ↔ (p = q ∧ a = b ∧ compare p a ≠ .gt) ∧ a = d := by
  unfold council
  split
  · rename_i h
    rw [and_iff_right h, Option.some.injEq]
  · rename_i h
    simp [h]

-- A month and day alone cannot produce a full date here.
abbrev Fragment := Month.Ordinal × Day.Ordinal

def supported (p q : PlainDate) (en cy : Fragment)
    (paper : Option (PlainDate × PlainDate)) : Option PlainDate :=
  match paper with
  | none => none
  | some (a,b) =>
    if en = (a.month, a.day) ∧ cy = (b.month, b.day)
    then council p q a b else none

theorem need_print (p q : PlainDate) (en cy : Fragment) :
    supported p q en cy none = none := rfl

theorem supported_iff (p q a b d : PlainDate) (en cy : Fragment) :
    supported p q en cy (some (a,b)) = some d ↔
      (en = (a.month, a.day) ∧ cy = (b.month, b.day)) ∧
      (p = q ∧ a = b ∧ compare p a ≠ .gt) ∧ a = d := by
  simp only [supported]
  split
  · rename_i h
    rw [and_iff_right h, council_iff]
  · rename_i h
    simp [h]

-- Registration, series, English addresses, Welsh addresses.
private def records : List (String × String × Nat × Nat) := ["""


def proof(rows):
    counts = totals(rows)
    records = []
    tests = []
    for item, row in sorted(rows.items()):
        series = item.split("/")[0]
        address_count = row["address_count"]
        tests.append("-- " + item)
        value = day_term(row["day"])
        catalogue_date = day_term(row["catalogue_date"])
        cy_count = 0
        if "welsh" in row:
            w = row["welsh"]
            en, cy = (w["editions"][k] for k in ("original", "original_cy"))
            cy_count = cy["address_count"]
            passage = " ".join(day_term(r["preamble_dates"]["passed"]) for r in (en, cy))
            if row["approval_source"] == "bilingual_xml":
                approval = " ".join(day_term(r["preamble_dates"]["approved_in_council"]) for r in (en, cy))
                tests.append(f"example : council {passage} {approval} = some {value} := by decide +kernel")
            else:
                pairs = [r["preamble_dates"]["month_day"] for r in (en, cy)]
                fragments = " ".join(f"({m}, {d})" for m, d in pairs)
                approvals = ", ".join(day_term(r["print"]["dates"]["approved_in_council"]) for r in (en, cy))
                tests.append(f"example : supported {passage} {fragments} (some ({approvals})) = some {value} "
                             ":= by decide +kernel")
            for record in (en, cy):
                if "print" in record:
                    actual = record["print"]["dates"]
                    tests.append(f"example : ({day_term(actual['passed'])} : PlainDate) = "
                                 f"{day_term(record['preamble_dates']['passed'])} ∧ "
                                 f"({day_term(actual['approved_in_council'])} : PlainDate) = {value} := by decide +kernel")
            tests.append(f"example : {w['shared_addresses']} + {len(w['english_only'])} = {address_count} ∧ "
                         f"{w['shared_addresses']} + {len(w['welsh_only'])} = {cy_count} := by decide +kernel")
            comparison = []
            for actual in (row["catalogue_date"], en["metadata_enactment_date"], cy["metadata_enactment_date"]):
                relation = "lt" if row["day"] < actual else ("eq" if row["day"] == actual else "gt")
                comparison.append(f"compare ({value} : PlainDate) {day_term(actual)} = .{relation}")
            tests.append("-- Catalogue CreationDate, then CLML EnactmentDate in English and Welsh")
            tests.append("example : " + " ∧ ".join(comparison) + " := by decide +kernel")
        else:
            printed, = row["printed_dates"]
            tests.append(f"example : assent {day_term(printed)} {day_term(row['metadata_enactment_date'])} = some "
                         f"{value} ∧ ({catalogue_date} : PlainDate) = {value} := by decide +kernel")
            if item == "nia/2009/1":
                label = row["duplicate_label"]
                tests += [f"private def labels : List Nat := {label['paragraph_labels']}",
                          "example : labels.length = 51 ∧ labels.count 9 = 2 ∧ ¬ labels.Nodup := by decide +kernel",
                          "example : labels.eraseDups = (List.range 50).map (· + 1) := by decide +kernel"]
            if item == "ukpga/2009/1":
                labels = json.dumps(row["duplicate_label"]["paragraph_labels"])
                tests += [f"private def letters : List String := {labels}",
                          'example : letters.length = 2 ∧ letters.count "a" = 2 ∧ ¬ letters.Nodup := by decide +kernel']
            if item == "ukpga/2009/9":
                tests += [f"private def parts : List Nat := {row['parts_with_repeated_letters']}",
                          ("example : parts.Nodup ∧ 55 ∉ parts ∧ parts.length = 56 ∧ "
                          "3 * parts.length - 3 = 165 := by decide +kernel")]
            for key, pair in row.get("xml_only_repeats", {}).items():
                xml = [p["xml"] for p in pair]
                paper = [p["print"] for p in pair]
                tests += ["-- " + key, (f"example : ¬ ({xml} : List Nat).Nodup ∧ ({paper} : List Nat).Nodup "
                          ":= by decide +kernel")]
        records.append(f'  ("{item}", "{series}", {address_count}, {cy_count})')
    lines = [PRELUDE, ",\n".join(records), "]", "example : (records.map (·.1)).Nodup := by decide +kernel",
             "example : records.length = 56 := by decide +kernel",
             'example : records.all (fun r => r.2.2.1 > 0 && ((r.2.1 == "mwa") == (r.2.2.2 > 0))) = true := by decide +kernel']
    for series, n in COUNTS.items():
        expected = sorted(f"{series}/2009/{item}" for item in range(1, n + 1))
        lines.append(f'example : ((records.filter (·.2.1 == "{series}")).map (·.1)) = {json.dumps(expected)} '
                     ':= by decide +kernel')
    for lang, suffix in (("english", "1"), ("welsh", "2")):
        total = counts[f"original_{lang}_addresses"]
        lines.append(f"example : (records.map (·.2.2.{suffix})).sum = {total} := by decide +kernel")
    lines += [f"private def sourceIds : List Nat := {[r['source_identifier_count'] for _, r in sorted(rows.items())]}",
              (f"example : sourceIds.sum = {counts['english_source_identifiers']} ∧ "
              "sourceIds.sum = (records.map (·.2.2.1)).sum + 165 + 2 + 4 + 3 := by decide +kernel")]
    return "\n".join([*lines, *tests]) + "\n"


def report(result):
    rows = result["acts"]
    table = []
    for item, act in rows.items():
        if "welsh" not in act:
            continue
        editions = act["welsh"]["editions"]
        en, cy = editions["original"], editions["original_cy"]
        table.append(f"| [{act['title']}]({TNA}/{item}/enacted) · [CY]({TNA}/{item}/enacted/welsh) "
                     f"| {en['preamble_dates']['passed']} | {act['day']} | {act['catalogue_date']} "
                     f"| {en['metadata_enactment_date']} | {cy['metadata_enactment_date']} "
                     f"| {act['welsh']['shared_addresses']:,} |")
    return f"""# Original UK primary legislation for 2009

The [annual catalogue]({FEED}) returned {result['registrations']} registrations across six series. The reader verified an original English XML file for each registration and all five Welsh counterparts, {result['editions']} XML editions in total. The catalogue includes later repeals.

| Series | Registrations |
|---|---:|
| UK Public General Acts | 27 |
| UK Local Acts | 1 |
| Acts of the Scottish Parliament | 12 |
| Acts of the Northern Ireland Assembly | 9 |
| Church Measures | 2 |
| Measures of the National Assembly for Wales | 5 |

The reader found {result['original_english_addresses']:,} distinct original English provision addresses and {result['original_welsh_addresses']:,} Welsh addresses. The five bilingual pairs share {result['shared_addresses']:,} addresses, with {result['english_only']} English-only and {result['welsh_only']} Welsh-only. Matching addresses do not establish equivalent wording. Across both languages, the index reported {result['unidentified_provision_elements']} unidentified provision elements and {result['extra_variants']} additional entries at already counted addresses.

## Where the index merges distinct identifiers

The English index maps {result['english_source_identifiers']:,} distinct provision identifiers to {result['original_english_addresses']:,} normalized addresses. [Coverage](coverage.json) preserves every collision in `repeated_address_uris`. The 174 additional entries break down as follows.

| Reason | Additional entries |
|---|---:|
| Letters repeated across different Parts of an appropriation schedule | 165 |
| Labels repeated in the same parent in both original print and XML | 2 |
| Labels repeated in XML where print has consecutive numbers | 4 |
| Nested letters beneath one of those XML repeats | 3 |

In the [Appropriation (No. 2) Act 2009, Schedule 2]({TNA}/ukpga/2009/9/schedule/2/enacted), Parts 1–54, 56 and 57 each use the labels (a), (b), (c). The normalized path drops the Part, collapsing 168 identifiers to three addresses. This concerns the index. The official identifiers retain the distinct Parts.

### Duplicates present in both original formats

The [Health and Social Care (Reform) Act (Northern Ireland) 2009, Schedule 6 paragraph 3]({TNA}/nia/2009/1/schedule/6/paragraph/3/enacted) has 51 direct numbered subparagraphs. Both the original XML and [printed p. 46, PDF p. 48]({TNA}/nia/2009/1/pdfs/nia_20090001_en.pdf#page=48) show the sequence (8), (9), (9), (10). The first (9) concerns Article 18 and the second concerns Article 19. The XML distinguishes their identifiers with `9n1` and `9n2`. Both collapse to one normalized address in the provision index.

The [Banking Act 2009, section 26(3)]({TNA}/ukpga/2009/1/section/26/enacted) has two different paragraphs labelled (a) in the XML and on [printed p. 13, PDF p. 23]({TNA}/ukpga/2009/1/pdfs/ukpga_20090001_en.pdf#page=23). The XML identifiers end in `an1` and `an2`.

The `duplicate_label` records retain both entries for each case. Lean checks the duplicated labels. A bare reference to that label provides insufficient evidence to choose a unique target. This comparison concerns the original publications only. It does not determine the effect of later changes or corrections.

### Differences between XML and original print

* **Local Democracy, Economic Development and Construction Act 2009, Schedule 4 paragraph 28.** The XML uses (3) twice. [Printed pp. 112–113, PDF pp. 120–121]({TNA}/ukpga/2009/20/pdfs/ukpga_20090020_en.pdf#page=120) use (3) and (4). A separate [XML check of paragraph 28 on {AS_OF}]({TNA}/{LOCAL}/{AS_OF}/data.xml) found both (3) labels with the same word and punctuation tokens as the enacted XML. Whitespace was ignored. This is the only dated excerpt in this check. It does not establish legal status.
* **Marine and Coastal Access Act 2009.** Schedule 7 paragraph 6 repeats (2) in XML, with three corresponding nested letter collisions. [Printed p. 255, PDF p. 270]({TNA}/ukpga/2009/23/pdfs/ukpga_20090023_en.pdf#page=270) shows (2) and (3). Schedule 7 paragraph 13 and Schedule 10 paragraph 9 each repeat (5) in XML. The prints show (5) and (6) on [printed p. 259, PDF p. 274]({TNA}/ukpga/2009/23/pdfs/ukpga_20090023_en.pdf#page=274) and [printed pp. 274–275, PDF pp. 289–290]({TNA}/ukpga/2009/23/pdfs/ukpga_20090023_en.pdf#page=289).

## Welsh approval dates

Under the [Government of Wales Act 2006, section 93(2)]({welsh.AUTHORITY}/section/93/enacted), enactment involved passage by the Assembly and approval in Council. [Section 102(5) and (8)]({welsh.AUTHORITY}/section/102/enacted) made the written approval date part of the Measure and protected validity even in case of failure to comply with that recording duty. The comparison below concerns evidence of the date. It does not decide competence, validity or commencement.

| Measure and original | Passed | Approval | Catalogue | XML metadata EN | XML metadata CY | Shared addresses |
|---|---|---|---|---|---|---:|
{chr(10).join(table)}

All five catalogue `CreationDate` and XML `EnactmentDate` values fall after the evidenced approval date. Four pairs of original XML preambles give matching full approval dates. The reader handles two publication differences explicitly.

* **Local Government (Wales) Measure 2009.** The English XML contains `[10 June 2009]:,`. The [English print, printed p. 1, PDF p. 4]({TNA}/mwa/2009/2/pdfs/mwa_20090002_en.pdf#page=4) gives the same date with a comma. The Welsh XML also supports that date.
* **Education (Wales) Measure 2009.** Both XML preambles omit the approval year after 9 December or 9 Rhagfyr. Their March 2010 metadata is retained. The [English print]({TNA}/mwa/2009/5/pdfs/mwa_20090005_en.pdf#page=3) and [Welsh print]({TNA}/mwa/2009/5/pdfs/mwa_20090005_we.pdf#page=3), both printed p. 1, PDF p. 3, give 9 December 2009. Both prints must agree with the passage dates and the XML month and day. The [Senedd archive](https://senedd.wales/archive/third-assembly-2007-2011/legislation-third-assembly/education-wales-measure-2009/) independently records that full date. The archive is contextual and outside the replay.

## Evidence boundary and replay

[Sources](sources.json) records the official XML captures and seven print controls. [Coverage](coverage.json) stores each original address count and a SHA-256 digest of sorted addresses, one per line with a final newline. The common index walks provision nodes and can reconstruct nested addresses. A distinct address may refer to a subsection, paragraph or enclosing provision. The count cannot measure separate legal rules or establish how many are in force on {AS_OF}.

Python checks the catalogue, file digests, selectors, titles, metadata, approval preambles, original print extracts and provision addresses. [Lean](Checked.lean) checks the supplied registration lists, uniqueness, address totals, bilingual partitions, valid calendar dates and date comparisons. It proves the conditions for accepting concordant date evidence and the inability of the two incomplete approval fragments alone to supply a date. Extraction and the legal interpretation of those inputs remain outside Lean. No commencement, amendment, repeal or current-law assessment follows.

From the repository root with the official cache, Poppler and the project Lean toolchain installed, replay offline into a fresh output directory.

```sh
uv run --offline --python 3.12 --with duckdb==1.4.4 python -B -m audit.originals_2009 \\
  --expect {OUTPUT} --output .audit-cache/primary-cohorts/2009/replay
```

The optional `--collect` switch fills missing source inputs under the shared request lock. It is separate from strict replay.
"""


def verify_files(work, expected):
    for path in work.iterdir():
        recorded = expected / path.name
        require(recorded.is_file() and recorded.read_bytes() == path.read_bytes(), f"Different 2009 {path.name}")


def run(output=OUTPUT, expected=None):
    if expected:
        captures = read(expected / "sources.json")
        captures.pop("prints")
        captures.pop("dated_excerpt")
    else:
        captures = read(INTAKE)
    sources = OfficialSources(CACHE / "official", offline=True)
    rows = originals(sources, captures)
    counts = totals(rows)
    require(counts["english_entries_without_id"] == counts["unidentified_provision_elements"] == 0
            and counts["extra_variants"] == counts["english_source_identifiers"] - counts["original_english_addresses"] == 174,
            "Review source identifier coverage")
    repeated = {addr: n for row in rows.values() for addr, n in row["repeated_addresses"].items()}
    require(repeated == {DOUBLE: 2, BANK: 2, **{f"ukpga/2009/9/schedule/2/{c}": 56 for c in "abc"},
                         **{f"{parent}/{record[0]}": 2 for parent, record in PAIRS.items()},
                         **{f"ukpga/2009/23/schedule/7/paragraph/6/2/{c}": 2 for c in "abc"}},
            "Unexpected normalized address collisions")
    require(counts["shared_addresses"] == counts["original_welsh_addresses"]
            and counts["welsh_only"] == counts["english_only"] == 0, "Review bilingual address differences")
    prints = {}
    for r in rows.values():
        if "print" in r:
            prints[r["print"]["url"]] = r["print"]["sha256"]
        if "welsh" in r:
            require(all(r["day"] < v["metadata_enactment_date"] == r["catalogue_date"]
                        for v in r["welsh"]["editions"].values()), "Review Welsh metadata dates")
            for edition in r["welsh"]["editions"].values():
                if control := edition.get("print"):
                    prints[control["url"]] = control["sha256"]
    require(len(prints) == len(PRINTS) and len(sources.used) == counts["editions"] + 2,
            "Incomplete source controls")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        json_file(work / "sources.json", {**captures, "prints": prints,
                                         "dated_excerpt": rows["ukpga/2009/20"]["dated_paragraph_28"]})
        path = work / "Checked.lean"
        path.write_text(proof(rows))
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        result = {**intake_header(), "series": COUNTS, **counts, "acts": rows, "in_force_denominator": None,
                  "proof_sha256": digest(path), "source_sha256": digest(work / "sources.json"),
                  "official_source_hashes": dict(sorted((sources.used | prints).items())),
                  "dependencies": {str(p): digest(p) for p in DEPENDENCIES}}
        json_file(work / "coverage.json", result)
        (work / "README.md").write_text(report(result))
        if expected:
            verify_files(work, expected)
        output.mkdir(exist_ok=True)
        for file in work.iterdir():
            file.replace(output / file.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--collect", action="store_true")
    mode.add_argument("--expect", type=Path)
    args = parser.parse_args()
    if args.collect:
        collect()
    result = run(args.output, args.expect)
    print(totals(result["acts"]))
