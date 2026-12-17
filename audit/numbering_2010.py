"""Find repeated statutory labels under an XML parent, retaining every occurrence."""

import argparse
import itertools
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010 as inventory
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .provision_assessment import pinned, publication
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = inventory.ROOT / "numbering"
ACT, ORDER = "asp/2010/3", "ssi/2010/345"
PRINT = inventory.WORK / "2010/labels/asp_20100003_en.pdf"
URL = f"{TNA}/{ACT}/pdfs/{PRINT.name}"
SHA = "451ad26fb67c3879a49e8786896a1cff7680627f30f25db87c49d16c06f5995c"
LEVELS = {LEG + f"P{i}" for i in range(1, 8)}
FILES = (Path("UKLaw/Legislation/RegisterScotland2010.lean"), Path("audit/numbering_2010.py"),
         inventory.OUTPUT / "sources.json", inventory.ROOT / "editions/dated-sources.json",
         Path("audit/primary_cohort.py"), Path("audit/provision_assessment.py"), Path("audit/remote_gambling_2014.py"))


def normalized(node):
    return " ".join(" ".join(node.itertext()).split()).replace("’", "'")


def repeated(doc):
    for parent in doc.root.iter():
        seen = defaultdict(list)
        for i, child in enumerate(parent):
            if child.tag not in LEVELS or not child.get("IdURI"):
                continue
            number = child.find(LEG + "Pnumber")
            if number is None:
                continue
            label = "".join(number.itertext()).strip()
            if label:
                seen[child.tag, label].append((i, child))
        for (tag, label), entries in seen.items():
            if len(entries) < 2:
                continue
            yield {"level": tag.removeprefix(LEG), "label": label,
                   "adjacent": all(j == i + 1 for (i, _), (j, _) in itertools.pairwise(entries)),
                   "occurrences": [{"position": i + 1, "uri": node.get("IdURI"), "id": node.get("id"),
                                    "text": normalized(node)[:170]} for i, node in entries]}


def register_limbs(doc):
    clause, = [e for e in doc.root.iter(LEG + "P2") if e.get("IdURI", "").endswith("/section/14/4")]
    children = list(clause.iter(LEG + "P3"))
    labels = [normalized(c.find(LEG + "Pnumber")) for c in children]
    wording = [normalized(c.find(LEG + "P3para")) for c in children]
    require(labels == ["a", "a"] and len(set(wording)) == 2 and
            wording[0].startswith("as soon as reasonably practicable notify") and
            wording[1].startswith("if it is appropriate to do so, issue at the same time"),
            "Review section 14(4) labels and duties")
    words = authority_passages(doc, ACT)[0]
    require(all("subsection (4)(a)" in words["section/14/" + k] for k in ("5/b", "6"))
            and "Scottish Ministers may by order appoint" in words["section/43/3"],
            "Review both cross-references and the appointing power")
    return {"labels": labels, "wording": wording, "uris": [x.get("IdURI") for x in children]}


def appointment(sources):
    order = sources.document(ORDER, "made")
    recital, = order.root.iter(LEG + "SecondaryPreamble")
    require("43(3) of the Tobacco and Primary Medical Services (Scotland) Act 2010" in normalized(recital),
            "Wrong enabling provision")
    text = normalized(order.root.find('.//*[@id="article-2"]'))
    require("column 1" in text and "day specified in column 3" in text and
            "purpose is specified in column 4" in text and "only for that purpose" in text,
            "Review the appointment table")
    rows = [[normalized(c) for c in line] for line in order.root.iter() if line.tag.endswith("}tr")]
    row, = [r for r in rows if r and r[0] == "Section 14"]
    require(row == ["Section 14", "Changes to and removal from the Register", "1st April 2011", ""],
            "Appointment date or scope differs")
    controls = changes(sources, feed_for(sources, ORDER), ORDER)
    other = [(r["type"], r["affected_label"]) for r in controls if r["type"] != "coming into force"]
    require(len(controls) == 8 and sorted(other) == [
        ("revoked", "art. 3"), ("revoked", "art. 4"), ("words substituted", "art. 4")],
        "Review subsequent order changes")
    acts = changes(sources, feed_for(sources, ACT), ACT)
    start, = [r for r in acts if r["type"] == "coming into force" and r["affected_label"] == "s. 14"]
    stage, = start["stages"]
    require(stage["day"] == "2011-04-01" and stage["qualification"] == "whole" and start["affecting_act"] == ORDER
            and not any(r["affected_label"].startswith("s. 14(4)") for r in acts), "Check s14 effects")
    return {"item": ORDER, "url": order.url, "sha256": order.digest, "clause": "article/2", "schedule": row,
            "day": stage["day"], "scope": stage["qualification"], "effect": start["id"], "controls": other}


def register(sources):
    old, new = (sources.document(ACT, version) for version in ("enacted", str(AS_OF)))
    original, dated = register_limbs(old), register_limbs(new)
    require(original["wording"] == dated["wording"] and digest(PRINT) == SHA, "Different limbs or print")
    page = subprocess.check_output(["pdftotext", "-layout", "-f", "9", "-l", "9", str(PRINT), "-"]).decode()
    flat = " ".join(page.split())
    match = re.search(r"under this section, they must— \(a\) (.*?) \(a\) (.*?) \(5\) The Scottish Ministers", flat)
    require(flat.startswith("6 Tobacco and Primary Medical Services (Scotland) Act 2010") and match
            and list(match.groups()) == original["wording"], "Review both labels in the original print")
    resources = sources.read(f"{TNA}/{ACT}/resources")
    links = [n.get("href") for n in resources.root.find('.//*[@id="content"]').iter() if n.get("href", "").endswith(".pdf")]
    require(links == [URL.removeprefix(TNA), "/asp/2010/3/pdfs/aspen_20100003_en.pdf"]
            and not any(list(d.root.iter(META + "CorrectionSlip")) for d in (old, new)), "Check correction slips")
    variants = publication(new, ACT, True)[ACT + "/section/14/4/a"]
    require(len(variants) == 2 and [v["uri"] for v in variants] == dated["uris"] and
            all(v["extent"] == ("scotland",) and v["readings"][2] == "displayedWording" for v in variants),
            "Review both dated Scottish variants")
    return {"as_of": str(AS_OF), "act": ACT, "address": ACT + "/section/14/4", "original": original,
            "dated": dated, "print": {"url": URL, "sha256": SHA, "printed_page": 6, "pdf_page": 9},
            "extent": "scotland", "appointment": appointment(sources), "references": ["14(5)(b)", "14(6)"]}


def verify(sources):
    manifest = inventory.read(FILES[2])
    dates = inventory.read(FILES[3])
    cases, documents = [], 0
    for owner, row in sorted((manifest["acts"] | manifest["measures"]).items()):
        refs = [row["original"]]
        if dates["by_act"][owner].get("sha256"):
            refs.append(dates["by_act"][owner])
        if owner in manifest["measures"]:
            refs.extend([row["original_cy"], row["dated_cy"]])
        for ref in refs:
            doc = pinned(sources, ref)
            documents += 1
            cases.extend({"owner": owner, "url": doc.url, **hit} for hit in repeated(doc))
    require(documents == 193, "Review scope of numbering check")
    return {"documents": documents, "groups": len(cases), "candidates": cases, "scottish_register": register(sources),
            "groups_per_act": dict(Counter(c["owner"] for c in cases)),
            "source_hashes": dict(sorted(sources.used.items())), "dependencies": {str(p): digest(p) for p in FILES}}


def proof(result):
    lines = ["import UKLaw.Legislation.RegisterScotland2010", "open UKLaw.Legislation.RegisterScotland2010",
             "set_option maxHeartbeats 0"]
    for row in result["candidates"]:
        k = json.dumps(row["label"], ensure_ascii=False)
        entries = [f'⟨{k}, {json.dumps(x["text"], ensure_ascii=False)}⟩' for x in row["occurrences"]]
        lines.append(f'example : resolve [{", ".join(entries)}] {k} = none := by decide +kernel')
    lines += ["example : wholeStart 14 ⟨2011, 4, 1, by decide⟩ \"\" = some ⟨2011, 4, 1, by decide⟩ := by decide +kernel"]
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "sources.json", data)
        if expected:
            require(all((expected / f.name).read_bytes() == f.read_bytes() for f in work.iterdir()),
                    "Numbering proof or receipt changed")
        output.mkdir(exist_ok=True)
        for f in work.iterdir():
            f.replace(output / f.name)
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["groups"])
