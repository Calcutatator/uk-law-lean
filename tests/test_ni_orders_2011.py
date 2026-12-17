import json
import unittest
from collections import Counter
from copy import deepcopy
from unittest.mock import patch

from audit import ni_orders_2011 as ni
from audit.primary_cohort import appointment_sources
from audit.primary_cohort_sources import feed_for
from audit.primary_lifecycle import scope_covers
from audit.recovered_appointments import provisions
from audit.sources import CACHE, OfficialSources


class SourceGates(unittest.TestCase):
    def test_require_controlled_made_edition(self):
        item = "nisr/2012/13"
        control = {"complete": True, "path": f"/changes/affected/{item}/data.feed"}
        row = {"item": item, "status": "read", "order_change_feed": control, "later_order_effects": [],
               "authority_status": "noLaterOrderEffectRecorded"}
        for update in ({"status": "enablingCitationUnresolved"}, {"authority_status": "laterOrderEffectsNeedReview"},
                       {"authority_status": "orderEffectCoverageIncomplete"}, {"later_order_effects": [{}]},
                       {"order_change_feed": {**control, "complete": False}},
                       {"order_change_feed": {**control, "path": "/wrong"}}):
            self.assertEqual(ni.supplemental("nia/2011/23", [{**row, **update}], None, None), ())
        self.assertEqual(ni.supplemental("nia/2011/4", [row], None, None), ())
        self.assertEqual(ni.supplemental("ukpga/2011/23", [row], None, None), ())
        self.assertIsNone(ni.tourism_trigger("nia/2011/3", [{"item": ni.TOURISM, "status": "failed"}], None, None))

    def test_table_includes_every_order(self):
        data = json.loads(ni.REVIEW.read_bytes())
        self.assertEqual(len(data["acts"]), 22)
        self.assertEqual(len(data["orders"]), 50)
        self.assertEqual({row["owner"] for row in data["orders"].values()}, set(data["acts"]))
        self.assertTrue(all(len(row["sha256"]) == 64 for row in data["orders"].values()))

    def test_made_day_and_date_clause_differ(self):
        data = json.loads(ni.REVIEW.read_bytes())
        for item, path, source, expected in (
            ("nisr/2011/95", "article/2/1", "article/2/1", "2011-03-21"),
            ("nisr/2011/306", "article/2/2", "article/2/2", "2011-11-01"),
            ("nisr/2022/289", "article/2/a", "article/2/b", "2023-01-02"),
            ("nisr/2012/131", "article/2", "article/2", "2012-04-09"),
        ):
            self.assertEqual(ni.day_source(item, path, data["orders"][item]["date_clauses"]), (source, expected))


class CachedTexts(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources = OfficialSources(CACHE / "official", offline=True)
        cls.review = json.loads(ni.REVIEW.read_bytes())
        cls.indexes, cls.rules = {}, {}
        try:
            for owner in cls.review["acts"]:
                cls.indexes[owner] = provisions(ni.parent(cls.sources, owner, cls.review))
            for item, spec in cls.review["orders"].items():
                owner = spec["owner"]
                cls.rules[item] = [r for r, _ in ni.checked_scopes(owner, item, cls.indexes[owner], cls.sources, spec)]
        except FileNotFoundError as e:
            raise unittest.SkipTest("The optional official XML cache is unavailable") from e

    def covers(self, ref, path):
        item = f"nisr/{ref}"
        address = f"{self.review['orders'][item]['owner']}/{path}"
        return [(r.quality, r.day) for r in self.rules[item] if scope_covers(r, address, "northernIreland")]

    def test_totals_and_territory(self):
        all_rules = [r for rules in self.rules.values() for r in rules]
        self.assertEqual(Counter(r.quality for r in all_rules), {"whole": 58, "remainder": 12, "qualified": 33})
        self.assertEqual({i for i, rules in self.rules.items() if not rules}, ni.AUTOMATIC)
        self.assertTrue(all(r.territories == ni.NI for r in all_rules))
        self.assertEqual(len(set(all_rules)), len(all_rules))

    def test_dogs_require_matching_text_and_footnote(self):
        for item in ni.DOGS:
            doc = self.sources.document(item, "made")
            self.assertTrue(ni.verified_parent("nia/2011/9", item, doc.root))
            self.assertFalse(ni.verified_parent("nia/2011/8", item, doc.root))
            self.assertFalse(ni.verified_parent("nia/2011/9", next(iter(ni.DOGS - {item})), doc.root))
            changed = deepcopy(doc.root)
            next(changed.iter(ni.LEG + "Footnote")).clear()
            self.assertFalse(ni.verified_parent("nia/2011/9", item, changed))
        self.assertEqual(self.covers("2012/131", "section/2"), [("whole", "2012-04-09")])
        self.assertEqual(self.covers("2011/332", "section/2"), [])

    def test_tourism_trigger(self):
        owner = "nia/2011/3"
        item = ni.TOURISM
        controls = {item: feed_for(self.sources, item)}
        if not controls[item]["complete"]:
            self.skipTest("The optional Tourism changes feed is unavailable")
        spec = self.review["orders"][item]
        records = {item: {"url": ni.xml_url(item, "made"), "sha256": spec["sha256"]}}
        index = self.indexes[owner]
        orders = appointment_sources(owner, ni.parent(self.sources, owner, self.review), {item}, records,
                                     controls, self.sources, index, {})
        self.assertEqual(ni.tourism_trigger(owner, orders, index, self.sources), "2011-04-11")
        self.assertEqual(ni.supplemental(owner, orders, index, self.sources), ())
        orders[0]["appointments"][0]["included"].remove("section/1/2")
        with self.assertRaises(ValueError):
            ni.tourism_trigger(owner, orders, index, self.sources)

    def test_exact_power_and_excluded_limbs(self):
        self.assertEqual(self.covers("2012/367", "section/9"), [])
        self.assertEqual(self.covers("2011/95", "section/31"), [])
        self.assertEqual(self.covers("2012/338", "section/3/5"), [])
        self.assertEqual(self.covers("2012/338", "section/7/1/b"), [])
        self.assertEqual(self.covers("2012/338", "section/7/1/c"), [("remainder", "2012-09-14")])
        self.assertEqual(self.covers("2011/241", "section/1"), [])
        self.assertEqual(self.covers("2012/406", "section/32"), [])
        self.assertEqual(self.covers("2011/409", "section/1"), [("qualified", "2011-12-14")])
        self.assertEqual(self.covers("2011/409", "section/4/1"), [])

    def test_staged_fallback(self):
        self.assertEqual(self.covers("2011/306", "section/13"), [
            ("qualified", "2011-09-10"), ("qualified", "2011-11-01"), ("remainder", "2012-04-01")])
        self.assertEqual(self.covers("2011/306", "section/35"), [])
        self.assertEqual(self.covers("2012/20", "section/4/1"), [
            ("qualified", "2012-01-31"), ("remainder", "2012-03-31")])
        self.assertEqual(self.covers("2012/20", "section/4/2"), [("whole", "2012-03-31")])
        self.assertEqual(self.covers("2012/13", "section/41"), [("whole", "2012-01-18")])
        self.assertEqual(self.covers("2012/13", "section/16/3"), [
            ("qualified", "2012-01-18"), ("remainder", "2012-04-01")])
        self.assertEqual(self.covers("2012/13", "section/75"), [])
        self.assertEqual(self.covers("2012/90", "section/8"), [])
        self.assertEqual(self.covers("2012/41", "section/12"), [("qualified", "2012-02-13")])

    def test_justice_and_welfare(self):
        self.assertEqual(self.covers("2012/214", "section/1/1/e"), [])
        self.assertEqual(self.covers("2012/214", "section/1/1/f"), [("whole", "2012-06-06")])
        self.assertEqual(self.covers("2012/214", "section/5/1/a"), [])
        self.assertEqual(self.covers("2016/424", "section/5/1/a"), [("whole", "2016-12-08")])
        self.assertEqual(self.covers("2017/6", "section/12"), [("qualified", "2017-04-03")])
        self.assertEqual(self.covers("2011/245", "section/5/5/a/iv"), [("whole", "2011-07-11")])
        self.assertEqual(self.covers("2012/154", "section/5/5/a/iv"), [("remainder", "2012-04-02")])
        self.assertEqual(self.covers("2012/386", "section/6/17"), [])

    def test_planning_exception_and_transfer_day(self):
        self.assertEqual(self.covers("2015/25", "section/63/1/d"), [])
        self.assertEqual(self.covers("2015/25", "section/63/1/c"), [
            ("qualified", "2015-02-01"), ("remainder", "2015-04-01")])
        for path in ("section/63", "section/129", "section/219", "section/247", "section/249", "schedule/2"):
            self.assertEqual(self.covers("2015/49", path), [])
        self.assertEqual(self.covers("2015/49", "section/130"), [
            ("qualified", "2015-02-13"), ("remainder", "2015-04-01")])
        self.assertTrue(all(q == "qualified" for q, _ in self.covers("2015/49", "schedule/7")))

    def test_prevent_duplicate_stage(self):
        item = "nisr/2011/95"
        spec = self.review["orders"][item]
        owner = spec["owner"]
        ref = {"url": ni.xml_url(item, "made"), "sha256": spec["sha256"]}
        row = {"item": item, "parent": owner, "made": spec["made"], "order_xml": ref, "appointment_edition": ref,
               "appointments": []}
        with patch.object(ni, "eligible", return_value=True):
            self.assertEqual(len(ni.supplemental(owner, [row, row], self.indexes[owner], self.sources)), 1)
            row["appointments"] = [{"clause": "article/2/1"}]
            self.assertEqual(ni.supplemental(owner, [row], self.indexes[owner], self.sources), ())
            with self.assertRaises(ValueError):
                ni.supplemental(owner, [{**row, "made": "2011-02-11"}], self.indexes[owner], self.sources)

    def test_planning_changes(self):
        item = ni.PLANNING
        owner = "nia/2011/25"
        feed = feed_for(self.sources, item)
        if not feed["complete"]:
            self.skipTest("The optional Planning changes feed is unavailable")
        spec = self.review["orders"][item]
        records = {item: {"url": ni.xml_url(item, "made"), "sha256": spec["sha256"]}}
        index = self.indexes[owner]
        orders = appointment_sources(owner, ni.parent(self.sources, owner, self.review), {item}, records,
                                     {item: feed}, self.sources, index, {})
        self.assertEqual(ni.supplemental(owner, orders, index, self.sources), ())
        try:
            reviewed = ni.reviewed_changes(owner, orders, index, self.sources)
        except FileNotFoundError as e:
            self.skipTest(str(e))
        self.assertEqual([r for r, _ in reviewed], self.rules[item])
        changed = deepcopy(orders[0]["later_order_effects"][0])
        changed["affected_refs"][0]["path"] = item + "/schedule/1"
        with self.assertRaises(ValueError):
            ni.verify_substitution(changed)
        with self.assertRaises(ValueError):
            ni.reviewed_changes(owner, [{**orders[0], "later_order_effects": []}], index, self.sources)
        incomplete = {**orders[0], "order_change_feed": {**feed, "complete": False}}
        self.assertEqual(ni.reviewed_changes(owner, [incomplete], index, self.sources), ())

    def test_address_partition_before_order_controls(self):
        totals = Counter()
        for owner, index in self.indexes.items():
            rules = [r for i, rs in self.rules.items() for r in rs if self.review["orders"][i]["owner"] == owner]
            for path in index.paths:
                facts = [r for r in rules if scope_covers(r, f"{owner}/{path}", "northernIreland")]
                exact = {r.day for r in facts if r.quality == "whole"}
                bound = {r.day for r in facts if r.quality == "remainder"}
                self.assertLessEqual(len(exact), 1)
                self.assertFalse(exact and bound and min(bound) < min(exact))
                if facts:
                    totals["whole" if exact else "remainder" if bound else "qualified"] += 1
        self.assertEqual(totals, {"whole": 4286, "remainder": 4079, "qualified": 35})
