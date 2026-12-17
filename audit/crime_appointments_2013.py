"""Cross-check the two different kinds of repeated appointments in 2013 c. 22."""

import subprocess

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort_sources import WORK
from .provision_assessment import pinned
from .recovered_appointments import require
from .sources import LEG, META, TNA

ACT = "ukpga/2013/22"
PRINTS = {
    1042: ("fc489a71d5cc6d54d1e4826e41f0d58ac659a57ceb8ad5d0eb2fd5ad53458f8e",
           "article/2/n", "paragraphs 1 to 5 and 13 of Schedule 8."),
    1682: ("14efb49d7fbae3f2ce8696af94d316a8a2b68b7ae0b109856d4c5cc0ef2e6a14",
           "article/3/v", "paragraphs 6 to 10, 12 to 100, and 104 to 190 of Schedule 8."),
    1725: ("9a68bd9a5af8fa47cb27e7aeb7f9553252db3e915b8d13479d46e6ec87dc608d", "article/3/b", "section 22; and"),
    2200: ("a9c2aad19ec5113aafd8a34aee7f99cec4dc1d83da15562c5e79223c89be52ed",
           "article/5", "Section 22 of the Crime and Courts Act 2013 comes into force on 1st November 2013."),
}


def print_sources(sources, manifest, *, download=False):
    results = {}
    for number, (expected, path, text) in PRINTS.items():
        key = f"uksi/2013/{number}"
        capture = pinned(sources, manifest["orders"][key])
        words = source_words(capture, key)
        filename = f"uksi_2013{number}_en.pdf"
        url = f"{TNA}/{key}/pdfs/{filename}"
        require(url in {e.get("URI", "").replace("http://", "https://") for e in capture.root.iter(META + "Alternative")}
                and not list(capture.root.iter(META + "CorrectionSlip")), f"Recheck official print links at {key}")
        pdf = WORK / "2013" / "crime" / filename
        if download:
            download_pdf(url, pdf, sources)
        require(digest(pdf) == expected, f"Print has changed at {key}")
        pages = [plain(p) for p in subprocess.check_output(["pdftotext", "-layout", str(pdf), "-"], text=True).split("\f")]
        require(text in pages[1] and words[path] == (text,), f"Text differs at {key}")
        results[key] = {"url": url, "sha256": expected, "page": 2, "path": path, "text": text}
        if number == 2200:
            omitted = "In article 3 of the Crime and Courts Act 2013 (Commencement No. 3) Order 2013, omit paragraph (b)."
            require(omitted in pages[1].replace("2013(b)", "2013") and "(b) S.I. 2013/1725." in pages[1]
                    and words["article/6"] == (omitted,), "Different omission of the section 22 appointment")
            results[key]["article/6"] = omitted
        if number == 1725:
            totals = [p.count("2013/NUMBER 2") for p in pages]
            require(totals[2:5] == [12, 16, 5] and sum(totals) == 33, "Check the non-operative table")
            results[key]["note_placeholders_by_page"] = dict(zip(("3", "4", "5"), totals[2:5], strict=True))
    return results


def compare(sources, manifest, dated, orders, starts):
    prints = print_sources(sources, manifest)
    selected = {int(row["item"].split("/")[-1]): row for row in orders if row["item"] in prints}
    for number, order in selected.items():
        if number != 1725:
            require(order["authority_status"] == "noLaterOrderEffectRecorded", f"Check later changes to SI {number}")
    removal, = selected[1725]["later_order_effects"]
    require((removal["affected_label"], removal["type"], removal["affecting_act"], removal["affecting_label"]) ==
            ("art. 3(b)", "omitted", "uksi/2013/2200", "art. 6")
            and [s["day"] for s in removal["stages"]] == ["2013-09-04"], "Wrong section 22 removal")
    subjects = {}
    for number, day in [(1042, "2013-05-08"), (1682, "2013-10-07"), (1725, "2013-10-01"), (2200, "2013-11-01")]:
        stage, = (r for r in selected[number]["appointments"] if r["clause"] == PRINTS[number][1])
        require(stage["day"] == day and not any(stage[k] for k in ("requirements", "excluded", "territories", "remainder")),
                f"Unexpected qualified appointment at SI {number}")
        subjects[number] = stage["included"]
    require(subjects[1725] == subjects[2200] == ["section/22"], "Check section 22 appointments")
    early = [1, 2, 3, 4, 5, 13]
    late = [*range(6, 11), *range(12, 101), *range(104, 191)]
    for number, numbers in [(1042, early), (1682, late)]:
        require(subjects[number] == [f"schedule/8/paragraph/{n}" for n in numbers], "Check Schedule 8 ranges")
    published = [r for r in starts if r["affecting_act"] == "uksi/2013/1682" and r["affecting_label"] == "art. 3(v)"]
    require(sorted(r["affected_label"] for r in published) == sorted(f"Sch. 8 para. {n}" for n in late if n != 13),
            "Check how the publisher treats the overlap")
    target, = [r for r in starts if r["affected_label"] == "Sch. 8 para. 13"]
    require(target["affecting_act"] == "uksi/2013/1042" and target["stages"][0]["day"] == "2013-05-08",
            "Check paragraph 13 in the changes feed")
    notes = [plain(" ".join(n.itertext())) for n in dated.root.iter(LEG + "Commentary")]
    note, = [n for n in notes if "Sch. 8 para. 13 in force at 8.5.2013" in n and "2013/1042" in n]
    return {"prints": prints, "section_22_removal": removal, "paragraph_13_annotation": note,
            "later_range_length": len(late), "later_published_entries": len(published),
            "overlap": sorted(set(early) & set(late))}


if __name__ == "__main__":
    import json

    from .sources import CACHE, OfficialSources

    print_sources(OfficialSources(CACHE / "official"), json.loads((WORK / "2013" / "sources.json").read_bytes()),
                  download=True)
