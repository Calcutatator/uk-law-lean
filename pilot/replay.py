"""Generate a Lean certificate from two published versions of one UK provision."""

from datetime import date
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
from urllib.parse import urlsplit
from urllib.request import Request, urlopen
from xml.etree import ElementTree as ET


BASE = "https://www.legislation.gov.uk/"
BEFORE = "2023-06-19"
AFTER = "2024-10-14"
SCHEDULE = "ukpga/2016/25/schedule/6"
TARGET = "ukpga/1996/16/section/12A/2012-11-22/data.xml"
EFFECTS = "changes/affected/ukpga/1996/16/affecting/ukpga/2011/13/data.feed"
NS = {
    "leg": "http://www.legislation.gov.uk/namespaces/legislation",
    "ukm": "http://www.legislation.gov.uk/namespaces/metadata",
    "html": "http://www.w3.org/1999/xhtml",
}
DELEGATE_CELL_PREFIXES = (
    "The person who is the appropriate deputy chief constable",
    "The person holding the rank of assistant chief constable designated",
)
SECTION_REF = re.compile(r"\bsection (\d+[A-Z]*)\((\d+)\) of (?:the (.+)|that Act)\.$")


def fetch_xml(path):
    url = BASE + path
    request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Pilot/0.1"})
    try:
        with urlopen(request, timeout=15) as response:
            data = response.read()
        return ET.fromstring(data), f"-- {url}\n-- SHA-256 {sha256(data).hexdigest()}"
    except (OSError, ET.ParseError) as error:
        raise ValueError(f"{url}: {error}") from error


def find(element, path):
    result = element.find(path, NS)
    if result is None:
        raise ValueError(f"Missing XML element {path}")
    return result


def plain_text(element):
    return " ".join("".join(element.itertext()).split())


def omission_record(target, changes):
    section = find(target, ".//leg:P1[@id='section-12A']")
    section_uri = section.attrib["IdURI"]
    paragraph = plain_text(find(section, "leg:P1para/leg:Text"))
    if set(paragraph.replace(" ", "")) != {"."}:
        raise ValueError("The archived target is expected to be an omission stub")

    number = find(section, "leg:Pnumber")
    effect_id = find(number, "leg:CommentaryRef").attrib["Ref"]
    effect = find(changes, f".//ukm:Effect[@EffectId='{effect_id}']")
    if effect.get("Type") != "omitted" or effect.get("Applied") != "true":
        raise ValueError("The linked change is expected to be an applied omission")
    affected = find(effect, "ukm:AffectedProvisions")
    find(affected, f".//ukm:Section[@URI='{section_uri}']")
    in_force = find(effect, "ukm:InForceDates/ukm:InForce[@Qualification='wholly in force']")
    effective_on = date.fromisoformat(in_force.attrib["Date"])

    # The repealing Act also contains the replacement provision in this case.
    titles = {}
    for role in ("Affected", "Affecting"):
        title = plain_text(find(effect, f"ukm:{role}Title"))
        uri = urlsplit(effect.attrib[f"{role}URI"])
        titles[title] = uri.path.removeprefix("/id/")
    omitted_act = titles[plain_text(find(effect, "ukm:AffectedTitle"))]
    return titles, omitted_act, plain_text(number), effective_on


def delegate_citations(root, snapshot_date, titles):
    schedule = find(root, ".//leg:Schedule[@id='schedule-6']")
    if urlsplit(schedule.attrib["DocumentURI"]).path != f"/{SCHEDULE}/{snapshot_date}":
        raise ValueError(f"Expected a Schedule 6 snapshot dated {snapshot_date}")
    part = find(schedule, ".//leg:Part[@id='schedule-6-part-1']")
    cells = [plain_text(cell) for cell in part.iter(f"{{{NS['html']}}}td")]
    references = []
    act = None
    for prefix in DELEGATE_CELL_PREFIXES:
        matches = [cell for cell in cells if cell.startswith(prefix)]
        if len(matches) != 1:
            raise ValueError(f"Expected one table cell starting with {prefix!r}")
        match = SECTION_REF.search(matches[0])
        if match is None:
            raise ValueError(f"No section reference found in {matches[0]!r}")
        section, subsection, title = match.groups()
        # In the second selected cell, “that Act” refers to the first one.
        if title is not None:
            act = titles.get(title)
        if act is None:
            raise ValueError(f"Could not resolve the Act in {matches[0]!r}")
        references.append((act, section, int(subsection)))
    return references


def lean_citations(references):
    return "[" + ", ".join(
        f"⟨{json.dumps(act)}, {json.dumps(section)}, {subsection}⟩"
        for act, section, subsection in references
    ) + "]"


def main():
    before_xml, before_source = fetch_xml(f"{SCHEDULE}/{BEFORE}/data.xml")
    after_xml, after_source = fetch_xml(f"{SCHEDULE}/{AFTER}/data.xml")
    target_xml, target_source = fetch_xml(TARGET)
    changes_xml, changes_source = fetch_xml(EFFECTS)
    titles, omitted_act, omitted_section, effective_on = omission_record(target_xml, changes_xml)
    before_refs = delegate_citations(before_xml, BEFORE, titles)
    after_refs = delegate_citations(after_xml, AFTER, titles)

    model = Path(__file__).with_name("Check.lean").read_text(encoding="utf-8")
    print("-- Source: The National Archives (legislation.gov.uk).")
    print("-- Contains public sector information licensed under the Open Government Licence v3.0.")
    print("-- https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/")
    print(before_source, after_source, target_source, changes_source, sep="\n")
    print(model)
    print(f"""
def policeActOmission : Omission :=
  ⟨{json.dumps(omitted_act)}, {json.dumps(omitted_section)}, {effective_on:%Y%m%d}⟩

def beforeCorrection : List Citation := {lean_citations(before_refs)}
def afterCorrection : List Citation := {lean_citations(after_refs)}

theorem beforeCorrectionCitesOmittedSection :
    citationsToOmittedSection {BEFORE.replace('-', '')} policeActOmission beforeCorrection =
      [⟨"ukpga/1996/16", "12A", 1⟩, ⟨"ukpga/1996/16", "12A", 2⟩] := by decide

theorem afterCorrectionCitesReplacement :
    afterCorrection = [⟨"ukpga/2011/13", "41", 1⟩, ⟨"ukpga/2011/13", "41", 5⟩] := by decide

theorem afterCorrectionHasNoCitationToThatOmission :
    citationsToOmittedSection {AFTER.replace('-', '')} policeActOmission afterCorrection = [] := by decide

#print axioms beforeCorrectionCitesOmittedSection
#print axioms afterCorrectionCitesReplacement
#print axioms afterCorrectionHasNoCitationToThatOmission
""")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError) as error:
        sys.exit(f"Could not build the pilot certificate: {error}")
