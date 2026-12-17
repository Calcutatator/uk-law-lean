"""Bounded readings of the four unparsed NI orders affecting the 2013 cohort.

The s 13(1) appointments are historical stages, each with a statutory stop.
Do not promote them to continuous operation in the ordinary lifecycle model.
"""

import re

from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .instrument_dates import calendar_day
from .primary_cohort_events import checked
from .primary_commencement import AS_OF
from .provision_assessment import Authority, pinned
from .recovered_appointments import require
from .sources import META, xml_url

JUSTICE = "nia/2013/7"
CHARITIES = "nia/2013/3"
# Parent, enabling subsection, target, made, appointed. Compare all five fields
# with the official text and dates before accepting the historical stage.
REVIEWED = {
    "nisr/2013/162": (JUSTICE, "13(2)", "section 13(1)", "2013-06-06", "2013-06-08"),
    "nisr/2013/192": (JUSTICE, "13(3)", "section 13(1)", "2013-07-11", "2013-07-13"),
    "nisr/2015/296": (JUSTICE, "13(3)", "section 13(1)", "2015-07-07", "2015-07-10"),
    "nisr/2015/256": (CHARITIES, "10(2)", "section 4", "2015-05-22", "2015-06-01"),
}
WINDOW_ORDERS = frozenset(i for i, row in REVIEWED.items() if row[0] == JUSTICE)
EXCEPTION = "except in so far as it relates to applications made to the Department before that date."
POWER = {
    JUSTICE: {
        "section/13/1": ("at any time when this subsection is in operation", "Sunday"),
        "section/13/1/a": ("the holding of a magistrates", "any criminal jurisdiction"),
        "section/13/1/b": ("in connection with", "any criminal jurisdiction"),
        "section/13/2/a": ("comes into operation on such day as the Department may by order appoint",),
        "section/13/2/b": ("ceases to be in operation one month after that day",),
        "section/13/3": ("at any time when subsection (1) is not in operation", "come into operation again"),
        "section/13/4": ("appointed under subsection (3)", "ceases to be in operation one month after that day"),
        "section/13/5": ("approval of the First Minister and deputy First Minister acting jointly",),
        "section/13/5/a": ("Chief Constable has requested",),
        "section/13/5/b": ("consulting the Lord Chief Justice", "exceptional circumstances"),
        "section/15/1": ("Except as provided by subsection (2) and section 13",),
    },
    CHARITIES: {
        "section/4": ("functions", "transferred", "Commission"),
        "section/10/2": ("Sections 4 and 5(1)", "such day or days as the Department may by order appoint"),
    },
}


def article(item, wording):
    """Match the entire article. Any additional or omitted qualification needs review."""
    owner, _, target, _, expected_day = REVIEWED[item]
    if owner == JUSTICE:
        pattern = r"The day for the coming into operation of (section 13\(1\)) of the 2013 Act is (.+)\."
        quality = "whole"
    else:
        pattern = (r"The day appointed for the coming into operation of (section 4) of the Charities Act "
                   r"\(Northern Ireland\) 2013 \(educational endowments\) is (.+), " + re.escape(EXCEPTION))
        quality = "qualified"
    match = re.fullmatch(pattern, wording)
    require(match and match[1] == target and calendar_day(match[2]) == expected_day,
            f"Review article 2 of {item}")
    return target, expected_day, quality


def binding(order, index, sources):
    item = order["item"]
    owner, power, _, made, _ = REVIEWED[item]
    receipt = order["appointment_edition"]
    require(receipt == order["order_xml"] and receipt["url"] == xml_url(item, "made")
            and order["parent"] == owner and order["enabling_acts"] == [owner],
            f"Unexpected appointment source for {item}")
    capture = pinned(sources, receipt)
    preamble, parents = enabling_sources(capture)
    require(parents == [owner] and f"section {power} of the " in preamble, f"Wrong enabling power for {item}")
    require(capture.root.find(f".//{META}Made").get("Date") == order["made"] == made,
            f"Wrong making day for {item}")
    words = source_words(capture, item)
    if owner == JUSTICE:
        require(set(words) == {"article/1/1", "article/1/2", "article/2"}
                and "Criminal Justice Act (Northern Ireland) 2013" in preamble
                and all(term in preamble for term in ("section 13(5)", "acting jointly",
                    "a request from the Chief Constable", "after consultation with the Lord Chief Justice"))
                and "means the Criminal Justice Act (Northern Ireland) 2013." in plain(" ".join(words["article/1/2"])),
                f"Check definitions and approval recitals in {item}")
    else:
        require(set(words) == {"article/1", "article/2"} and "Charities Act (Northern Ireland) 2013" in preamble,
                f"Check the Charities Order at {item}")
    target, day, quality = article(item, plain(" ".join(words["article/2"])))
    path, = index.resolve(target)
    require(path == ("section/13/1" if owner == JUSTICE else "section/4") and path in index.paths,
            f"Wrong enacted target for {item}")
    rule = Authority(f"{item}/article/2", day, (f"{owner}/{path}",), (), ("northernIreland",), quality)
    return rule, receipt


def supplemental(owner, orders, index, sources):
    """Consume only orders cleared by annual_assessment.appointment_bindings."""
    if owner not in POWER:
        return ()
    result = {}
    orders = tuple(orders)
    parsed = {o["item"] for o in orders if o.get("appointments")}
    for order in orders:
        item = order["item"]
        if item not in REVIEWED or REVIEWED[item][0] != owner or item in parsed:
            continue
        if (order.get("status") != "read" or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") or not order.get("order_change_feed", {}).get("complete")):
            continue
        require(order["order_change_feed"]["path"] == f"/changes/affected/{item}/data.feed",
                f"Changes search for a different order at {item}")
        pair = binding(order, index, sources)
        require(result.setdefault(item, pair) == pair, f"Conflicting order evidence at {item}")
    if result:
        original = checked(sources.document(owner, "enacted"), owner, POWER[owner])
        dated = checked(sources.document(owner, str(AS_OF)), owner, POWER[owner])
        require(all(original[k].replace("’", "'") == dated[k].replace("’", "'") for k in original),
                f"Parent operation or power changed at {owner}")
    return tuple(result[item] for item in sorted(result))
