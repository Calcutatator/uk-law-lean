"""Read annual rate declarations and test a restricted 2026–27 income tax computation."""

import argparse
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .sources import CACHE, META, TNA, OfficialSources
from .tax_parts import ensure_clauses, reviewed_edition
from .tax_publications import WORK, extract, passage, print_page

OUTPUT = Path(f"results/{AS_OF}/income-tax-rates")
ITA = "ukpga/2007/3"
FINANCE = {year: f"ukpga/{year}/{n}" for year, n in enumerate((11, 24, 10, 3, 1, 14, 26, 3, 30, 12, 8, 11), 2015)}
SITE = FINANCE[2016] + "/section/6/9"
PHRASE = "is saving income,"
SLIP = "ukpgacs_20160024_en.pdf"


def original(sources, owner):
    doc = sources.document(owner, "enacted")
    require(doc.root.get("DocumentURI", "").replace("http:", "https:") == f"{TNA}/{owner}/enacted"
            and doc.root.get("IdURI", "").replace("http:", "https:") == f"{TNA}/id/{owner}",
            f"Wrong enacted source {doc.url}")
    return doc


def triple(words, year, kind):
    prefix = "" if kind == "main" else kind + " "
    period = f"{year}-{(year+1) % 100:02}"
    scope = f"For the tax year {period} the {kind} rates of income tax are as follows"
    if year < 2017:
        scope = "For that tax year"
        require(kind == "main" and f"year {period}." in words, "Check combined charge and rates")
    pairs = re.findall(rf"the {prefix}(basic|higher|additional) rate is (\d+)%", words)
    require(scope in words and words.count("%") == 3 and
            [k for k, _ in pairs] == ["basic", "higher", "additional"], "Check annual rates and labels")
    return [int(n) for _, n in pairs]


def declarations(sources):
    rows = []
    for year, owner in FINANCE.items():
        doc = original(sources, owner)
        period = f"{year}-{(year+1) % 100:02}"
        require(re.search(rf"Income tax is charged for the (?:tax )?year {period}\.", passage(doc, "section-1")),
                f"Check annual charge {year}")
        n = 1 if year <= 2016 else 3 if year in (2018, 2019) else 2
        roles = [(year, "main", str(n))]
        if year >= 2017:
            roles += [(year, "default", f"{n+1}-1"), (year, "savings", f"{n+1}-2")]
        if year == 2026:
            roles += [(2027, "savings", "5"), (2027, "property", "7")]
        for y, role, number in roles:
            values = triple(passage(doc, "section-" + number), y, role)
            rows.append({"year": y, "series": role, "percent": values,
                         "address": owner + "/section/" + number.replace("-", "/")})
    require(len({(r["year"], r["series"]) for r in rows}) == len(rows) == 34, "Missing annual rate")
    return rows


def wording(sources):
    owner = FINANCE[2016]
    enacted = original(sources, owner)
    dated = reviewed_edition(sources, owner, str(AS_OF))
    part = reviewed_edition(sources, ITA, str(AS_OF), "part/2")
    for doc in (enacted, dated):
        clause = passage(doc, "section-6-9")
        require(clause.count(PHRASE) == 1 and clause.count("is savings income,") == 2,
                "Review inserted words and comparators")
        slip, = doc.root.iter(META + "CorrectionSlip")
        url = slip.get("URI").replace("http:", "https:")
        require(url == f"{TNA}/{owner}/pdfs/{SLIP}", "Check correction index")
    ensure_clauses(part, {"section-11D-1-a": [PHRASE], "section-11D-2-a": ["is savings income,"],
                          "section-11D-3-a": ["is savings income,"], "section-18-2": ["“Savings income” is income"]})
    ensure_clauses(enacted, {"section-6-24": ["Subject to any provision", "section 13(14) of the Scotland Act 2016",
                    "section 13(15) of the Scotland Act 2016", "subsequent tax years"]})
    ensure_clauses(original(sources, "ukpga/2016/11"), {
        "section-13-14": ["Treasury may by regulations appoint"],
        "section-13-15": ["tax year appointed by the Treasury", "subsequent tax years"]})
    si = "uksi/2016/1161"
    words = source_words(sources.document(si, "made"), si)
    require("Section 13" in words["regulation/2"][0] and "comes into force on 30th November 2016" in words["regulation/2"][0]
            and "2017-18 is appointed under section 13(15)" in words["regulation/3"][0], "Check appointment")
    sha = "223b28a3805bc8d197df03892bce9d8d34df8b9fc130760a8c8e8508d66bf8e9"
    corrections = extract(WORK / SLIP, sha)
    require(corrections.count("should read") == 1 and "Schedule 20, paragraph 16" in corrections
            and "saving income" not in corrections, "Check sole correction")
    return {"address": SITE, "receiving_address": ITA + "/section/11D/1/a", "phrase": PHRASE,
            "print": print_page(enacted, "ukpga_20160024_en.pdf",
                "f1d3b36fe547bf08d604aec9cedfa6ebd8ff8a21bc265262e21562ece5f0ff77", 21, 10, PHRASE + " and"),
            "slip": {"url": url, "sha256": sha}, "appointment": si, "appointed_day": "2016-11-30",
            "first_tax_year": "2017-18", "subject_to": owner + "/section/6/25/b"}


ANCHORS = {
    "section-7": ["starting rate for savings is 0%", "savings nil rate is 0%"],
    "section-10": ["up to the basic rate limit", "above the basic rate limit and up to the higher rate limit",
                   "additional rate on an individual's income above the higher rate limit", "£37,700"],
    "section-10-5A": ["twice the amount", "section 35", "plus", "amount at which personal allowance starts"],
    "section-11D-4": ["have effect after sections 12 and 12A have been applied"],
    "section-12": ["up to the starting rate limit for savings", "£5,000"],
    "section-12A": ["Step 3 income", "lowest £A of the excess", "less than or equal to £A"],
    "section-12B-2": ["additional-rate income", "is nil"],
    "section-12B-3": ["higher-rate income", "£500"],
    "section-12B-4": ["higher-rate income", "£1,000"],
    "section-12B-8": ["but for section 12A", "additional-rate income", "higher-rate income"],
    "section-16-3": ["no dividend income", "savings income is treated as the highest part"],
    "section-23": ["Step 4Calculate tax at each applicable rate", "Step 5Add together"],
}


def verify(sources):
    rows = declarations(sources)
    witness = wording(sources)
    ensure_clauses(reviewed_edition(sources, ITA, str(AS_OF), "part/2"), ANCHORS)
    ensure_clauses(reviewed_edition(sources, ITA, str(AS_OF), "part/3"), {
        "section-35-1": ["makes a claim", "£12,570", "section 56"],
        "section-35-2": ["adjusted net income exceeds £100,000", "reduced by one-half of the excess"],
        "section-35-3": ["rounded up", "multiple of £1"]})
    ensure_clauses(reviewed_edition(sources, FINANCE[2021], str(AS_OF)), {
        "section-5-1": ["2026-27", "basic rate limit", "£37,700"],
        "section-5-2": ["2026-27", "personal allowance", "£12,570"]})
    ensure_clauses(original(sources, FINANCE[2026]), {
        "section-9": ["2026-27", "starting rate limit for savings", "£5,000", "does not apply"],
        "section-10": ["Section 5 of FA 2021", "£37,700", "£12,570", "2030-31"]})
    return {"as_of": str(AS_OF), "annual_rates": rows, "wording": witness, "sources": dict(sorted(sources.used.items()))}


def proof(inv):
    lines = ["import UKLaw.Legislation.IncomeTaxRates", "open UKLaw.Legislation.IncomeTaxRates", ""]
    for row in inv["annual_rates"]:
        year, kind = row["year"], row["series"]
        series = "defaultRates" if kind == "default" else kind
        values = ", ".join(map(str, row["percent"]))
        lines += ["-- " + row["address"],
                  f"example : rates {year} .{series} = some ⟨{values}⟩ := by decide +kernel"]
    return "\n".join(lines) + """

-- Adjusted net income in pence, personal allowance in whole pounds.
example : personal 10000199 = 12570 ∧ personal 10000200 = 12569 ∧
    personal 12513999 = 1 ∧ personal 12514000 = 0 := by decide +kernel
example : allowance .established .unverified 5000000 = none ∧
    allowance .ruledOut .established 5000000 = some 0 := by decide +kernel

-- After Step 3, in pence until the tax calculation.
example : savingsAllowance 3770000 = 100000 ∧ savingsAllowance 3770001 = 50000 ∧
    savingsAllowance 12514000 = 50000 ∧ savingsAllowance 12514001 = 0 := by decide +kernel
example : split ⟨300000, 400000⟩ = ⟨200000, 100000, 100000, 0, 0⟩ := by decide +kernel
example : split ⟨3770000, 50001⟩ = ⟨0, 50000, 0, 1, 0⟩ := by decide +kernel
example : split ⟨12513999, 2⟩ = ⟨0, 0, 0, 1, 1⟩ := by decide +kernel

-- Exact combined tax in hundredths of a penny before any further steps.
example : stepFour 2026 .established ⟨300000, 400000⟩ = some 8000000 ∧
    stepFour 2026 .unverified ⟨300000, 400000⟩ = none ∧
    stepFour 2027 .established ⟨300000, 400000⟩ = none := by decide +kernel
"""


def report(inv):
    witness = inv["wording"]
    lines = []
    for row in inv["annual_rates"]:
        y = row["year"]
        values = " | ".join(f"{r}%" for r in row["percent"])
        lines.append(f"| {y}–{str(y+1)[-2:]} | {row['series']} | {values} | "
                     f"[{row['address']}]({TNA}/{row['address']}/enacted) |")
    table = "\n".join(lines)
    return f"""# Income tax rates and savings income

The reader extracts 34 sets of three rates from 12 Finance Acts. It checks each year's charge
in section 1 through 2026–27. The two 2027–28 declarations are rates only.
Lean checks each set against the model and proves the savings split always adds back to the
savings component, the allowance never increases with income and the precise point of exhaustion.

## Worked case for 2026–27

Take £3,000 of ordinary income and £4,000 of savings **after** allocating reliefs and allowances.
Savings sit on top. The £5,000 starting band has £2,000 left at zero. The next £1,000 is
also at zero under the savings allowance. The remaining £1,000 of savings and £3,000 of
ordinary income are charged at 20%, giving **£800 before subsequent reductions**.

The model accepts pence, calculates tax at each rate under Step 4 and returns their Step 5 sum
in hundredths of a penny. It assumes an individual within the main rates, no dividends, other
components, band extensions or special treatment. It excludes Scottish and Welsh taxpayer
calculations. It does not choose how to allocate reliefs or calculate final liability.
The separate personal allowance function takes adjusted net income and two eligibility findings.
It rounds the remaining allowance up to a pound and reaches zero at £125,140. An unresolved
claim or qualifying status can leave the result unknown.

See [Income Tax Act 2007 Part 2]({TNA}/{ITA}/part/2/{AS_OF}), especially sections 7, 10, 11D,
12 to 12B, 16, 18 and 23, [Part 3 section 35]({TNA}/{ITA}/section/35/{AS_OF}),
[Finance Act 2021 section 5]({TNA}/{FINANCE[2021]}/section/5/{AS_OF}) and
[Finance Act 2026 sections 9–10]({TNA}/{FINANCE[2026]}/section/9/enacted).
The reader checks the named passages. The translation and choice of inputs require human review.

## Singular wording in the basic rate clause

[Finance Act 2016 section 6(9)]({TNA}/{SITE}/enacted) inserts “is saving income” in
[section 11D(1)(a)]({TNA}/{ITA}/section/11D/{AS_OF}). Both other rates and the defined term
in section 18 use “savings income”. The model reads them alike, an interpretation made explicit
here. The [printed Act, page 10, PDF page 21]({witness['print']['url']}#page=21) confirms the singular.
The [listed correction]({witness['slip']['url']}) concerns Schedule 20. This is one wording finding.
The general appointment was 30 November 2016 and the first tax year 2017–18 under
[section 6(24)–(25)]({TNA}/{FINANCE[2016]}/section/6/enacted) and
[SI 2016/1161]({TNA}/{witness['appointment']}/made), subject to transitional and saving provision.

## Enacted declarations

| Tax year | Series | Basic | Higher | Additional | Authority |
| --- | --- | ---: | ---: | ---: | --- |
{table}

[Source digests](coverage.json) · [Lean checks](Checked.lean) · [Model](../../../UKLaw/Legislation/IncomeTaxRates.lean)
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = verify(OfficialSources(CACHE / "official", offline=True))
        inv["dependencies"] = {p: digest(Path(p)) for p in (
            "audit/income_tax_rates.py", "UKLaw/Legislation/IncomeTaxRates.lean", "audit/tax_parts.py",
            "audit/tax_publications.py", "audit/tax_insertions_2017.py", "audit/sources.py",
            "audit/commencement_catalogue.py", "audit/provision_versions.py")}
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
    print(len(run(args.output, args.expect)["annual_rates"]))
