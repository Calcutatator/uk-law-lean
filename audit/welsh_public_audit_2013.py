"""Check the Public Audit (Wales) Act 2013 saving and its wording in both languages."""

import argparse
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort_events import checked
from .primary_cohort_sources import WORK, feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ACT, ORDER, OLD = "anaw/2013/3", "wsi/2013/1466", "ukpga/2006/32"
PARAGRAPH = "schedule/3/paragraph/13/3"
EARLY, RESIDUAL = "2013-07-04", "2014-04-01"
OUTPUT = Path("results/2026-12-11/primary-2013/public-audit")
MODEL = Path("UKLaw/Legislation/WelshPublicAudit2013.lean")
PRINTS = WORK / "2013" / "public-audit"


def wording(doc):
    # A Welsh edition ends in /welsh. Read the addressed text directly so
    # a historical date is not mistaken for the current snapshot.
    nodes = doc.root.findall(f".//{LEG}P2[@id='schedule-3-paragraph-13-3']")
    require(len(nodes) == 1, f"Missing or ambiguous paragraph at {doc.url}")
    text, = nodes[0].iter(LEG + "Text")
    number = nodes[0].findtext(LEG + "Pnumber")
    require(number == "3", "Unexpected paragraph number")
    return plain("".join(text.itertext()))


def prints(sources, original, words, download):
    files = {}
    for language, pages in (("en", {43: "en"}), ("we", {43: "we"}), ("mi", {87: "we", 88: "en"})):
        name = f"anaw_20130003_{language}.pdf"
        path = PRINTS / name
        url = f"{TNA}/{ACT}/pdfs/{name}"
        links = [n.get("URI", "").replace("http://", "https://") for n in original.root.iter(META + "Alternative")]
        require(links.count(url) == 1, f"Print link changed for {name}")
        if download:
            download_pdf(url, path, sources)
        for page, column in pages.items():
            value = plain(subprocess.check_output(
                ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"], text=True))
            require(words[column] in value and "40" in value[:70], f"Different wording in {name} page {page}")
        files[language] = {"url": url, "sha256": digest(path), "pages": pages, "printed_page": 40}
    return files


def orders(sources):
    en, cy = [sources.document(ORDER, v) for v in ("made", "made/welsh")]
    preamble, acts = enabling_sources(en)
    require(acts == [ACT] and "section 35(2) and (3)" in preamble and "adran 35(2) a (3)" in enabling_sources(cy)[0],
            "Appointment authority changed")
    english = checked(en, ORDER, {
        "article/2": ("come into force on 4 July 2013",),
        "article/2/w": ("in Schedule 3",), "article/2/w/ii": ("paragraph 13 (indemnification)",),
        "article/2/x": ("paragraph 79(2) of Schedule 4", "insofar as it relates to paragraph 12 of Schedule 8"),
        "article/3/1": ("All other provisions", "1 April 2014", "not been commenced in accordance with article 2"),
    })
    welsh = checked(cy, ORDER, {
        "section/2": ("4 Gorffennaf 2013",), "section/2/w": ("yn Atodlen 3",),
        "section/2/w/ii": ("paragraff 13 (indemnio)",),
        "section/2/x": ("paragraff 79(2) o Atodlen 4", "pharagraff 12 o Atodlen 8"),
        "section/3/1": ("pob un", "1 Ebrill 2014", "erthygl 2"),
    })
    require(printed_date(english["article/2"]) == (EARLY,) and printed_date(english["article/3/1"]) == (RESIDUAL,),
            "The two order dates have changed")
    require(not changes(sources, feed_for(sources, ORDER), ORDER), "Review later changes to the order")
    return {"en": english, "we": welsh, "changes": 0}


def check_events(rows):
    selected = []
    for row in rows:
        label = row["affected_label"]
        if label not in ("Sch. 3 para. 13", "Sch. 4 para. 79(2)", "s. 2"):
            continue
        if row["affecting_act"] == ACT and row["type"] == "coming into force" and not any(
                s["day"] for s in row["stages"]):
            continue
        require(row["affecting_act"] == ORDER and row["type"] == "coming into force", "Check other changes")
        for stage in row["stages"]:
            selected.append((label, row["affecting_label"], stage["day"]))
    expected = [("Sch. 3 para. 13", "art. 2(w)(ii)", EARLY), ("s. 2", "art. 3(1)", RESIDUAL),
                ("Sch. 4 para. 79(2)", "art. 2(x)", EARLY), ("Sch. 4 para. 79(2)", "art. 3(1)", RESIDUAL)]
    require(sorted(selected) == sorted(expected), "The recorded stages for the saving or omission have changed")
    return selected


def evidence(download=False):
    sources = OfficialSources(CACHE / "official", offline=not download)
    original = sources.document(ACT, "enacted")
    texts = {lang: wording(sources.document(ACT, "enacted" + suffix))
             for lang, suffix in (("en", ""), ("we", "/welsh"))}
    require("with respect that person and that sum" in texts["en"] and "o ran y person hwnnw a’r swm hwnnw" in texts["we"],
            "Recheck the reviewed phrase in both languages")
    for edition in (EARLY, RESIDUAL, str(AS_OF)):
        doc = sources.document(ACT, edition)
        require(wording(doc) == texts["en"], f"English text differs on {edition}")
        if edition != RESIDUAL:
            require(wording(sources.document(ACT, edition + "/welsh")) == texts["we"], f"Welsh text differs on {edition}")
    start, = doc.root.findall(".//*[@id='schedule-3-paragraph-13']")
    require(start.get("RestrictStartDate") == EARLY, "The dated annotation for paragraph 13 changed")
    clauses = checked(original, ACT, {
        "section/35/2": ("Welsh Ministers by order",),
        "schedule/3/paragraph/13/2/a": ("a sum becomes payable by a former Auditor General", "before", "section 2"),
        "schedule/3/paragraph/13/2/b": ("that sum would have been charged on the Welsh Consolidated Fund",
                                      "paragraph 9(1) of Schedule 8 to the Government of Wales Act 2006"),
        PARAGRAPH: ("continues to have effect", "as if that repeal had not come into force"),
        "schedule/4/paragraph/79/1": ("Schedule 8 (Auditor General for Wales)",),
        "schedule/4/paragraph/79/2": ("Omit paragraphs 1 to 16.",),
    })
    order = orders(sources)
    events = changes(sources, feed_for(sources, ACT), ACT)
    old = OLD + "/schedule/8/paragraph/9"
    earlier = [sources.document(old, day) for day in (EARLY, "2014-03-31")]
    previous = [source_words(d, OLD)["schedule/8/paragraph/9/1"] for d in earlier]
    require(previous[0] == previous[1] and "charged on the Welsh Consolidated Fund" in previous[0][0],
            "Check the original provision")
    omitted = sources.document(old, RESIDUAL)
    note, = [plain("".join(n.itertext())) for n in omitted.root.iter(LEG + "Commentary")]
    require("schedule/8/paragraph/9/1" not in source_words(omitted, OLD)
            and "Sch. 8 para. 9 omitted (1.4.2014)" in note and "Sch. 3 paras. 3, 13" in note,
            "The omission or saving annotation changed")
    return {"as_of": str(AS_OF), "address": f"{ACT}/{PARAGRAPH}", "early": EARLY, "residual": RESIDUAL,
            "texts": texts, "clauses": clauses, "orders": order, "effects_checked": len(events),
            "events": check_events(events), "previous": previous[0][0], "omission": note,
            "prints": prints(sources, original, texts, download), "official_source_hashes": sources.used,
            "model_sha256": digest(MODEL), "reader_sha256": digest(Path(__file__))}


def generate(work, result):
    path = work / "Checked.lean"
    first, second = day_term(result["early"]), day_term(result["residual"])
    terms = [f"omission dates {n} = some {first if n == 12 else second}" for n in range(1, 17)]
    terms.extend(["omission dates 0 = none", "omission dates 17 = none"])
    previous = f"(some {day_term('2014-03-31')})"
    for query, appointed, payable, charge, expected in (
        ("2013-07-03", previous, "established", "established", "beforeSaving"),
        (EARLY, previous, "established", "established", "originalStillPresent"),
        ("2014-03-31", previous, "established", "established", "originalStillPresent"),
        (RESIDUAL, previous, "established", "established", "saved"),
        (str(AS_OF), previous, "established", "established", "saved"),
        (RESIDUAL, f"(some {second})", "established", "established", "outsideThisSaving"),
        (RESIDUAL, "none", "established", "established", "insufficientEvidence"),
        (RESIDUAL, previous, "ruledOut", "established", "outsideThisSaving"),
        (RESIDUAL, previous, "established", "ruledOut", "outsideThisSaving"),
        (RESIDUAL, previous, "established", "unverified", "insufficientEvidence"),
    ):
        terms.append(f"position dates {day_term(query)} ⟨{appointed}, .{payable}, .{charge}⟩ = .{expected}")
    path.write_text("import UKLaw.Legislation.WelshPublicAudit2013\nopen UKLaw.Legislation.WelshPublicAudit2013\n"
                    f"def dates : Days := ⟨{first}, {second}⟩\nset_option maxHeartbeats 0\n"
                    "theorem checkedSaving :\n    " + " ∧\n    ".join(terms) + " := by\n  decide +kernel\n")
    subprocess.run(["lake", "build", "UKLaw.Legislation.WelshPublicAudit2013"], check=True)
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    result.update(proof_sha256=digest(path), checks=len(terms))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as tmp:
        work = Path(tmp)
        result = evidence(args.download)
        generate(work, result)
        manifest_write(work / "sources.json", result)
        require(not args.expect or args.expect.read_bytes() == (work / "sources.json").read_bytes(),
                "The Welsh public audit replay changed")
        for file in work.iterdir():
            file.replace(args.output / file.name)
    print(f"Verified the saving against {result['effects_checked']} effects and {result['checks']} Lean checks")


if __name__ == "__main__":
    main()
