"""The sixteen Equality Act 2010 commencement orders, their limits and Schedule 26 renumbering."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory
from typing import NamedTuple

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .local_act_prints import download_pdf
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import TERRITORIES, Authority, pinned, publication, within
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

OUTPUT = Path("results/2026-12-11/primary-2010/equality-orders")
REVIEW = OUTPUT / "coverage.json"
INTAKE = CACHE / "primary-cohorts/2010/sources.json"
MODEL = Path("UKLaw/Legislation/EqualityOrders2010.lean")
ACT = "ukpga/2010/15"
FIRST, MAIN, PREVIOUS = "uksi/2010/1736", "uksi/2010/2317", "uksi/2010/2279"
SCOTTISH, WELSH, WELSH_DUTY = "ssi/2017/403", "wsi/2019/1469", "wsi/2021/298"
SCOTLAND, WALES, PRINCIPAL = "ukpga/2016/11", "ukpga/2017/4", "uksi/2017/1179"
ADDITION, SHIPS, INSERT = "uksi/2010/2337", "uksi/2013/425", "uksi/2011/1060"
DUTIES, DEVOLVED = "uksi/2011/1066", "uksi/2021/1322"
GB, EW, UK = TERRITORIES[:3], TERRITORIES[:2], TERRITORIES
W, S, NI = ("wales",), ("scotland",), ("northernIreland",)
FULL, BY, PART = "whole", "remainder", "qualified"
TIMING = OUTPUT.parent / "westminster-timing/coverage.json"
ORDERS = {
    "ssi/2017/403": "4f15b8992be31d7a6de7884facd6dd2565301d54307ea01a4862fdf3b5e48d3e",
    "uksi/2010/1736": "7a1d6ffe7c1ce55b47fcd8b1fea69111a14b0c9ff630459f0cf29093d0adbd06",
    "uksi/2010/1966": "63c2ea6d56fc60d7dfded3305edc7f27e01000698eacf2ffc60196b6ded3077f",
    "uksi/2010/2191": "46d465848e5936d0750722914dc0f3cfe1ed1d1e683fe8a553dcdf98ac47cb5b",
    "uksi/2010/2317": "5fb1debc403f9f9bdf634bd7bf8846931bb998e5ee77d6a76b248e8e16d7f227",
    "uksi/2011/1066": "3c4853bb6357aef53450ed0ca93ccb7d2db85383358682eaabca9f008df9ac69",
    "uksi/2011/1636": "c33bcdf5a4ac835d6a57426c923f38b792ccaf5996e999c195abf51ef9166768",
    "uksi/2011/2646": "df4b27feb0777d8c7a41c3994346b2cbb3aa03c5cad364e52318109d1d643d5d",
    "uksi/2011/96": "06d54eb7229c5b82d1c19f3a71f401be39491cf3a7f991e0c28548d55c88fd1d",
    "uksi/2012/1569": "4f5ff6452c851bed8a41d98210a7b991ef8732683316e2dfbbabeaca9f121508",
    "uksi/2012/2184": "323e2f19e5a5ce6acb448dbc80e2bb2d702a920362d0720dd758db701490069f",
    "uksi/2016/839": "a57f2678f3b9f38d349b6786cebfced7c69d70548549cdad0be3dc3a8261a363",
    "uksi/2017/107": "b01144836ad1be167a3b83b23e4709fb7334966a4b534ace3995b81548bb178e",
    "uksi/2021/1322": "a897c539a69d4fbd4c26e0d6df11d59486ad42e9170dfa781b7575b0bed9c9ca",
    "wsi/2019/1469": "b24d0872f852e112b8aeb0855203b124b25eaddaad2093b05ef632ac204a28b8",
    "wsi/2021/298": "a02edfe6b17207f1ef06a88dcfee1ff941f37c9df0904e4fe5f9eea4f814c49c",
}
RELATED = {
    "ukpga/2016/11": "8e8387fa0a05cec4a5c020de3194e6f87a2d79846d35dce8392b3d99ec1962f8",
    "ukpga/2017/4": "266f4ed8d8eba40efb9b49275cae90e1b0d82021ff7fdc35393e9101b1e0693e",
    "uksi/2010/2279": "d9d05423536f8d5e9d1fc2923720b8252772c3e3b0255416e5e96108aae7383d",
    "uksi/2010/2337": "2e986b7f63ca388a993cd980a6260ecc9215205e415828c4d1982f4e114af8ab",
    "uksi/2011/1060": "5abf68210a7da013aae62124ded0ac5a6213f48eac06451827ee76c1d5833820",
    "uksi/2013/425": "9b1eb12c0201cb80cd389245854109aa6f09d3ba91b90300181b462e8aa97028",
    "uksi/2017/1179": "1a34039132e2abb979119646846fade04aefa886cbd8325d0e1c80d731bcce64",
}
ORIGINAL = "618b80a2166949cdb59ed85bfbf8f88f62b8b810253ff954c01a9f2865b170bc"
DATED = "4289183b92f2ac98561a5dba093c12c90489a815e2eb400c94355fc51abad627"
FILES = (MODEL, *map(Path, ("audit/equality_orders_2010.py", "audit/primary_cohort_sources.py",
    "audit/remote_gambling_2014.py", "audit/instrument_date_audit.py", "audit/commencement_catalogue.py",
    "audit/primary_commencement.py", "audit/recovered_appointments.py", "audit/primary_scope.py",
    "audit/provision_assessment.py", "audit/provision_commencement.py", "audit/local_act_prints.py",
    "audit/sources.py", "UKLaw/Interpretation/AuthorityEvidence.lean", "UKLaw/Interpretation/ProvisionLifecycle.lean")))


def s(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def sch(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


def para(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


def span(lo, hi):
    return s(*range(lo, hi + 1))


class Scope(NamedTuple):
    article: str
    roots: tuple
    quality: str = FULL
    territories: tuple = GB


def main_scopes():
    """Order No. 4, articles 2–3. Earlier appointments and inserted text stay separate."""
    yield Scope("2/2/a", s(4, 5))
    yield Scope("2/2/b", s(6), BY)
    yield Scope("2/2/c", span(7, 13))
    yield Scope("2/2/d", span(15, 21))
    yield Scope("2/2/e", s(22), BY)
    yield Scope("2/2/f", span(23, 27))
    yield Scope("2/2/g", sch(1), BY)
    yield Scope("2/3", span(28, 31) + sch(2, 3), PART)
    yield Scope("2/4/a", span(32, 35))
    yield Scope("2/4/b", s("36/1/a", "36/1/b", "36/1/c", "36/2", "36/3", "36/4", "36/7", "36/8"))
    yield Scope("2/4/c", s(*(f"38/{n}" for n in (1, 2, 3, 4, 5, 6, 7, 9))))
    yield Scope("2/4/d", s("38/8"), PART)
    yield Scope("2/4/e/i", para(4, 1, 2, 3, 4))
    yield Scope("2/4/e/ii", para(4, 8), PART)
    yield Scope("2/4/e/iii", para(4, 9), BY)
    yield Scope("2/4/f", sch(5))
    yield Scope("2/5/a", span(39, 60))
    yield Scope("2/5/b", s(61), BY)
    yield Scope("2/5/c", span(62, 77))
    yield Scope("2/5/d", s(79))
    yield Scope("2/5/e", s(80, 81, 83), BY)
    yield Scope("2/5/e", s(82), BY, UK)
    yield Scope("2/5/f", sch(6))
    yield Scope("2/5/g", sch(7), BY)
    yield Scope("2/5/h", sch(8))
    yield Scope("2/5/i", sch(9), BY)
    yield Scope("2/6/a", span(84, 93))
    yield Scope("2/6/b", s(94), BY)
    yield Scope("2/6/c", s(95))
    yield Scope("2/6/d", s(96, 97), BY)
    yield Scope("2/6/e", s(98), PART)
    yield Scope("2/6/f", s(99))
    yield Scope("2/6/g", sch(10, 11))
    yield Scope("2/6/h", sch(12), BY)
    yield Scope("2/6/i", para(13, 1, 3, 4, 6, 7, 8, 9))
    yield Scope("2/6/i", para(13, 2, 5), PART)
    yield Scope("2/6/j", sch(14))
    yield Scope("2/7/a", span(100, 105), PART)
    yield Scope("2/7/a", s("105/3", "105/4"), PART, NI)
    yield Scope("2/7/b", s(107), PART)
    yield Scope("2/7/c", sch(15))
    yield Scope("2/7/d", sch(16), PART)
    yield Scope("2/8", span(108, 112))
    yield Scope("2/9/a", span(113, 115))
    yield Scope("2/9/b", s("116/1/a", "116/1/b", "116/2"))
    yield Scope("2/9/c", s("116/1/c"), PART)
    yield Scope("2/9/d", s("116/3"), PART)
    yield Scope("2/9/e", s(117), BY)
    yield Scope("2/9/f", span(118, 135))
    yield Scope("2/9/g", s(*(f"136/{k}" for k in range(1, 6)), *(f"136/6/{k}" for k in "abcde")))
    yield Scope("2/9/h", s(137))
    yield Scope("2/9/i", s(138), BY)
    yield Scope("2/9/j", s(139, 140, 141))
    yield Scope("2/9/k/i", para(17, *range(1, 7)), BY)
    yield Scope("2/9/k/ii", para(17, *range(7, 13)), PART)
    yield Scope("2/9/k/iii", para(17, 13, 14))
    yield Scope("2/10/a", span(142, 146))
    yield Scope("2/10/b", s(147), BY)
    yield Scope("2/10/c", s(148))
    yield Scope("2/11/a", s(158))
    yield Scope("2/11/b", s("159/3"), PART)
    yield Scope("2/12/a", s(161), PART)
    yield Scope("2/12/b", s(165), PART)
    yield Scope("2/12/c", s(166))
    yield Scope("2/12/d", s(*(f"167/{k}" for k in (1, 2, 3, 4, 5, 7))), PART)
    yield Scope("2/12/e", s("167/6"))
    yield Scope("2/12/f", span(168, 185))
    yield Scope("2/12/g", s(187, 188))
    yield Scope("2/13/a", s(189), BY)
    yield Scope("2/13/b", s(190), FULL, EW)
    yield Scope("2/13/c", sch(21), BY)
    yield Scope("2/14/a", s(191), PART)
    yield Scope("2/14/b", span(192, 195))
    yield Scope("2/14/c", s(196), PART)
    yield Scope("2/14/d", sch(22), PART)
    yield Scope("2/14/e", sch(23), PART)
    yield Scope("2/15/a", s(206))
    yield Scope("2/15/b", s("211/1"), PART)
    yield Scope("2/15/c", s("211/2"), PART)
    yield Scope("2/15/d", sch(25))
    yield Scope("2/15/f", sch(27), PART)
    yield Scope("3/a", s("116/1/c"), BY)
    yield Scope("3/b", s("116/3"), BY)
    yield Scope("3/c", s("136/6/f"))
    yield Scope("3/d", para(17, *range(7, 13)), BY)


def scopes(item):
    if item == MAIN:
        yield from main_scopes()
    elif item == FIRST:
        yield Scope("2", s("6/5", 22, "61/8", "61/9", 81, "96/10", "96/11", 97, "117/1", "117/2",
                           "117/3", "117/4", "138/1", "138/2", "138/5", "138/6", "138/7", "147/4"), PART)
        yield Scope("2", s(82), PART, UK)
        yield Scope("2", para(1, 1, 2, 3, 4, 5, 7, 8, 10, 11, 13, 14, 15, 16) + para(4, 9)
                    + para(7, 4, 5, 6) + para(9, 16) + para(12, 5)
                    + para(17, 1, *(f"6/{n}" for n in range(1, 8))) + para(21, 6), PART)
        yield Scope("3/1/a", s("211/1"), PART)
    elif item == "uksi/2010/1966":
        for tag, root in zip(("i", "ii", "iii", "iv", "v", "vi", "vii"),
                             s("6/6", "38/8", "80/8", "83/11", "94/12", "116/3", 189), strict=True):
            yield Scope("2/2/" + tag, (root,), PART)
        yield Scope("3/a", s("211/1"), PART)
    elif item == "uksi/2010/2191":
        yield Scope("2", s("96/9/b"), PART)
    elif item == "uksi/2011/96":
        yield Scope("2/a", s(150), PART)
        yield Scope("2/b", span(151, 155))
        yield Scope("2/c", s(157))
        yield Scope("2/d", sch(19))
        yield Scope("3", s(159), BY)
    elif item == DUTIES:
        yield Scope("2/a", s(149))
        yield Scope("2/b", s(150), BY)
        yield Scope("2/c", s(156))
        yield Scope("2/d", s("211/1"), PART)
        yield Scope("2/e", s("211/2"), PART)
        yield Scope("2/f", sch(18))
        yield Scope("2/h", sch(27), PART)
    elif item == "uksi/2011/1636":
        yield Scope("2/a", s(37))
        yield Scope("2/b", s("202/1"), PART)
        yield Scope("2/c", s("202/3"))
        yield Scope("2/d", s("202/4"), PART)
    elif item == "uksi/2011/2646":
        yield Scope("2", s("202/1", "202/2", "202/4"), BY)
    elif item == "uksi/2012/1569":
        yield Scope("2", s(197))
        yield Scope("3/a", s(28, 29, 30, *(f"31/{n}" for n in (*range(1, 9), 10))), BY)
        yield Scope("3/b", span(100, 105), BY)
        yield Scope("3/b", s("105/3", "105/4"), BY, NI)
        yield Scope("3/c", s(107), BY)
        yield Scope("3/d", sch(3), BY)
        yield Scope("3/e", sch(16), BY)
        yield Scope("3/f", sch(22), PART)
        yield Scope("3/g", sch(23), PART)
    elif item == "uksi/2012/2184":
        yield Scope("2/a", s("31/9") + sch(2), BY)
        yield Scope("2/b", s(98) + para(13, 2, 5), BY)
    elif item == "uksi/2016/839":
        yield Scope("2", s(78))
    elif item == "uksi/2017/107":
        yield Scope("2/a", s(165), BY)
        yield Scope("2/b", s(*(f"167/{k}" for k in (1, 2, 3, 4, 5, 7))), BY)
    elif item == SCOTTISH:
        yield Scope("2/1/a", s("1/1", "1/2", "1/3", "1/6"), PART, S)
        yield Scope("2/1/b", s(2), PART, S)
        yield Scope("2/1/c", s(3), PART, S)
    elif item == WELSH:
        yield Scope("2", s(2), PART, W)
    elif item == WELSH_DUTY:
        yield Scope("2/a", s(1), PART, W)
        yield Scope("2/b", s(3), PART, W)
    elif item != DEVOLVED:
        raise ValueError(f"Unreviewed Equality order {item}")


def doc(sources, item, version=None):
    if item == ACT:
        pin = DATED if version == str(AS_OF) else ORIGINAL
    elif item in ORDERS:
        pin = ORDERS[item]
    else:
        pin = RELATED[item]
    edition = version or ("enacted" if item.startswith("ukpga/") else "made")
    return pinned(sources, {"url": xml_url(item, edition), "sha256": pin})


def words(document, item):
    return {p: " ".join(v) for p, v in source_words(document, item).items()}


def node(document, key):
    found, = document.root.findall(f".//*[@id='{key}']")
    return found


def made(sources, item, document):
    _, anchors = official_evidence(sources, {document.url: document.digest}, AS_OF)
    day, reason = verified_making_day(anchors[item], AS_OF)
    require(day and {e.get("Date") for e in document.root.iter(META + "Made")} == {str(day)},
            f"Review making date of {item}")
    return str(day), reason


def nonself(item, records):
    return [r for r in records if r["type"] != "coming into force" or r["affecting_act"] != item]


def support(sources, item):
    capture = doc(sources, item)
    feed = feed_for(sources, item)
    others = nonself(item, changes(sources, feed, item))
    expected = [("reg. 11(2)", "omitted", "uksi/2019/649")] if item == SHIPS else []
    require([(r["affected_label"], r["type"], r["affecting_act"]) for r in others] == expected,
            f"Review changes to {item}")
    day, _ = made(sources, item, capture)
    return capture, {"xml": reference(capture), "made": day, "changes": feed, "other_changes": [list(r) for r in expected]}


def main_controls(sources, records):
    expected = {
        "key-b7d04783cce99740a935c5e1cbd2dbc9": ("article/11/5", "inserted", ADDITION + "/article/2", "2010-10-01"),
        "key-85c2a6f1107cc1777f4abaaeccf97753": ("article/10", "excluded", SHIPS + "/regulation/10", "2013-03-27"),
    }
    require(len(records) == 2 and {r["id"] for r in records} == expected.keys(), "Check Order No. 4 controls")
    for record in records:
        target, kind, authority, day = expected[record["id"]]
        stage, = record["stages"]
        require(record["affected_path"] == MAIN + "/" + target and record["type"] == kind and
                record["affecting_path"] == authority and stage["day"] == day, "Different amendment")
    order, add = support(sources, ADDITION)
    regs, exclusion = support(sources, SHIPS)
    key_order, prior = support(sources, PREVIOUS)
    preceding = words(key_order, PREVIOUS)
    base = words(doc(sources, MAIN), MAIN)
    require("immediately after the commencement of the 2010 Order" in base["article/1/2"]
            and preceding["article/1/1"].split("as the ")[1].rstrip(".") in base["article/1/3"]
            and "1st October 2010" in preceding["article/1/2"] and "1st October 2010" in base["article/1/2"]
            and "sub-paragraph 4(4)" in preceding["article/10"] and "omit" in preceding["article/10"],
            "Review prior order and omitted sub-paragraph")
    insertion = text(node(order, "article-2"))
    cutoff = words(order, ADDITION)["article/1/2"]
    require("1st October 2010 at the same time as" in cutoff and "After paragraph (4) of article 11" in insertion
            and "Employment Tribunals (Constitution and Rules of Procedure) Regulations 2004" in insertion
            and "ships, work on hovercraft and seafarers" in insertion and "until regulations under section 81" in insertion,
            "Check insertion of Article 11(5)")
    shipping = words(regs, SHIPS)
    require("27th March 2013" in shipping["regulation/1"] and
            "such aspects of a particular case as are governed by the EU Regulation, Article 10" in shipping["regulation/10"]
            and shipping["regulation/10"].endswith("does not apply."), "Review Article 10 exclusion")
    require("do not come into force" in base["article/10/4"] and "section 30(1)" in base["article/10/4"]
            and "section 30(2)" in base["article/10/5"] and "section 81" in base["article/11/2"]
            and "paragraph 15" in base["article/11/2/a"] and "paragraph 13" in base["article/11/2/a"]
            and all("paragraph 67" in base[p] and "paragraph 61" in base[p] for p in ("article/10/4/a", "article/11/2/b"))
            and all("paragraphs 69 and 70" in base[p] for p in ("article/10/4/b", "article/11/2/c")),
            "Check maritime delays")
    return {"predecessor": prior | {"start": preceding["article/1/2"], "omission": preceding["article/10"]},
            "added_saving": add | {"start": cutoff, "insertion": insertion},
            "article_10_exclusion": exclusion | {"start": shipping["regulation/1"], "text": shipping["regulation/10"]},
            "affected": [list(r) for r in expected.values()]}


def wording(sources):
    capture = doc(sources, MAIN)
    xml = words(capture, MAIN)
    url = f"{TNA}/{MAIN}/pdfs/uksi_20102317_en.pdf"
    link, = [e for e in capture.root.iter(META + "Alternative") if not e.get("Title")]
    require(link.get("URI", "").replace("http:", "https:") == url, "Check print locator")
    path = CACHE / "equality-orders-2010" / "uksi_20102317_en.pdf"
    if not sources.offline:
        download_pdf(url, path, sources)
    require(digest(path) == "ddf106f1142729293e64cb735e855e9e79447045254ac186a01701fd70811c09",
            "Review printed order")
    index = sources.read(f"{TNA}/{MAIN}/resources")
    content = node(index, "content")
    links = [e.get("href") for e in content.iter() if e.get("href", "").endswith(".pdf")]
    require(index.digest == "03c9dd1f477e9169b26e28bcbbd69fd94d5ad2479c5376b76adbf06a1dfb4490" and
            links == [url.removeprefix(TNA)] and not list(capture.root.iter(META + "CorrectionSlip"))
            and "Correction slips if issued will be listed separately" in text(content), "Review correction slips")

    def page(number):
        return " ".join(subprocess.check_output(
            ["pdftotext", "-layout", "-f", str(number), "-l", str(number), str(path), "-"], text=True).split())

    findings = []
    for key, target, closing, n in (("2/9/d", "116(3)", "k", 3), ("2/15/b", "211(1)", "e", 4)):
        phrase = xml["article/" + key]
        require(phrase == f"section {target} in so far as it relates to the provisions set out in paragraph ({closing}));"
                and phrase.count(")") == phrase.count("(") + 1 and f"({key[-1]}) {phrase}" in page(n)
                and f"article/{key[:-1]}{closing}" in xml, f"Check printed punctuation {key}")
        findings.append({"location": "article/" + key, "phrase": phrase, "printed_page": n, "pdf_page": n,
                         "opening": phrase.count("("), "closing": phrase.count(")")})
    spaced, = node(capture, "article-14-1").iter(LEG + "Character")
    require(spaced.get("Name") == "NonBreakingSpace" and spaced.tail.startswith("Schedule 3")
            and "paragraph 22(3)(b) of Schedule 3" in page(9), "Check the explicit space in article 14(1)")
    feed = feed_for(sources, MAIN)
    controls = nonself(MAIN, changes(sources, feed, MAIN))
    main_controls(sources, controls)
    return {"item": MAIN, "order_xml": reference(capture), "made": made(sources, MAIN, capture)[0],
            "commencement": xml["article/1/2"], "print": {"url": url, "sha256": digest(path)},
            "resources": reference(index), "correction_slips_listed": 0, "changes": feed,
            "affected_elsewhere": [r["affected_path"] for r in controls], "findings": findings,
            "excluded": {"location": "article/14/1", "reason": "explicitNonBreakingSpace", "pdf_page": 9},
            "edition": "asMadeOnly"}


def power_chain(sources, rows):
    original, dated = doc(sources, ACT), doc(sources, ACT, str(AS_OF))
    before, after = words(original, ACT), words(dated, ACT)
    require("Minister of the Crown may by order appoint" in before["section/216/3"]
            and "Lord Chancellor" in before["section/216/2"] and "Part 15" in before["section/216/2"]
            and "different purposes" in before["section/207/4/a"] and "saving provision" in before["section/207/4/b"]
            and "unless there is express provision to the contrary" in before["section/207/1"],
            "Review primary appointment authorities")
    require(all(before[p] == after[p] for p in before if p.startswith("section/217/"))
            and "England and Wales" in before["section/217/1"] and "section 190" in before["section/217/2"]
            and "Part 15" in before["section/217/2"] and "Northern Ireland" in before["section/217/3"]
            and all(before["section/217/3/" + k].startswith(v) for k, v in
                    (("a", "section 82"), ("b", "section 105(3) and (4)"), ("c", "section 199"))),
            "Check territorial exceptions")
    sc, wa = doc(sources, SCOTLAND), doc(sources, WALES)
    sc_terms, wa_terms = words(sc, SCOTLAND), words(wa, WALES)
    require("section/38" in provisions(sc).parts["part/4"] and read_assent(sc)["day"] == "2016-03-23"
            and "2 months beginning with the day" in sc_terms["section/72/7"] and
            not any(re.search(r"\b38\b", v) for p, v in sc_terms.items() if p.startswith("section/72/")),
            "Review Scotland Act powers and calendar")
    insertion_sc = text(node(sc, "section-38-9"))
    insertion_wa = text(node(wa, "section-45-6"))
    require("Subject to subsection (4)," in insertion_sc and "In section 216" in insertion_sc
            and "subsections (4) and (6)" in wa_terms["section/45/5"]
            and after["section/216/3"].startswith("Subject to subsections (4) and (6)")
            and "Secretary of State appoints by regulations" in wa_terms["section/71/4"]
            and all(after[f"section/216/{sub}/{limb}"] in passage for sub, passage in
                    ((4, insertion_sc), (6, insertion_wa)) for limb in "abc"),
            "Review devolved powers")
    app, principal = support(sources, PRINCIPAL)
    dates = words(app, PRINCIPAL)
    require(WALES in enabling_sources(app)[1] and "1st April 2018" in dates["regulation/3"]
            and "sections 44 and 45" in dates["regulation/3/i"], "Check Welsh power date")
    amendments = [r for r in rows if r["affected_label"].startswith("s. 216")]
    targets = {(r["affecting_act"], r["affecting_label"], r["affected_label"]) for r in amendments}
    require(targets == {(SCOTLAND, "s. 38(9)", "s. 216(3)"), (SCOTLAND, "s. 38(9)", "s. 216(4)(5)"),
                        (WALES, "s. 45(5)", "s. 216(3)"), (WALES, "s. 45(6)", "s. 216(6)(7)")}
            and len(amendments) == 4, "Review section 216 changes")
    for change in amendments:
        scottish = change["affecting_act"] == SCOTLAND
        target_day = "2016-05-23" if scottish else "2018-04-01"
        entry, = [v for v in change["stages"] if v["day"]]
        require(entry["day"] == target_day and entry["qualification"] == "whole"
                and (scottish or [a["path"] for a in entry["commencing_refs"]] == [PRINCIPAL + "/regulation/3/i"]),
                "Changed enabling date")
    return {"scotland": reference(sc), "wales": reference(wa), "welsh_commencement": principal,
            "insertions": [insertion_sc, insertion_wa], "effect_ids": [r["id"] for r in amendments],
            "scottish_power": "2016-05-23", "welsh_power": "2018-04-01",
            "enacted": {p: w for p, w in before.items() if p.startswith(("section/216/", "section/217/"))},
            "revised": {p: w for p, w in after.items() if p.startswith("section/216/")}}


def appointment_day(item, article, wording_by_path, making):
    clause = "article/" + article
    if item == MAIN:
        clause = "article/2/1" if article.startswith("2/") else "article/3"
    elif item == "uksi/2010/1966" and article.startswith("2/2/"):
        clause = "article/2/1"
    while clause.startswith("article/"):
        line = wording_by_path[clause]
        if "day after the day on which this order is made" in line.lower():
            return clause, str(date.fromisoformat(making) + timedelta(days=1)), "nextDay"
        if dates := printed_date(line):
            day, = dates
            return clause, day, "printedDate"
        clause = clause.rpartition("/")[0]
    raise ValueError(f"No reviewed appointment date for {item}/{article}")


def territorial(root, territories):
    """The statutory extent cap and the narrower devolved-power scopes."""
    if root == "section/82":
        return territories == UK
    if root in ("section/105/3", "section/105/4"):
        return territories == NI
    if root == "section/190":
        return territories == EW
    if root.split("/")[0] == "section" and int(root.split("/")[1]) in (1, 2, 3):
        return territories in (W, S)
    return territories == GB


def check_words(item, lines):
    if item == MAIN:
        require("Subject to articles 3 to 25" in lines["article/2/1"]
                and "the protected characteristic of age" in lines["article/2/3/a"]
                and "third requirement" in lines["article/2/3/b"]
                and "third requirement" in lines["article/2/6/i/ii"]
                and "section 136(1) to (6)(a) to (e)" in lines["article/2/9/g"]
                and "section 158(4)(a) only" in lines["article/2/11/b"]
                and "section 166" in lines["article/2/12/d"]
                and "Part 3" in lines["article/3/d"] and "not coming into force under article 2(9)" in lines["article/3"]
                and "continues on or after 1st October 2010" in lines["article/7/b"]
                and "wholly before 1st October 2010" in lines["article/15"]
                and "continued operation of that saving" in lines["article/16/2"], "Check Order No. 4 limits")
    elif item == FIRST:
        require("enabling subordinate legislation or guidance" in lines["article/2"] and
                "The Code".lower() in lines["article/3/2"].lower() and "continue to have effect" in lines["article/3/2"],
                "Review Order No. 1")
    elif item == SCOTTISH:
        require("subsections (1) to (3) and (6)" in lines["article/2/1/a"] and
                "as originally enacted" in lines["article/2/2"] and "Scottish Ministers" in lines["article/2/1/b"],
                "Check Scottish applications")
    elif item in (WELSH, WELSH_DUTY):
        require("Welsh Ministers" in lines["article/2"] if item == WELSH else
                all("section 2(6)" in lines["article/2/" + k] for k in ("a", "b")), "Check Welsh applications")
    elif item == DEVOLVED:
        require("Wales and Scotland only" in lines["article/3"] and "section 34(2)(a)" in lines["article/4"],
                "Check final devolved exception")


def read_order(sources, item, index, feed):
    capture = doc(sources, item)
    preamble, parents = enabling_sources(capture)
    number, actor, threshold = {
        SCOTTISH: (4, "Scottish Ministers", "2016-05-23"), WELSH: (6, "Welsh Ministers", "2018-04-01"),
        WELSH_DUTY: (6, "Welsh Ministers", "2018-04-01")
    }.get(item, (3, "Secretary of State", "2010-04-08"))
    day, reason = made(sources, item, capture)
    require(ACT in parents and actor in preamble and f"216({number})" in preamble and day >= threshold,
            f"Review appointment power for {item}")
    lines = words(capture, item)
    check_words(item, lines)
    later = nonself(item, changes(sources, feed, item))
    if item == MAIN:
        main_controls(sources, later)
    else:
        require(not later, f"Unexpected changes to {item}")
    # Article 10 of the earlier order expressly removed this sub-paragraph.
    # Avoid attributing original wording already altered by that order to a later start.
    prior = s("87/1", "87/2", "108/4", "132/5/b", "134/6/b", "135/6") + para(3, "17/5/d") + para(11, "4/4") + para(18, "2/2/h")
    paths = set(index.paths)
    require(set(prior) <= paths, "Check the original passages changed before Order No. 4")
    barred = s("186/2", 198, 199, 200, 201, 203, 204, 205, 207, 208, 209, 210, *range(212, 219)) + sch(26)
    authorities, entries = [], []
    for scope in scopes(item):
        article = "article/" + scope.article
        require(article in lines and scope.roots and set(scope.roots) <= paths and
                len(set(scope.roots)) == len(scope.roots), f"Invalid appointment scope in {item}/{article}")
        require(not any(within(p, root) or within(root, p) for root in scope.roots for p in barred),
                f"{item} crosses a statutory timing exception")
        require(all(territorial(p, scope.territories) for p in scope.roots), f"Check extent at {item}/{article}")
        date_clause, appointed, basis = appointment_day(item, scope.article, lines, day)
        require(day <= appointed <= str(AS_OF), f"Review date of {item}")
        if scope.quality == BY:
            require("not already in force" in lines[article] or
                    (item == MAIN and scope.article.startswith("3/") and "not coming into force" in lines["article/3"]),
                    f"Check remainder at {item}/{article}")
        exclude = [p for p in prior if appointed >= "2010-10-01" and any(within(root, p) for root in scope.roots)]
        entries.append({"article": article, "date_clause": date_clause, "basis": basis, "day": appointed,
                        "included": list(scope.roots), "excluded": exclude, "territories": list(scope.territories),
                        "quality": scope.quality})
        authorities.append(Authority(f"{item}/{article}", appointed, tuple(f"{ACT}/{p}" for p in scope.roots),
                                     tuple(f"{ACT}/{p}" for p in exclude), scope.territories, scope.quality))
    return {"xml": reference(capture), "made": day, "making_day_basis": reason, "actor": actor,
            "power": f"section/216/{number}", "power_day": threshold, "preamble": preamble,
            "text": {k: v for k, v in lines.items() if not k.startswith("schedule/")},
            "changes": feed, "later_effect_ids": [e["id"] for e in later], "appointments": entries}, authorities, later


def bindings(owner, orders, index, sources, changed):
    if owner != ACT:
        return ()
    result = {}
    review = None
    status = "laterOrderEffectsNeedReview" if changed else "noLaterOrderEffectRecorded"
    for row in orders:
        item = row["item"]
        feed = row.get("order_change_feed") or {}
        if item not in ORDERS or (item == MAIN) != changed or row.get("status") != "read" or (
                row.get("authority_status") != status or feed.get("complete") is not True
                or feed.get("path") != f"/changes/affected/{item}/data.feed"
                or not isinstance(row.get("later_order_effects"), list)
                or bool(row["later_order_effects"]) != changed):
            continue
        if review is None:
            review = json.loads(REVIEW.read_bytes())
            require(index.paths == provisions(doc(sources, ACT)).paths, "Check original address index")
            if changed:
                require(main_controls(sources, row["later_order_effects"]) == review["amendments"],
                        "Order No. 4 supporting controls differ")
        if item in (WELSH, WELSH_DUTY, SCOTTISH):
            require(power_chain(sources, changes(sources, review["effects"], ACT)) == review["powers"],
                    "Changed devolved authority")
        spec, rules, later = read_order(sources, item, index, feed)
        require(spec == review["orders"][item] and later == row["later_order_effects"] and row["parent"] == ACT
                and row["made"] == spec["made"] and row["appointment_edition"] == row["order_xml"] == spec["xml"],
                f"Different reviewed edition at {item}")
        for rule in rules:
            result[rule] = spec["xml"]
    return tuple(result.items())


def supplemental(owner, orders, index, sources):
    """Replace automatic scopes. Only items cleared through ordinary later-effect controls."""
    return bindings(owner, orders, index, sources, False)


def reviewed_changes(owner, orders, index, sources):
    """Admit Order No. 4 only after the two changes are rechecked."""
    return bindings(owner, orders, index, sources, True)


def targets(record):
    found = set()
    for ref in record["affected_refs"]:
        path = ref["path"]
        require(path and path.startswith(ACT + "/"), "Unresolved affected identity")
        found.add(path)
        if end := ref["up_to"]:
            prefix, a = path.rsplit("/", 1)
            other, b = end.rsplit("/", 1)
            require(prefix == other, "Inconsistent range")
            if a.isdigit() and b.isdigit():
                require(0 < int(a) < int(b) <= 218, "Review numeric range")
                found.update(f"{prefix}/{i}" for i in range(int(a), int(b) + 1))
            else:
                require(len(a) == len(b) == 1 and "a" <= a < b <= "z", "Review letter range")
                found.update(f"{prefix}/{chr(i)}" for i in range(ord(a), ord(b) + 1))
    return sorted(p for p in found if not any(t.startswith(p + "/") for t in found))


def compare_rows(item, records, rules):
    checked = []
    observed = set()
    for record in records:
        if record["affected_label"].startswith("Sch. 26 "):
            continue
        refs = {a["path"] for a in record["affecting_refs"]}
        paths = targets(record)
        require(paths and record["stages"], "No publication target or time")
        for stage in record["stages"]:
            clauses = refs
            # The feed repeats the article 3(d) remainder day in two article 2 rows.
            repeated = item == MAIN and refs == {MAIN + "/article/2/9/k/ii"} and stage["day"] == "2011-03-18"
            if repeated:
                require(record["affected_label"] in ("Sch. 17 para. 7", "Sch. 17 para. 10"), "Review repeated stage")
                clauses = {MAIN + "/article/3/d"}
            hits = [a for a in rules if a.clause in clauses and a.day == stage["day"] and
                    any(within(p, q) or within(q, p) for p in a.included for q in paths)]
            if not all(any(within(p, q) for a in hits for p in a.included) for q in paths):
                raise ValueError(f"Unmatched {item} {record['affected_label']} {record['affecting_label']} {stage['day']}")
            qualities = {a.quality for a in hits}
            require(len(qualities) == 1, f"Mixed review at {record['id']}")
            quality, = qualities
            require(quality == stage["qualification"] or quality == PART or
                    (quality == BY and stage["qualification"] == FULL), f"Stronger reading at {record['id']}")
            observed.update((a, p) for a in hits for p in a.included if any(
                within(p, q) or within(q, p) for q in paths))
            checked.append({"id": record["id"], "target": record["affected_label"], "day": stage["day"],
                            "articles": sorted(clauses), "published": stage["qualification"], "reviewed": quality,
                            "repeated_remainder": repeated})
    missing = {p for a in rules for p in a.included if (a, p) not in observed}
    require(not missing, f"Missing publication matches in {item} {missing}")
    return checked


def old_number(new):
    if new == "106A":
        return None
    n = int(new)
    require(1 <= n <= 107, "Outside the reviewed Schedule 26")
    if 9 <= n <= 12:
        return n - 8
    if n == 15:
        return 5
    return n - 55 if 61 <= n <= 85 else None


def schedule_rules():
    """Appointment instructions are keyed to the publisher's post-renumbering labels."""
    yield FIRST, "3/1/b", ["65/1", "65/2", "65/3", "65/5"], FULL
    yield "uksi/2010/1966", "3/b", ["61"], PART
    for limb, labels, quality in (
            ("i", range(1, 9), FULL), ("ii", range(13, 61), FULL), ("iii", [61], BY),
            ("iv", range(62, 65), FULL), ("v", ["65/4"], FULL), ("vi", range(66, 73), FULL),
            ("vii", [75], FULL), ("viii", [76], PART), ("ix", range(77, 82), FULL), ("x", [82], PART),
            ("xi", range(83, 108), FULL)):
        yield MAIN, "2/15/e/" + limb, [str(k) for k in labels], quality
    for limb, labels, quality in (("i", [9, 10, 11, 12], FULL), ("ii", ["65/6"], FULL),
                                  ("iii", [73, 74], FULL), ("iv", [76], PART), ("v", [82], BY),
                                  ("vi", ["106A"], FULL)):
        yield DUTIES, "2/g/" + limb, [str(k) for k in labels], quality
    yield DEVOLVED, "3", ["76/3/b"], PART


def paragraph_map(sources, appointments, orders):
    before = doc(sources, PREVIOUS)
    earlier = words(before, PREVIOUS)
    require("paragraphs 9 to 12" in earlier["schedule/1/paragraph/1/a"]
            and "becomes paragraph 15" in earlier["schedule/1/paragraph/1/b"]
            and "paragraphs 61 to 85" in earlier["schedule/1/paragraph/1/c"]
            and "Schedule 26" in earlier["article/12"]
            and "paragraph 15(1)" in earlier["schedule/1/paragraph/4"], "Check renumbering")
    inserted = []
    for k in (2, 3, 5, 6):
        outer = node(before, f"schedule-1-paragraph-{k}")
        # A promoted paragraph may itself quote numbered amendments to another Act.
        nested = {child for p in outer.iter(LEG + "P1") if p is not outer
                  for child in p.iter(LEG + "P1") if child is not p}
        inserted.extend(int(text(e.find(LEG + "Pnumber"))) for e in outer.iter(LEG + "P1")
                        if e is not outer and e not in nested)
    mapping = {str(n): old_number(n) for n in range(1, 108)}
    require(inserted == [int(n) for n, old in mapping.items() if old is None]
            and sorted(old for old in mapping.values() if old is not None) == list(range(1, 31)),
            "Check inserted paragraphs and identity partition")
    later, extra = support(sources, INSERT)
    require("on 4th April 2011 except for article 5" in words(later, INSERT)["article/1/2"]
            and "106A" in text(node(later, "article-3-2")), "Check added 106A")
    mapping["106A"] = None
    expected = {}
    for item, art, numbers, quality in schedule_rules():
        record = orders[item]
        clause = "article/" + art
        require(clause in record["text"], "Missing Schedule 26 article")
        _, day, _ = appointment_day(item, art, record["text"], record["made"])
        if item == FIRST:
            require("Paragraph 10(1), (2) and (3) and (5)" in record["text"][clause], "Check old paragraph 10")
        elif item == "uksi/2010/1966":
            require("paragraph 6 of Schedule 26" in record["text"][clause], "Check old paragraph 6")
        for p in numbers:
            expected[item, p] = item + "/" + clause, day, quality
    seen, mapped = set(), []
    for r in appointments:
        if not r["affected_label"].startswith("Sch. 26 "):
            continue
        item = r["affecting_act"]
        stage, = r["stages"]
        refs = {a["path"] for a in r["affecting_refs"]}
        labels = [p.removeprefix(ACT + "/schedule/26/paragraph/") for p in targets(r)]
        top, = {p.split("/")[0] for p in labels}
        for label in labels:
            article, day, quality = expected[item, label]
            require(article in refs and day == stage["day"] and quality == stage["qualification"]
                    and (item, label) not in seen, f"Check Schedule 26 appointment {item} {label}")
            seen.add((item, label))
        old = mapping[top]
        delayed = item == MAIN and top in ("15", "61", "67", "69", "70")
        mapped.append({"id": r["id"], "item": item, "labels": labels, "original_paragraph": old,
                       "article": article, "day": day, "published_quality": quality,
                       "maritime_limit": delayed, "territories": list(W + S) if item == DEVOLVED else None,
                       "cites_original_number": day < "2010-10-01", "exported": False})
    require(seen == expected.keys() and len(mapped) == 114, "Review Schedule 26 row completeness")
    return {"renumbering": reference(before), "addition": extra, "mapping": mapping, "records": mapped}


def inside(path, territory):
    if territory in EW:
        return True
    if territory == "scotland":
        return not any(within(k, path) for k in s(190, 198, 199, 200, 201))
    require(territory == "northernIreland", "Invalid territory")
    return any(within(k, path) for k in s(82, "105/3", "105/4", 199))


def covers(rule, address, territory):
    return (territory in rule.territories and any(within(k, address) for k in rule.included)
            and not any(within(p, address) or within(address, p) for p in rule.excluded))


def matrix(original, rules):
    direct = s("186/2", 203, 204, 205, 207, 208, 209, 210, *range(212, 219))
    original_addresses = publication(original, ACT, False)
    shared = {k: [r["uri"] for r in v] for k, v in original_addresses.items() if len(v) != 1}
    require(len(original_addresses) == 4955 and shared == {f"{ACT}/schedule/17/paragraph/11/{k}":
            [f"http://www.legislation.gov.uk/id/{ACT}/schedule/17/part/3/paragraph/11/{k}n{n}" for n in (1, 2)]
            for k in ("a", "b")},
            "Review the original provision census")
    groups, counts = Counter(), defaultdict(Counter)
    roots = defaultdict(list)
    for rule in rules:
        for unit in {"/".join(p.split("/")[3:5]) for p in rule.included}:
            roots[unit].append(rule)
    for address in sorted(original_addresses):
        path = address.removeprefix(ACT + "/")
        root = "/".join(path.split("/")[:2])
        for place in TERRITORIES:
            applies = inside(path, place)
            is_direct = any(within(p, path) for p in direct)
            hits = tuple(sorted((r.clause, r.day, r.quality) for r in roots[root] if covers(r, address, place)))
            require(not (hits and (not applies or is_direct or root == "schedule/26")), "Wrong covered extent")
            dates = [(d, q) for _, d, q in hits if q != PART]
            require(len(dates) <= 1, f"Competing appointment sources for {address}")
            if not applies:
                outcome = "outside"
            elif is_direct:
                outcome = "direct"
            elif root == "schedule/26":
                outcome = "reserved"
            elif dates:
                outcome = dates[0][1]
            else:
                outcome = "limited" if hits else "open"
            counts[place][outcome] += 1
            groups[place, applies, hits, outcome] += 1
    return {"addresses": len(original_addresses), "shared": shared, "counts": {k: dict(v) for k, v in counts.items()},
            "groups": [{"territory": t, "inside": applies, "claims": [list(hit) for hit in hits],
                        "outcome": result, "count": n} for (t, applies, hits, result), n in sorted(groups.items())]}


def verify(sources):
    original = doc(sources, ACT)
    dated = doc(sources, ACT, str(AS_OF))
    index = provisions(original)
    feed = json.loads(INTAKE.read_bytes())["acts"][ACT]["effects"] if INTAKE.exists() else json.loads(
        REVIEW.read_bytes())["effects"]
    rows = changes(sources, feed, ACT)
    selected = [r for r in rows if r["type"] == "coming into force"]
    require(len(rows) == 1248 and len(selected) == len({r["id"] for r in selected}) == 647
            and {r["affecting_act"] for r in selected} == ORDERS.keys(), "Review Equality Act feed population")
    require(index.parts["part/15"] == span(198, 201) and index.parts["part/8"] == span(108, 112) and
            [index.parts[f"schedule/17/part/{i}"] for i in (1, 2, 3, 4)] ==
            [para(17, 1), para(17, *range(2, 7)), para(17, *range(7, 13)), para(17, 13, 14)],
            "Check the original group boundaries")
    powers = power_chain(sources, rows)
    checks, orders, authorities = [], {}, []
    for item in ORDERS:
        spec, rules, later = read_order(sources, item, index, feed_for(sources, item))
        orders[item] = spec
        if item == MAIN:
            amendments = main_controls(sources, later)
        matches = compare_rows(item, [r for r in selected if r["affecting_act"] == item], rules)
        checks.extend(matches)
        authorities.extend(rules)
    mapping = paragraph_map(sources, selected, orders)
    ids, reserved = {r["id"] for r in checks}, {r["id"] for r in mapping["records"]}
    require(len(ids) == 533 and len(checks) == 535 and sum(r["repeated_remainder"] for r in checks) == 2 and
            ids.isdisjoint(reserved) and ids | reserved == {r["id"] for r in selected}, "Review appointment partition")
    require(len(authorities) == len(set(authorities)) == 135, "Unexpected appointment scope count")
    changes_before = [r for r in rows if r["affecting_act"] == PREVIOUS]
    require(len(changes_before) == 25 and any(r["type"] == "omitted" and r["affected_label"] == "Sch. 11 para. 4(4)"
            for r in changes_before), "Review predecessor changes")
    return {"act": ACT, "as_of": str(AS_OF), "original": reference(original), "dated": reference(dated),
            "effects": feed, "powers": powers, "orders": orders, "amendments": amendments,
            "prior_changes": [{k: r[k] for k in ("id", "affected_label", "affecting_label", "type")}
                              for r in changes_before],
            "comparison": checks, "schedule_26": mapping, "matrix": matrix(original, authorities),
            "counts": {"orders": len(orders), "effects": len(rows), "appointment_rows": len(selected),
                       "matched_rows": len(ids), "reserved_rows": len(reserved),
                       "authorities": dict(Counter(a.quality for a in authorities))},
            "wording": wording(sources), "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(data):
    lines = ["import UKLaw.Legislation.EqualityOrders2010", "", "open UKLaw.Legislation.EqualityOrders2010",
             "set_option maxHeartbeats 8000000", "", f"private def cutoff : Std.Time.PlainDate := {day_term(data['as_of'])}"]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    check(f"({day_term('2016-03-23')} : Std.Time.PlainDate).addMonthsClip 2 = scotlandPower")
    check(f"walesPower = {day_term(data['powers']['welsh_power'])}")
    for item, spec in data["orders"].items():
        n = item.split("/")[-1]
        making = day_term(spec["made"])
        days = {(a["article"].split("/")[1], a["day"]) for a in spec["appointments"]}
        days.update((a["article"].split("/")[4], a["day"]) for a in data["schedule_26"]["records"] if a["item"] == item)
        check(f"powerDay {n} = {day_term(spec['power_day'])}")
        check(f"(compare (powerDay {n}) {making}).isLE = true")
        for article, appointed in sorted(days):
            check(f"appointment {n} {article} {making} = some {day_term(appointed)}")
    for p, k in data["schedule_26"]["mapping"].items():
        if p != "106A":
            check(f"originalNumber {p} = " + ("none" if k is None else f"some {k}"))
    for territory, counts in data["matrix"]["counts"].items():
        groups = []
        for g in data["matrix"]["groups"]:
            if g["territory"] != territory:
                continue
            claims = ", ".join(f"⟨{day_term(d)}, .{q}, true⟩" for _, d, q in g["claims"])
            day = next((d for _, d, q in g["claims"] if q != PART), None)
            if day:
                outcome = (".wholeStarted " if g["outcome"] == FULL else ".fullyStartedBy ") + day_term(day)
            else:
                outcome = ".noWholeAuthorityLocated" if g["inside"] else ".outsidePublishedExtent"
            groups.append(f"⟨{str(g['inside']).lower()}, [{claims}], {outcome}, {g['count']}⟩")
        lines.append(f"private def {territory}Groups : List Group := [\n  " + ",\n  ".join(groups) + "]")
        check(f"valid cutoff {territory}Groups {data['matrix']['addresses']} = true")
        remaining = sum(counts.get(k, 0) for k in ("open", "limited", "direct", "reserved"))
        check(f"counts {territory}Groups = {[counts.get(FULL, 0), counts[BY], counts.get('outside', 0), remaining]}")
    check("533 + 114 = 647")
    check("51 + 34 + 50 = 135")
    check("article1322 .established .established .established = .established")
    check("article1322 .ruledOut .established .established = .ruledOut")
    check("article1322 .established .unverified .established = .unverified")
    for scottish, purpose, day in ((True, "duty", "2018-04-01"), (False, "ministerialPower", "2019-11-22"),
                                   (False, "duty", "2021-03-31"), (False, "enforcement", "2021-03-31")):
        previous = str(date.fromisoformat(day) - timedelta(days=1))
        term = f"devolved {str(scottish).lower()} .{purpose}"
        check(f"{term} {day_term(previous)} .established .established = .ruledOut")
        check(f"{term} {day_term(day)} .established .established = .established")
        check(f"{term} {day_term(day)} .unverified .unverified = .unverified")
    check("devolved false .duty " + day_term("2019-11-22") + " .established .established = .ruledOut")
    check("preservedBefore generalStart = false")
    check(f"enforcementBridge {day_term('2010-09-30')} generalStart .established .established = .established")
    check(f"enforcementBridge {day_term('2010-09-30')} generalStart .unverified .established = .unverified")
    check("preservedSaving .unverified = .unverified")
    check("maritimeDelay 67 .established .ruledOut .ruledOut .ruledOut .ruledOut = .established")
    check("maritimeDelay 67 .established .ruledOut .ruledOut .ruledOut .established = .ruledOut")
    check("maritimeDelay 67 .established .established .ruledOut .ruledOut .established = .established")
    check("maritimeDelay 15 .established .unverified .ruledOut .ruledOut .established = .unverified")
    check("maritimeDelay 19 .established .established .ruledOut .ruledOut .ruledOut = .ruledOut")
    check(f"scheduleAgeDay true true = {day_term('2012-10-01')}")
    check("scheduleAgeDay false true = generalStart")
    return "\n".join(lines) + "\n"


def report(data):
    table = []
    for place, totals in data["matrix"]["counts"].items():
        label = "Northern Ireland" if place == "northernIreland" else place.title()
        table.append("| " + label + " | " + " | ".join(str(totals.get(k, 0)) for k in (
            "direct", FULL, BY, "limited", "open", "reserved", "outside")) + " |")
    instruments = []
    for item, spec in sorted(data["orders"].items(), key=lambda pair: pair[1]["made"]):
        days = {p["day"] for p in spec["appointments"]}
        days.update(p["day"] for p in data["schedule_26"]["records"] if p["item"] == item)
        power = spec["power"].split("/")[-1]
        instruments.append(f"| [{item}]({TNA}/{item}/made) | 216({power}) | {spec['made']} | "
                           f"{', '.join(sorted(days))} | {len(spec['appointments'])} |")
    return f"""# Equality Act 2010 commencement orders

**Sixteen instruments account for 647 commencement entries** among the 1,248
[effects on the Act]({TNA}/changes/affected/ukpga/2010/15) captured for this review.
533 entries match 135 reviewed scopes. Another 114 concern the renumbered Schedule 26
and are kept separate. The [evidence](coverage.json) gives the clauses, days, territory
and effect identifiers, including two repeated March 2011 stages for Schedule 17
paragraphs 7 and 10. Those stages use Order 4 article 3(d) only once.

## Original statutory addresses at 11 December 2026

| Territory | Started directly | Whole day by order | Started by a date | Limited only | Other open | Sch. 26 reserved | Outside extent |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
{chr(10).join(table)}

Each row counts 4,955 original addresses, including parents and their children.
Two reused paragraph labels in Schedule 17 paragraph 11 count once each.
The [original timing review](../westminster-timing/REPORT.md) supplies the direct route.
Section 217 sets extent. Section 82 also extends to Northern Ireland, as do
section 105(3) and (4) and section 199. Section 190 and Part 15 do not extend to Scotland.
No appointment under the Lord Chancellor's Part 15 power appears here. A mixed parent,
a narrow power or a limited application is insufficient for a first day.
The counts give no measure of law currently in force.

| Made order | Power | Made | Appointed days | Exported scopes |
| --- | --- | --- | --- | ---: |
{chr(10).join(instruments)}

The scopes comprise 51 whole, 34 remainder and 50 purpose-limited claims.
54 published stages marked whole are treated conservatively as bounds following
explicit remainder wording. Eleven published remainder stages supply only limited
purposes in the specific article. These differences reflect the evidence threshold.

## Limits and transitions

* [Order 4 articles 2–3]({TNA}/{MAIN}/made) appoint most of the Act from
  1 October 2010, subject to articles 3–25. The Scottish tribunal provisions include
  a rule-making stage followed by the remaining purposes on 18 March 2011.
  The two territorial readings of section 105 use the same clock but different roots.
  Section 37 concerns Scottish premises even though its statutory extent covers Great Britain.
* [Scotland Act 2016 s.38(9)]({TNA}/{SCOTLAND}/section/38/enacted) took effect
  on 23 May 2016 under section 72(7). [Order 403]({TNA}/{SCOTTISH}/made) starts specified
  parts of sections 1–3 on 1 April 2018 within the new section 216(4) limits, including
  the express reference to section 1(3) as originally enacted.
  [Wales Act 2017 s.45]({TNA}/{WALES}/section/45/enacted) was appointed by
  [regulation 3(i)]({TNA}/{PRINCIPAL}/regulation/3/made) for 1 April 2018.
  [Order 1469]({TNA}/{WELSH}/made) starts the Welsh ministerial power on
  22 November 2019. [Order 298]({TNA}/{WELSH_DUTY}/article/2/made) starts the Welsh
  duty and enforcement provisions for the relevant authorities on 31 March 2021.
  The model separates relevant-authority status from the ministerial power.
* The first orders limit many days to subordinate legislation or guidance.
  [Order 1569 article 3]({TNA}/uksi/2012/1569/article/3/made) deals with later age coverage.
  Schedules 22 and 23 retain two purpose-specific claims, with a separate test for age in
  Parts 3 and 7. [Order 2184]({TNA}/uksi/2012/2184/made) supplies the September 2012
  remainder for section 31(9), Schedule 2, section 98 and the affected parts of Schedule 13.
* Articles 7 and 15 of Order 4 distinguish a wholly pre-October act from an act continuing
  into October unlawful under both regimes. Article 16(2) preserves the operation of an
  existing saving. Articles 10 and 11 delay specified maritime amendments. The [same-day
  amendment]({TNA}/{ADDITION}/article/2/made) inserts a tribunal saving in article 11(5).
  [Regulation 10]({TNA}/{SHIPS}/regulation/10/made) disapplies article 10 only as to the
  specified aspects of a case from 27 March 2013. Neither change alters the ordinary
  dates in articles 2 and 3. The shipping facts, applicable regulations and independent
  survival of savings are external inputs. All 16 orders have complete captured controls.

## Separate Schedule 26 identity review

[Order 2279]({TNA}/{PREVIOUS}/schedule/1/made) takes effect immediately before Order 4
under the latter's article 1(2). Original paragraphs 1–4 became 9–12, 5 became 15,
and 6–30 became 61–85. The other 77 new numbered paragraphs were inserted.
[Order 1060]({TNA}/{INSERT}/article/3/made) added 106A on 4 April 2011.
For example, the July 2010 appointment of parts of original paragraph 10 is indexed
in the publisher's feed as paragraph 65. The review maps 36 records to original
paragraphs and 78 to inserted paragraphs. Renumbering leaves identity traceable but
does not establish unchanged text. None of the 114 records supplies an automatic
start. [Order 1322]({TNA}/{DEVOLVED}/made) concerns a narrow amendment to section
34(2)(a) of the 2006 Act for Wales and Scotland only.

Nine previously changed or omitted numbered passages elsewhere are excluded
from positive claims, including Schedule 11 paragraph 4(4). The comparison
also withholds a whole date for any parent spanning such an exclusion.
The evidence records all 25 Act changes attributed to Order 2279.

## Publication checks and verification

[Printed page 3, PDF page 3]({data['wording']['print']['url']}#page=3) and
[printed page 4, PDF page 4]({data['wording']['print']['url']}#page=4) each have
one surplus closing parenthesis, respectively in articles 2(9)(d) and 2(15)(b).
[The made XML]({data['wording']['order_xml']['url']}) agrees. No correction slip appeared
on the [resources list]({TNA}/{MAIN}/resources). Article 14(1) has an explicit nonbreaking
space in the XML and a space on printed and PDF page 9. That apparent issue was an
extraction artefact. The two punctuation findings concern the made version only.

Python verifies the sources, markup, clause selection, group membership and feeds.
[Lean](../../../../UKLaw/Legislation/EqualityOrders2010.lean) checks dates, the
renumbering and inverse, group outcomes and totals, and selected legal conditions.
The [generated checks](Checked.lean) cover 19,820 original address and territory pairs.
The reader does not transfer dates to later wording, decide every saving or establish
surviving law. Offline reproduction uses the cached official responses and Poppler.

~~~sh
python -m audit.equality_orders_2010 --output .audit-cache/equality-orders-2010/replay --expect {REVIEW}
~~~
"""


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", "UKLaw.Legislation.EqualityOrders2010"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        data.update(proof_sha256=digest(lean), report_sha256=digest(work / "REPORT.md"))
        json_file(work / "coverage.json", data)
        names = ("Checked.lean", "REPORT.md", "coverage.json")
        if expect:
            for name in names:
                ref = expect if name == "coverage.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different Equality orders review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["counts"])
