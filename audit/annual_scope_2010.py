"""Supply the 2010 authority and ending rules to the common annual projector."""

from collections import defaultdict
from dataclasses import asdict, replace
from itertools import batched

from . import equality_orders_2010 as equality
from . import flood_orders_2010 as flood
from . import ni_orders_2010 as northern
from . import primary_cohort as cohort
from . import primary_lifecycle as life
from . import provision_assessment as audit
from . import scotland_orders_2010 as scottish
from . import welsh_orders_2010 as welsh
from . import westminster_orders_2010 as westminster
from .appointment_capture_2010 import EFFECTS
from .numbering_2010 import normalized
from .originals_2010 import ROOT, read
from .recovered_appointments import require

DIRECT = ROOT / "original-scope/coverage.json"
BUDGET = ROOT / "ni-budget/sources.json"


def housing(orders, owner, original, index, sources):
    """Correct the parent only after the two titles, year, chapter and authority have been checked."""
    for order in orders:
        if order.get("status") != "enablingCitationUnresolved" or owner != "nia/2010/9":
            continue
        item = order["item"]
        capture = audit.pinned(sources, order["original"])
        if not northern.verified_parent(owner, item, capture.root):
            continue
        _, anchors = cohort.official_evidence(sources, {capture.url: capture.digest}, cohort.AS_OF)
        day, basis = cohort.verified_making_day(anchors[item], cohort.AS_OF)
        require(day is not None, "Housing making day changed")
        preamble, _ = cohort.enabling_sources(capture)
        model = cohort.Order(item, capture, original, index, preamble, day, cohort.source_words(capture, item))
        stages, unresolved = cohort.order_appointments(model)
        order.update(status="read", parent=owner, order_xml=order["original"], appointment_edition=order["original"],
                     made=day.isoformat(), making_day_basis=basis, appointments=stages, unresolved=unresolved,
                     enabling_citation_review="Printed chapter and preamble override the wrong XML link")


def limited_roots(owner, original):
    """Cap a whole-start claim even if a published extent tag is broader."""
    ew = ("england", "wales")
    gb, ni, sc = (*ew, "scotland"), ("northernIreland",), ("scotland",)
    ewni = (*ew, *ni)

    def verify(path, *phrases):
        clause, = [e for e in original.root.iter() if e.get("id") == path]
        text = normalized(clause)
        require(all(p in text for p in phrases), f"Review territorial limits for {owner} {path}")

    if owner == "ukpga/2010/7":
        verify("section-8", "Sections 5 and 6 extend to Northern Ireland so far as",
               "section 7 and subsections (1) to (3) above have effect accordingly",
               "the provisions of this Act extend to Great Britain only")
        return {f"section/{n}": gb for n in range(1, 9)}
    if owner == "ukpga/2010/9":
        verify("section-30", "Section 11 extends to Scotland only", "Section 12 extends to Northern Ireland only",
               "Part 2 and section 26 extend to England and Wales only")
        return {"section/11": sc, "section/12": ni, "part/2": ew, **{f"section/{n}": ew for n in range(19, 27)}}
    if owner == "ukpga/2010/10":
        verify("section-21", "Section 2 and paragraphs 3 and 4 of Schedule 1 do not extend to Scotland",
               "Section 3 extends to Scotland only")
        return {"section/2": ewni, "section/3": sc, "schedule/1/paragraph/3": ewni, "schedule/1/paragraph/4": ewni}
    if owner == "ukpga/2010/15":
        verify("section-217", "apart from section 190", "Part 15 (family property)", "section 82",
               "section 105(3) and (4)", "section 199")
        return {"section/190": ew, "section/198": ew, "section/199": ewni, "section/200": ew,
                "section/201": ew, "part/15": ew, "section/105/1": gb, "section/105/2": gb}
    if owner == "ukpga/2010/17":
        verify("section-58", "except that section 5(2) extends also to Northern Ireland",
               "except that section 11(2) extends also to England and Wales", "Sections 24 to 41")
        return {**{f"section/{n}": ew for n in (1, 2, 3, 4, 6, 7, 14, *range(24, 42), 45, 55)},
                **{f"section/{n}": ni for n in (8, 9, 10, 12, 13, 15)},
                "section/5": ewni, "section/5/1": ew, "section/11": ewni, "section/11/1": ni,
                "section/16": sc, "section/19": ewni, "section/46": gb}
    if owner == "ukpga/2010/23":
        verify("section-18", "amendments of the International Criminal Court Act 2001 extend to England and Wales"
               " and Northern Ireland only")
        verify("schedule-1-paragraph-3", "The International Criminal Court Act 2001 is amended as follows")
        verify("schedule-1-paragraph-6", "International Criminal Court (Scotland) Act 2001")
        return {**{f"schedule/1/paragraph/{n}": ewni for n in (3, 4, 5)}, "schedule/1/paragraph/6": sc}
    if owner == "ukpga/2010/36":
        verify("section-4", "Sections 2(2)", "and 3(1)", "extend to England and Wales and Scotland only",
               "Sections 2(3)", "and 3(2)", "extend to Northern Ireland only")
        return {"section/2/2": gb, "section/3/1": gb, "section/2/3": ni, "section/3/2": ni}
    if owner == "ukpga/2010/38":
        clause, = [e for e in original.root.iter() if e.get("id") == "section-53"]
        text = normalized(clause)
        require("section 28(1)" in text and "paragraph 5 of Schedule 1" in text
                and "extend to England and Wales only" in text and "paragraphs 1 to 4 of Schedule 1" in text
                and "extend to Northern Ireland only" in text, "Check section 53(3) and (4)")
        return {"schedule/1/paragraph/5": ew, "section/28/1": ew,
                **{f"schedule/1/paragraph/{n}": ("northernIreland",) for n in range(1, 5)}}
    if owner == "ukpga/2010/29":
        clause, = [e for e in original.root.iter() if e.get("id") == "section-49-5"]
        text = normalized(clause)
        require("This Act extends only to England and Wales" in text and
                "section 48 and this section extend to Scotland in their application to a provision mentioned" in text,
                "Check section 49(5)")
        # Scottish application is tied to specific other provisions. Leave
        # whole-address claims there open pending a separate purpose test.
        return {"section/48": ew, "section/49": ew}
    return {}


def restricted(owner, rule, limits):
    """Intersect all reviewed limits with an order or direct authority.

    Retain the source's exclusions. A limit below an included root
    withholds the mixed parent and leaves unrestricted siblings intact.
    """
    if not limits:
        yield rule
        return
    groups = defaultdict(list)
    for area in rule.territories if rule.territories is not None else audit.TERRITORIES:
        outside = [owner + "/" + key for key, allowed in limits.items() if area not in allowed]
        allowed = tuple(p for p in rule.included if not any(audit.within(root, p) for root in outside))
        if not allowed:
            continue
        excluded = tuple(dict.fromkeys((*rule.excluded, *(root for root in outside
                       if any(audit.within(p, root) for p in allowed)))))
        groups[allowed, excluded].append(area)
    for (included, excluded), areas in groups.items():
        territories = None if tuple(areas) == audit.TERRITORIES else tuple(areas)
        yield replace(rule, included=included, excluded=excluded, territories=territories)


def direct_rules(owner, timing, row, original):
    limits = limited_roots(owner, original)
    for binding in row["bindings"]:
        url = original.url
        if binding["basis"] == "statutoryDefault":
            if "default_source" in timing:
                clause, url = timing["default_source"]
            else:
                detail = read(ROOT / row["reader"] / "coverage.json")["acts"][owner]["default"]
                clause, url = detail["authority"], detail["url"]
            require(clause == binding["clause"], "Wrong source for default")
        for batch in batched(binding["roots"], 16):
            roots = tuple(owner if p == "whole" else owner + "/" + p for p in batch)
            rule = audit.Authority(binding["clause"], binding["day"], roots, (), None, "whole")
            for authority in restricted(owner, rule, limits):
                yield life.SourceRule(authority, binding["basis"], url)


def endings(owner, timing, words, current, sources):
    budgets = read(BUDGET)["repeals"]
    if owner in budgets:
        entry = budgets[owner]
        audit.pinned(sources, entry["authority"])
        target = owner
        record = {"effect_id": entry["effect_id"], "uri": entry["uri"], "authority": entry["clause"]}
        day = entry["day"]
    elif owner == "ukpga/2010/37":
        entry = read(EFFECTS)["pension"]
        target = owner + "/section/3"
        day = entry["general_repeal"]
        record = {"authority": "uksi/2010/2996/article/2/1", "uri": entry["effect"],
                  "savings": [owner + "/section/4/7", "uksi/2010/2996/article/2/2"]}
    else:
        return {}, []
    end = life.Ending("beginsDay", day)
    return {target: end}, [{**record, "target": target, "ending": asdict(end)}]


def record_endings(owner, boundaries, changes, details):
    if not boundaries:
        return {}
    detail, = details
    change, = [c for c in changes if c["record"]["attributes"]["URI"] == detail["uri"]]
    record = change["record"]
    stage, = record["stages"]
    require(change["review_at_snapshot"] and record["affected_act"] == owner and record["type"] == "repealed"
            and record["affecting_act"] == "/".join(detail["authority"].split("/")[:3])
            and change["targets"] == (detail["target"],) and stage["qualification"] == "whole"
            and stage["day"] == detail["ending"]["day"], "Review the repeal boundary")
    if owner.startswith("nia/"):
        require(record["id"] == detail["effect_id"] and not record["savings"], "Review Budget repeal")
    else:
        require([r["path"] for r in record["savings"]] == detail["savings"][1:], "Review retained scheme terms")
    return {detail["target"]: detail["uri"]}


class ActPolicy:
    endings = staticmethod(endings)
    record_endings = staticmethod(record_endings)

    def __init__(self, ledger, readers):
        self.ledger = ledger
        self.readers = readers

    def reviewed_start_rules(self, owner, timing, original, dated, index, defaults, sources):
        self.original = original
        row = self.ledger[owner]
        rules = tuple(direct_rules(owner, timing, row, original))
        review = {"reader": row["reader"], "direct_scope": str(DIRECT), "original_counts": row["counts"]}
        limits = limited_roots(owner, original)
        if limits:
            review["territorial_limits"] = limits
        return rules, (), {}, {}, review

    def supplemental(self, owner, orders, index, sources):
        self.reader = self.readers.get(owner)
        self.replacement = []
        if self.reader:
            self.replacement.extend(self.reader.supplemental(owner, orders, index, sources))
        return ()

    def reviewed_changes(self, owner, orders, index, sources):
        if self.reader is westminster:
            corrected = [o for o in orders if westminster.remedy(owner, o, self.original, index, sources)]
            complete = [o for o in corrected if o["authority_status"] == "noLaterOrderEffectRecorded"]
            self.replacement.extend(westminster.supplemental(owner, complete, index, sources))
        if self.reader is northern:
            housing(orders, owner, self.original, index, sources)
            corrected = [o for o in orders if o.get("enabling_citation_review")]
            self.replacement.extend(northern.supplemental(owner, corrected, index, sources))
        if self.reader and hasattr(self.reader, "reviewed_changes"):
            extra = tuple(self.reader.reviewed_changes(owner, orders, index, sources))
            self.replacement.extend(extra)
            yield from extra

    def adjust_bindings(self, owner, bindings, original, sources):
        require(self.reader or not bindings, f"No review of appointments at {owner}")
        if self.reader:
            bindings.clear()
            limits = limited_roots(owner, original)
            for raw, ref in self.replacement:
                for authority in restricted(owner, raw, limits):
                    if (authority, ref) not in bindings[authority.clause]:
                        bindings[authority.clause].append((authority, ref))


def readers(owners):
    subjects = {k: m for k in owners for prefix, m in (("mwa/", welsh), ("nia/", northern), ("asp/", scottish))
                if k.startswith(prefix)}
    subjects.update({k: westminster for k in westminster.OWNERS})
    subjects[equality.ACT] = equality
    subjects[flood.ACT] = flood
    return subjects
