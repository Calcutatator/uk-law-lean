"""Apply the two additional Scottish order amendments to their precise subjects."""

from . import scotland_orders_2011 as scottish
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .recovered_appointments import require, text
from .sources import LEG, META, identifier

WILDLIFE = "ssi/2011/279"
RECORDS = "ssi/2012/21"
# Amending instrument, day, target, type, made and dated XML digests.
CASES = {
    WILDLIFE: ("ssi/2011/287", "2011-06-29", "article/2/1/l/ii", "substituted",
               "a80e341082f7e22f6d1634d7cf9bc68e746c9ba71cd2e068947ea415122c6790",
               "155336336f375fe5e1858b714a8410eb910b304e6a89e996fb5d29a16230141f"),
    RECORDS: ("ssi/2012/42", "2012-02-23", "article/2", "words inserted",
              "fe750c7ca4043d6330ef72f94b4bff24103fd274b7f3dbfaca9a121161e603e4",
              "231b7aff556061c556a545fc0700859289ba42b695f75ad5ed0e27621874f0a1"),
}


def verify_revision(item, before, after, amending):
    path = CASES[item][2]
    edits = {p for p in before.keys() | after.keys() if before.get(p) != after.get(p)}
    require(edits == {path}, "Other appointment provisions changed")
    words = source_words(amending, CASES[item][0])
    clause, = words["article/2/2"]
    if item == WILDLIFE:
        # The table changed on the appointed day. The code only relies on
        # unaffected entries outside the table and keeps the table qualified.
        replacement, = [text(n) for n in amending.root.iter(LEG + "BlockAmendment")]
        require(clause == "For article 2(1)(l)(ii) substitute—"
                and replacement == "ii " + after[path][0]
                and "the first to the thirteenth" in replacement and "of Part2" in replacement,
                "Check the substituted repeal entries")
    else:
        insertion = ", and the schedule (authorities to which Part1 applies) to,"
        anchor = "(interpretation) of"
        require(clause == f"In article 2, after “{anchor}” insert “{insertion}”."
                and before[path][0].count(anchor) == 1
                and after[path] == (before[path][0].replace(anchor, anchor + " " + insertion),),
                "Check inclusion of the Public Records schedule")


def reviewed_changes(owner, orders, index, sources):
    for order in orders:
        item = order["item"]
        if item not in CASES or not order.get("order_change_feed", {}).get("complete"):
            continue
        amendment, day, target, action, made_sha, revised_sha = CASES[item]
        scottish.parent(owner, index, sources)
        before = scottish.verify_capture(owner, item, order, scottish.review()["orders"][item], sources)
        record, = order["later_order_effects"]
        stage, = record["stages"]
        suffix = "/article/2/2" if item == WILDLIFE else "/article/2"
        require(order["authority_status"] == "laterOrderEffectsNeedReview" and record["type"] == action
                and record["affected_path"] == item + "/" + target and record["affecting_path"] == amendment + suffix
                and stage["qualification"] == "whole" and stage["day"] == day, "Check later Scottish order change")
        amending = sources.document(amendment, "made")
        updated = sources.document(item, str(AS_OF))
        control = feed_for(sources, amendment)
        power, owners = enabling_sources(amending)
        when = source_words(amending, amendment)["article/1"][0].replace("23rdFebruary", "23rd February")
        made, = [n.get("Date") for n in amending.root.iter(META + "Made")]
        require(control["complete"] and control["unique_entries"] == 0 and amending.digest == made_sha
                and updated.digest == revised_sha and owners == [owner] and "Scottish Ministers" in power
                and item in {identifier(n.get("URI", "")) for n in amending.root.iter(LEG + "Citation")}
                and order["made"] <= made <= day and printed_date(when) == (day,), "Verify the amending order")
        after = source_words(updated, item)
        verify_revision(item, before, after, amending)
        groups = list(scottish.groups(owner, item, index))
        if item == RECORDS:
            groups.append(scottish.Group("2", "2012-02-24", ("schedule",)))
        for group in groups:
            require(day <= group.day, "Later change after the appointed day")
            rule, _ = scottish.appointment(owner, item, index, after, order["made"], group)
            yield rule, {"url": updated.url, "sha256": updated.digest}
