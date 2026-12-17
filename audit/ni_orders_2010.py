"""Review Northern Ireland's 2010 commencement orders from the captured Act feeds."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory
from typing import NamedTuple

from . import ni_timing_2010 as timing
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .instrument_date_audit import official_evidence, verified_making_day
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned, publication, within
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

OUTPUT = Path("results/2026-12-11/primary-2010/ni-orders")
REVIEW = OUTPUT / "coverage.json"
TIMING = OUTPUT.parent / "ni-timing/coverage.json"
INTAKE = CACHE / "primary-cohorts/2010/sources.json"
MODEL = Path("UKLaw/Legislation/NorthernIrelandOrders2010.lean")
ANIMAL, HOUSING, WELFARE = "nisr/2010/70", "nisr/2010/251", "nisr/2010/327"
NI = ("northernIreland",)
BUDGET = {6, 8, 11}
ACTS = tuple(f"nia/2010/{n}" for n in range(1, 17))
DOCS = {
    "nisr/2010/70": (1, "581c233912c8bafd3ba9eb6ff723871e7ee53c442281ebcf3288a483d49159f4"),
    "nisr/2012/262": (2, "e0ca7eaf9ef4215d0d454ddd84b02b9f110822ac074962ec2376e40f8cb6c55e"),
    "nisr/2012/247": (2, "6028f3417f5535a3b391277a65778580b551fcd636b09387458569dc39f7b591"),
    "nisr/2010/147": (3, "471901317b32d682fd0d4a50288027cd8ad1c09d123c6823641c397e2621385f"),
    "nisr/2010/101": (4, "a6c43d99ea848332f5bfa810dde28839b6002c3e5e91515039ed7bc5a18893b8"),
    "nisr/2011/227": (7, "f23c19b147151024c46fc32472b685ae9c1f6b87c5ff945db942762482ebfa42"),
    "nisr/2010/251": (9, "7bbae2a563a4a7fc9eeabb16082b8a91285828b7ed2456b13c2861b3cb031fa0"),
    "nisr/2010/309": (10, "fe0a02f11813e148cc6a350a3f60182fccdbcc8b37970eb0874d8d17adfb96e8"),
    "nisr/2013/138": (10, "a3d194069c4e004a22ff0ee556f7e3617b803968f07fada0ff87eaed6f686359"),
    "nisr/2013/31": (10, "530f6585ee442548254de2fd2894f94a81e423c9dd177a7927391e59cdc22ead"),
    "nisr/2011/222": (12, "f82bfc7023c76f4bbaa5c31c0c2c00be1ef02a584a47f4aaa6f068b66209a06e"),
    "nisr/2010/327": (13, "05a66184338792bb8e56af043f2dc4cc56361b5c76a5c7927ebcebab6857b7af"),
    "nisr/2010/341": (13, "9bcf27941d02c6538f4e5ac3d1c5573a04bca8e36a45e4b02bdf48574b8dc174"),
    "nisr/2011/430": (13, "75f0ac2aec504c1e735b83f563fc002152d663fca6828c29749f4cc1a25a5d04"),
    "nisr/2011/213": (13, "15277cddce2251a56f62d2fa1cff3d29114a6f6b8147a92954de1161bd8489db"),
    "nisr/2012/424": (13, "cb8fc10cc871f3931cecb9cf3d5465724d298ee93cf204faa865017c762e214f"),
    "nisr/2017/34": (14, "f8a6eaf454d4d8f42666d5b4cf19bd6d9e4e8a8f0faca788e46d3f184be270b6"),
    "nisr/2011/13": (16, "f647e509a39d390a41dfa754f4d89648c547febed65b1ca782be21d30ebdd886"),
}
PRINTS = {
    ANIMAL: ("8c83f93300663c2ceadea38133ed916fa6770621f4d219fec7b489193227c5ba",
             "88e632720e0f9a3e86f16055b05d3f529ef6e0c4f2f56d5a6fad41c78f11b0ae"),
    HOUSING: ("1a7dafa2767b80a8f76ff25319790f33c201570c6a0bbb4386629607020a3d6c",
              "2d2f7998e6a05bf9e3529a6b5871c26a2c68dc84346c0b256a9d3e24f4667afe"),
    WELFARE: ("18f4dddd55a0e94a11571c7e94159195e5075b50192fe7595b8b6d59bbc1935d",
              "8e0828aee22f6492b143286a897cf1f7b176ad597f3614dc4f7393b2805f9d8f"),
}
DEFINITIONS = {
    2: ("58/1", "Department of the Environment"), 4: ("4", "Department for Social Development"),
    7: ("25", "Department of the Environment"), 10: ("36", "Department of Agriculture and Rural Development"),
    13: ("35", "Department for Social Development"), 16: ("8", "Department of Enterprise, Trade and Investment"),
}
FILES = (MODEL, TIMING, *map(Path, ("audit/ni_orders_2010.py", "audit/ni_timing_2010.py",
    "audit/remote_gambling_2014.py", "audit/primary_cohort.py", "audit/primary_cohort_sources.py",
    "audit/primary_scope.py", "audit/provision_assessment.py", "audit/recovered_appointments.py",
    "audit/commencement_catalogue.py", "audit/instrument_date_audit.py", "audit/primary_commencement.py",
    "audit/local_act_prints.py", "audit/sources.py", "UKLaw/Legislation/NorthernIrelandTiming2010.lean",
    "UKLaw/Interpretation/AuthorityEvidence.lean", "UKLaw/Interpretation/ProvisionLifecycle.lean")))


def s(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def sch(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


class Scope(NamedTuple):
    article: str
    included: tuple
    quality: str = "whole"


def scopes(item):
    """Reviewed selections in the made texts. Scope on the parent is never inferred from its children."""
    if item == ANIMAL:
        yield Scope("2", s(*range(1, 22)) + sch(1, 2, 3), "remainder")
    elif item == "nisr/2012/247":
        yield Scope("2", s(1, 4, *range(7, 14), 16, 17, 18, 20, 27, 28, 30, 31, 32, 34, 44,
                           47, 48, 49, 52, 53) + sch(1, 2), "qualified")
    elif item == "nisr/2012/262":
        yield Scope("2", s(*range(1, 54), 55, 56, 59) + sch(1, 2, 3, 4), "remainder")
    elif item == "nisr/2010/147":
        yield Scope("2/1", s("1/1", "1/2", "1/3", "1/4", 2))
        yield Scope("2/2", s("1/5") + ("schedule",))
    elif item == "nisr/2010/101":
        yield Scope("2", s(1, 3) + sch(1, 2, 3), "remainder")
    elif item == "nisr/2011/227":
        # Part 1 only. Exclude the earlier regulation-making power in s.3(7).
        yield Scope("2", s(1, 2, "3/1", "3/2", "3/3", "3/4", "3/5", "3/6", 4, 5, 6, 7, 8), "remainder")
    elif item == HOUSING:
        yield Scope("2", s(1, 2, 3, 4, *range(6, 18)))
        yield Scope("3", s(5))
    elif item in ("nisr/2010/309", "nisr/2013/31", "nisr/2013/138"):
        if item == "nisr/2010/309":
            yield Scope("2", s(1, 2, 3, 4, 5, "6/1", "6/2", "6/4", "6/5", "6/6", "6/7", 7, 8, 9,
                               11, 12, 13, 14, 32, 33, 34, "38/1", "38/2") + sch(1))
        elif item == "nisr/2013/31":
            yield Scope("2", s(31))
        else:
            yield Scope("2", s(*range(15, 21), *range(22, 31)))
        yield Scope("2", s("38/3") + sch(2), "qualified")
    elif item == "nisr/2011/222":
        yield Scope("2", s(3))
    elif item == WELFARE:
        yield Scope("2/1/a", s(13), "qualified")
        yield Scope("2/1/b", s(13), "qualified")
        yield Scope("2/1/c", s(13), "remainder")
        yield Scope("2/2/a", s(10))
        yield Scope("2/2/b", s(21))
        yield Scope("2/2/c", sch("4/part/3"), "qualified")
        yield Scope("2/2/d", s("34/1"), "qualified")
    elif item == "nisr/2010/341":
        yield Scope("2/1/a", s("11/1", "11/3"))
        yield Scope("2/1/b", s("12/1"))
        yield Scope("2/1/c", s("12/4"), "qualified")
        yield Scope("2/2/a", s("11/2", "11/4", "11/6"))
        yield Scope("2/2/b", s("12/2", "12/3"))
        yield Scope("2/2/c", s("12/4"), "remainder")
    elif item == "nisr/2011/430":
        yield Scope("2/a", s("11/5"), "qualified")
        yield Scope("2/b", s("12/5/a", "12/5/b"))
    elif item == "nisr/2011/213":
        yield Scope("2/a", s("26/1"), "qualified")
        yield Scope("2/b", s("26/2"), "qualified")
        yield Scope("2/c", s("26/2"), "qualified")
    elif item == "nisr/2012/424":
        yield Scope("2/a", s(31))
        yield Scope("2/b", s("32/1", "32/2"), "remainder")
    elif item == "nisr/2017/34":
        yield Scope("2", s(6) + sch(1, *(f"2/paragraph/{p}" for p in (3, 4, 5, "6/1", "6/2"))))
        yield Scope("2", s("8/1", "8/2") + sch(3), "qualified")
    elif item == "nisr/2011/13":
        yield Scope("2", s(1, 2, 3, 4, 6) + ("schedule",), "remainder")
    else:
        raise ValueError(f"No reviewed appointment in {item}")


def verified_parent(owner, authority, root):
    """Specific override for the erroneous XML link in the Housing order."""
    if owner != "nia/2010/9" or authority != HOUSING or root is None:
        return False
    if (identifier(root.get("IdURI", "")) != authority or
            identifier(root.get("DocumentURI", "")) != authority + "/made"):
        return False
    preamble = root.find(f"./{LEG}Secondary/{LEG}SecondaryPrelims/{LEG}SecondaryPreamble")
    note = root.find(f"./{LEG}Secondary/{LEG}ExplanatoryNotes")
    if preamble is None or note is None:
        return False
    refs = [n.get("Ref") for n in preamble.iter(LEG + "FootnoteRef")]
    notes = [n for n in root.iter(LEG + "Footnote") if n.get("id") in refs]
    cited = [identifier(c.get("URI", "")) for n in notes for c in n.iter(LEG + "Citation")]
    return (len(refs) == 1 and [text(n) for n in notes] == ["2010 c.9"] and cited == ["ukpga/2010/9"]
            and text(preamble) == "The Department for Social Development makes the following Order in exercise of "
            "the powers conferred on it by section 19 of the Housing (Amendment) Act 2010."
            and "sections 1 to 17 of the Housing (Amendment) Act (Northern Ireland) 2010" in text(note))


def originals():
    require(digest(TIMING) == "b90e552b7535f1fe2c7556e08fdbbab56e5660a1c29e31c91054d6dc680f9e6f",
            "Check the reviewed Northern Ireland timing rules")
    return json.loads(TIMING.read_bytes())["acts"]


def owner_of(item):
    return f"nia/2010/{DOCS[item][0]}"


def making_day(sources, item, order):
    _, anchors = official_evidence(sources, {order.url: order.digest}, AS_OF)
    day, reason = verified_making_day(anchors[item], AS_OF)
    require(day and {e.get("Date") for e in order.root.iter(META + "Made")} == {str(day)},
            f"Review making date of {item}")
    return str(day), reason


def order_doc(sources, item):
    return pinned(sources, {"url": xml_url(item, "made"), "sha256": DOCS[item][1]})


def day_source(article, words):
    while article.startswith("article/"):
        line = re.sub(r"(\d(?:st|nd|rd|th))(?=[A-Z])", r"\1 ", words[article]).replace("day of ", "")
        dates = printed_date(re.sub(r"([a-z])(?=20\d\d)", r"\1 ", line))
        if dates:
            day, = dates
            return article, day
        article = article.rpartition("/")[0]
    raise ValueError("Missing appointment day")


def verified_control(sources, item, feed):
    rows = changes(sources, feed, item)
    require(all(r["type"] == "coming into force" and r["affecting_act"] == item for r in rows),
            f"Review later changes to {item}")
    return [r["id"] for r in rows]


def checked_order(sources, item, original, index, info, feed):
    owner = owner_of(item)
    order = order_doc(sources, item)
    preamble, parents = enabling_sources(order)
    require(owner in parents or verified_parent(owner, item, order.root), f"Check parent for {item}")
    made, reason = making_day(sources, item, order)
    (power, rule), = [(k, v) for k, v in info["clauses"].items() if v["day"] is None]
    terms = authority_passages(original, owner)[0]
    require(rule["text"] == terms[power] and "order appoint" in terms[power] and info["day"] <= made,
            f"Check original appointment power of {item}")
    section, sub = power.split("/")[1:]
    citation = section + ("" if item == HOUSING else f"({sub})")
    require("section" + citation in preamble.lower().replace(" ", ""), f"Check {item} enabling section")
    chapter = DOCS[item][0]
    if chapter in DEFINITIONS:
        key, maker = DEFINITIONS[chapter]
        require(f"“the Department” means the {maker}" in terms[f"section/{key}"], f"Check maker in {owner}")
    elif chapter == 14:
        maker = "Department for Infrastructure"
    else:
        maker = {1: "Department of Agriculture and Rural Development",
                 3: "First Minister and deputy First Minister, acting jointly", 9: "Department for Social Development",
                 12: "Department for Employment and Learning"}[chapter]
        require(maker in terms[power], f"Review appointing authority in {owner}")
    require(maker in preamble, f"Review authority in {item}")
    if chapter == 3:
        signatures = text(next(order.root.iter(LEG + "SignedSection")))
        require("Peter D. Robinson First Minister Martin McGuinness deputy First Minister" in signatures,
                "Verify joint exercise")
    words = {p: " ".join(w) for p, w in source_words(order, item).items()}
    require("coming into operation" in " ".join(words.values()) or "come into operation" in " ".join(words.values()),
            "Review appointment wording")
    direct = [p for r in info["bindings"] for p in r["roots"]]
    selections, authorities = [], []
    for scope in scopes(item):
        clause = "article/" + scope.article
        date_clause, day = day_source(clause, words)
        require(made <= day <= str(AS_OF), f"Review appointment day for {item}")
        require(scope.included and set(scope.included) <= set(index.paths) and
                len(set(scope.included)) == len(scope.included), f"Unknown or repeated scope for {item}")
        require(not any(within(p, q) or within(q, p) for p in scope.included for q in direct),
                f"{item} includes a direct statutory start")
        require(scope.quality in ("whole", "remainder", "qualified"), f"Invalid scope for {item}")
        if scope.quality == "remainder":
            require(any(t in words[clause].lower() for t in ("not already in operation", "all other purposes")),
                    f"Review remainder in {item}")
        selections.append({"article": clause, "date_clause": date_clause, "day": day, "quality": scope.quality,
                           "included": list(scope.included)})
        authorities.append(Authority(f"{item}/{clause}", day, tuple(f"{owner}/{p}" for p in scope.included),
                                     (), NI, scope.quality))
    return {"owner": owner, "made": made, "making_day_basis": reason, "xml": reference(order), "power": power,
            "maker": maker, "preamble": preamble, "cited_acts": parents, "words": words, "appointments": selections,
            "changes": feed, "self_starts": verified_control(sources, item, feed)}, tuple(authorities)


def supplemental(owner, orders, index, sources):
    """Replacement authority set. The caller must suppress all generic appointments for the 16 Acts."""
    if owner not in ACTS:
        return ()
    result = {}
    original = None
    for order in orders:
        item = order["item"]
        feed = order.get("order_change_feed") or {}
        if item not in DOCS or owner_of(item) != owner or not (
                order.get("status") == "read" and order.get("authority_status") == "noLaterOrderEffectRecorded"
                and order.get("later_order_effects") == [] and feed.get("complete") is True
                and feed.get("path") == f"/changes/affected/{item}/data.feed"):
            continue
        if original is None:
            info = originals()[owner]
            original = pinned(sources, info["original"])
            require(index.paths == provisions(original).paths, "Supplied index differs from the original")
            review = json.loads(REVIEW.read_bytes())["orders"]
        spec, rules = checked_order(sources, item, original, index, info, feed)
        require(all(spec[k] == review[item][k] for k in spec), f"Different evidence for {item}")
        require(owner == order["parent"] and order["made"] == spec["made"]
                and order["order_xml"] == order["appointment_edition"] == spec["xml"],
                f"Different appointment edition for {item}")
        for rule in rules:
            result[rule] = spec["xml"]
    return tuple(result.items())


def print_and_control(sources, item):
    order = order_doc(sources, item)
    pin, resources = PRINTS[item]
    filename = f"nisr_2010{int(item.split('/')[-1]):04d}_en.pdf"
    url = f"{TNA}/{item}/pdfs/{filename}"
    link, = [e for e in order.root.iter(META + "Alternative") if not e.get("Title")]
    require(link.get("URI", "").replace("http:", "https:") == url, "Check print locator")
    path = CACHE / "ni-orders-2010" / filename
    if not sources.offline:
        download_pdf(url, path, sources)
    require(digest(path) == pin, "Changed official print")
    line = " ".join(subprocess.check_output(
        ["pdftotext", "-layout", "-f", "1", "-l", "1", str(path), "-"], text=True).split())
    index = sources.read(f"{TNA}/{item}/resources")
    content, = index.root.findall(".//*[@id='content']")
    links = [e.get("href") for e in content.iter() if e.get("href", "").endswith(".pdf")]
    expected = [url.removeprefix(TNA)]
    if item == ANIMAL:
        expected.append(expected[0].replace("nisr_", "nisrem_"))
    require(index.digest == resources and links == expected and not list(order.root.iter(META + "CorrectionSlip"))
            and "Correction slips if issued will be listed separately" in text(content), "Review correction slips")
    feed = feed_for(sources, item)
    verified_control(sources, item, feed)
    owner = owner_of(item)
    parent = pinned(sources, originals()[owner]["original"])
    made, _ = making_day(sources, item, order)
    evidence = {"item": item, "made": made, "order_xml": reference(order), "act_xml": reference(parent),
                "preamble": enabling_sources(order)[0], "changes": feed, "resources": reference(index),
                "print": {"url": url, "sha256": pin, "printed_page": 1, "pdf_page": 1},
                "correction_slips_listed": 0, "edition": "asMadeOnly"}
    return order, parent, line, evidence


def animal_title(sources):
    order, parent, line, data = print_and_control(sources, ANIMAL)
    title = "Diseases of Animals Act (Northern Ireland) 2010"
    singular = title.replace("Animals", "Animal")
    power = "Section 22(1) and (2) of the " + singular
    clause = "“the Act” means the " + title + "."
    short, = source_words(parent, owner_of(ANIMAL))["section/23"]
    words = source_words(order, ANIMAL)
    require(power in data["preamble"] and power + "(b)." in line and "(b) 2010 c. 1" in line
            and clause in words["article/1/2"] and clause in line and short == f"This Act may be cited as the {title}."
            and "12th day of March 2010" in words["article/2"][0] and owner_of(ANIMAL) in enabling_sources(order)[1],
            "Check Animal/Animals against the printed preamble and statutory title")
    return dict(data, location="preamble", title_as_printed=singular, article_1_2=clause,
                statutory_title=title, short_title_clause=owner_of(ANIMAL) + "/section/23", day="2010-03-12")


def housing_title(sources):
    order, parent, line, data = print_and_control(sources, HOUSING)
    title = "Housing (Amendment) Act (Northern Ireland) 2010"
    shortened = title.replace(" (Northern Ireland)", "")
    words = source_words(order, HOUSING)
    act = source_words(parent, owner_of(HOUSING))
    wrong = pinned(sources, {"url": xml_url("ukpga/2010/9", "enacted"),
                             "sha256": "e9bad35d8250b0da557cafdd0429229b824f4a51bca6275d3bf428d2f8b0c1f2"})
    unrelated = source_words(wrong, "ukpga/2010/9")
    require(verified_parent(owner_of(HOUSING), HOUSING, order.root)
            and f"section 19 of the {shortened}(a)." in line and "(a) 2010 c.9" in line
            and f"sections 1 to 17 of the {title}" in line and words["article/1/2"][0] in line
            and words["article/1/2"][0].endswith(shortened + ".")
            and act["section/20"] == (f"This Act may be cited as the {title}.",)
            and "Department for Social Development may by order appoint" in act["section/19/1"][0]
            and unrelated["section/32"] == ("This Act may be cited as the Child Poverty Act 2010.",)
            and "responsible local authority" in unrelated["section/19"][0], "Check housing power and citing link")
    return dict(data, location="preamble footnote (a)", title_as_printed=shortened, statutory_title=title,
                article_1_2=words["article/1/2"][0], short_title_clause=owner_of(HOUSING) + "/section/20",
                wrong_link="ukpga/2010/9", linked_xml=reference(wrong), linked_title="Child Poverty Act 2010",
                correct_link=owner_of(HOUSING), power=owner_of(HOUSING) + "/section/19/1")


def welfare_parenthesis(sources):
    order, parent, line, data = print_and_control(sources, WELFARE)
    words = source_words(order, WELFARE)
    phrase, = words["article/2/2/b"]
    title = "Child Support, Pensions and Social Security Act (Northern Ireland) 2000"
    require(phrase == "section 21 of the Act (repeal of sections 53 to 57 of the " + title + ";"
            and phrase.count("(") == phrase.count(")") + 1 and f"(b) {phrase[:-1]}(b); (c) the entries" in line
            and "(b) 2000 c. 4 (N.I.)" in line and "23rd September 2010" in words["article/2/2"][0]
            and f"{title} (c. 4), omit sections 53 to 57" in source_words(parent, owner_of(WELFARE))["section/21"][0],
            "Review unmatched parenthesis and printed footnote marker")
    return dict(data, location="article/2/2/b", phrase=phrase, opening=2, closing=1, day="2010-09-23")


def roads_devolution(sources):
    rename, start = [
        pinned(sources, {"url": xml_url(item, version), "sha256": pin}) for item, version, pin in (
            ("nia/2016/5", "enacted", "24593510869b47cff3171a198e61f9832b01969e92d6f18642ccd103595078bd"),
            ("nisr/2016/89", "made", "0dc7c6391ac746b30d2402d825d232683646900c01773da0b7ecb257dc0a788a"))]
    text_rename, = source_words(rename, "nia/2016/5")["section/1/6"]
    text_order, = source_words(start, "nisr/2016/89")["article/2"]
    require("The Department for Regional Development is renamed the Department for Infrastructure." == text_rename
            and "sections 1 and 2 of" in text_order and printed_date(text_order) == ("2016-05-08",)
            and "nia/2016/5" in enabling_sources(start)[1]
            and "nia/2016/5" in enabling_sources(order_doc(sources, "nisr/2017/34"))[1],
            "Check the departmental rename")
    return {"renaming": reference(rename), "commencement": reference(start), "section_1_6": text_rename,
            "article_2": text_order, "limit": "name change only"}


def targets(row):
    """Expand the two closed subsection ranges and drop non-terminal schedule references."""
    paths = set()
    for ref in row["affected_refs"]:
        path = ref["path"]
        require(path and path.startswith(row["affected_act"] + "/"), "Unresolved affected target")
        paths.add(path)
        if end := ref["up_to"]:
            prefix, first = path.rsplit("/", 1)
            other, last = end.rsplit("/", 1)
            require(prefix == other and int(first) < int(last), "Check range endpoints")
            paths.update(f"{prefix}/{i}" for i in range(int(first), int(last) + 1))
    return sorted(p for p in paths if not any(t.startswith(p + "/") for t in paths))


def reconcile(item, rows, rules):
    """Check all published appointment rows against text-derived dates, scopes and articles."""
    found = set()
    out = []
    for r in rows:
        stage, = r["stages"]
        refs = {a["path"] for a in r["affecting_refs"]}
        require(not stage["invalid_date"] and stage["day"] and not stage["prospective"] and
                r["affected_act"] == owner_of(item) and r["affecting_act"] == item,
                f"Invalid appointment record {r['id']}")
        addresses = targets(r)
        require(addresses, "Missing publication target")
        if item == "nisr/2011/227" and addresses == ["nia/2010/7/section/3"]:
            require(stage["qualification"] == "remainder", "Review the s.3 limit")
            addresses = [f"nia/2010/7/section/3/{i}" for i in range(1, 7)]
        matches = [a for a in rules if a.clause in refs and a.day == stage["day"] and
                   all(any(within(root, p) for root in a.included) for p in addresses)]
        require(len(matches) == 1, f"Check stage identity in {r['id']}")
        rule, = matches
        require(rule.quality == stage["qualification"] or
                (rule.quality == "remainder" and stage["qualification"] == "whole"), f"Scope differs at {r['id']}")
        found.update((rule, p) for p in rule.included if any(within(p, a) for a in addresses))
        out.append({"id": r["id"], "target": r["affected_label"], "clause": rule.clause,
                    "published": stage["qualification"], "reviewed": rule.quality, "day": rule.day})
    require(found == {(a, p) for a in rules for p in a.included}, f"Check omitted appointments for {item}")
    return out


def unit(chapter, path):
    branch, number, *tail = path.split("/") if "/" in path else [path, "0"]
    split = {3: ("1",), 10: ("6", "38"), 13: ("11", "12", "26", "32", "34")}
    if branch == "section" and number in split.get(chapter, ()):
        limb = 0
        if chapter == 13 and number == "12" and tail[:1] == ["5"] and len(tail) > 1:
            limb = {"a": 1, "b": 2, "c": 3}[tail[1]]
        return ("body", int(number), int(tail[0]) if tail else 0), limb
    return timing.subject(chapter, path), 0


def partition(owner, original, info, rules):
    chapter = int(owner.split("/")[-1])
    groups = Counter()
    direct = [f"{owner}/{p}" for b in info["bindings"] for p in b["roots"]]
    counts = Counter()
    publication_paths = publication(original, owner, False)
    require(len(publication_paths) == info["addresses"] and all(len(v) == 1 for v in publication_paths.values()),
            f"Check original address set {owner}")
    for path in sorted(publication_paths):
        u, limb = unit(chapter, path.removeprefix(owner + "/"))
        hits = tuple(sorted(((int(r.clause.split("/")[2]), r.day, r.quality) for r in rules
                            if any(within(root, path) for root in r.included)), key=lambda h: h[1]))
        whole = [day for _, day, q in hits if q == "whole"]
        by = [day for _, day, q in hits if q == "remainder"]
        dated = any(within(root, path) for root in direct)
        require(len(whole + by) <= 1 and not (dated and hits), f"Competing start authority at {path}")
        result = "wholeStarted" if whole else "fullyStartedBy" if by else "noWholeAuthorityLocated"
        counts["direct" if dated else result] += 1
        groups[u, limb, dated, hits, result, next(iter(whole + by), "")] += 1
    require(len(groups) == len({(u, limb) for u, limb, *_ in groups}), "Non-uniform address group")
    return (dict(counts), [{"subject": list(u), "limb": limb, "direct": dated, "stages": [list(r) for r in hits],
             "result": result, "day": day, "count": n} for (u, limb, dated, hits, result, day), n in sorted(groups.items())])


def repeal_tables(sources, orders):
    """Check appointments below XML provision granularity without promoting parent addresses."""
    def rows(owner, key):
        return timing.provision_rows(pinned(sources, originals()[owner]["original"]), key)

    def schedule(item):
        return orders[item]["words"]["schedule"]

    forestry = rows("nia/2010/10", "schedule-2")
    first = schedule("nisr/2010/309")
    second = schedule("nisr/2013/31")
    third = schedule("nisr/2013/138")
    require(len(forestry) == 8 and forestry[1]["item"] == "The whole Act." and "1953" in forestry[1]["title"]
            and forestry[4]["title"] == forestry[5]["title"] and "1977" in forestry[4]["title"]
            and "Article 7." == forestry[4]["item"] and "Schedules 1 and 2" in forestry[5]["item"]
            and "Article 7 of the Agriculture" in first and "Schedules 1 and 2 to the Agriculture" in second,
            "Check the 1953 and 1977 split repeals")
    for row in forestry:
        i = row["row"]
        if i != 2:
            title = re.split(r" \((?:c\.|NI )", row["title"].removeprefix("The "))[0]
            require(title in (second if i == 6 else first), f"Review Forestry Schedule 2 row {i}")
        row["order"] = None if i == 2 else 31 if i == 6 else 309
    require("sections 1, 2, 3, 9, 10, 11, 12, 14(1B) and (1C), 15, 16, 17, 18, 19 and 20" in first
            and "section 14(1), (1A), (2), (3) and (4)" in second
            and "sections 13 and 22" in third and all("Forestry Act (Northern Ireland) 1953" in t
                                                       for t in (first, second, third)), "Check 1953 appointments")
    older = [(n, "", 309) for n in (1, 2, 3, 9, 10, 11, 12, 15, 16, 17, 18, 19, 20)]
    older += [(14, sub, 309) for sub in ("1B", "1C")] + [(14, sub, 31) for sub in ("1", "1A", "2", "3", "4")]
    older += [(13, "", 138), (22, "", 138)]
    welfare = rows("nia/2010/13", "schedule-4-part-3")
    words = orders[WELFARE]["words"]
    require(len(welfare) == 29 and "section 149(5)" in welfare[4]["item"] and "paragraph (af)" in welfare[4]["item"]
            and "paragraph 3(e)" in welfare[12]["item"] and "paragraphs 6(3), 13 and 14(3)" in welfare[28]["item"]
            and "paragraphs 13 and 14(3)" in words["article/2/2/c/vi"], "Check welfare table")
    limbs = {5: "i", 13: "ii", 21: "iii", 22: "iv", 23: "iv", 24: "iv", 25: "iv", 27: "v", 29: "vi"}
    for row in welfare:
        i = row["row"]
        limb = limbs.get(i)
        if limb:
            title = re.split(r" \((?:c\.|NI )", row["title"].removeprefix("The "))[0]
            require(title in words[f"article/2/2/c/{limb}"], f"Check Welfare Part 3 row {i}")
        row["limb"] = limb
        row["members"] = {"6(3)": False, "13": True, "14(3)": True} if i == 29 else {"": bool(limb)}
    roads = rows("nia/2010/14", "schedule-3")
    require(len(roads) == 10 and [r["row"] for r in roads if "Street Works" in r["title"]] == [3, 4, 10]
            and "Street Works (Northern Ireland) Order 1995 and the Street Works (Amendment) (Northern Ireland) Order 2007"
            in schedule("nisr/2017/34"), "Review roads entries")
    for row in roads:
        row["day"] = "2017-09-04" if "Street Works" in row["title"] else "2010-08-14"
    return {"forestry": forestry, "forestry_1953": [list(r) for r in older], "welfare": welfare, "roads": roads}


def transition_clauses(orders):
    checks = {
        ANIMAL: {"3/1": "offences committed after", "3/2": "but which continues after that date"},
        "nisr/2011/222": {"3/1": "subject to paragraph (2)", "3/2": "Industrial Court which occurred before 19th June 2011"},
        "nisr/2012/262": {"3": "not determined by the appointed day", "4/3": "immediately prior to that application",
                          "6/1": "application for a restricted licence is received", "6/1/a": "operating a business",
                          "6/1/b": "agrees to certain undertakings", "6/1/c": "pays the appropriate fee",
                          "6": "may issue the applicant with a temporary permit", "6/2": "unless suspended or revoked",
                          "6/2/a": "on the grant", "6/2/b": "28 days commencing on the date",
                          "6/3/a": "date of the Department’s refusal", "6/3/b": "date of disposal or withdrawal",
                          "6/4": "Sections 9 and 10 of the Act shall not apply"},
        WELFARE: {"3": "section 26(3) and (4)"},
    }
    for item, clauses in checks.items():
        require(all(phrase in orders[item]["words"][f"article/{key}"] for key, phrase in clauses.items()),
                f"Check transitional conditions of {item}")
    return {k: list(v) for k, v in checks.items()}


def intake():
    # The collector can add other Acts. Pin only these 16 parent source records.
    selected = INTAKE if INTAKE.exists() else REVIEW
    roster = json.loads(selected.read_bytes())["acts"]
    require({k for k in roster if k.startswith("nia/")} == set(ACTS), "Incomplete 2010 NI roster")
    return {k: {field: roster[k][field] for field in ("title", "original", "effects")} for k in ACTS}


def verify(sources):
    acts, nonbudget = intake(), originals()
    orders, selections, totals, quality, discrepancies = {}, Counter(), Counter(), Counter(), Counter()
    seen = set()
    for owner, registration in acts.items():
        original = pinned(sources, registration["original"])
        require(original.url == xml_url(owner, "enacted"), "Review original edition")
        records = changes(sources, registration["effects"], owner)
        appointments = defaultdict(list)
        for row in records:
            if row["type"] == "coming into force":
                item = row["affecting_act"]
                require(item in DOCS and owner_of(item) == owner and row["id"] not in seen,
                        f"Unexpected or repeated appointment {row['id']}")
                seen.add(row["id"])
                appointments[item].append(row)
        registration["effects_count"] = len(records)
        registration["appointment_count"] = sum(len(v) for v in appointments.values())
        registration["orders"] = sorted(appointments)
        if int(owner.split("/")[-1]) in BUDGET:
            require(not appointments, f"Unexpected Budget order for {owner}")
            continue
        info = nonbudget[owner]
        require(info["original"] == registration["original"], f"Prior timing analysis has a different {owner}")
        index = provisions(original)
        rules = []
        for item, rows in sorted(appointments.items()):
            spec, bound = checked_order(sources, item, original, index, info, feed_for(sources, item))
            spec["published_appointments"] = reconcile(item, rows, bound)
            for effect in spec["published_appointments"]:
                discrepancies[f"{effect['published']}:{effect['reviewed']}"] += 1
            orders[item] = spec
            rules.extend(bound)
        if owner == "nia/2010/2":
            effects = [r for r in records if r["type"] != "coming into force"
                       and any(st["day"] == "2012-07-01" for st in r["stages"])]
            require(Counter(r["affecting_act"] for r in effects) == {"nisr/2012/257": 33, "nisr/2012/261": 13},
                    "Check coincident goods vehicle changes")
            registration["same_day_reservations"] = [
                {k: r[k] for k in ("id", "type", "affected_label", "affecting_act", "affecting_label")} for r in effects]
        local, groups = partition(owner, original, info, rules)
        registration.update(counts=local, addresses=info["addresses"], groups=groups)
        totals.update(local)
        quality.update(rule.quality for rule in rules)
        selections.update(rule.quality for rule in rules for _ in rule.included)
    require(set(orders) == set(DOCS) and len(orders) == 18 and len(seen) == 341 and
            sum(a["effects_count"] for a in acts.values()) == 666, "Review NI effects population")
    require(totals == {"direct": 627, "wholeStarted": 450, "fullyStartedBy": 1112, "noWholeAuthorityLocated": 227},
            "Unexpected address outcomes")
    require(discrepancies == {"whole:whole": 96, "whole:remainder": 132,
                               "remainder:remainder": 49, "qualified:qualified": 64}, "Check differences with publisher")
    counts = {"acts": len(acts), "effects": 666, "appointment_rows": len(seen), "orders": len(orders),
              "authorities": dict(quality), "scope_roots": dict(selections), "addresses": sum(totals.values()),
              "partition": dict(totals), "published_to_reviewed": dict(discrepancies)}
    return {"as_of": str(AS_OF), "counts": counts, "acts": acts, "orders": orders,
            "tables": repeal_tables(sources, orders), "transitions": transition_clauses(orders),
            "roads_rename": roads_devolution(sources), "wording": animal_title(sources), "housing": housing_title(sources),
            "welfare": welfare_parenthesis(sources), "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(data):
    lines = ["import UKLaw.Legislation.NorthernIrelandOrders2010", "",
             "open UKLaw.Legislation.NorthernIrelandOrders2010", "set_option maxHeartbeats 8000000", "",
             f"private def cutoff : Std.Time.PlainDate := {day_term(data['as_of'])}", ""]

    def check(expression):
        lines.append(f"example : {expression} := by decide +kernel")

    outcomes = ("direct", "wholeStarted", "fullyStartedBy", "noWholeAuthorityLocated")
    for owner, act in data["acts"].items():
        if "groups" not in act:
            continue
        chapter = owner.split("/")[-1]
        entries = []
        for g in act["groups"]:
            subject, *numbers = g["subject"]
            address = f".{subject} " + " ".join(map(str, numbers))
            stages = ", ".join(f"⟨{n}, {day_term(day)}, .{q}⟩" for n, day, q in g["stages"])
            direct = str(g["direct"]).lower()
            result = "." + g["result"] + (f" {day_term(g['day'])}" if g["day"] else "")
            entries.append(f"⟨{address}, {g['limb']}, {direct}, [{stages}], {result}, {g['count']}⟩")
        lines.append(f"private def entries{chapter} : List Review := [\n  " + ",\n  ".join(entries) + "]")
        check(f"verify {chapter} cutoff entries{chapter} {act['addresses']} = true")
        check(f"byOutcome entries{chapter} = {[act['counts'].get(k, 0) for k in outcomes]}")
        lines.append("")
    counts = data["counts"]
    for key in outcomes:
        check(" + ".join(str(a["counts"].get(key, 0)) for a in data["acts"].values() if "counts" in a)
              + " = " + str(counts["partition"][key]))
    check(" + ".join(str(counts["partition"][k]) for k in outcomes) + f" = {counts['addresses']}")
    check(" + ".join(str(len(v["published_appointments"])) for v in data["orders"].values())
          + f" = {counts['appointment_rows']}")
    lines.append("")
    for row in data["tables"]["forestry"]:
        result = f"some {row['order']}" if row["order"] else "none"
        check(f"forestryEntry {row['row']} = {result}")
    for n, sub, selected in data["tables"]["forestry_1953"]:
        check(f'forestry1953 {n} "{sub}" = some {selected}')
    check('forestry1953 14 "" = none')
    for row in data["tables"]["welfare"]:
        for member, selected in row["members"].items():
            check(f'welfareEntry327 {row["row"]} "{member}" = {str(selected).lower()}')
    for row in data["tables"]["roads"]:
        check(f"roadsEntry {row['row']} = some {day_term(row['day'])}")
    check("appliesSectionSix .ruledOut .established .established = .established")
    check("appliesSectionSix .ruledOut .established .ruledOut = .ruledOut")
    check("appliesSectionSix .ruledOut .established .unverified = .unverified")
    check("appliesSectionSix .established .ruledOut .ruledOut = .established")
    check(f"industrialCourt {day_term('2011-06-18')} = false")
    check(f"industrialCourt {day_term('2011-06-19')} = true")
    check("oldApplication .established .established = .established")
    check("oldApplication .established .ruledOut = .ruledOut")
    check("publicationExemption .established .established .ruledOut = .established")
    check("publicationExemption .ruledOut .unverified .established = .established")
    check("publicationExemption .established .unverified .ruledOut = .unverified")
    check("mayIssue .established .established .established .unverified = .unverified")
    check("mayIssue .established .established .established .ruledOut = .ruledOut")
    check("mayIssue .established .established .established .established = .established")
    check(f"ceases (.refusalNoAppeal {day_term('2012-07-01')}) = some {day_term('2012-07-29')}")
    check(f"ceases (.appealDisposalOrWithdrawal {day_term('2012-08-05')}) = some {day_term('2012-09-02')}")
    check(f"ceases (.granted {day_term('2012-07-03')}) = some {day_term('2012-07-03')}")
    check("ceases .unresolved = none")
    return "\n".join(lines) + "\n"


def report(data):
    ordered = []
    for owner, act in data["acts"].items():
        if "counts" not in act:
            continue
        c = act["counts"]
        ordered.append(f"| [{owner}]({TNA}/{owner}/enacted) | {act['addresses']} | {c.get('direct', 0)} | "
                       f"{c.get('wholeStarted', 0)} | {c.get('fullyStartedBy', 0)} | "
                       f"{c.get('noWholeAuthorityLocated', 0)} |")
    instruments = []
    for item, order in data["orders"].items():
        dates = ", ".join(sorted({a["day"] for a in order["appointments"]}))
        power = order["power"].removeprefix("section/").replace("/", "(") + ")"
        instruments.append(f"| [{item}]({TNA}/{item}/made) | {order['owner']} s. {power} | {order['made']} | "
                           f"{dates} | {len(order['published_appointments'])} |")
    return f"""# Commencement orders for the Northern Ireland Acts of 2010

**The orders give 450 whole start dates and 1,112 latest start dates at original addresses.**
The [original timing review](../ni-timing/REPORT.md) already dates 627.
The remaining 227 lack a whole date here. These counts include both parent and child addresses.
Each records a timing rule on an original address. The result gives no measure of law in force.

All 16 original Acts were checked against 666 entries on the captured changes feeds.
Of these, 341 entries explicitly record coming into force under 18 instruments for 11 Acts.
Five Acts have no such entries, including the [three Budget Acts](../ni-budget/REPORT.md),
whose timing is reviewed separately. A generic record about commencement of amendments
to an Act is outside this selection.

| Non-Budget Act | Original addresses | Direct | Whole by order | Bound by order | Open |
| --- | ---: | ---: | ---: | ---: | ---: |
{chr(10).join(ordered)}
| Total | 2,416 | 627 | 450 | 1,112 | 227 |

## Evidence

| Made text | Parent power | Made | Appointments | Published effects |
| --- | --- | --- | --- | ---: |
{chr(10).join(instruments)}

[The evidence](coverage.json) retains 39 scopes, their dates, original XML hashes,
the reviewed parent powers, the statutory language and each published effect identifier.
Each order has its own complete changes feed. No unreviewed amendment to an order is accepted.
A whole scope can supply a first day. A remainder supplies only a date by which the
provision had started. A limited purpose supplies neither. The comparison preserves
96 whole, 49 remainder and 64 limited-purpose rows as published. For 132 rows labelled
whole, the text expressly appoints what is still outstanding. They supply bounds here.
This conservative treatment does not imply the publisher made 132 errors.

* [Goods Vehicles Order 247]({TNA}/nisr/2012/247/made) limits 22 June 2012 to making regulations.
  [Order 262]({TNA}/nisr/2012/262/made) appoints the remainder on 1 July. There are also
  46 effects that day under [Rule 257]({TNA}/nisr/2012/257/made) and [Rule 261]({TNA}/nisr/2012/261/made).
  They include omission of section 3(4) and replacement of section 12. The reader reserves
  these changes and gives no conclusion that replaced text ever operated in its original form.
* [Justice]({TNA}/nisr/2010/147/made) has joint signatures. Section 1(1)–(4) starts on 10 April,
  subsection (5) on 12 April. There is no single first day here for section 1.
  [Local Government]({TNA}/nisr/2011/227/made) dates the remainder of Part 1.
  The regulation power in section 3(7) had already started. Section 3 as a whole remains mixed.
* The three [Forestry]({TNA}/nia/2010/10/section/39/enacted) schedules leave sections 6(3),
  10 and 21 without a verified appointment here. Section 10 requires an approved draft.
  Seven of eight Schedule 2 entries can be traced as complete rows. The model splits
  the 1953 Act row by specified provision, including distinct days within section 14.
* [Welfare]({TNA}/nisr/2010/327/made) separates regulation-making, decisions and the remaining
  uses of section 13. Section 34(1) follows selected repeals. Eight complete rows of
  Schedule 4 Part 3 are covered along with paragraphs 13 and 14(3) in the final row.
  Paragraph 6(3) in that row is left open. The transitory rule in article 3 depends
  on section 26(3) and (4). [Order 213]({TNA}/nisr/2011/213/made) is limited to parts of
  section 26(1) and (2) and supplies no date for those other subsections.
* [Roads]({TNA}/nisr/2017/34/made) dates the three Street Works entries in Schedule 3
  on 4 September 2017. Seven other entries started on 14 August 2010.
  [Section 1(6)]({TNA}/nia/2016/5/section/1/enacted) and [Order 89]({TNA}/nisr/2016/89/made)
  establish the department's name change. The analysis assumes the maker's stated
  capacity and does not reconstruct every transfer of functions.

## Transitional tests

The [Lean model](../../../../UKLaw/Legislation/NorthernIrelandOrders2010.lean)
tests article 3 of [Order 70]({TNA}/nisr/2010/70/article/3/made), including an offence
beginning before section 6 starts and continuing beyond that instant. It tests the
[Employment Order]({TNA}/nisr/2011/222/article/3/made) distinction between Industrial Court
appointments before 19 June 2011 and appointments from that day. Both are application
conditions, separate from the statutory start.

For [Order 262 articles 3, 4 and 6]({TNA}/nisr/2012/262/made), pending applications
under the 1967 Act stay under that regime. The model checks the separate exemptions
from sections 9 and 10 and the four conditions for temporary permit discretion.
A grant ends the permit that day. In the absence of a grant, the model counts 28 days
including the applicable refusal, appeal disposal or withdrawal date. It assumes
no intervening suspension or revocation and leaves an unknown event unresolved.

## Original publication checks

* [Order 70, printed page 1, PDF page 1]({data['wording']['print']['url']}#page=1)
  gives the singular “Animal” in the preamble. The order's article 1(2) and
  [section 23]({TNA}/nia/2010/1/section/23/enacted) give “Animals”.
* [Order 251, printed page 1, PDF page 1]({data['housing']['print']['url']}#page=1)
  shortens the Housing Act title by omitting the jurisdiction in the recital and
  article 1(2). The note gives the full name. The [made XML]({data['housing']['order_xml']['url']})
  links footnote (a) to [the Child Poverty Act]({TNA}/ukpga/2010/9/section/32/enacted).
  The printed chapter, title, Department, [appointment power]({TNA}/nia/2010/9/section/19/enacted),
  two dates and 17 effects identify the Northern Ireland Housing Act. Only the XML adds that wrong link.
* [Order 327, printed page 1, PDF page 1]({data['welfare']['print']['url']}#page=1)
  and its [made XML]({data['welfare']['order_xml']['url']}) leave the descriptive
  parenthesis in article 2(2)(b) unclosed. The following footnote marker has its own
  brackets. The reference to [section 21]({TNA}/nia/2010/13/section/21/enacted) remains identifiable.

The three official resources lists showed no correction slip. These observations concern
the original editions. They establish neither current wording nor invalidity.

## Verification boundary

Python checks original texts, feed replay, dated and qualified clauses, printed
pages and membership of address groups. Lean independently checks the appointment
selection and clock for each group, partition counts, table assignments and the
specified application tests. Text interpretation and grouping remain external inputs.
No inference passes from an address to later inserted or replaced text. Subsequent
repeals, all savings, wider application and current operation require separate work.

Offline replay uses the cached official files and Poppler.

~~~sh
python -m audit.ni_orders_2010 --output .audit-cache/ni-orders-2010/replay --expect {REVIEW}
~~~
"""


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandOrders2010"], check=True)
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
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different NI orders review in {name}")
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
