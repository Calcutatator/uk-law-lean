import unittest
from types import SimpleNamespace
from unittest.mock import patch
from xml.etree import ElementTree as ET

from audit import legal_aid_orders_2012 as law
from audit.provision_assessment import Stage, wholly_covers


class LegalAidTests(unittest.TestCase):
    def test_bad_controls_rejected(self):
        row = {"item": law.FOURTH, "status": "read", "authority_status": "noLaterOrderEffectRecorded",
               "later_order_effects": [], "order_change_feed": {"complete": True, "unique_entries": 0,
               "path": f"/changes/affected/{law.FOURTH}/data.feed"}}
        for change in ({"status": "failed"}, {"authority_status": "laterOrderEffectsNeedReview"},
                       {"later_order_effects": [True]}, {"order_change_feed": {"complete": False}},
                       {"order_change_feed": {**row["order_change_feed"], "unique_entries": 1}}):
            self.assertEqual(law.supplemental(law.ACT, [{**row, **change}], None, None), ())
        self.assertEqual(law.supplemental("ukpga/2012/1", [row], None, None), ())

    def test_numbered_target_invalidates_finding(self):
        root = ET.fromstring(f'<Legislation xmlns="{law.LEG[1:-1]}"><P1 id="section-105">'
                             '<P1para><P2 id="section-105-1"/></P1para></P1></Legislation>')
        with self.assertRaises(ValueError):
            law.check_target(SimpleNamespace(root=root, url="test"))

    def test_membership_changed(self):
        root = ET.fromstring(f'<Legislation xmlns="{law.LEG[1:-1]}"><Part id="part-1">'
                             '<P1 id="section-1"/><P1 id="section-3"/></Part></Legislation>')
        with self.assertRaises(ValueError):
            law.division(SimpleNamespace(root=root), "Part", "part-1", 1, 3)

    def test_deduplicate_parsed_limbs(self):
        grant = law.Authority(law.SIXTH + "/article/3/a", "2013-04-01", (), (), None, "remainder")
        row = {"item": law.SIXTH, "status": "read", "authority_status": "noLaterOrderEffectRecorded",
               "later_order_effects": [], "order_change_feed": {"complete": True, "unique_entries": 0,
               "path": f"/changes/affected/{law.SIXTH}/data.feed"}}
        with patch.object(law, "parent"), patch.object(law, "review", return_value=[(grant, {})]):
            self.assertEqual(len(law.supplemental(law.ACT, [row, row], None, None)), 1)
            for path in ("article/3", "article/3/a"):
                row["appointments"] = [{"clause": path}]
                self.assertEqual(law.supplemental(law.ACT, [row], None, None), ())


class CachedOrdersTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        sources = law.OfficialSources(law.CACHE / "official", offline=True)
        try:
            original = law.parent(sources)
            index = law.provisions(original)
            captures = {k: {"url": law.xml_url(k, "made"), "sha256": v[1]} for k, v in law.ORDERS.items()}
            orders = law.appointment_sources(law.ACT, original, law.ORDERS, captures, {}, sources, index, {})
        except FileNotFoundError as e:
            raise unittest.SkipTest("The optional official XML cache is unavailable") from e
        cls.rules = [r for o in orders for r, _ in law.review(o, original, index, sources)]
        cls.orders = orders
        cls.index = index
        cls.sources = sources

    def covers(self, path):
        return [r for r in self.rules if wholly_covers(r, Stage(law.ACT + "/" + path, r.clause, r.day,
                                                                ("england",), "whole"))]

    def test_exceptions(self):
        for path in ("67", "67/2", "67/2/a", "67/5/a", "76", "77", "78", "78/3", "85", "86", "87", "88",
                     "119", "129", "19", "19/4"):
            self.assertFalse(self.covers("section/" + path), path)
        for path in ("67/2/b", "67/5/b", "78/4", "89", "90", "91", "105", "120", "122", "130"):
            self.assertEqual([r.day for r in self.covers("section/" + path)], ["2012-12-03"])
        self.assertEqual([r.quality for r in self.rules if r.quality == "qualified"], ["qualified"])

    def test_bounds_and_schedules(self):
        self.assertEqual(len(self.rules), 22)
        for n in range(9, 23):
            self.assertEqual([r.quality for r in self.covers(f"schedule/{n}")], ["whole"])
        for path in ("1", "19/3", "19/5", "22", "38", "40", "43"):
            rule, = self.covers("section/" + path)
            self.assertEqual((rule.day, rule.quality), ("2013-04-01", "remainder"))
        self.assertFalse(self.covers("section/44"))

    def test_uncontrolled_preflight_excluded(self):
        self.assertEqual(law.supplemental(law.ACT, self.orders, self.index, self.sources), ())

    def test_tampered_order_rejected(self):
        order = self.orders[0]
        with self.assertRaises(ValueError):
            tuple(law.review({**order, "made": "2012-11-18"}, law.parent(self.sources), self.index, self.sources))

    def test_controlled_orders(self):
        controls = {item: law.feed_for(self.sources, item) for item in law.ORDERS}
        if not all(f["complete"] for f in controls.values()):
            self.skipTest("The optional changes cache is unavailable")
        captures = {o["item"]: o["order_xml"] for o in self.orders}
        orders = law.appointment_sources(law.ACT, law.parent(self.sources), law.ORDERS, captures, controls,
                                         self.sources, self.index, {})
        try:
            reviewed = law.reviewed_changes(law.ACT, orders, self.index, self.sources)
        except FileNotFoundError as e:
            self.skipTest(str(e))
        extra = law.supplemental(law.ACT, orders, self.index, self.sources)
        self.assertEqual(len(reviewed), 21)
        self.assertEqual(len(extra), 1)
        self.assertEqual([rule.quality for rule, _ in extra], ["remainder"])
        self.assertEqual(len({rule for rule, _ in reviewed + extra}), 22)
        one = next(o for o in orders if o["item"] == law.FOURTH)
        with self.assertRaises(ValueError):
            law.reviewed_changes(law.ACT, [{**one, "later_order_effects": []}], self.index, self.sources)

    def test_modification_to_appointment_rejected(self):
        fake = {"id": "key-2a36c7dffa218ff4d840c65f67da91ea", "type": "modified",
                "affected_path": law.FOURTH + "/article/2"}
        with self.assertRaises(ValueError):
            law.modified_saving(self.sources, [fake])


class SelfCommencementTests(unittest.TestCase):
    def test_all_four_articles_are_the_orders_own_start(self):
        events = [{"type": "coming into force", "affecting_act": law.SIXTH, "affected_act": law.SIXTH,
                   "affected_label": f"art. {n}", "stages": [{"day": "2013-02-28", "qualification": "whole"}]}
                  for n in range(1, 5)]
        self.assertEqual(law.self_starts(law.SIXTH, events), [])
        amendment = {"type": "modified"}
        self.assertEqual(law.self_starts(law.SIXTH, [*events, amendment]), [amendment])
        events[2]["stages"][0]["day"] = "2013-04-01"
        with self.assertRaises(ValueError):
            law.self_starts(law.SIXTH, events)
