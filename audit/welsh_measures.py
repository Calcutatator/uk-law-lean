"""Capture bilingual Assembly Measures independently of the Acts pipeline."""

import argparse
import json
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.error import HTTPError

from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import effects_in_entry, read_page
from .primary_cohort_sources import CATALOGUE, feed_for, manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .published_inventory import catalogue_entries, read_pages
from .recovered_appointments import require
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources, xml_url

WORK = CACHE / "welsh-measures"
DC = "{http://purl.org/dc/elements/1.1/}"
LANG = "{http://www.w3.org/XML/1998/namespace}lang"
AUTHORITY = f"{TNA}/ukpga/2006/32"
DEPENDENCIES = tuple(map(Path, (
    "audit/welsh_measures.py", "audit/published_inventory.py", "audit/primary_cohort_sources.py",
    "audit/collect_effects.py", "audit/primary_commencement.py", "audit/provision_commencement.py",
    "audit/sources.py", "audit/recovered_appointments.py", "audit/bulk_inputs.py", "audit/bulk.py",
    "UKLaw/Interpretation/PrimaryInventory.lean", "UKLaw/Interpretation/Scope.lean", "UKLaw/Core.lean",
    "UKLaw/Interpretation/Commencement.lean", "UKLaw/SourceDates.lean",
)))
VERSIONS = {
    "original": "enacted", "original_cy": "enacted/welsh",
    "dated": str(AS_OF), "dated_cy": f"{AS_OF}/welsh",
}
MONTHS = {
    "en": ["January", "February", "March", "April", "May", "June",
           "July", "August", "September", "October", "November", "December"],
    "cy": ["Ionawr", "Chwefror", "Mawrth", "Ebrill", "Mai", "Mehefin",
           "Gorffennaf", "Awst", "Medi", "Hydref", "Tachwedd", "Rhagfyr"],
}
PREAMBLES = {
    "en": r"This Measure, passed by the National Assembly for Wales on (.+?) "
          r"and approved by [Hh]er Majesty in Council on (.+?), enacts the following provisions",
    "cy": r"Mae'r Mesur hwn, a basiwyd gan Gynulliad Cenedlaethol Cymru ar (.+?) "
          r"ac a gymeradwywyd gan Ei Mawrhydi yn Ei Chyngor ar (.+?), yn deddfu'r darpariaethau a ganlyn",
}


def published(year):
    return Path(f"results/{AS_OF}/primary-{year}/welsh-measures")


def catalogue(year):
    with CATALOGUE.open(encoding="utf-8") as file:
        items = [r for r in map(json.loads, file) if r["year"] == year and r["series"] == "mwa"]
    require(items and len(items) == len({r["act"] for r in items}), "Missing or duplicate Welsh Measures")
    return {r["act"]: r for r in items}


def blank(year, items):
    return {"year": year, "as_of": str(AS_OF), "catalogue_sha256": digest(CATALOGUE),
            "measures": {k: {} for k in items}}


def collect(year):
    sources = OfficialSources(CACHE / "official")
    work = WORK / str(year)
    work.mkdir(parents=True, exist_ok=True)
    path = work / "sources.json"
    initial = blank(year, catalogue(year))
    state = json.loads(path.read_bytes()) if path.exists() else initial
    require(dict(state, measures={k: {} for k in state["measures"]}) == initial,
            "Welsh Measure roster or capture date changed")
    for item, rec in state["measures"].items():
        for key, version in VERSIONS.items():
            url = xml_url(item, version)
            try:
                doc = read_page(sources, url)
                row = {"url": url, "sha256": doc.digest}
            except HTTPError as exc:
                if exc.code not in (404, 410):
                    raise
                row = {"url": url, "http_status": exc.code}
            if "sha256" in rec.get(key, {}):
                require(rec[key] == row, f"Source changed at {url}")
            rec[key] = row
            manifest_write(path, state)
            print(item, key, row.get("http_status", "captured"), flush=True)
        feed = feed_for(sources, item)
        if rec.get("effects", {}).get("complete"):
            require(rec["effects"] == feed, f"Effects changed at {item}")
        rec["effects"] = feed
        manifest_write(path, state)
        print(item, "effects", feed["unique_entries"], feed.get("error", ""), flush=True)
        require(not feed["access_blocked"], "Publisher declined access")
    return state


def registrations(sources, year):
    items = catalogue(year)
    first = next(iter(items.values()))["source_url"]
    require(first.startswith(f"{TNA}/primary/{year}/data.feed?results-count="), "Unexpected catalogue URL")
    pages = read_pages(sources, first)
    feed = catalogue_entries(pages, "primary", year, AS_OF)
    measures = {key: row for key, row in feed.items() if row.series == "mwa"}
    require(measures.keys() == items.keys(), "Measure roster differs from published annual pages")
    for key, registration in measures.items():
        fields = asdict(registration)
        require(all(items[key].get(k) == fields[k] for k in (
            "act", "year", "series", "catalogue", "identifier_kind", "title", "date", "source_url", "source_sha256"
        )), f"Registration differs for {key}")
    return items


def parse_day(text, language):
    if text.startswith("[") and text.endswith("]"):
        text = text[1:-1]
    day, month, year = text.split()
    require(day.isdecimal() and year.isdecimal() and len(year) == 4, "Malformed preamble date")
    return date(int(year), MONTHS[language].index(month) + 1, int(day)).isoformat()


def preamble_dates(text, language, item=None):
    simplified = text.replace("’", "'").rstrip(" :—–-")
    pattern = PREAMBLES[language]
    if item == "mwa/2011/4" and language == "cy":
        pattern = pattern.replace("Cenedlaethol", "Cendlaethol")
    match = re.fullmatch(pattern, simplified)
    require(match is not None, f"Unrecognised {language} preamble: {text}")
    passed, approved = (parse_day(t, language) for t in match.groups())
    require(passed <= approved <= str(AS_OF), "Approval chronology is inconsistent")
    return {"passed": passed, "approved_in_council": approved}


def normal(text):
    return " ".join(text.split()).replace("’", "'")


def inspect(capture, registration, key):
    item = registration["act"]
    _, year, number = item.split("/")
    version = VERSIONS[key]
    original = key.startswith("original")
    lang = "cy" if key.endswith("_cy") else "en"
    url = xml_url(item, version)
    root = capture.root
    document = url.removesuffix("/data.xml")
    require(capture.url == url and root.tag == LEG + "Legislation"
            and root.get("IdURI", "").replace("http:", "https:", 1) == f"{TNA}/id/{item}"
            and root.get("DocumentURI", "").replace("http:", "https:", 1) == document,
            f"Wrong Measure or edition at {url}")
    metadata, = root.findall(META + "Metadata")
    primary, = metadata.findall(META + "PrimaryMetadata")
    classification, = primary.findall(META + "DocumentClassification")
    require(metadata.findtext(DC + "identifier", "").replace("http:", "https:", 1) == document
            and root.get(LANG, "en") == lang and metadata.findtext(DC + "language", lang) == lang,
            f"Wrong language or metadata URI at {url}")
    for parent, name, value in (
        (classification, "DocumentCategory", "primary"), (classification, "DocumentMainType", "WelshAssemblyMeasure"),
        (classification, "DocumentStatus", "final" if original else "revised"),
        (primary, "Year", year), (primary, "Number", number),
    ):
        marker, = parent.findall(META + name)
        require(marker.get("Value") == value, f"Wrong {name} at {url}")
    title = normal(metadata.findtext(DC + "title", ""))
    en, cy = registration["title"].split(" / ")
    expected = normal(en if lang == "en" else cy)
    plain = expected.removesuffix(" (repealed)" if lang == "en" else " (diddymwyd)")
    require(title == (plain if original else expected), f"Wrong title at {url}: {title}")
    measure, = root.findall(LEG + "Primary")
    prelims, = measure.findall(LEG + "PrimaryPrelims")
    label = normal(prelims.findtext(LEG + "Number", ""))
    series = "nawm" if lang == "en" else "mccc"
    # Both abbreviations identify this series. Preserve a Welsh abbreviation
    # in an English CLML number (e.g. the Local Government Measure).
    require(label in {f"{year} nawm {number}", f"{year} mccc {number}"},
            f"Wrong Measure number at {url}: {label}")
    fields = primary.findall(META + "EnactmentDate")
    require(len(fields) <= 1, f"Ambiguous metadata date at {url}")
    metadata_day = date.fromisoformat(fields[0].attrib["Date"]).isoformat() if fields else None
    preamble, = prelims.findall(LEG + "PrimaryPreamble")
    wording = " ".join("".join(preamble.itertext()).split())
    omitted = not wording.strip(" .…")
    require(not (original and omitted), f"Missing original preamble at {url}")
    dates = None if omitted else preamble_dates(wording, lang, item)
    variant = "Gynulliad Cendlaethol Cymru" in wording
    if variant:
        long_title, = prelims.findall(LEG + "LongTitle")
        require("Gynulliad Cenedlaethol Cymru" in normal("".join(long_title.itertext())),
                f"Check Welsh long title at {url}")
    if dates:
        require(dates["approved_in_council"][:4] == year, f"Wrong approval year at {url}")
    return {"language": lang, "title": title, "clml_number": label,
            "number_in_other_language": label != f"{year} {series} {number}", "metadata_enactment_date": metadata_day,
            "preamble": wording, "preamble_dates": dates, "preamble_omitted": omitted,
            "assembly_spelling_differs_from_long_title": variant,
            "unapplied_effect_elements": len(list(primary.iter(META + "UnappliedEffect")))}


def edition(sources, registration, key, receipt):
    item = registration["act"]
    url = xml_url(item, VERSIONS[key])
    if "http_status" in receipt:
        require(receipt == {"url": url, "http_status": receipt["http_status"]}
                and receipt["http_status"] in (404, 410), f"Unsupported absence record at {url}")
        try:
            sources.read(url)
        except FileNotFoundError:
            # Offline replay verifies the stored observation and lack of a local
            # copy. No inference about continuing unavailability is possible.
            return None
        raise ValueError(f"Recorded absence contradicted by cached edition at {url}")
    doc = sources.document(item, VERSIONS[key])
    require(receipt == {"url": url, "sha256": doc.digest}, f"Edition receipt differs at {url}")
    return inspect(doc, registration, key)


def effects(sources, item, feed):
    require(feed["complete"] and feed == feed_for(sources, item), f"Effects incomplete or changed at {item}")
    types, identifiers = Counter(), set()
    for page in feed["pages"]:
        captured = sources.read(page["url"])
        require(captured.digest == page["sha256"], f"Wrong effects page at {item}")
        for entry in captured.root.findall(ATOM + "entry"):
            effect, = effects_in_entry(entry)
            require(effect.get("AffectedURI", "").replace("http:", "https:", 1) == f"{TNA}/id/{item}"
                    and effect.get("Type") and effect.get("URI"), f"Unrelated effect at {item}")
            identifiers.add(effect.attrib["URI"])
            types[effect.attrib["Type"]] += 1
    require(sum(types.values()) == feed["unique_entries"] == feed["total_reported"], "Effect count mismatch")
    return {"entries": sum(types.values()), "distinct_effect_uris": len(identifiers),
            "coming_into_force_entries": sum(n for kind, n in types.items() if kind.casefold() == "coming into force"),
            "types": dict(sorted(types.items()))}


def reconcile(registration, editions):
    originals = [editions[key] for key in ("original", "original_cy")]
    agreed = all(originals) and originals[0]["preamble_dates"] == originals[1]["preamble_dates"]
    dates = originals[0]["preamble_dates"] if agreed else None
    metadata = {k: v["metadata_enactment_date"] for k, v in editions.items() if v and v["metadata_enactment_date"]}
    created = registration["date"]
    return {
        "title": registration["title"], "catalogue_creation_date": created, "editions": editions,
        "missing_editions": [k for k, v in editions.items() if v is None],
        "original_preambles": "agree" if agreed else ("conflict" if all(originals) else "missing"),
        "original_dates": dates,
        "dated_preambles": {k: ("missing" if not v else "omitted" if v["preamble_omitted"] else
                                "unresolved" if not dates else "agree" if v["preamble_dates"] == dates else "differ")
                            for k, v in editions.items() if k.startswith("dated")},
        "catalogue_differs_from_approval": created != dates["approved_in_council"] if dates and created else None,
        "metadata_dates_differing_from_approval": (
            [k for k, d in metadata.items() if d != dates["approved_in_council"]] if dates else None
        ),
    }


def analyse(year, manifest):
    sources = OfficialSources(CACHE / "official", offline=True)
    items = registrations(sources, year)
    require(dict(manifest, measures={k: {} for k in manifest["measures"]}) == blank(year, items),
            "Wrong Welsh Measures snapshot, catalogue or roster")
    findings = {}
    counts = Counter()
    for item, registration in items.items():
        rec = manifest["measures"][item]
        require(rec.keys() == VERSIONS.keys() | {"effects"}, f"Missing or unexpected captures at {item}")
        editions = {key: edition(sources, registration, key, rec[key]) for key in VERSIONS}
        row = reconcile(registration, editions)
        summary = effects(sources, item, rec["effects"])
        findings[item] = {**row, "effects": summary}
        counts.update({
            "registrations": 1, "editions": len(editions) - len(row["missing_editions"]),
            "missing_editions": len(row["missing_editions"]),
            "bilingual_original_dates": int(row["original_preambles"] == "agree"),
            "catalogue_date_differences": int(row["catalogue_differs_from_approval"] is True),
            "measures_with_metadata_date_differences": int(bool(row["metadata_dates_differing_from_approval"])),
            "dated_preambles_omitted": sum(v == "omitted" for v in row["dated_preambles"].values()),
            "effects_pages": len(rec["effects"]["pages"]), "effect_entries": summary["entries"],
            "coming_into_force_entries": summary["coming_into_force_entries"],
        })
    return {"year": year, "as_of": str(AS_OF), "counts": dict(counts), "measures": findings,
            "in_force_denominator": None, "official_source_hashes": dict(sorted(sources.used.items())),
            "reader_hashes": {str(p): digest(p) for p in DEPENDENCIES}}


def proof(measures):
    def optional_day(day):
        return f"(some {day_term(day)})" if day else "none"

    def dates(value):
        if not value:
            return "none"
        return f"(some ({day_term(value['passed'])}, {day_term(value['approved_in_council'])}))"

    lines = ["""import UKLaw.Interpretation.PrimaryInventory

open Std.Time UKLaw.Interpretation.PrimaryInventory

abbrev Events := PlainDate × PlainDate

/-- Only the original preambles supply passage and approval. The absence
    of a matching witness leaves the date open even if CLML has metadata. -/
private def agreed : Option Events → Option Events → Option Events
  | some en, some cy =>
    if en == cy && compare en.1 en.2 != .gt then some en else none
  | _, _ => none

private def differs (answer : Option Events) (metadata : Option PlainDate) : Option Bool :=
  answer.bind fun dates => metadata.map fun d => d != dates.2

private theorem missingWelsh (en : Option Events) : agreed en none = none := by
  cases en <;> rfl

private theorem missingEnglish (cy : Option Events) : agreed none cy = none := by rfl

private theorem conflict (en cy : Events) (h : (en == cy) = false) :
    agreed (some en) (some cy) = none := by simp [agreed, h]
"""]
    for item, row in measures.items():
        en, cy = (row["editions"][k] or {} for k in ("original", "original_cy"))
        observed = dates(en.get("preamble_dates")), dates(cy.get("preamble_dates"))
        answer = row["original_dates"]
        lines += [f'example : routeName (registeredRoute "{item}" true .unverified .unverified) =',
                  '    "interpretation_act_1978_section_23b" := by decide +kernel',
                  f"example : agreed {observed[0]} {observed[1]} = {dates(answer)} := by decide +kernel"]
        labels = [row["catalogue_creation_date"], *((e or {}).get("metadata_enactment_date")
                                                   for e in row["editions"].values())]
        expected = ["none" if not (answer and d) else "some " + str(d != answer["approved_in_council"]).lower()
                    for d in labels]
        lines += [f"example : [{', '.join(map(optional_day, labels))}].map (differs {dates(answer)}) =",
                  f"    [{', '.join(expected)}] := by decide +kernel", ""]
    return "\n".join(lines)


def report(result):
    counts, year = result["counts"], result["year"]
    links = []
    notes = []
    for item, row in result["measures"].items():
        en = row["editions"]["original"] or {}
        cy = row["editions"]["original_cy"] or {}
        dates = row["original_dates"] or {}
        refs = " · ".join(f"[{language}]({TNA}/{item}/{version})"
                          for language, version in (("EN", "enacted"), ("CY", "enacted/welsh")))
        links.append(f"| {item} · {refs} | {dates.get('passed', 'open')} | {dates.get('approved_in_council', 'open')} "
                     f"| {row['catalogue_creation_date']} | {en.get('metadata_enactment_date') or '—'} "
                     f"| {cy.get('metadata_enactment_date') or '—'} | {row['effects']['entries']:,} |")
        for key, edition_row in row["editions"].items():
            ref = f"[{item} · {key}]({TNA}/{item}/{VERSIONS[key]})"
            if not edition_row:
                notes.append(f"- {ref} has no captured edition. The receipt preserves the observed HTTP status.")
                continue
            if edition_row["number_in_other_language"]:
                notes.append(f"- {ref} uses the other language’s abbreviation in the CLML number "
                             f"({edition_row['clml_number']}).")
            if edition_row["assembly_spelling_differs_from_long_title"]:
                notes.append(f"- {ref} spells the Assembly name “Cendlaethol” in the preamble and "
                             "“Cenedlaethol” in the long title.")
        for name, state in row["dated_preambles"].items():
            if state == "omitted":
                notes.append(f"- [{item} · {name}]({TNA}/{item}/{VERSIONS[name]}) has an omitted preamble.")
            if state == "differ":
                notes.append(f"- [{item} · {name}]({TNA}/{item}/{VERSIONS[name]}) has different preamble dates.")
    return f"""# Welsh Assembly Measures of {year}

The [annual catalogue]({TNA}/primary/{year}) contains {counts['registrations']} Measures. The capture holds {counts['editions']} original and dated CLML editions across English and Welsh, with {counts['missing_editions']} missing. The dated selector was {AS_OF}.

The two original preambles agree on passage and approval for {counts['bilingual_original_dates']} Measures. Under [section 93(2)]({AUTHORITY}/section/93/enacted) of the Government of Wales Act 2006 as enacted, enactment required Assembly passage and approval in Council. [Section 102(5)]({AUTHORITY}/section/102/enacted) made the recorded approval date part of the Measure. The table keeps these events separate from catalogue CreationDate and original CLML EnactmentDate values.

| Measure | Passed | Approved in Council | CreationDate | EnactmentDate EN | EnactmentDate CY | Entries |
|---|---|---|---|---|---|---:|
{chr(10).join(links)}

For {counts['measures_with_metadata_date_differences']} Measures, at least one XML metadata date differs from the approval date. These differences concern publication data. No drafting error follows from this comparison.

## Edition checks

{chr(10).join(notes) or "No additional edition differences recorded."}

## Verification boundary

The reader checks the roster against official Atom pages, verifies each XML identity, language and version, and reads passage and approval dates independently from each original preamble. [Lean](Checked.lean) checks the registration route, agreement and chronological order of those dates, and their comparison with metadata. The XML reader and the interpretation of the preamble wording remain outside the proof.

The {counts['effects_pages']} changes pages contain {counts['effect_entries']:,} entries, including {counts['coming_into_force_entries']:,} labelled coming into force. Those are publication records, including any entries with future dates. The reader does not determine appointment powers, commencement, repeal, the legal effect of an amendment, translation equivalence or how much legislation is in force.

With the captured official XML cache available, run `python -m audit.welsh_measures --year {year} --offline --expect` to regenerate the bundle in a temporary directory and compare every file. The [manifest](sources.json) records the source hashes and the [review](coverage.json) gives the per-edition evidence.
"""


def verify(year, source, output, expect=None):
    state = json.loads(source.read_bytes())
    result = analyse(year, state)
    names = ("sources.json", "coverage.json", "Checked.lean", "README.md")
    with TemporaryDirectory() as temp:
        work = Path(temp)
        json_file(work / "sources.json", state)
        require(source.read_bytes() == (work / "sources.json").read_bytes(), "Noncanonical source manifest")
        proof_file = work / "Checked.lean"
        proof_file.write_text(proof(result["measures"]), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-j1", str(proof_file)], check=True)
        (work / "README.md").write_text(report(result), encoding="utf-8")
        result["artifact_hashes"] = {name: digest(work / name) for name in names if name != "coverage.json"}
        json_file(work / "coverage.json", result)
        if expect is not None:
            for name in names:
                require((expect / name).read_bytes() == (work / name).read_bytes(),
                        f"Published Welsh Measures artifact differs at {name}")
        if output is not None and output != expect:
            output.mkdir(exist_ok=True, parents=True)
            for name in names:
                (output / name).write_bytes((work / name).read_bytes())
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--year", type=int, default=2011)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--collect", action="store_true", help="Resume collection and run the offline verification")
    mode.add_argument("--offline", action="store_true")
    parser.add_argument("--expect", action="store_true", help="Verify every published file without overwriting it")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    default = published(args.year)
    if args.collect:
        collect(args.year)
    source = default if args.expect and args.offline else WORK / str(args.year)
    expected = default if args.expect else None
    target = args.output or default
    result = verify(args.year, source / "sources.json", target, expected)
    print(json.dumps(result["counts"], indent=2))


if __name__ == "__main__":
    main()
