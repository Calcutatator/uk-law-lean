"""Reconcile a repeated word and a stale published formula with the amending Acts."""

import argparse
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources
from .tax_insertions_2017 import CTA, named

ROOT = Path(f"results/{AS_OF}")
OUTPUT = ROOT / "tax-publications"
WORK = CACHE / "primary-cohorts/2010/patents"
FA, AMENDING = "ukpga/2025/8", "ukpga/2023/30"
SITE = "ukpga/2025/8/schedule/4/paragraph/52/3"
TARGET = "ukpga/2023/30/schedule/14/paragraph/13/11"
PHRASE = "is instead 30 June 2026 instead."
SLIPS = {
    "ukpgacs_20250008_en_001.pdf": "bdf14892799bfa4c6bcf0f6425e7eeb13934512245673d8a586e905e54f6588f",
    "ukpgacs_20250008_en_002.pdf": "32c9cccec7b181125b8151f5f86ff21cdc0cfc7d2d8705a9f3a1c59af4531868",
}
MATH = "{http://www.w3.org/1998/Math/MathML}"
MANUAL = "https://www.gov.uk/hmrc-internal-manuals/corporate-intangibles-research-and-development-manual/cird"


def extract(path, sha, page=None):
    require(digest(path) == sha, f"Recheck official print at {path}")
    pages = ["-f", str(page), "-l", str(page)] if page else []
    raw = subprocess.run(["pdftotext", "-layout", *pages, str(path), "-"],
                         check=True, capture_output=True).stdout
    return " ".join(raw.decode().split())


def print_page(doc, name, sha, page, printed, phrase):
    uri = f"{TNA}/{doc.root.get('IdURI').split('/id/')[-1]}/pdfs/{name}"
    meta, = [e for e in doc.root.iter(META + "Alternative") if e.get("URI", "").replace("http:", "https:") == uri]
    path = WORK / name
    body = extract(path, sha, page)
    require(body.count(phrase) == 1 and body.startswith(f"{printed} Finance"), f"Recheck {uri}")
    return {"url": uri, "sha256": sha, "pdf_page": page, "printed_page": printed, "bytes": path.stat().st_size,
            "metadata_bytes": int(meta.get("Size")), "phrase": phrase}


def correction_slips(doc):
    records = []
    for element in doc.root.iter(META + "CorrectionSlip"):
        uri = element.get("URI").replace("http:", "https:")
        filename = uri.split("/")[-1]
        require(filename in SLIPS and uri == f"{TNA}/{FA}/pdfs/{filename}", "Unreviewed correction slip")
        path = WORK / filename
        content = extract(path, SLIPS[filename])
        require("CORRECTION" in content and "Schedule 4" not in content and "30 June 2026" not in content
                and "instead" not in content and ("Section 38" in content if "001" in filename else "Section 82" in content),
                "Check corrections to Schedule 4")
        records.append({"url": uri, "sha256": SLIPS[filename], "date": element.get("Date"), "bytes": path.stat().st_size,
                        "metadata_bytes": int(element.get("Size")), "corrections": content.count("should read")})
    require(len(records) == len({x["url"] for x in records}) == 2, "Check list of Finance Act corrections")
    return sorted(records, key=lambda x: x["date"])


def passage(doc, ref):
    return text(named(doc.root, ref))


def repetition(sources):
    original = sources.document(FA, "enacted")
    dated = sources.document(FA, str(AS_OF))
    revised = sources.document(AMENDING, str(AS_OF))
    instruction = "schedule-4-paragraph-52-"
    slips = correction_slips(original)
    require(slips == correction_slips(dated), "Changed correction index")
    sentence = passage(revised, "schedule-14-paragraph-13-11").removeprefix("11")
    require(sentence.endswith(PHRASE) and sentence.count("instead") == 2 and
            "self assessment return or below-threshold notification" in sentence, "Check the inserted text")
    for doc in (original, dated):
        words = passage(doc, instruction + "3")
        require(words.count(sentence) == 1 and "in paragraph 13" in words.lower()
                and "paragraph 52" in passage(doc, "schedule-4-paragraph-72-1-e")
                and "on or after 31 December 2023" in passage(doc, "schedule-4-paragraph-72-1"),
                "Check the amending text and application period")
        for n in ("2", "4"):
            other = passage(doc, instruction + n)
            require(other.count("instead") == 1 and "is 30 June 2026 instead." in other, "Check parallel wording")
    records = changes(sources, feed_for(sources, AMENDING), AMENDING)
    effect, = [r for r in records if r["affected_label"] == "Sch. 14 para. 13(11)"]
    stage, = effect["stages"]
    require(effect["affecting_act"] == FA and effect["affecting_label"] == "Sch. 4 para. 52(3)"
            and effect["type"] == "inserted" and effect["attributes"]["Applied"] == "true"
            and stage["day"] == "2025-03-20" and "31.12.2023" in stage["attributes"]["OtherQualification"],
            "Check insertion record")
    return {"address": SITE, "receiving_address": TARGET, "effect": effect, "phrase": PHRASE,
            "occurrences": 1, "parallel_controls": ["52(2)", "52(4)"], "slips": slips,
            "print": print_page(original, "ukpga_20250008_en.pdf",
                "09e3310a18d3699e2b8c8691fce3fbda823f44d554b863dccbe56ffb1ff63b60", 176, 168, PHRASE)}


def formula(doc):
    node = named(doc.root, "section-357A-3")
    f, = list(node.iter(LEG + "Formula"))
    frac, = list(f.iter(MATH + "mfrac"))
    num, den = frac
    symbols = [text(x) for x in f.iter(MATH + "mi")]
    require([text(x) for x in f.iter(MATH + "mo")] == ["×", "(", "–", ")"]
            and len(symbols) == 4 and symbols[0] == "RP" and symbols[2] == "IPR"
            and [text(x) for x in num.iter(MATH + "mi")] == symbols[1:3]
            and [text(x) for x in den.iter(MATH + "mi")] == symbols[3:], "Changed fraction")
    words = text(node)
    definition, = [k for k, w in (("AR", "“AR” means"), ("MR", "MR is the main rate")) if w in words]
    return [symbols[1], symbols[3], definition]


def rate_check(sources):
    old = sources.document(CTA, "2012-07-17")
    new = sources.document(CTA, str(AS_OF))
    instruction = sources.document(AMENDING, "enacted")
    clause = "in the formula, in both places it occurs, for “MR” substitute “AR”"
    require(clause in passage(instruction, "section-11-1-a")
            and "standard small profits rate" in passage(instruction, "section-11-1-b")
            and "beginning on or after 1 April 2023" in passage(instruction, "section-11-2")
            and "standard small profits rate" in passage(new, "section-357A-3")
            and "10%" in passage(new, "section-357A-4") and not list(instruction.root.iter(META + "CorrectionSlip")),
            "Check substantive amendment")
    printed = print_page(instruction, "ukpga_20230030_en.pdf",
        "eb7dcc2b6901fd3e09d27c488171d12c0421cdb91b7c47cc261430e5ad70d6d2", 26, 6, clause)
    first, dated = formula(old), formula(new)
    require(first == ["MR"] * 3 and dated == ["MR", "MR", "AR"], "Review the publication finding")
    records = changes(sources, feed_for(sources, CTA), CTA)
    applicable = [r for r in records if r["affected_label"] == "s. 357A(3)"]
    require(len(applicable) == 2 and {r["affecting_label"] for r in applicable} ==
            {"s. 11(1)(a)(2)", "s. 11(1)(b)(2)"} and all(
                r["attributes"]["Applied"] == "true" and r["affecting_act"] == AMENDING
                and len(r["stages"]) == 1 and r["stages"][0]["day"] == "2023-04-01" for r in applicable),
            "Review both substitutions")
    f, = list(named(new.root, "section-357A-3").iter(LEG + "Formula"))
    image, = list(named(new.root, f.get("AltVersionRefs")).iter(LEG + "Image"))
    alternate, = list(named(new.root, image.get("ResourceRef")).iter(LEG + "ExternalVersion"))
    src = alternate.get("URI").replace("http:", "https:")
    html = (WORK / "cta.html").read_text()
    require(src == TNA + "/ukpga/2010/4/images/ukpga_20100004_en_epp_092"
            and f'<img src="{src.removeprefix(TNA)}"' in html
            and "substituted for word “MR” in both places" in html
            and digest(WORK / "cta.bin") == "94c29587f89bd6be458778100ee07b8815b89a853e7263c4e58c3f671a31006e",
            "Review the visually checked image and its link")
    return {"original": first, "dated": dated, "required": ["AR"] * 3,
            "effect_ids": sorted(r["id"] for r in applicable), "amendment": printed,
            "section": f"{TNA}/{CTA}/section/357A/{AS_OF}", "page_sha256": digest(WORK / "cta.html"),
            "image": src, "image_sha256": digest(WORK / "cta.bin"), "image_reading": "MR in both positions",
            "classification": "revisedPublication"}


def example():
    body = (WORK / "cird277000.html").read_text()
    guide = (WORK / "cird201020.html").read_text()
    require("on or after 1 April 2023 this calcuation is amended to RP x (AR - IPR) / AR" in guide,
            "Review HMRC applicable rate")
    match, = re.findall(r"profits are (\d+) x 15/25&nbsp;= ([\d,]+)</p>", body)
    net, = re.findall(r"Net Profit of ([\d,]+) – ([\d,]+) = ([\d,]+)&nbsp;@(\d+)% = ([\d,]+)&nbsp;", body)
    savings, = re.findall(r"savings due to the Patent Box incentive&nbsp;are £([\d,]+)", body)
    data = [int(x.replace(",", "")) for x in (*match, *net, savings)]
    require(data == [55220, 33132, 66000, 33132, 32868, 25, 8217, 8283], "Changed worked example")
    return {"manuals": [MANUAL + n for n in ("201020", "277000")], "published_values": data,
            "scope": "Deduction step onward, accepting the published rounded IP profits as input"}


def verify(sources):
    return {"as_of": str(AS_OF), "wording": repetition(sources), "formula": rate_check(sources), "example": example(),
            "sources": dict(sorted(sources.used.items()))}


def proof(inv):
    rp, amount, profit, _, remaining, rate, liability, saving = inv["example"]["published_values"]
    symbols = ", ".join("." + x for x in inv["formula"]["dated"])
    return f"""import UKLaw.Legislation.PatentBox

open UKLaw.Legislation.PatentBox

private def displayed : Formula := ⟨{symbols}⟩
example : consistent displayed = false := by decide +kernel
example (d : Std.Time.PlainDate) : displayed ≠ required d := by
  intro eq
  have h := amended_is_consistent d
  rw [← eq] at h
  exact Bool.false_ne_true h

private def rate : Rat := {rate}/100
example : deduction .established {rp} (some rate) = some {amount} ∧
    ({profit} : Rat) - {amount} = {remaining} ∧
    {remaining} * rate = {liability} ∧
    {profit} * rate - {liability} = {saving} := by decide +kernel
"""


def report(inv):
    f = inv["formula"]
    w = inv["wording"]
    return f"""# A filing deadline and a published corporation tax formula

## One wording occurrence

[Finance Act 2025, Schedule 4 paragraph 52(3)]({TNA}/{SITE}/{AS_OF}) repeats “instead”
on either side of 30 June 2026. See [printed page 168, PDF page 176]({w['print']['url']}#page=176).
The insertion in [the 2023 Act]({TNA}/{TARGET}/{AS_OF}) reproduces it. Both neighbouring
amendments use the word once. Count the originating instruction once. The date had already
passed by the review. The [first]({w['slips'][0]['url']}) and [second]({w['slips'][1]['url']})
correction slips address other provisions. This wording alone does not establish an incorrect deadline.

## A separate publication discrepancy

The [revised section 357A(3)]({f['section']}) defines AR. Both the
[formula image]({f['image']}) and the [MathML]({TNA}/{CTA}/{AS_OF}/data.xml)
retain MR twice. The annotation says both replacements were applied.
[Finance (No. 2) Act 2023, section 11]({f['amendment']['url']}#page=26) replaces both
occurrences and the definition for accounting periods beginning on or after 1 April 2023.
The enacted instruction is clear. The image and XML issue is kept outside the wording count.

[HMRC's worked example]({MANUAL}277000) uses £55,220 of IP profits.
At 25%, Lean checks the £33,132 deduction, £8,217 tax and £8,283 saving from that step.
This assumes the published rounded input. [The rate guidance]({MANUAL}201020)
also describes the small-profits case. On an illustrative £19,000 of eligible IP profit,
19% gives a £9,000 deduction and 25% gives £11,400. These are conditional calculations.

[Evidence and digests](coverage.json) · [Lean checks](Checked.lean) · [Model](../../../UKLaw/Legislation/PatentBox.lean)

Python reads the two MathML positions and the definition. The separate image reading was
checked visually and pinned by digest. Lean checks the resulting symbols against the two
versions and computes the deduction. It does not interpret images or choose the legal inputs.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = verify(OfficialSources(CACHE / "official", offline=True))
        inv["dependencies"] = {p: digest(Path(p)) for p in ("audit/tax_publications.py",
            "UKLaw/Legislation/PatentBox.lean", "audit/tax_insertions_2017.py", "audit/remote_gambling_2014.py")}
        (work / "Checked.lean").write_text(proof(inv))
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv))
        inv["outputs"] = {p.name: digest(p) for p in work.iterdir()}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["formula"]["classification"])
