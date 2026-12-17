"""Verify Scotland’s 2009 asbestos Act, ordinary limitation rules and the AXA judgment."""

import argparse
import json
import re
import subprocess
from datetime import date, datetime, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .equality_direct_2010 import (
    CATALOGUE,
    COURT,
    DOCKETS,
    JUDGMENTS,
    Publication,
    clauses,
    read_docket,
)
from .local_act_prints import download_pdf
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2009/asbestos")
REVIEW = OUTPUT / "sources.json"
MODULE = "UKLaw.Legislation.ScottishAsbestos2009"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT, ORDER, P = "asp/2009/4", "ssi/2009/172", "ukpga/1973/52"
SCOT, AGE, OLD, BASE, MODERN = "ukpga/1998/46", "ukpga/1991/50", "uksi/1999/1379", "uksi/1998/3178", "asp/2010/10"
SC28 = SCOT + "/section/28"
DAMAGES, REL, ABUSE, CHILD = "asp/2011/7", "ssi/2011/268", "asp/2017/3", "ssi/2017/279"
VEH, AUTO, SERVICE, OPS = "ukpga/2018/18", "uksi/2021/396", "ukpga/2021/23", "uksi/2021/678"
ROTHWELL, ASSENT, START, JUDGMENT, DAY = "2007-10-17", "2009-04-17", "2009-06-17", "2011-10-12", str(AS_OF)
AXA, WALES = "uksc-2011-0108", "uksc-2014-0043"
DOCS = {
    (MODERN, DAY): "d845d925de7ffdcb3b92eeeb3e239dbfab45cef35d5c2aa3dc8fe8993a88bd48",
    (DAMAGES, DAY): "891be25960e57db47f3d91c54a9d6be04b97fa42cb18296df194f9e3b253ebad",
    (ACT, "enacted"): "641d5348f22292db27132ab3f67532a4b5d5dc181967fc6c33768736cb0caab6",
    (ACT, ASSENT): "672b69977dddbef9440542a6e78ef784e360f6cfa6ec20f8127a895e2eafd0af",
    (ACT, "2009-06-16"): "705045ab85b3b76b6cd5004038e1622b5238bdd07ed10dd7fa9a49f10f5e7375",
    (ACT, START): "414a5a187497f2d2a84c45a11fba7197b235031f3e1f407491baa66857741df2",
    (ACT, JUDGMENT): "54765d52445ae431c15a158d9cded7d47c82dd555e52bab098dafb93da9a3add",
    (ACT, DAY): "f6c49efb8f4df31dddc3fc788a703d018e453f1b10531189509cf4164708bd2a",
    (ORDER, "made"): "b0c520fc6b8068b3b314dfe7404007d0f2b49fc657eee636e08fa98cccd8dc9c",
    (SC28, ASSENT): "43a8bf8560f74ca478ce5d46ac7365e33e7526bfa37fd221ae47811245eb6801",
    (SCOT, JUDGMENT): "57759d3d6ed6fac547d5ae78cf59d0747eada0a6e78d84f4080f016cd8a6ef3c",
    (OLD, "made"): "88efd387ae69b6b4c92807d10dcc78d9ea427f8e746d9aa3006606215ef801d1",
    (BASE, "made"): "a9136b43e77a104657f395cb9c893d226beb3d9dbb9b82dab86776aea7a90d7f",
    (MODERN, "enacted"): "eabab7ec9050c0653748fae684076fb993f50387e157cc22909246dab0cc7f3c",
    (P, ROTHWELL): "03321d4b84a0d3e39613512f1197bfcb9817f9f4dc5ef2331bf57f33aa56e75f",
    (P, START): "6018f533f72b1cb5683f8b3a8533e91631225f8574e513fc26803837c8254970",
    (P, JUDGMENT): "714efa135bfe7c7de5d1e9d0e293911847aa6d962950239226c020fd3e29c1d5",
    (P, DAY): "4c560b8e0af6d6f5726fc3df7290b920f484eac69b3f1611bf91e255a7804c5f",
    (AGE, DAY): "ea580a80178f67a915f53a33c3d830ba1b35dc0a46d098056f57d0daf0d2cb89",
    (DAMAGES, "enacted"): "ba5c147f251f47fbd5a90e5e4db098a154c94cf827d30dca7f84896e01c3014c",
    (REL, "made"): "5186fa470d244def016e49b1bba853d688ee69811efaccd3147784ae53f528b9",
    (ABUSE, "enacted"): "b6f40c700c40a816c45ca6232ffaaf9f457b0b67fd4745182b39b56e73b72276",
    (CHILD, "made"): "dd5ae75bc70a593e8c647f1d807be46cf2832f9d13485816e4b8df5362ec4e7a",
    (VEH, "enacted"): "3cfae9a0a0c280c5694d2aef5755c917980b289c8d6891c7bfbd18ea05c891a1",
    (AUTO, "made"): "7cbc5cb0bffddbf344374e9d5b1bc76868c36c046376fbe57fb891aa7420a3e2",
    (SERVICE, "enacted"): "b04fbcb5ee62fb0ae6716c4927cb1b55f6821c2d7846f2c0c36d10e50d6b0ef1",
    (OPS, "made"): "11de912d8ba63e9df44a3845ec084f6f49e776e6fce6324279fd2d1c171eb948",
}
FEEDS = {
    ACT: (3, "70568447d0bafb5e9d2251258550966905812129e7061dedfa061f20d3f03124"),
    ORDER: (0, "a77e85e1f2f79a18114b12112a07549258ed09f06194336bacc2a04925b62cd3"),
    P: (234, "d3182995f5d7f10a758facf7e3fd5a66e14621b9f54bcd2efe61b93304f0e068"),
    REL: (0, "52327b1b804111ae164e7c6804335d78ac59566c6c84c0ed0348f279cd591985"),
    CHILD: (0, "d87639351459053eb04fd94b392a7573fcfe16a60db7ac5e5dbd94a323bca32c"),
    AUTO: (0, "b12b2c7480818989406daa12f699e4ef0c7e268008632e026e3fef3dd9b2a47e"),
    OPS: (0, "079e917b8e5a0ca71378e2e16d375041e0972eb7af6f1108160dac3ca684ac4e"),
    DAMAGES: (28, "05120347894a3faf81329c1ad10ead787c9240f4b71d4c60eb965a52c998fe89"),
    ABUSE: (1, "bb6d41ef1a1bdcfc6dc76fbe10ee9ea640d7d1192caf93f591eff38cc2afb00c"),
    VEH: (68, "225e12657c254d2426cd022261c366225481964edb3f3f42e927dba91f7f5629"),
    SERVICE: (56, "f0a0e994ec75b8c8c01dac079754b91ce9c1a0e6af3056845504223a7e75df20"),
    OLD: (10, "a2d8f410e664d6132f77ec9fa498225c00e3864556341e28e6374183f8932068"),
    MODERN: (193, "b6ea55277cec64fff300b8d59c3d155e741a76c054672ffe263fa0f727665b9b"),
    AGE: (37, "4984bdb8fdb00ee0464873a3cbdfc5ebbba140e2438163a29831930b7ec7d76a"),
}

CASES = {
    AXA: ("[2011] UKSC 46", "12 October 2011", 74, 177,
          "5ffdb3f896f0eb483b17a46fceb9435b4c86a61ad160a510f295b2986d4b0415",
          "a162a89c469d7d4c7d071ac2d8d94020cf701e41d2baf0f794ed80751b2e1fc4"),
    WALES: ("[2015] UKSC 3", "9 February 2015", 56, 140,
            "bbade25cab7468847bf05276809bed61cd4994c0839bdb21e7d6ab47716780f3",
            "6457ed901512187802ffbcb7fb2156fbea6311320fc828d5c49ffa226ae7f253"),
}
PRINTS = {
    "Print Version": ("asp", "432316788c6ac51917c4c9e7422af77753977a95307e0bf319338b1d014f67a1"),
    "Explanatory Note": ("aspen", "85d8154097ac2af6bdad1e865537e3b3558891123eaf41891158034d2019077c"),
}
APPOINTMENTS = {
    ORDER: (ACT, "4(1)", "article-2", "17th June 2009", "2009-04-29", START),
    REL: (DAMAGES, "19(3)", "article-3", "7th July 2011", "2011-06-15", "2011-07-07"),
    CHILD: (ABUSE, "2(2)", "regulation-2", "4th October 2017", "2017-09-04", "2017-10-04"),
    AUTO: (VEH, "21(1)", "regulation-3", "21st April 2021", "2021-03-24", "2021-04-21"),
    OPS: (SERVICE, "14(2)", "regulation-2", "30th June 2021", "2021-06-07", "2021-06-30"),
}


def hashed(value):
    return sha256(value.encode()).hexdigest()


def passage(doc, key, *phrases):
    node, = doc.root.findall(f".//*[@id='{key}']")
    value = re.sub(r"(\d) (st|nd|rd|th)\b", r"\1\2", " ".join(" ".join(node.itertext()).split()))
    require(all(p in value for p in phrases), f"Review {key} in {doc.url}")
    return value


def check_clauses(words, expected):
    for key, phrase in expected.items():
        require(phrase in words["section/" + key], f"Review words at section {key}")


def original(docs):
    doc = docs[ACT, "enacted"]
    words = clauses(doc, ACT)
    cite, = doc.root.iter(LEG + "Citation")
    require(len(words) == 24 and cite.get("URI").endswith("/id/" + P), "Check Act cross-reference")
    for (item, v), cap in docs.items():
        if item == ACT and v != "enacted":
            require(cap.root.get("RestrictExtent") == "S" and clauses(cap, ACT) == words, f"Changed Act at {v}")
    check_clauses(words, {
        "1/1": "pleural plaques are a personal injury which is not negligible",
        "1/2": "constitute actionable harm", "1/3": "ceases to apply to the extent it has that effect",
        "1/4": "nothing in this section otherwise affects any enactment or rule of law",
        "2/1": "has not caused and is not causing impairment of a person's physical condition",
        "2/2/a": "asbestos-related pleural thickening", "2/2/b": "asbestosis",
        "2/3": "constitutes actionable harm", "2/4": "ceases to apply to the extent it has that effect",
        "3/1": "an action of damages for personal injuries", "3/1/a": "consist of or include",
        "3/1/a/i": "asbestos-related pleural plaques", "3/1/a/ii": "a condition to which section 2 applies",
        "3/1/b": "commenced before the date this section comes into force, has not been determined by that date",
        "3/2": "sections 17 and 18 of the Prescription and Limitation (Scotland) Act 1973",
        "4/1": "other than this subsection and section 5", "4/2": "for all purposes as having always had effect",
        "4/3/a": "settled before the date on which subsection (2) comes into force",
        "4/3/b": "legal proceedings which are determined before that date",
        "5/2": "This Act binds the Crown.",
    })
    require(words["section/2/5"] == words["section/1/4"], "Liability provisos differ")
    return words


def timing(docs, words):
    assent = read_assent(docs[ACT, "enacted"])["day"]
    passage(docs[SC28, ASSENT], "section-28-3", "beginning of the day on which Letters Patent")
    passage(docs[BASE, "made"], "article-3", "principal appointed day is 1st July 1999")
    old = docs[OLD, "made"]
    passage(old, "article-1", "come into force on the principal appointed day")
    passage(old, "article-6-1", "Schedule 1 shall apply")
    passage(old, "article-8", "cease to have effect on the day appointed")
    passage(old, "schedule-1-paragraph-2", "at the beginning of that day",
            "where no provision is made for its coming into force", "receives Royal Assent")
    modern = docs[MODERN, "enacted"]
    cutover = date.fromisoformat(read_assent(modern)["day"]) + timedelta(days=1)
    passage(modern, "section-58-2", "beginning of the day after the day")
    passage(modern, "section-58-3", "Parts 2, 4 and 5, and, in Part 6, section 55(3)")
    for law in [modern, docs[MODERN, DAY]]:
        passage(law, "section-55-1", "day on which Part 1 comes into force")
        passage(law, "section-55-2", "continue to apply", "received Royal Assent before that day")
    passage(docs[MODERN, DAY], "section-55-2A", "article 2(1)")
    passage(docs[MODERN, DAY], "section-55-2B", "Schedule 2")
    require(assent == ASSENT < START < cutover.isoformat() == "2010-06-04", "Check transitional law")
    appointments = {}
    for item, (act, power, key, day, made, expected) in APPOINTMENTS.items():
        order = docs[item, "made"]
        preamble, parents = enabling_sources(order)
        maker = "Scottish Ministers" if item.startswith("ssi") else "Secretary of State"
        passage(docs[act, "enacted"], "section-" + power.replace("(", "-").rstrip(")"), maker)
        require(parents == [act] and maker in preamble and "section" + power in preamble.replace(" ", "")
                and order.root.find(".//" + META + "Made").get("Date") == made, f"Wrong enabling authority {item}")
        body = passage(order, key, day)
        appointed = datetime.strptime(re.sub(r"(?<=\d)(st|nd|rd|th)", "", day), "%d %B %Y").date().isoformat()
        require(made < appointed == expected, f"Wrong operative day {item}")
        appointments[act] = {"authority": item, "power": power, "clause": key, "made": made,
                             "day": appointed, "clause_sha256": hashed(body)}
    passage(docs[ORDER, "made"], "article-2", "Act 2009 coming into force is 17th June 2009")
    passage(docs[REL, "made"], "article-3", "in so far as they are not already in force")
    passage(docs[CHILD, "made"], "regulation-2", "section 1")
    passage(docs[AUTO, "made"], "regulation-3", "the Schedule")
    passage(docs[OPS, "made"], "regulation-2", "in so far as it is not already in force")
    match = re.search(r"period beginning with (.*?) and ending with the day on which this section comes "
                      r"into force is to be left out of account", words["section/3/2"])
    require(match, "Missing section 3 exclusion")
    start = datetime.strptime(match[1], "%d %B %Y").date()
    end = date.fromisoformat(appointments[ACT]["day"])
    require(start.isoformat() == ROTHWELL, "Unexpected starting point")
    return {"extent": "S", "assent": assent, "interpretation_cutover": cutover.isoformat(),
            "by_assent": ["4(1)", "5"], "by_order": ["1", "2", "3", "4(2)", "4(3)"],
            "appointments": appointments, "omission": {"first": start.isoformat(), "last": end.isoformat(),
                                                     "days_inclusive": (end - start).days + 1}}


def limitation(docs):
    def selected(v):
        return {k: val for k, val in clauses(docs[P, v], P).items()
                if re.match(r"section/(17|18|19A|22)/", k)}

    base, now = selected(START), selected(DAY)
    deltas = {}
    for edition, expected in [(ROTHWELL, []), (JUDGMENT, ["18/5"]),
                              (DAY, ["17/1A", "18/1A", "18/5", "19A/1", "22/2"])]:
        other = selected(edition)
        changed = sorted(k for k in set(base) | set(other) if base.get(k) != other.get(k))
        require(changed == ["section/" + k for k in expected], "Check limitation deltas")
        deltas[edition] = changed
    require(len(base) == 25 and len(now) == 27, "Check selected address count")
    for section in ("17", "18"):
        check_clauses(now, {
            section + "/2": "commenced within a period of 3 years after",
            section + "/2/b": "in the opinion of the court, it would have been reasonably practicable",
            section + "/3": "legal disability by reason of nonage or unsoundness of mind",
            section + "/1A": "section 18ZA applies",
        })
    check_clauses(now, {
        "17/1": "other than an action to which section 18 of this Act applies",
        "17/2/a": "the date on which the act or omission ceased, whichever is the later",
        "17/2/b/i": "sufficiently serious", "17/2/b/ii": "attributable in whole or in part",
        "17/2/b/iii": "employer or principal", "18/1": "following the death of any person from personal injuries",
        "18/2/a": "date of death", "18/2/b/i": "attributable in whole or in part",
        "18/2/b/ii": "employer or principal", "18/3": "Where the pursuer is a relative",
        "18/4": "within the period specified in section 17(2) of this Act and that person subsequently dies",
        "18/5": "the Damages (Scotland) Act 2011", "19A/1": "if it seems to it equitable",
        "19A/2": "a final judgment has not been pronounced", "19A/3": "does not include an interlocutor dismissing",
        "19A/4": "shall not be tried by jury", "22/1": "includes any disease",
        "22/2": "assignor of the right of action", "22/3": "actionable, is irrelevant",
        "22/4": "shall not be tried by jury",
    })
    check_clauses(base, {"18/5": "Schedule 1 to the Damages (Scotland) Act 1976"})
    passage(docs[AGE, DAY], "section-8", "17(3), 18(3)", "16 years but under the age of 18 years")
    passage(docs[AGE, DAY], "section-11-2", "two months beginning with")
    passage(docs[DAMAGES, "enacted"], "schedule-1-paragraph-2-1", "in subsection (5)", "1976", "2011")
    passage(docs[DAMAGES, "enacted"], "section-19-4", "transitional, transitory or saving")
    passage(docs[DAMAGES, "enacted"], "section-19-2", "binds the Crown")
    for v in ("enacted", DAY):
        law = docs[DAMAGES, v]
        passage(law, "section-17", "proceedings commenced before section 16 comes into force")
        definition = law.root.find(".//*[@id='section-14-1']")
        relatives, = [e for e in definition.iter(LEG + "OrderedList") if e.get("Type") == "alpha"
                      and "grandparent" in " ".join(e.itertext())]
        limb = " ".join(" ".join(relatives.findall(LEG + "ListItem")[3].itertext()).split())
        start, sep, rest = limb.partition("accepted the")
        require(start == "is a grandparent or grandchild of the deceased, " and sep
                and "or was accepted by the deceased as a grandchild" in rest, "Check paragraph (d)")
    passage(docs[REL, "made"], "article-4", "before 4th May 2006", "Schedule 1 to the 1976 Act",
            "on or after 4th May 2006 and before the appointed day", "paragraph (d)", "“accepted the”")
    passage(docs[ABUSE, "enacted"], "section-1", "The time limit in section 17 does not apply")
    for i in [1, 2, 6]:
        passage(docs[VEH, "enacted"], "schedule-paragraph-" + str(i), "18ZA")
    passage(docs[SERVICE, "enacted"], "schedule-3-paragraph-1-2", "but see section 19AA")
    passage(docs[SERVICE, "enacted"], "schedule-3-paragraph-1-3", "overseas armed forces actions")
    return {"cross_reference": P, "baseline": START, "baseline_addresses": len(base), "dated_addresses": len(now),
            "differences_from_baseline": deltas, "relative_transition": "2006-05-04",
            "paragraph_d_omission": "from “accepted the” to the end of paragraph (d)",
            "special_regimes_reserved": ["17A–D", "18ZA–ZC", "19AA"]}


def selected_effects(effects, times):
    expected = [(ACT, f"s. {i}", "coming into force", ORDER, "art. 2") for i in [1, 2, 3]]
    expected.extend([(P, f"s. {i}", "modified", ACT, "s. 3(2)") for i in [17, 18]])
    expected.extend([
        (P, "s. 18(5)", "words substituted", DAMAGES, "Sch. 1 para. 2(1)"),
        (P, "s. 17A-17D", "inserted", ABUSE, "s. 1"),
        (P, "s. 17(1A)", "inserted", VEH, "Sch. para. 1"),
        (P, "s. 18(1A)", "inserted", VEH, "Sch. para. 2"),
        (P, "s. 18ZA-18ZC", "inserted", VEH, "Sch. para. 3"),
        (P, "s. 22(2)", "words substituted", VEH, "Sch. para. 6(a)"),
        (P, "s. 22(2)", "words inserted", VEH, "Sch. para. 6(b)"),
        (P, "s. 19A(1)", "words inserted", SERVICE, "Sch. 3 para. 1(2)"),
        (P, "s. 19AA", "inserted", SERVICE, "Sch. 3 para. 1(3)"),
    ])
    require(len(effects[ACT]) == 3 and all(not effects[i] for i in APPOINTMENTS), "Check order changes")
    result = []
    for host, label, kind, owner, clause in expected:
        matches = [r for r in effects[host] if (r["affected_act"], r["affected_label"], r["type"],
                   r["affecting_act"], r["affecting_label"]) == (host, label, kind, owner, clause)]
        require(len(matches) == 1, "Missing or ambiguous effect on " + label)
        row, = matches
        day = times["appointments"][ACT if owner == ORDER else owner]["day"]
        dated = [(s["day"], s["qualification"]) for s in row["stages"] if s["day"]]
        references = [r["path"] for r in row["savings"]]
        transitional = [r["path"] for stage in row["stages"] for r in stage["commencing_savings"]]
        expected_refs = {ACT: [ACT + "/section/5/2"], DAMAGES: [DAMAGES + "/section/17", DAMAGES + "/section/19/2"]}
        require(dated == [(day, "whole")] and references == expected_refs.get(owner, [])
                and transitional == ([REL + "/article/4"] if owner == DAMAGES else []),
                f"Check effect scope at {label}")
        result.append({"host": host, "affected": label, "type": kind, "authority": owner,
                       "clause": clause, "day": day, "effect_id": row["id"],
                       "qualifying_refs": references, "commencement_refs": transitional})
    return result


def controls(sources, times):
    feeds, effects = {}, {}
    for item, (count, pin) in FEEDS.items():
        feed = feed_for(sources, item)
        require(feed["complete"] and hashed(json.dumps(feed, sort_keys=True)) == pin, "Review changes to " + item)
        effects[item] = changes(sources, feed, item)
        require(len(effects[item]) == count, "Changed count in " + item)
        feeds[item] = {"count": count, "sha256": pin, "path": feed["path"], "complete": feed["complete"]}
    return {"feeds": feeds, "selected": selected_effects(effects, times)}


def pages_of(path):
    raw = subprocess.check_output(["pdftotext", "-layout", "-enc", "UTF-8", str(path), "-"], text=True)
    return raw.removesuffix("\f").split("\f")


def alpha(text):
    return re.sub("[^a-z0-9]", "", text.lower())


def compare_act(words, source):
    """Match every address, retaining multiplicity for the duplicated liability proviso."""
    body = alpha(source)
    cursor = 0
    for key, wording in words.items():
        text = alpha(wording)
        offset = body.find(text, cursor)
        require(offset >= cursor and text, f"Act text differs at {key}")
        cursor = offset + len(text)
    return list(words)


def prints(sources, docs, words):
    alts = {a.get("Title"): a.get("URI").replace("http:", "https:")
            for a in docs[ACT, "enacted"].root.iter(META + "Alternative")}
    require(set(alts) == set(PRINTS), "Check alternative print links")
    out = {}
    for kind, (prefix, pin) in PRINTS.items():
        name = f"{prefix}_20090004_en.pdf"
        path = CACHE / "scottish-asbestos-2009" / name
        url = f"{TNA}/{ACT}/pdfs/{name}"
        require(alts[kind] == url, "Check print locator")
        if not path.exists() and not sources.offline:
            download_pdf(url, path, sources)
        require(digest(path) == pin, "Changed print")
        pages = pages_of(path)
        row = {"url": url, "sha256": pin, "pages": len(pages)}
        if prefix == "asp":
            require(len(pages) == 2, "Check print pages")
            row["matched_in_order"] = compare_act(words, " ".join(pages))
        else:
            require(len(pages) == 4 and "have not and are not causing physical impairment" in " ".join(pages[1].split())
                    and "pleural plaques in December 2004" in " ".join(pages[1].split())
                    and "case in January 2008" in " ".join(pages[1].split())
                    and "do not have effect in relation to claims settled" in " ".join(pages[2].split()),
                    "Review explanatory notes paragraphs 6–8")
            row["illustration"] = {"paragraph": 7, "page": 2, "hypothetical_trigger": "2004-12-01",
                                   "hypothetical_start_of_action": "2008-01-15"}
        out[kind] = row
    return out


def paragraphs(pages, key):
    """Require consecutive numberings and only known indented citations or quotations."""
    texts, locations, extras = {}, {}, []
    for page, source in enumerate(pages[2:], 3):
        for line in source.splitlines():
            if not line.strip() or re.fullmatch(r"\s*Page [0-9]+\s*", line):
                continue
            match = re.match(r"^(\d{1,3})\.\s+(.+)", line)
            if match:
                number = int(match[1])
                if number == len(texts) + 1:
                    texts[number], locations[number] = [], []
                    line = match[2]
                else:
                    extras.append((len(texts), number))
            if texts:
                texts[len(texts)].append(" ".join(line.split()))
                if page not in locations[len(texts)]:
                    locations[len(texts)].append(page)
    require(extras == ([(13, 3), (50, 167), (56, 404)] if key == AXA else [])
            and len(texts) == CASES[key][3], f"Numbering drift in {key}: {len(texts)}, {extras[:4]}")
    return {i: " ".join(lines) for i, lines in texts.items()}, locations


def judgment(key, catalogue, words):
    citation, day, count, total, docket_sha, pin = CASES[key]
    docket = read_docket(DOCKETS, "/cases/" + key, set(catalogue["sitemap"]["judgment_paths"]))
    indexed, = (r for r in catalogue["dockets"] if r["key"] == key)
    require(indexed == docket and docket["sha256"] == docket_sha and docket["case_status"] == "Judgment given"
            and docket["neutral_citations"] == [citation] and docket["judgment_dates"] == [day], f"Review docket {key}")
    url, = [r["url"] for r in docket["judgment_links"] if r["label"] == "judgment-pdf"]
    row, = (r for r in map(json.loads, (COURT / "publications.jsonl").read_text().splitlines()) if r["url"] == url)
    path = Publication(url, "pdf", (key,)).path(JUDGMENTS)
    require(row["dockets"] == [key] and row["matching_uksc"] == [citation] and row["sha256"] == digest(path) == pin,
            "Review court publication")
    pages = pages_of(path)
    cover = " ".join(pages[0].split())
    require(len(pages) == count and "JUDGMENT GIVEN ON " + day in cover and citation in cover
            and alpha(docket["title"]) in alpha(cover), "Court cover mismatch")
    p, locations = paragraphs(pages, key)
    result = {"docket": {k: docket[k] for k in ("key", "title", "url", "sha256", "judgment_dates")},
              "citation": citation, "pdf": url, "sha256": pin, "total_paragraphs": total, "pdf_pages": count}
    if key == AXA:
        require("[2011] CSIH 31" in cover and datetime.strptime(day, "%d %B %Y").date().isoformat() == JUDGMENT,
                "Check judgment identity")
        result["quoted_act"] = {"paragraph": 13, "matched_in_order": compare_act(words, p[13])}
        fragments = {
            12: "Royal Assent on 17 April 2009", 13: "asbestos-related conditions",
            17: "section 29(2)(d) of the Scotland Act 1998", 28: "victims for the purposes of article 34",
            33: "cannot be dismissed as unreasonable", 35: "sections 1 and 2",
            40: "within the area of risk", 41: "not outside the legislative competence",
            52: "irrationality, unreasonableness or arbitrariness", 64: "third to tenth respondents are directly affected",
            65: "dismiss the appeal", 76: "between the decision in Rothwell and the coming into force",
            84: "make the orders which they propose", 85: "essential agreement", 112: "affect insurers",
            115: "interference with the appellants’ property rights", 116: "should be lawful",
            117: "These are retroactive effects", 123: "new claims, and outstanding claims",
            134: "A1P1 must be rejected", 154: "review for irrationality being excluded",
            175: "rule 58.8(2)", 176: "allow the cross-appeal by the third to tenth respondents",
            177: "dismiss the appeal and allow the cross-appeal",
        }
        require("article 6" in p[17] and "not renewed" in p[17] and "is a possession" in p[28]
                and "pursuing a legitimate aim" in p[28] and "reasonable balance" in p[134], "Review AXA grounds")
        result["findings"] = {"victim": True, "interference": True, "lawful": True, "legitimateAim": True,
                              "fairBalance": True, "directlyAffected": True, "dismissInsurers": True,
                              "allowClaimantParticipation": True, "article6Renewed": False}
    else:
        fragments = {
            60: "Lord Hope’s words", 61: "legislation changes the pre-existing law retrospectively",
            62: "legitimate expectations", 63: "AXA was a stronger case",
            69: "unforeseen and unforeseeable new obligations", 70: "outside the legislative competence",
            71: "much narrower", 139: "infringes A1P1",
        }
        result["treatment"] = "Different Welsh Bill. No automatic transfer of the Scottish fair-balance conclusion."
    result["selected"] = {}
    for i, fragment in fragments.items():
        require(fragment in p[i], f"Review {key} paragraph {i}")
        result["selected"][str(i)] = {"pdf_pages": locations[i], "printed_pages": [n - 1 for n in locations[i]],
                                       "normalized_sha256": hashed(p[i])}
    return result


def verify(sources):
    docs, pins = {}, []
    for (item, v), pin in DOCS.items():
        cap = sources.document(item, v)
        require(pin == cap.digest, f"Different XML {item} {v}")
        docs[item, v] = cap
        pins.append({"item": item, "version": v, "url": cap.url, "sha256": pin})
    words = original(docs)
    times = timing(docs, words)
    law = docs[SCOT, JUDGMENT]
    passage(law, "section-29-1", "outside the legislative competence")
    passage(law, "section-29-2-d", "incompatible with any of the Convention rights")
    passage(law, "section-100-1", "victim for the purposes of Article 34")
    catalogue = json.loads((CATALOGUE / "catalogue.json").read_bytes())
    return {"as_of": DAY, "act": ACT, "documents": pins, "timing": times, "limitation": limitation(docs),
            "controls": controls(sources, times), "prints": prints(sources, docs, words),
            "judgments": {key: judgment(key, catalogue, words) for key in CASES}}


def proof(data):
    t = data["timing"]
    omit = t["omission"]
    illustration = data["prints"]["Explanatory Note"]["illustration"]
    statements = [f"import {MODULE}", "", f"open {MODULE}", "open UKLaw", "open Std.Time", "",
                  "private def yes := Finding.established", "private def no := Finding.ruledOut",
                  "private def unknown := Finding.unverified", "private def plaque : Injury := ⟨.asbestosPlaques, no, no⟩",
                  "private def other : Injury := ⟨.other, unknown, unknown⟩",
                  f"private def onset : PlainDate := {day_term(illustration['hypothetical_trigger'])}",
                  f"private def filed : PlainDate := {day_term(illustration['hypothetical_start_of_action'])}",
                  "private def exampleClaim : Claim := ⟨plaque, onset, review, .absent, .absent, false⟩",
                  "private def mixed : Action := ⟨yes, [other, plaque], filed, .absent⟩",
                  "private def aware (d : PlainDate) : Awareness := ⟨.occurred d, .absent, no⟩",
                  "private def clockAt (d : PlainDate) : Clock := ⟨d, aware d, no, aware d, .none⟩",
                  "private def stale : Clock := clockAt ⟨2004, 10, 1, by decide +kernel⟩",
                  "private def old : Action := { mixed with commenced := appointed.addDays 1 }",
                  "private def adult : Clock := clockAt onset", ""]

    def check(expression):
        statements.append(f"example : {expression} := by decide +kernel")

    check("assent = " + day_term(t["assent"]))
    check("appointed = " + day_term(t["appointments"][ACT]["day"]))
    check("review = " + day_term(data["as_of"]))
    check("rothwell = " + day_term(omit["first"]))
    check("pause.days = " + str(omit["days_inclusive"]))
    for s, tag in [("1", "plaques"), ("2", "thickeningOrAsbestosis"), ("3", "limitation"),
                   ("4(1)", "appointment"), ("4(2)", "deeming"), ("4(3)", "exceptions"), ("5", "titleAndCrown")]:
        require((s in t["by_assent"]) != (s in t["by_order"]), "Unallocated start")
        check(f"starts .{tag} = " + ("assent" if s in t["by_assent"] else "appointed"))
    for condition in ["asbestosThickening", "asbestosis"]:
        for past, now, result in [("yes", "no", "no"), ("no", "yes", "no"), ("unknown", "yes", "no"),
                                  ("no", "no", "yes"), ("unknown", "no", "unknown")]:
            check(f"covered ⟨.{condition}, {past}, {now}⟩ = {result}")
    check("harm exampleClaim = .actionableUnderAct")
    for modification, answer in [
            ("injury := other", "ordinaryLaw"), ("settlement := .occurred assent", "excludedByFinality"),
            ("determination := .occurred assent", "excludedByFinality"), ("settlement := .unknown", "unresolved"),
            ("assessment := assent", "outsideReview"), ("assessment := review.addDays 1", "outsideReview"),
            ("settlement := .occurred appointed", "actionableUnderAct"), ("crown := true", "actionableUnderAct")]:
        check(f"harm {{ exampleClaim with {modification} }} = .{answer}")
    check("delictRoute exampleClaim yes no yes yes = no")
    check("delictRoute exampleClaim yes yes yes unknown = unknown")
    check("pauseApplies mixed = yes")
    for modification, result in [("claimed := [other]", "no"), ("personalInjuryDamages := no", "no"),
                                  ("determination := .occurred assent", "no"),
                                  ("determination := .occurred appointed", "unknown"),
                                  ("determination := .occurred review", "yes"),
                                  ("commenced := appointed, determination := .unknown", "yes")]:
        check(f"pauseApplies {{ mixed with {modification} }} = {result}")
    for start, finish, flag, d, expected in [
            ("onset", "filed", "false", "empty", 1140), ("onset", "filed", "true", "empty", 1049),
            ("(rothwell.addDays (-1))", "rothwell", "true", "empty", 0),
            ("(appointed.addDays (-1))", "appointed", "true", "empty", 0),
            ("appointed", "(appointed.addDays 1)", "true", "empty", 1),
            ("(rothwell.addDays (-2))", "(appointed.addDays 2)", "true", "pause", 3),
            ("(rothwell.addDays (-2))", "(appointed.addDays 2)", "true", "(span filed (appointed.addDays 1))", 2),
            ("stale.base", "old.commenced", "true", "empty", 1111)]:
        check(f"countedDays {start} {finish} {flag} {d} = {expected}")
    for start, finish, result in [("2020-02-29", "2023-02-28", "unknown"), ("2020-02-29", "2023-03-01", "unknown"),
                                  ("2020-01-01", "2023-01-01", "yes"), ("2021-01-01", "2024-01-02", "no")]:
        check(f"withinThree {day_term(start)} {day_term(finish)} false empty = {result}")
    check("within { adult with disability := .period filed onset } filed yes = unknown")
    check("within adult filed unknown = unknown")
    check("within adult filed no = no")
    check("ordinary mixed (.injury adult) = yes")
    check("ordinary old (.injury stale) = no")
    check("injuryBase onset (.occurred rothwell) = some rothwell")
    check("trigger onset ⟨.occurred filed, .occurred rothwell, no⟩ = some rothwell")
    check("trigger onset ⟨.occurred filed, .unknown, yes⟩ = none")
    check("Clock.start { adult with assignation := yes, assignorKnowledge := aware filed } = some filed")
    check("Clock.start { adult with assignation := unknown, assignorKnowledge := aware filed } = none")
    check("deathKnowledge ⟨no, yes, yes⟩ = yes ∧ injuryKnowledge ⟨no, yes, yes⟩ = no")
    check("ordinary old (deathRoute appointed yes adult stale yes no) = no")
    check("ordinary old (deathRoute appointed yes adult stale yes yes) = yes")
    check("ordinary old (deathRoute appointed yes adult stale yes unknown) = unknown")
    check("ordinary old (deathRoute appointed yes adult adult yes no) = yes")
    check("(onDeath appointed no { adult with disability := .unresolved }).disability = .none")
    check("(onDeath appointed yes { adult with disability := .unresolved }).disability = .unresolved")
    new = day_term(t["appointments"][DAMAGES]["day"])
    cutoff = day_term(data["limitation"]["relative_transition"])
    for filed, death, band in [(day_term("2011-07-06"), cutoff, "priorProceedings"),
                               (new, day_term("2006-05-03"), "preMay2006"), (new, cutoff, "transitional"),
                               (new, day_term("2011-07-06"), "transitional"), (new, new, "damages2011")]:
        check(f"relativeDefinition {filed} {death} = .{band}")
    check("grandparentLimb .damages2011 no yes = yes ∧ grandparentLimb .transitional no yes = no")
    for regime, standing, decision, result in [
            ("yes", "yes", "unknown", "needsCourtDecision"), ("yes", "yes", "yes", "overrideAllowed"),
            ("yes", "yes", "no", "barredOnThisRoute"), ("yes", "unknown", "yes", "reserved"),
            ("unknown", "yes", "yes", "reserved")]:
        check(f"screening review old (.injury stale) {regime} {standing} {decision} = .{result}")
    check("screening review mixed (.injury adult) yes yes no = .withinOrdinaryTime")
    check("screening review mixed .specialOrUnresolved yes yes yes = .reserved")
    check("juryExcluded .overrideAllowed no = yes ∧ juryExcluded .withinOrdinaryTime yes = yes")
    facts = data["judgments"][AXA]["findings"]
    values = ["yes" if facts[k] else "no" for k in ["victim", "interference", "lawful", "legitimateAim", "fairBalance"]]
    check(f"axa = ⟨{', '.join(values)}⟩")
    directly = "yes" if facts["directlyAffected"] else "no"
    result = ", ".join("yes" if facts[k] else "no" for k in ["dismissInsurers", "allowClaimantParticipation"])
    check(f"hearing axa .ordinaryIrrationality {directly} = ⟨{result}⟩")
    check("commonLaw .fundamentalLegality = .reserved")
    check("hearing axa .fundamentalLegality unknown = ⟨unknown, unknown⟩")
    check("propertyResult { axa with fairBalance := no } = .succeeds")
    check("propertyResult { axa with victim := no } = .standingNotShown")
    return "\n".join(statements) + "\n"


def report(data):
    axa, wales = [data["judgments"][k]["pdf"] for k in [AXA, WALES]]
    printed, notes = [data["prints"][k]["url"] for k in ("Print Version", "Explanatory Note")]
    return f"""# Scottish asbestos claims, time limits and AXA

**The 2009 Act makes specified conditions actionable under Scots law.** It leaves the remaining grounds of liability in place. The Supreme Court upheld the legislation against the two challenges argued before it. It awarded no damages to individual claimants in that decision.

## What started when

| Date | Authority and effect |
| --- | --- |
| 17 April 2009 | Royal Assent. [Section 4(1) and section 5]({TNA}/{ACT}/enacted) take effect by default, including the appointment power and Crown application. |
| 17 June 2009 | [S.S.I. 2009/172 art. 2]({TNA}/{ORDER}/article/2/made) appoints the day for the rest of the Act under s.4(1). This includes ss.4(2)–(3) as well as ss.1–3. |
| 11 December 2026 | All 24 selected passages match the [dated Scottish text]({TNA}/{ACT}/{DAY}). A dated text can contain provisions before they start. The material also matches on 16 June 2009. |

The default follows [Scotland Act 1998 s.28(3)]({TNA}/{SCOT}/section/28/{ASSENT}), the [principal appointed day]({TNA}/{BASE}/article/3/made) and [1999 Order arts. 1, 6, 8 and Sch. 1 para. 2]({TNA}/{OLD}/made). The [2010 Act ss.55 and 58]({TNA}/{MODERN}/enacted) preserves that interpretation for earlier Acts after 4 June 2010. The [later s.55(2A)–(2B) changes]({TNA}/{MODERN}/section/55/{DAY}) concern other definitions. Only three commencements appear in the Act’s change feed. The operative order and s.4(1) supply the remaining scope. The 1973 Act feed independently identifies both modifications by s.3(2).

## Applying sections 1–5

* **Harm.** Section 1 covers asbestos-related pleural plaques without an impairment condition. Section 2 covers asbestos-related pleural thickening and asbestosis where that condition has caused no physical impairment and causes none now. An impaired claimant may have an ordinary route separately. Contrary rules give way only to the statutory extent. The model still requires findings on duty, breach, causation, defences and other requirements.
* **Time of effect.** From commencement, s.4(2) treats ss.1–2 as always effective. A claim settled before that day, even before proceedings, or proceedings determined before that day fall outside the deeming rule. A settlement on the day itself fails the strict prior-day test. It can still affect recovery independently. The Crown is bound.
* **Limitation.** Section 3 applies separately to personal injury damages actions including a qualifying claim, even mixed actions. For earlier proceedings it requires the action to remain undetermined by commencement. Same-day determination of an earlier action is reserved. The [printed Act, p.2]({printed}#page=2) excludes 17 October 2007 through 17 June 2009 inclusive, **610 days**, only as they overlap the relevant clock.
* **Example.** [Explanatory notes, paras. 6–8, pp.2–3]({notes}#page=2) give months. Choosing 1 December 2004 for the trigger and 15 January 2008 for the pending action gives 1,140 elapsed days and 1,049 counted days. Moving the trigger back to 1 October 2004 and filing on 18 June 2009 leaves 1,111 counted days. The latter clock had already run for more than three years when the exclusion began.

### Ordinary three-year screening

[1973 Act ss.17, 18, 19A and 22]({TNA}/{P}/{DAY}) are compared on the Rothwell date, the appointed day, the AXA judgment date and review date.

* For s.17 take injury or later cessation of a continuing act, then defer to the later relevant awareness date. For s.18 start with death from those injuries. The awareness input is the earlier of actual and reasonably practicable awareness of **all** relevant facts. Both routes require attribution and responsibility. Section 17 also requires sufficient seriousness on the statutory assumptions. Section 22 uses the assignor's awareness on assignation and disregards knowledge of legal actionability.
* Disregard legal disability through nonage or unsoundness of mind of the injured person under s.17 or the relative pursuer under s.18. The interval is supplied after applying relevant law, including any [1991 transition]({TNA}/{AGE}/section/8/{DAY}). Lean proves that an overlapping exclusion counts only once and cannot exceed elapsed time. Multiple disjoint disability intervals are reserved.
* Under s.18(4) separately assess expiry at death and whether a timely lifetime action had been raised. The death clock does not cure that bar. Whether the lifetime clock itself receives the s.3 exclusion is a separate finding. Section 19A can permit an otherwise competent action on equitable grounds, subject to a court decision. The model tests the jury restrictions in ss.19A(4) and 22(4).
* [2011 Act ss.14, 17, 19 and Sch.1]({TNA}/{DAMAGES}/enacted) changed the relative definition. Proceedings begun before 7 July 2011 are saved. For later proceedings [S.S.I. 2011/268 arts.3–4]({TNA}/{REL}/made) uses a modified 1976 definition for deaths before 4 May 2006. From that date through 6 July 2011, paragraph (d) retains grandparent and grandchild kinship and omits the alternatives based on family acceptance. Lean tests that limb only. All other relationships remain separate findings.
* Reserved special regimes include [childhood abuse]({TNA}/{ABUSE}/section/1/enacted) from [4 October 2017]({TNA}/{CHILD}/made), [automated vehicle actions]({TNA}/{VEH}/schedule/enacted) from [21 April 2021]({TNA}/{AUTO}/made) and [overseas armed forces restrictions]({TNA}/{SERVICE}/schedule/3/enacted) from [30 June 2021]({TNA}/{OPS}/made). Their transitional application is outside this model.

The calculation takes whole days after the trigger through commencement of the action. It assumes valid Scottish proceedings, chronology, ordinary applicability and no other suspensions. Without exclusions it tests the corresponding three-year anniversary. It reserves leap-day edges and, after exclusions, the 1,096-day boundary where anniversary conventions may matter. It supplies no litigation deadline. Historic accrual under earlier regimes, old final judgments under s.19A(2)–(3), medical evidence, equitable discretion, service and quantum require separate review.

## Authority and effect of the judgments

[AXA General Insurance v Lord Advocate [2011] UKSC 46]({axa}) concerned the Act's validity. The Court quotes all five sections at [13], [printed pp.6–8, PDF pp.7–9]({axa}#page=7). The reader checks the 24 XML passages in order against both that quotation and the two-page Act print, ignoring punctuation and spacing.

| Issue | Reviewed judicial findings |
| --- | --- |
| Standing and property | [17], [28], [112]–[117]. Applying [Scotland Act ss.29 and 100]({TNA}/{SCOT}/{JUDGMENT}), insurers could invoke the Convention property guarantee. Additional contractual liability interfered with their possessions. The Article 6 argument below was not renewed. |
| Retrospectivity | [33]–[41], [76], [123], [134]. The retrospective burden had a legitimate aim. Earlier compensation practice, uncertainty when risks were written and protection of concluded claims informed the fair balance. The property challenge failed. |
| Common law | [52], [154]. Ordinary irrationality grounds were unavailable against this Scottish primary legislation. Fundamental legality questions remain distinct. |
| Disposition | [64]–[65], [84]–[85], [175]–[177]. The Court dismissed the insurers' appeal and allowed the third to tenth respondents' cross-appeal on participation under the then Court of Session rule 58.8(2). |

[Recovery of Medical Costs for Asbestos Diseases (Wales) Bill [2015] UKSC 3]({wales}) [60]–[63], [69]–[71], [139] distinguishes the Scottish outcome. The majority identified unforeseen obligations and found the Bill beyond competence. Lord Thomas, with Lady Hale, reached a narrower conclusion on section 14. Lean varies fair balance to test the limits of drawing an analogy. This is a selected later treatment, without an exhaustive judicial history or a complete Welsh model.

## Reproduction

[The Lean model](../../../../UKLaw/Legislation/ScottishAsbestos2009.lean) proves conditional results. [Checked.lean](Checked.lean) tests {proof(data).count('example :')} examples. The [receipt](sources.json) records {len(DOCS)} XML captures, {len(FEEDS)} complete change feeds, two statutory PDFs and two court publications. The [journal](journal.json) pins inputs and outputs. Human readings of law and fact and Python extraction remain outside Lean. Strict replay uses the archived sources, Poppler and Lean.

~~~sh
python -m audit.scottish_asbestos_2009 --output .audit-cache/scottish-asbestos-2009/replay --expect {REVIEW}
~~~
"""



def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", MODULE], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        (work / "sources.json").write_text(json.dumps(data, sort_keys=True, indent=2, ensure_ascii=False) + "\n")
        dependencies = [MODEL, Path("audit/scottish_asbestos_2009.py"), Path("UKLaw/Core.lean"),
                        Path("audit/equality_direct_2010.py"), Path("audit/remote_gambling_2014.py")]
        journal = {"as_of": DAY, "kernel_examples": proof(data).count("example :"),
                   "inputs": {str(p): digest(p) for p in dependencies},
                   "outputs": {name: digest(work / name) for name in ("sources.json", "REPORT.md", "Checked.lean")}}
        (work / "journal.json").write_text(json.dumps(journal, sort_keys=True, indent=2) + "\n")
        names = ("sources.json", "Checked.lean", "REPORT.md", "journal.json")
        if expect:
            for name in names:
                ref = expect if name == "sources.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different asbestos review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return journal


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["kernel_examples"], "Lean examples")
