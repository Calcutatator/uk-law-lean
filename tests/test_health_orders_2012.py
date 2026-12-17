from types import SimpleNamespace
from unittest import TestCase
from unittest.mock import patch

from audit import health_orders_2012 as health
from audit.primary_cohort import appointment_sources
from audit.primary_lifecycle import scope_covers
from audit.provision_assessment import Authority
from audit.recovered_appointments import provisions
from audit.sources import CACHE, OfficialSources


class HealthOrders2012(TestCase):
    def setUp(self):
        parts = {}
        for schedule, ranges in [(15, [(1, 52), (53, 58), (59, 69), (70, 78)]), (20, [(1, 4), (5, 8), (9, 12)])]:
            for n, (first, last) in enumerate(ranges, 1):
                parts[f"schedule/{schedule}/part/{n}"] = health.paragraphs(schedule, *range(first, last + 1))
        self.index = SimpleNamespace(parts=parts)

    def covers(self, item, path, territory="england", limb=None):
        for clause, roots, excluded, areas, quality in health.reviewed_groups(item, self.index):
            if quality != "remainder" or (limb is not None and clause != limb):
                continue
            if scope_covers(Authority(clause, "unused", roots, excluded, areas, quality), path, territory):
                return True
        return False

    def test_require_cleared_control_before_reading_any_capture(self):
        good = {"item": health.FOUR, "status": "read", "appointments": [], "later_order_effects": [],
                "authority_status": "noLaterOrderEffectRecorded", "order_change_feed": {"complete": True}}
        for patch_fields in [
            {"order_change_feed": {"complete": False}}, {"authority_status": "laterOrderEffectsNeedReview"},
            {"status": "originalUnavailable"}, {"later_order_effects": [{}]}, {"appointments": [{}]},
            {"authority_status": "datedAmendmentReconciled"},
        ]:
            with self.subTest(patch_fields=patch_fields):
                self.assertEqual(health.supplemental(health.ACT, [{**good, **patch_fields}], self.index, None), ())
        self.assertEqual(health.supplemental("ukpga/2012/6", [good], self.index, None), ())

    def test_territory_and_omissions(self):
        for n in (35, 36, 37):
            self.assertTrue(self.covers(health.FOUR, f"section/{n}/1"))
            self.assertFalse(self.covers(health.FOUR, f"section/{n}/1", "wales"))
        for path in ("section/35/6", "section/151/7", "section/190/9", "section/104/4/b", "section/163/1",
                     "section/55/2", "section/116", "schedule/5/paragraph/154", "schedule/5/paragraph/157/b",
                     "schedule/5/paragraph/157/c", "schedule/5/paragraph/159/b", "schedule/5/paragraph/163",
                     "schedule/5/paragraph/164", "schedule/13/paragraph/10"):
            with self.subTest(path=path):
                self.assertFalse(self.covers(health.FOUR, path))
        for path in ("section/163/3", "section/104/2/e", "schedule/5/paragraph/157/a", "schedule/5/paragraph/159/a"):
            self.assertTrue(self.covers(health.FOUR, path))

    def test_sibling_paths_and_qualifications(self):
        self.assertTrue(self.covers(health.ONE, "schedule/15/paragraph/53", limb="4"))
        self.assertFalse(self.covers(health.ONE, "schedule/15/paragraph/59", limb="4"))
        self.assertTrue(self.covers(health.THREE, "schedule/15/paragraph/59", limb="3"))
        self.assertFalse(self.covers(health.ONE, "section/230/1"))
        self.assertFalse(self.covers(health.ONE, "section/64/3", limb="2"))
        self.assertTrue(self.covers(health.ONE, "section/64/3", limb="3"))
        self.assertTrue(self.covers(health.ONE, "schedule/13/paragraph/4", limb="3/a"))
        self.assertFalse(self.covers(health.TWO, "section/181/4"))
        self.assertTrue(self.covers(health.TWO, "section/181/3"))
        self.assertFalse(self.covers(health.THREE, "section/173/2"))
        self.assertFalse(self.covers(health.FIVE, "section/95/6", limb="3"))
        self.assertTrue(self.covers(health.FIVE, "section/95/6", limb="4"))
        self.assertFalse(self.covers(health.FIVE, "schedule/11/paragraph/3/2/c", limb="3"))
        self.assertFalse(self.covers(health.FIVE, "section/120", limb="5"))

    def test_relative_timing_and_consultation_are_not_unconditional(self):
        self.assertFalse(self.covers(health.FIVE, "section/172/4", limb="2"))
        self.assertTrue(self.covers(health.FIVE, "section/172/4", limb="3"))
        self.assertFalse(self.covers(health.NINE, "section/224/1"))
        self.assertFalse(self.covers(health.TEN, "section/223/4"))
        self.assertFalse(self.covers(health.ELEVEN, "section/223/4"))
        self.assertTrue(self.covers(health.ELEVEN, "section/226/8"))
        self.assertEqual(health.check_dates(health.TWELVE, {"article/2": health.SIMPLE[health.TWELVE][1]}),
                         {"": "2026-10-01"})

    def test_read_order_text_before_adopting_editorial_references(self):
        self.assertTrue(self.covers(health.FOUR, "section/288/3"))
        for path in ("section/288/2/b", "section/288/4"):
            self.assertFalse(self.covers(health.FOUR, path))
            self.assertTrue(self.covers(health.SEVEN, path))
        roots = {p for _, included, *_ in health.reviewed_groups(health.FOUR, self.index) for p in included}
        self.assertNotIn("schedule/21/paragraph/2/3/g/i/j", roots)
        for suffix in ("g", "i", "j"):
            self.assertTrue(self.covers(health.FOUR, "schedule/21/paragraph/2/3/" + suffix))

    def test_changed_day_or_remainder_qualifier_fails(self):
        original = {"article/1/2": "In this Order, “the 2012 Act” means the Health and Social Care Act 2012.",
                    "article/2/1": ("Insofar as they are not already in force, the following provisions of the "
                                    "2012 Act shall come into force in accordance with this Order."),
                    "article/2/2": "1st April 2013 is the day appointed for the coming into force of—"}
        self.assertEqual(health.check_dates(health.FOUR, original), {"2": "2013-04-01"})
        for key, old, new in (("article/2/1", "not already", "currently"), ("article/2/2", "April", "March")):
            with self.assertRaises(ValueError):
                health.check_dates(health.FOUR, {**original, key: original[key].replace(old, new)})

    def test_all_pinned_candidates_and_editorial_referrals_if_sources_cached(self):
        sources = OfficialSources(CACHE / "official", offline=True)
        try:
            index = provisions(health.parent(sources))
            groups = {item: list(health.candidates(item, index, sources)) for item in health.ORDERS}
            self.assertEqual(len(health.verify_discrepancies(sources, index)), 2)
        except FileNotFoundError as e:
            self.skipTest(str(e))
        self.assertEqual(sum(map(len, groups.values())), 45)
        self.assertEqual(sum(1 for rows in groups.values() for a, _ in rows if a.quality == "remainder"), 29)
        self.assertFalse(any(a.quality == "whole" for rows in groups.values() for a, _ in rows))
        item = health.FOUR
        reference = groups[item][0][1]
        control = {"complete": True, "path": f"/changes/affected/{item}/data.feed", "unique_entries": 0}
        row = {"item": item, "status": "read", "appointments": [], "parent": health.ACT,
               "authority_status": "noLaterOrderEffectRecorded", "order_change_feed": control,
               "later_order_effects": [], "order_xml": reference, "appointment_edition": reference,
               "enabling_acts": [health.ACT], "made": health.ORDERS[item][0]}
        with patch.object(health, "feed_for", return_value=control), patch.object(health, "raw_effects", return_value=[]):
            self.assertEqual(health.supplemental(health.ACT, [row], index, sources), tuple(groups[item]))
            with self.assertRaises(ValueError):
                health.supplemental(health.ACT, [{**row, "made": "2013-01-27"}], index, sources)

    def test_amended_order_requires_the_complete_change_record(self):
        incomplete = {"item": health.TWO, "status": "read", "appointments": [],
                      "authority_status": "laterOrderEffectsNeedReview", "order_change_feed": {"complete": False}}
        self.assertEqual(health.reviewed_changes(health.ACT, [incomplete], None, None), ())
        self.assertEqual(health.reviewed_changes(health.ACT, [{"item": health.THREE}], None, None), ())
        self.assertEqual(health.reviewed_changes("ukpga/2012/6", [incomplete], None, None), ())

    def test_no2_amendments_leave_the_original_appointments_intact(self):
        sources = OfficialSources(CACHE / "official", offline=True)
        item = health.TWO
        feed = health.feed_for(sources, item)
        if not feed["complete"]:
            self.skipTest("No.2 order control is not cached")
        try:
            original = health.parent(sources)
            index = provisions(original)
            source = {"url": health.xml_url(item, "made"), "sha256": health.ORDERS[item][1]}
            orders = appointment_sources(health.ACT, original, {item}, {item: source}, {item: feed}, sources, index, {})
            reviewed = health.reviewed_changes(health.ACT, orders, index, sources)
        except FileNotFoundError as e:
            self.skipTest(str(e))
        order, = orders
        self.assertEqual(health.supplemental(health.ACT, orders, index, sources), ())
        self.assertEqual(reviewed, tuple(health.candidates(item, index, sources)))
        self.assertEqual(sum(len(r.included) for r, _ in reviewed if r.quality == "remainder"), 98)
        self.assertEqual({r.day for r, _ in reviewed}, {"2012-10-01", "2012-10-31"})
        changes = order["later_order_effects"]
        with self.assertRaises(ValueError):
            health.reviewed_changes(health.ACT, [{**order, "later_order_effects": changes[1:]}], index, sources)
        self.assertEqual(len(changes), 3)
        changed_target = [{**changes[0], "affected_path": f"{item}/article/2"}, *changes[1:]]
        with self.assertRaises(ValueError):
            health.reviewed_changes(health.ACT, [{**order, "later_order_effects": changed_target}], index, sources)
