"""Check the source facts for selected appointments and their transitions."""

import argparse
import json
import re
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML, read_document
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import OUTPUT, RECOVERED, read_order, require, text
from .sources import CACHE, LEG, OfficialSources, identifier

LEAN = Path("UKLaw/Legislation/AppointmentTransitionSources.lean")
RECEIPT = OUTPUT / "transitions.json"
LEDGER = OUTPUT / "appointments.json"


def build(sources: OfficialSources) -> tuple[dict, str]:
    original = json.loads(LEDGER.read_bytes())
    orders = {o["item"]: o for o in original["orders"]}
    checks = []
    named_days = {}

    def clauses(item: str, selected: dict[str, str]):
        order = read_order(sources, item, *RECOVERED[item])
        require(order.capture.digest == orders[item]["order_xml"]["sha256"], f"Order source differs at {item}")
        for path, phrase in selected.items():
            words = order.at(path)
            require(phrase in words, f"Reviewed transition wording differs at {item}/{path}")
            checks.append({"item": item, "clause": path, "url": order.capture.url,
                           "sha256": order.capture.digest, "wording": words})
        return order

    def day(name: str, value: str, evidence: str) -> None:
        named_days[name] = {"day": value, "basis": evidence}

    witness = clauses("ssi/2026/136", {
        "regulation/2/2": "under the age of 16 on the date of commencement of the proceedings",
        "regulation/2/3/a": "first date on which an accused in the proceedings appears on petition",
        "regulation/2/3/b": "where no accused in the proceedings appears on petition, on the first date on which an indictment is served on any of the accused",
        "regulation/3": "Section 1 of the Act applies in accordance with regulation 2 only",
        "regulation/3/a": "where any accused in the proceedings first appears on petition on or after",
        "regulation/3/b": "where no accused appears on petition, an indictment is served on any accused in the proceedings on or after",
    })
    for name, leaf in [("petitionCutoff", "a"), ("indictmentCutoff", "b")]:
        path = f"regulation/3/{leaf}"
        day(name, witness.timing(path, "on or after").day, f"{witness.item}/{path}")

    land = clauses("ssi/2026/368", {
        "regulation/1/1": "come into force on",
        "regulation/3": "section 12(2A) (disqualification from membership) of the 2016 Act has effect as if section 67H were in force and applied only to land to which section 67H(2) applies",
    })
    require(land.at("regulation/3").startswith("Until the coming into force of section 67H (land affected by section 67C prohibition) of the 2003 Act for all purposes"),
            "Temporary Scottish land rule has a different end condition")
    day("landRegulationsStart", land.timing("regulation/1/1").day, f"{land.item}/regulation/1/1")

    welsh = clauses("wsi/2026/78", {
        "article/5/1": "Until section 1 of the Act comes fully into force, references to “the Welsh language strategy” in section 24 of the Act are to be read as if they were references to a draft Welsh language strategy containing the matters set out in section 1(1) of the Act and prepared by the Welsh Ministers for the purpose of consultation",
        "article/5/2": "adopted by the Welsh Ministers in accordance with section 78 of the Government of Wales Act 2006",
    })
    stage = next(x for x in orders[welsh.item]["appointments"] if x["included"] == ["section/24"])
    day("welshFrameworkStart", stage["day"], f"{welsh.item}/article/2/e")

    forces = clauses("uksi/2026/14", {
        "regulation/5/1": "before the commencement date is to be treated from the commencement date as if it had been made to the Commissioner",
        "regulation/5/2": "before the commencement date, the Commissioner may begin or continue that investigation",
        "regulation/5/3": "the Commissioner may not investigate a subsequent application relating to the same complaint except in circumstances specified in regulations under section 340H(11)",
        "regulation/5/4": "prepares an annual report under section 340O(1) for the calendar year 2026",
        "regulation/5/5": "including legal proceedings) done or which, at the commencement date, is in the process of being done by or in relation to the Ombudsman",
        "regulation/5/6": "so far as is necessary for the purposes of or in consequence of these Regulations",
        "regulation/5/7": "property, rights and liabilities of the Ombudsman immediately before the commencement date transfer to the Commissioner",
    })
    stage = next(x for x in orders[forces.item]["appointments"] if x["included"] == ["section/2"])
    day("forcesChangeover", stage["day"], f"{forces.item}/regulation/2")

    employment = clauses("uksi/2026/1293", {
        "regulation/5/1": "The Employment Rights Act 2025 (Commencement No. 5 and Transitional Provisions) (Amendment) Regulations 2026 are amended as follows",
        "regulation/5/2": "in the column 2 entry that corresponds to regulation 17(1) of the Cross-border Railway Services (Working Time) Regulations 2008, omit the words",
    })
    older = sources.document("uksi/2026/954", "made")
    before_doc = read_document(older, "made", include_prospective=True, include_act_citations=True)
    legal = {p.source.path.removeprefix(before_doc.act + "/"): p.text for p in before_doc.passages if not p.source.path.endswith("/schedule")}
    require("do not apply in any case where the relevant date occurs before" in legal["regulation/4/1"] and
            "corresponding second column" in legal["regulation/4/2/a"], "Revised transitional rule in S.I. 2026/954")
    cutoff, = printed_date(legal["regulation/4/1"])
    rows = [[text(c) for c in r.findall(HTML + "td")] for r in older.root.iter(HTML + "tr")]
    row, = [r for r in rows if len(r) == 2 and r[0].startswith("Regulation 17 (1) of the Cross-border Railway Services (Working Time) Regulations 2008")]
    omit, = re.findall(r"omit the words “([^”]+)”", employment.at("regulation/5/2"))
    require(row[1].count(" " + omit) == 1, "The deletion no longer uniquely addresses the print wording")
    day("tribunalTransitionCutoff", cutoff, "uksi/2026/954/regulation/4/1")
    correction = {"source": {"url": older.url, "sha256": older.digest}, "row_title": row[0],
                  "original": row[1], "omit": omit, "after_omission": row[1].replace(" " + omit, ""),
                  "authority": employment.capture.url, "authority_sha256": employment.capture.digest,
                  "authority_clause": "regulation/5/2", "effect_day": None}
    # Check that the paragraph 17(1) complaint is about failure to permit a
    # right in both the original and the dated, revised official source.
    compared = []
    for version in ("made", original["as_of"]):
        capture = sources.document("uksi/2008/1660/regulation/17", version)
        doc = read_document(capture, original["as_of"], include_prospective=True)
        wording = " ".join(p.text for p in doc.passages if p.source.path == "uksi/2008/1660/regulation/17/1")
        require("refused to permit the worker to exercise any right" in wording and "payment" not in wording,
                f"The railway complaint's operative trigger changed in {version}")
        compared.append({"url": capture.url, "sha256": capture.digest, "wording": wording})
    correction["complaint_provision_versions"] = compared
    schedule_url = older.url.replace("/made/data.xml", "/schedule/data.xml")
    schedule = sources.read(schedule_url)
    schedule_rows = [[text(c) for c in r.findall(HTML + "td")] for r in schedule.root.iter(HTML + "tr")]
    require(row in schedule_rows and schedule.root.get("DocumentURI", "").endswith("/made"),
            "The undated schedule no longer shows the original version of the row")
    correction["published_schedule"] = {"url": schedule.url, "sha256": schedule.digest, "edition": "made"}
    partial_starts = []

    def earlier(item: str, prefix: str, selected: dict[str, tuple[str, str]], relative: bool = False) -> str:
        order = sources.document(item, "made")
        document = read_document(order, "made", include_prospective=True, include_act_citations=True)
        passages = {p.source.path.removeprefix(item + "/"): p.text for p in document.passages}
        date_wording = passages[prefix]
        if relative:
            require("on the day after the day on which these Regulations are made" in date_wording,
                    f"Earlier commencement wording differs at {item}/{prefix}")
            audit_day = date.fromisoformat(original["as_of"])
            _, anchors = official_evidence(sources, {order.url: order.digest}, audit_day)
            made, _ = verified_making_day(anchors[item], audit_day)
            if made is None:
                raise ValueError(f"Earlier making date remains unverified at {item}")
            start_day = (made + timedelta(days=1)).isoformat()
        else:
            require("come into force on " in date_wording, f"Unresolved earlier start at {item}/{prefix}")
            start_day, = printed_date(date_wording)
        for leaf, (target, qualified_wording) in selected.items():
            words = passages[leaf]
            require(qualified_wording in words, f"Earlier appointment scope differs at {item}/{leaf}")
            partial_starts.append({"url": order.url, "sha256": order.digest, "day": start_day,
                                   "clause": leaf, "target": target, "wording": words,
                                   "date_clause": prefix, "date_wording": date_wording})
        return start_day

    crime_prefix = "regulation/2/1"
    crime_day = earlier("uksi/2026/689", crime_prefix, {
        crime_prefix + "/z1": ("ukpga/2026/20/section/219/3", "section 219(3) (electronic monitoring of compliance with order: England and Wales)"),
        crime_prefix + "/z3": ("ukpga/2026/20/section/226/4", "section 226(4) (appeal against youth diversion order etc), in so far as it extends to England and Wales and Scotland"),
        crime_prefix + "/z5": ("ukpga/2026/20/section/229", "section 229 (rules of court about anonymity for respondents), in so far as it extends to England and Wales and Scotland"),
    })
    day("youthDiversionEarlierStart", crime_day, "uksi/2026/689/regulation/2/1")
    employment_prefix = "regulation/2/18"
    job_day = earlier("uksi/2026/3", "regulation/2/1", {
        employment_prefix + "/a": ("ukpga/2025/36/section/58/1", "to the extent that it relates to the provisions specified in sub-paragraphs (b) and (c)"),
        employment_prefix + "/b": ("ukpga/2025/36/section/58/2", "for the purposes of making regulations under section 136A of the 1992 Act"),
        employment_prefix + "/c": ("ukpga/2025/36/section/58/5", "for the purposes of making an order under section 286 of the 1992 Act"),
    }, relative=True)
    day("tradeUnionRightsEarlierStart", job_day, "uksi/2026/3/regulation/2/1")
    dated = []
    for act, section, citations in [
        ("ukpga/2026/20", 219, ("S. 219(3) in force at 29.6.2026", "S.I. 2026/689")),
        ("ukpga/2026/20", 226, ("S. 226(4) in force at 29.6.2026 for E.W.S.", "S.I. 2026/689")),
        ("ukpga/2026/20", 229, ("S. 229 in force at 29.6.2026 for E.W.S.", "S.I. 2026/689")),
        ("ukpga/2025/36", 58, ("S. 58(2) in force at 6.1.2026 for specified purposes", "S.I. 2026/3")),
        ("asc/2025/2", 1, ("S. 1(4) in force at 8.7.2025 for specified purposes", "see s. 56(1)(c)")),
    ]:
        path = f"{act}/section/{section}"
        capture = sources.document(path, original["as_of"])
        notes = [text(p) for p in capture.root.iter(LEG + "Commentary") if p.get("Type") == "I"]
        require(any(all(fragment in note for fragment in citations) for note in notes),
                f"The date-specific commencement note in {path} differs from the checked starting orders")
        node, = [p for p in capture.root.iter(LEG + "P1") if identifier(p.get("IdURI", "")) == path]
        dated.append({"url": capture.url, "sha256": capture.digest, "provision": path,
                      "commencement_notes": notes, "document_restrict_start_date": capture.root.get("RestrictStartDate"),
                      "section_restrict_start_date": node.get("RestrictStartDate"),
                      "subsections_with_explicit_date": [{"path": identifier(x.get("IdURI", "")), "date": x.get("RestrictStartDate")}
                                                        for x in node.iter(LEG + "P2") if x.get("RestrictStartDate")]})
    output = {"appointments_sha256": digest(LEDGER), "clause_checks": checks, "dates": named_days,
              "railway_transition_correction": correction, "earlier_starts": partial_starts,
              "dated_provision_captures": dated}
    dates = "\n".join(f"def {name} : PlainDate := {day_term(c['day'])}" for name, c in named_days.items())
    strings = "\n".join(f"def {name} : String := {json.dumps(value, ensure_ascii=False)}" for name, value in
                        [("railwayOriginal", correction["original"]), ("railwayOmission", omit),
                         ("railwayAfterOmission", correction["after_omission"])])
    lean = f"""-- Generated by python -m audit.appointment_transitions --write.
import UKLaw.Core

namespace UKLaw.AppointmentTransitionSources

open Std.Time

{dates}

{strings}

end UKLaw.AppointmentTransitionSources
"""
    return output, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the checked source facts")
    args = parser.parse_args()
    result, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text() == lean, "Lean transition source facts differ from their checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(RECEIPT, result)
    else:
        require(json.loads(RECEIPT.read_bytes()) == result, "Transition evidence differs from its capture")
    print(f"Verified {len(result['clause_checks'])} operative passages, {len(result['dates'])} dates and the railway table correction.")


if __name__ == "__main__":
    main()
