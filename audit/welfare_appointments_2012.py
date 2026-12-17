"""Reconcile the tax-credit substitution and October revocation in SI 2012/1246."""

from .annual_timing_2012 import sections
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import LEG, META, xml_url

ACT, ORIGINAL, CHANGE, LATER = "ukpga/2012/5", "uksi/2012/1246", "uksi/2012/1440", "uksi/2012/2530"
PINS = {
    (ORIGINAL, "made"): "35b18f1135a10093a7155328bff7b113f46d2d65b23bf7335e24dcd1943b799d",
    (CHANGE, "made"): "c19beebde28273b97c83b5a3f1782d713b44754aa4642b6239ad57ac0c0e78b3",
    (LATER, "made"): "d48a0ec2851f2472a1ac909674cd02f8902fb207c55c45c3916024e13eb99702",
    (ORIGINAL, "2012-05-31"): "84bd38fb8c8ff777cd9ecf2878f76d9f4939222010e3f77c1f2c5429111bf394",
    (ORIGINAL, "2012-10-03"): "93f9f4dc37dfb65865c4f03502bc5b424bbb0b28770b0cdc2b20bad0113d573c",
    (ORIGINAL, "2012-10-04"): "fb08d11cf37ca98ba18fbca4e4b7f5f9be1b2c198a57b50f70a4eee2b590aceb",
    (ORIGINAL, "2026-12-11"): "b16be2f0adf987317a99927fdd90b657c96f9d8c61024230bb723ea3d8235ddd",
}


def source(item, edition):
    return {"url": xml_url(item, edition), "sha256": PINS[item, edition]}


def days(changes):
    expected = {(CHANGE, "art. 2", "art. 2(2)", "words substituted"): "2012-05-31",
                (LATER, "art. 2(7)", "art. 2(6)", "revoked"): "2012-10-04"}
    require(len(changes) == len(expected), "Wrong welfare change count")
    result = {}
    for entry in changes:
        stage, = entry["stages"]
        item = entry["affecting_act"]
        key = item, entry["affecting_label"], entry["affected_label"], entry["type"]
        require(entry["affected_act"] == ORIGINAL and key in expected and item not in result
                and stage["qualification"] == "whole" and stage["day"] == expected[key]
                and not entry["savings"] and not stage["commencing_savings"], "Recheck welfare amendment")
        if item == LATER:
            attrs = entry["attributes"]
            require(stage["additional_scope"] and attrs["AffectedExtent"] == "E+W+S"
                    and 'footnote which refers erroneously to "S.I. 2012/1651"' in attrs["Comments"],
                    "Review the publisher's warning on the footnote")
        else:
            require(not stage["additional_scope"], "Review the scope of the substitution")
        result[item] = stage["day"]
    return result[CHANGE], result[LATER]


def day(words, path):
    result, = printed_date(words[path])
    return result


def reviewed_changes(owner, orders, index, sources):
    if owner != ACT:
        return
    by_item = {r["item"]: r for r in orders}
    earlier, later = by_item[ORIGINAL], by_item[LATER]
    if not all(row["status"] == "read" and row["order_change_feed"].get("complete") for row in (earlier, later)):
        return
    require(earlier["authority_status"] == "laterOrderEffectsNeedReview"
            and later["authority_status"] == "noLaterOrderEffectRecorded" and not later["later_order_effects"],
            "Check later appointments and revocations")
    for record in (earlier, later):
        item = record["item"]
        require(record["parent"] == ACT and record["original"] == source(item, "made")
                and record["order_change_feed"] == feed_for(sources, item), f"Order control changed at {item}")
    amendment, revocation = days(earlier["later_order_effects"])

    def words(item, version, made=None):
        doc = pinned(sources, source(item, version))
        if made:
            require(ACT in enabling_sources(doc)[1]
                    and [e.get("Date") for e in doc.root.iter(META + "Made")] == [made]
                    and [e.get("Date") for e in doc.root.iter(LEG + "DateSigned")] == [made],
                    f"Wrong welfare instrument at {item}")
        return {p: " ".join(blocks) for p, blocks in source_words(doc, item).items()}

    # The body expressly names No. 2. Its footnote instead cites No. 3.
    notice = pinned(sources, source(LATER, "made"))
    paragraph, = [e for e in notice.root.iter() if e.get("id") == "article-2-7"]
    link, = paragraph.iter(LEG + "FootnoteRef")
    note, = [e for e in notice.root.iter(LEG + "Footnote") if e.get("id") == link.get("Ref")]
    wrong = sources.document("uksi/2012/1651", "made")
    require("".join(note.itertext()).strip() == "S.I. 2012/1651."
            and "Commencement No. 3" in " ".join(wrong.root.itertext()).replace("No.3", "No. 3"),
            "Review the No. 2 order footnote")
    old = words(ORIGINAL, "made")
    edit = words(CHANGE, "made", amendment)
    new = words(LATER, "made", revocation)
    amended = words(ORIGINAL, amendment)
    before = words(ORIGINAL, "2012-10-03")
    after = words(ORIGINAL, revocation)
    require(amended == before and after == words(ORIGINAL, str(AS_OF)), "Review additional transitions")
    previous, replacement = "sections 122 to 125", "sections 122, 123 and 125"
    require(f"for “{previous}” substitute “{replacement}”" in edit["article/2"]
            and previous in old["article/2/2"]
            and old["article/2/2"].replace(previous, replacement) == amended["article/2/2"],
            "Recheck tax-credit subjects")
    paragraph = "article/2/6"
    removed = {paragraph, *(paragraph + "/" + c for c in "abcd")}
    require(new["article/2/7"] == "Paragraph (6) of article 2 of the Welfare Reform Act 2012 "
            "(Commencement No.2) Order 2012 is revoked." and before.keys() - after.keys() == removed
            and {p: v for p, v in before.items() if p not in removed} == after, "Check revoked limbs")
    june = day(after, "article/2/2")
    superseded = day(before, paragraph)
    interviews = day(new, "article/2/1")
    sanctions = day(new, "article/2/2")
    require(amendment < june and revocation < interviews < superseded < sanctions
            and "section 45 of the Act (interviews)" in new["article/2/1"] and new["article/2/2/c"] == "section 46(4);"
            and before[paragraph + "/a"] == "section 45 (interviews);" and "section 46" in before[paragraph + "/b"],
            "Review October sequencing")
    earlier["reviewed_changes"] = {
        "amendment": amendment, "june": june, "revocation": revocation, "interviews": interviews,
        "superseded": superseded, "sanctions": sanctions, "audit": str(AS_OF),
        "footnote": "S.I. 2012/1651.", "named_order": ORIGINAL,
        "withdrawn": sorted(removed), "original_subjects": [122, 123, 124, 125], "revised_subjects": [122, 123, 125],
    }
    # The earlier regulations-only and other limited limbs give no whole start.
    for limb, subjects, quality in (
        ("1/b", sections("116/2"), "whole"), ("2", sections(122, 123, 125), "whole"),
        ("3/a", sections("44/5"), "whole"), ("4/c", sections(106), "whole"),
        ("5/b", sections("105/4"), "whole"), ("5/c", sections("116/1"), "remainder"),
    ):
        head = "article/2/" + limb.split("/")[0]
        path = "article/2/" + limb
        require(set(subjects) <= set(index.paths) and path in after, "Wrong subject for welfare order")
        for clause in dict.fromkeys((path, head)):
            yield Authority(f"{ORIGINAL}/{clause}", day(after, head), tuple(f"{ACT}/{p}" for p in subjects),
                            (), None, quality), source(ORIGINAL, str(AS_OF))


def proof(acts):
    row, = [a for a in acts if a["act"] == ACT]
    order, = [o for o in row["orders"] if o["item"] == ORIGINAL]
    dates = order["reviewed_changes"]
    names = ("amendment", "june", "revocation", "interviews", "superseded", "sanctions", "audit")
    record = ", ".join(day_term(dates[name]) for name in names)
    return f"""import UKLaw.Legislation.WelfareAppointments2012

open UKLaw.Legislation.WelfareAppointments2012 UKLaw.Interpretation.EventCommencement

private def r : Record := ⟨{record}⟩

example : [122, 123, 124, 125].map (juneSubjects r) =
    [some true, some true, some false, some true] := by decide +kernel
example : activation r.superseded (some r.revocation) r.audit = .revokedBeforeStart := by decide +kernel
example : replacement r .interviews = some {day_term(dates["interviews"])} := by decide +kernel
example : replacement r .sanctionsSubsectionFour = some {day_term(dates["sanctions"])} := by decide +kernel
example : [Limb.interviews, .sanctionsSubsectionFour].all
    (fun limb => replacement r limb != some r.superseded) = true := by decide +kernel
"""
