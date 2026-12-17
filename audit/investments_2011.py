"""Finance Act 2011 s.84 and the exact boundary for the s.99(5C) exception."""

from datetime import date, timedelta

from .clml import plain
from .commencement_catalogue import source_words
from .primary_commencement import AS_OF
from .recovered_appointments import require

ACT = "ukpga/2011/11"
EARLIER = "ukpga/1986/41"
THRESHOLD = (
    "This subsection applies to a collective investment scheme if more than 20% of the market value of the "
    "investments in which the property subject to the scheme is invested is attributable to investments "
    "which are not exempt investments for the purposes of subsection (5A)(b)."
)
INTEREST = "an interest under a collective investment scheme is an exempt investment , unless subsection (5C) applies to the scheme;"
DEFINITION = ("In subsections (5B) and (5C) “collective investment scheme” has the same meaning as in Part 17 "
              "of the Financial Services and Markets Act 2000.")


def sunday_after(day):
    return day + timedelta(days=7 - day.isoweekday() % 7)


def verify(sources, original, passing):
    require(original.url.endswith(f"/{ACT}/enacted/data.xml") and passing == "2011-07-19", "Different Finance Act")
    section, = original.root.findall('.//*[@id="section-84"]')
    text = plain(" ".join(section.itertext())).replace("“ ", "“").replace(" ”", "”")
    for fragment in ("Section 99 of FA 1986", "unless subsection (5C) applies to the scheme", THRESHOLD, DEFINITION,
                     "This section comes into force on the first Sunday after the day on which this Act is passed."):
        require(fragment in text, f"Check s.84 against the enacted wording at {fragment}")
    start = sunday_after(date.fromisoformat(passing))
    require(start == date(2011, 7, 24), "Different commencement")
    evidence = {}
    for d in (start - timedelta(days=1), start, AS_OF):
        doc = sources.document(f"{EARLIER}/section/99", str(d))
        words = source_words(doc, EARLIER)
        selected = {k: " ".join(words["section/99/" + k]) for k in ("5A/b", "5B/b", "5C", "5D")
                    if "section/99/" + k in words}
        require(selected["5A/b"] == "under the terms of the scheme the trust property can only be invested in exempt investments.",
                f"Check purpose at {d}")
        if d < start:
            require("5C" not in selected and "5D" not in selected and
                    "an authorised unit trust scheme or an open-ended investment company" in selected["5B/b"],
                    "Expected the former rule before s.84 commenced")
        else:
            require((selected["5B/b"], selected["5C"], selected["5D"]) == (INTEREST, THRESHOLD, DEFINITION),
                    f"Check s.99 against s.84 on {d}")
        evidence[str(d)] = {"url": doc.url, "clauses": selected}
    return {"passing": passing, "first_sunday_after_passing": str(start), "target_editions": evidence}
