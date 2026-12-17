"""Recheck the kind of source and the visible wording at each reviewed occurrence."""

import argparse
import json
import subprocess
from collections import Counter
from html import escape
from pathlib import Path
from tempfile import TemporaryDirectory

from . import dundee_road_order, ni_waiting, wording_register
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_span import read
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources, identifier, xml_url

ROOT = wording_register.ROOT
REGISTER = wording_register.OUTPUT
OUTPUT = ROOT / "wording-editions"
DAY = str(AS_OF)
# These selectors use the published register order. An edit, addition or reorder
# requires a new comparison of every site, including the duplicate occurrences.
REGISTER_SHA = "77d66dfa4c218a97a389dabb6fb70a997c19c4ceccf122d2ae76fa1109ec320c"
TERMS = {
    16: "entitlement under regulation 13, Articles 5 and 19(3)",
    17: "the the relevant national authority may",
    18: "the the relevant national authority must consult",
    19: "the the relevant national authority considers",
    20: "Insolvency Act 1986 Act",
    21: "Nuclear Energy (Finance) Act 2022",
    22: "Abolition of the Right to Buy and Associated Rights (Wales) Act 2017",
    23: "making an advance application”",
    25: "GREENHOSE GAS",
    26: "the Welsh Ministers considers appropriate",
    27: "fe pe bai",
    28: ")Nid yw adran",
    29: "fel be bai",
    30: "modifications specified in subsections (2) and (3)",
    31: "section 202;",
    32: "Section 53 (contract details notices and publiction of contracts).",
    39: "Schedule 3 contain provisions",
    40: "The amendments made subsections (2) to (4)",
    41: "with respect that person and that sum",
    42: "“section 2(7)(b)(ii) or 3(6)(c)“",
    43: "“section 2(7)(b)(ii) or 3(6)(c)“",
    44: "Scottish Minsters",
    45: "Skills, Learning and Children Act 2009",
    46: "notify the person of the correction",
    47: "groundwater, or",
    48: "mentioned in paragraph (a)",
    49: "provides for the transfer of securities",
    50: "Omit Article 19 (joint committees).",
    51: "or if does not have one",
    52: "link to the Northern Ireland,",
    53: "the Schedule to this Order",
    54: "the Schedule to this Order",
    55: "is or is not to be take place",
    56: "capitals gains tax",
    57: "A order under subsection (2)",
    59: "is saving income,",
    60: "this Schedule comes into force",
    61: "has the meaning give by paragraph 10(2)",
    62: "Digital Markets, Competition and Consumer Act 2024",
    63: "Digital Markets, Competition and Consumer Act 2024",
    64: "section 409B of FSMA 2023",
    58: "is instead 30 June 2026 instead.",
}
DOUBLED = {31: "f", 46: "a", 47: "e", 48: "a", 49: "a", 50: "9"}
FILES = [Path(f"audit/{name}.py") for name in ("wording_editions", "wording_register", "tax_publications", "ni_waiting",
                                                "finance_followup_2021", "income_tax_rates", "marketing_wording_2017",
                                                "digital_markets_2024", "financial_markets_2023", "dundee_road_order",
                                                "sources", "recovered_appointments")]
TEMPLATE = Path("audit/wording_page.html")
NOTES = {
    1: "November has 30 days. The text alone cannot establish the intended deadline.",
    6: "A 2026 correction changed other words in this requirement. The repetition remains.",
    8: "The omission applies to accounting periods starting on or after 31 December 2023.",
    9: "The omission applies to accounting periods starting on or after 31 December 2023.",
    10: "The applicable accounting period depends on whether a retrospective election was made.",
    14: "This boundary transfer was checked against the made edition and an empty changes feed.",
    23: "This definition belongs to transitional licensing arrangements.",
    24: "The order sets a cessation date of 19 May 2028. The restriction depends on signs and exemptions.",
    25: "The date selector returned the made edition. The same spelling appears in print.",
    30: "The reference concerns Northern Ireland. Subsection (2) was omitted on 1 October 2009.",
    40: "The Treasury exercised this power in 2015.",
    41: "This saving concerns certain former Auditors General.",
    42: "The substitution took effect on 12 September 2015.",
    43: "The target wording differed from the quotation. The revised text shows the substitution.",
    45: "The later revocation affected article 5. This definition appears in article 1.",
    48: "The 2017 insertion has a separate rule for the accounting periods to which it applies.",
    49: "The source identifiers distinguish the paragraphs. A citation using the printed label alone is ambiguous.",
    50: "The changes to Articles 18 and 19 already took effect on 1 April 2009.",
    51: "The amending text preserves the wording. The receiving Act lost this definition in 2020.",
    52: "The 2025 application window has passed. A separate question about deadlines is excluded from the count.",
    53: "The Act’s Schedule contains the Article 8 repeal. Its timing depends on how this reference is read.",
    54: "The Act’s Schedule contains the Article 22 repeal. This repeats the same drafting issue as entry 53.",
    55: "The general start on 6 October 2011 has a qualification for earlier income tax references.",
    56: "The special measures window ended before 30 April 2024. Tax consequences may continue.",
    59: "Section 11D(1)(a) of the Income Tax Act 2007 reproduces the singular. Counted once at insertion.",
    60: "The first period ended on 31 March 2022. The reference leaves the intended starting date unresolved.",
    61: "The paragraph was wholly commenced by 1 January 2018. Both definitions refer to paragraph 10(2).",
    62: "Schedule 8A paragraph 7(2A) of the Competition Act 1998 reproduces the singular from 1 January 2025.",
    63: "Schedule 14 of the Enterprise Act 2002 reproduces the singular from 1 January 2025.",
    64: "The printed transition concerns proposals published before 1 January 2024. The default XML returns the made edition.",
    58: "The 2023 Act reproduces the wording. The date had passed by the review. Counted once at source.",
    57: "Section 67(4) commenced on 1 April 2010. The similar words in section 85(4) were repealed in 2011.",
}


def printed(module, name):
    control = module.OUTPUT / name
    receipt = module.OUTPUT / "sources.json"
    result = json.loads(json.dumps(module.verify(read(control))))
    require(result | {"proof_sha256": digest(module.OUTPUT / "Checked.lean")} == read(receipt),
            f"Different original print or change evidence at {receipt}")
    return result


def print_rows():
    dundee = printed(dundee_road_order, "scottish-effects.json")
    require(dundee["start"] <= DAY < dundee["end"] and "746 metres of thereby" in dundee["schedule_wording"],
            "Review Dundee wording or time window")
    rows = {24: {"kind": "print", "source": dundee["printed_source"], "sha256": dundee["printed_sha256"],
                 "basis": "Printed wording and the reviewed temporary period, subject to the order’s conditions"}}
    waiting = printed(ni_waiting, "capture.json")
    require(waiting["replacement_links"] == [11, 12, 13, 13, [12, 12, 12], 14], "Check road references")
    for n in range(33, 39):
        owner = "nisr/2026/142" if n == 38 else "nisr/2025/97"
        later = waiting["later_changes"][owner]
        require(waiting["starts"][owner]["day"] <= DAY and all(e["address"].startswith("Sch.") for e in later),
                "Check later amendments to the road articles")
        record = waiting["prints"][owner]
        rows[n] = {"kind": "print", "source": record["url"], "sha256": record["sha256"],
                   "basis": f'Printed article, commencement and {len(later)} later changes, all confined to schedules'
                            if later else "Printed article and commencement, no subsequent change in the reviewed feed"}
    return rows


def identity(doc, owner, version):
    require(doc.root.tag == LEG + "Legislation" and identifier(doc.root.get("IdURI", "")) == owner
            and identifier(doc.root.get("DocumentURI", "")) == owner + "/" + version,
            f"Incorrect owner or edition at {doc.url}")


def duplicate(element, symbol):
    # Only direct children of the provision paragraph can repeat sibling labels.
    labels = [text(x) for body in element for child in body for x in child if x.tag == LEG + "Pnumber"]
    require(labels.count(symbol) == 2 and [symbol, symbol] in [labels[i:i+2] for i in range(len(labels)-1)],
            "Check the adjacent labels")
    return labels


def receiving_title(sources, n, row, doc):
    evidence = read(ROOT / row["receipt"])["wording"][row["address"]]
    short_title, = [e for e in doc.root.iter() if e.get("id") == "section-340"]
    require(evidence["dated"] == {"url": doc.url, "sha256": doc.digest}
            and evidence["phrase"] == TERMS[n] and evidence["commenced"] == "2025-01-01"
            and evidence["correct_title"] == TERMS[n].replace("Consumer Act", "Consumers Act")
            and "This Act may be cited as the " + evidence["correct_title"] + "." in text(short_title),
            "Check the citation against section 340")
    address = evidence["receiving_path"]
    parts = address.split("/")
    owner = "/".join(parts[:3])
    key = "-".join(parts[3:])
    for day in (evidence["commenced"], DAY):
        target = sources.document(owner, day)
        identity(target, owner, day)
        element, = [e for e in target.root.iter() if e.get("id") == key]
        require(evidence["receiving"][day] == {"url": target.url, "sha256": target.digest}
                and identifier(element.get("IdURI", "")) == address
                and identifier(element.get("DocumentURI", "")) == f"{address}/{day}"
                and text(element).count(TERMS[n]) == 1, f"Check the receiving passage at {address} on {day}")
    return {"address": address, "editions": evidence["receiving"],
            "url": wording_register.BASE + f"{address}/{DAY}"}


def xml_row(sources, n, row, initial):
    parts = row["address"].removesuffix("/welsh").split("/")
    owner = "/".join(parts[:3])
    version = "made" if n in (14, 25, 64) else DAY
    if row["address"].endswith("/welsh"):
        version += "/welsh"
    if n <= 15:
        record = initial[row["review_id"]]
        doc = sources.read(record["evidence_url"])
        require(doc.digest == record["sha256"] and record["item"] == row["address"], "Changed initial evidence")
        phrase = record["phrase"]
    else:
        doc = sources.document(owner if n != 21 else owner + "/section/170", version)
        phrase = TERMS[n]
    identity(doc, owner, version)
    if n == 32:
        # The register's 'section53' is the label of an entry in the schedule.
        element, = [e for e in doc.root.iter(LEG + "Schedule") if "publiction" in text(e)]
    else:
        element, = [e for e in doc.root.iter() if e.get("id") == "-".join(parts[3:])]
    require(text(element).casefold().count(phrase.casefold()) == 1, f"Check wording of item {n}")
    result = {"source": doc.url, "sha256": doc.digest, "kind": "made" if version == "made" else "dated",
              "document_uri": doc.root.get("DocumentURI"), "element_id": element.get("id"), "witness": phrase}
    if n in DOUBLED:
        result["sibling_labels"] = duplicate(element, DOUBLED[n])
    if n in (62, 63):
        result["receiving"] = receiving_title(sources, n, row, doc)
    if n == 64:
        record = read(ROOT / row["receipt"])
        site, observation, url, witness = wording_register.financial_reference(record)
        require((site, observation, url, witness) == (row["address"], row["observation"], row["url"], phrase),
                "Check regulation 15 against the printed reference and receiving Act")
        hit = record["wording"]["regulation_15_2"]
        result["target"] = hit["target"]
        result["print"] = hit["print"]
    if version == "made":
        feed = feed_for(sources, owner)
        require(not changes(sources, feed, owner), "Review alterations to made-only item")
        result["basis"] = "Made XML and a complete affected-legislation feed returning zero entries"
        result["feed"] = feed
        if n == 25:
            returned = sources.read(xml_url(owner, DAY))
            identity(returned, owner, "made")
            result["dated_request_returned"] = returned.root.get("DocumentURI")
            result["basis"] += ". The dated selector also served the made edition"
    return result


def verify():
    receipt = read(REGISTER / "coverage.json")
    require(receipt["register_sha256"] == digest(REGISTER / "occurrences.json") == REGISTER_SHA, "Review register order")
    for name, sha in receipt["source_sha256"].items():
        require(digest(ROOT / name) == sha, f"Changed register source at {name}")
    rows = read(REGISTER / "occurrences.json")
    wording_register.validate(rows)
    sources = OfficialSources(CACHE / "official", offline=True)
    prints = print_rows()
    initial = {r["id"]: r for r in read(ROOT / "reviewed-evidence.json")}
    results = []
    for n, row in enumerate(rows, 1):
        checked = prints[n] if n in prints else xml_row(sources, n, row, initial)
        if n in prints:
            require(row["url"].split("#")[0] == checked["source"], "Mismatched print reference")
        results.append({"number": n, "address": row["address"], "occurrence": row["occurrence"], "label": row["label"],
                        "review_url": row["url"], "observation": row["observation"], "scope_note": NOTES.get(n), **checked})
    return {"as_of": DAY, "rows": results, "counts": dict(Counter(r["kind"] for r in results)),
            "register_sha256": REGISTER_SHA, "sources": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in [REGISTER / "coverage.json", TEMPLATE, *FILES]}}


def page_html(record):
    rows = []
    owners = set()
    names = {"dated": "Dated XML", "made": "As-made XML", "print": "Official print"}
    for r in record["rows"]:
        owners.add(tuple(r["address"].split("/")[:3]))
        source = r["review_url"] if r["kind"] == "print" else r["source"]
        require(all(link.startswith("https://www.legislation.gov.uk/") for link in (source, r["review_url"])),
                "Unexpected external link")
        note = f'<aside>{escape(r["scope_note"])}</aside>' if r["scope_note"] else ""
        link = f'<a href="{escape(source)}">{names[r["kind"]]}</a>'
        if source != r["review_url"]:
            label = "Print page" if ".pdf" in r["review_url"] else "Reviewed text"
            link += f'<a href="{escape(r["review_url"])}">{label}</a>'
        elif r["kind"] != "print":
            readable = source.removesuffix("/data.xml")
            if r["element_id"]:
                readable += "#" + r["element_id"]
            link += f'<a href="{escape(readable)}">Read provision</a>'
        if target := r.get("receiving"):
            require(target["url"] == wording_register.BASE + target["address"] + "/" + DAY,
                    "Unexpected receiving link")
            link += f'<a href="{escape(target["url"])}">Receiving Act</a>'
        rows.append(f'<tr data-kind="{r["kind"]}"><td>{r["number"]}</td>'
                    f'<td>{escape(r["label"])}<small>{escape(r["address"])}</small></td>'
                    f'<td>{escape(r["observation"])}{note}</td><td>{link}</td></tr>')
    html = TEMPLATE.read_text()
    for key, value in {"total": len(rows), "owners": len(owners), "date": record["as_of"],
                       "rows": "\n".join(rows), **record["counts"]}.items():
        html = html.replace(f"@@{key.upper()}@@", str(value))
    require("@@" not in html, "Missing register template value")
    return html


def proof(record):
    rows = record["rows"]
    lines = ["namespace WordingEditions", "", "inductive Source where", "  | dated | made | print",
             "deriving DecidableEq", "", "def evidence : List (Nat × Source) := ["]
    lines.append(",\n".join(f'  ({r["number"]}, .{r["kind"]})' for r in rows))
    lines += ["]", "def selected (s : Source) := (evidence.filter (fun row => row.2 == s)).map Prod.fst",
              "set_option maxHeartbeats 0", "",
              f"example : evidence.map Prod.fst = List.range' 1 {len(rows)} := by decide +kernel",
              "example : (evidence.map Prod.fst).Nodup := by decide +kernel"]
    for source in ("dated", "made", "print"):
        lines.append(f'example : (selected .{source}).length = {record["counts"][source]} := by decide +kernel')
    lines += ["example : (selected .made) = [14, 25, 64] := by decide +kernel",
              "example : (selected .print) = [24, 33, 34, 35, 36, 37, 38] := by decide +kernel",
              "example : 62 ∈ selected .dated ∧ 63 ∈ selected .dated := by decide +kernel",
              "example : (selected .dated).length + (selected .made).length +",
              "    (selected .print).length = evidence.length := by decide +kernel", ""]
    for r in rows:
        if labels := r.get("sibling_labels"):
            lines.append(f'example : ({json.dumps(labels)} : List String).count "{DOUBLED[r["number"]]}" = 2 '
                         ':= by decide +kernel')
    return "\n".join([*lines, "", "end WordingEditions", ""])


def report(record):
    counts = record["counts"]
    lines = ["# Which registered defects appear in dated XML?", "", f'[Search the {len(record["rows"])} findings](index.html)', "",
             (f'Of the {len(record["rows"])} occurrences in the [wording register](../wording-register/REPORT.md), '
             f'**{counts["dated"]} have a direct XML witness dated 11 December 2026**. '
             f'The remaining {counts["made"] + counts["print"]} use original evidence and later-change checks. '
             'The date is a snapshot. These categories describe how the wording was verified. '
             'Whether a rule applies to a particular person, date or territory is a separate question.'), "",
             "| Evidence | Occurrences | What the check establishes |", "| --- | ---: | --- |",
             f'| Dated XML | {counts["dated"]} | The document identifies the requested date and the cited element contains the reviewed words or adjacent repeated labels. |',
             f'| As-made XML | {counts["made"]} | The original contains the wording. The complete affected-legislation feed for each instrument returned no changes. |',
             f'| Official print | {counts["print"]} | The print and commencement evidence were rechecked alongside the recorded amendments or expiry. |', "",
             ("The dated request for the Welsh shipping regulations served a document identifying itself as the original. "
             "The review classifies it by the returned edition. Eleven later changes to the Belfast order concern schedules. "
             "The five Belfast defects are in the articles. The [Dundee order](../published-inventory/secondary-archive/2026-effects/dundee-road-order/REPORT.md) "
             "has a temporary period and separate conditions."), "",
             ("Entries 62 and 63 use “Consumer” in two citations where [section 340]"
             "(https://www.legislation.gov.uk/ukpga/2024/13/section/340/enacted) gives “Consumers”. "
             "The [print and correction slip review](../primary-2024/digital-markets/REPORT.md) confirms "
             "the citations. Both receiving Acts reproduce the singular on 1 January 2025 and 11 December 2026. "
             "Each insertion counts once at its source."), "",
             ("Entry 64 refers to section 409B of the 2023 Act in [regulation 15(2)]"
             "(https://www.legislation.gov.uk/uksi/2023/1382/pdfs/uksi_20231382_en.pdf#page=7). "
             "[Section 409B](https://www.legislation.gov.uk/ukpga/2000/8/section/409B) belongs to the 2000 Act. "
             "The [financial markets review](../primary-2023/financial-markets/REPORT.md) checks the print, "
             "as-made XML and insertion. The transition concerns proposals published before 1 January 2024."), "",
             "## Important limits", "",
             ("Some dated passages have already done their work. Entry 40 concerns an exercised power. "
             "Entry 50 gives two amendments that already changed the target. Entry 51 concerns a definition since "
             "removed from the receiving Act. Entry 52 concerns a past claims window. Entry 55 has both a general day and "
             "purpose-specific commencement evidence. Entry 56 concerns a closed special measures window. These examples illustrate "
             "why the register cannot supply a count of defects with continuing practical effects."), "",
             "## Sources in register order", "",
             ("The source column opens the checked XML or printed page. The earlier [case notes](../../../research/confirmed-errors-in-force-2026-12-11.md) "
             "explain the defects, controls and applicable dates."), "",
             "| No. | Provision | Source |", "| ---: | --- | --- |"]
    names = {"dated": "Dated XML", "made": "As-made XML", "print": "Official print"}
    for r in record["rows"]:
        url = r["review_url"] if r["kind"] == "print" else r["source"]
        extra = f' · [Receiving Act]({r["receiving"]["url"]})' if "receiving" in r else ""
        lines.append(f'| {r["number"]} | {r["label"]} | [{names[r["kind"]]}]({url}){extra} |')
    lines += ["", "## Replay", "",
              ("The [reader](../../../audit/wording_editions.py) checks the source identities, text and label evidence. "
              "The [Lean proof](Checked.lean) checks consecutive record numbers, the source partition and the six repeated "
              "label counts. The [receipt](coverage.json) links the evidence to the exact register order. "
              "Replaying uses the official cache and Poppler."), "",
              "~~~sh", ("uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.wording_editions "
              "--expect results/2026-12-11/wording-editions --output .audit-cache/replay-wording-editions"), "~~~", ""]
    return "\n".join(lines)


def run(output=OUTPUT, expected=None):
    data = verify()
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        page = work / "REPORT.md"
        page.write_text(report(data))
        html = work / "index.html"
        html.write_text(page_html(data))
        json_file(work / "coverage.json", data | {"proof_sha256": digest(lean), "report_sha256": digest(page),
                                                 "html_sha256": digest(html)})
        if expected is not None:
            for file in work.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Different {file.name}")
        if expected != output:
            output.mkdir(exist_ok=True)
            for file in work.iterdir():
                file.replace(output / file.name)
    print(data["counts"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    run(args.output, args.expect)
