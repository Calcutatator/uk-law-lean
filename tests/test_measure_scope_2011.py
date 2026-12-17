from collections import Counter
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import measure_scope_2011 as m


class MeasureScopeTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "coverage.json")
        cls.rows = cls.data["measures"]
        cls.cases = {(p, t): reading for row in cls.rows.values()
                     for p, t, reading in row["conditional_scope_checks"]}

    def check(self, number, path, day=None, *, place="wales", bound=False):
        actual = self.cases[f"mwa/2011/{number}/section/{path}", place]
        self.assertEqual(actual, ["fullyStartedBy" if bound else "wholeStarted", day]
                         if day else ["noWholeAuthorityLocated"])

    def test_receipts_and_complete_order_roster(self):
        for name, sha in self.data["artifact_hashes"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), sha)
        for name, sha in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), sha)
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
        self.assertEqual(len(self.rows), 7)
        self.assertEqual(len(self.cases), 549)
        self.assertEqual(sum(self.data["if_inside_extent_wales_sections"].values()), 499)
        appointed = [r for row in self.rows.values() for r in row["appointments"]]
        self.assertEqual({r["clause"].split("/article/")[0] for r in appointed}, m.read(m.ORDERS).keys())
        self.assertEqual(Counter(a["quality"] for a in appointed), {"whole": 70, "remainder": 13, "qualified": 43})
        self.assertEqual(set(self.data["welsh_order_editions"]), m.CY.keys())
        for item, digest in m.CY.items():
            self.assertEqual(self.data["source_hashes"][m.xml_url(item, "made/welsh")], digest)
        self.assertIsNone(self.data["in_force_denominator"])

    def test_instant_and_overlapping_part(self):
        self.check(1, 107, "2015-07-07")
        self.check(1, 108)
        self.check(1, 109, "2015-07-07")
        self.check(1, 69, "2015-07-07", bound=True)
        self.check(1, 68, "2012-04-01")
        self.check(1, "7/3/a", "2012-04-01")
        self.check(1, "7/3/b", "2015-07-07", bound=True)
        self.check(1, "22/2/a", "2012-04-17")
        self.check(1, "22/2/b", "2015-07-07", bound=True)
        self.check(1, "22/9", "2015-07-07", bound=True)

    def test_territory_and_remainder(self):
        self.check(1, 138, "2011-06-28")
        self.check(1, 138, "2012-04-01", place="england", bound=True)
        for place in ("scotland", "northernIreland"):
            for path in ("144/3/a", "145/2"):
                self.check(1, path, "2015-07-06", place=place, bound=True)
        for place in ("england", "wales"):
            self.check(1, "144/3/a", "2015-07-07", place=place, bound=True)
            self.check(1, "145/2", place=place)

    def test_direct_approvals_and_open_purposes(self):
        self.check(2, 1, "2011-05-16")
        self.check(3, 1)
        self.check(3, "1/4")
        self.check(3, "3/1")
        self.check(3, 9, "2011-04-08")
        self.check(4, "176/1", "2012-04-30")
        self.check(4, "176/2")
        self.check(4, 176)
        self.check(4, 177, "2011-05-11")
        self.check(4, 99, "2012-04-30")
        self.check(4, 100, "2011-07-10")
        self.check(4, 142)
        self.check(4, 146, "2011-08-31")
        self.check(4, 59)
        self.check(4, 60)
        self.check(6, 1, "2014-10-01")
        self.check(6, 2, "2011-07-10")

    def test_housing_duplicated_identifier_lists(self):
        self.check(5, 1, "2012-09-03")
        self.check(5, 35, "2011-12-02", bound=True)
        self.check(5, 37, "2011-10-18")
        self.check(5, 38, "2011-12-02")
        self.check(5, 41, "2011-10-18")
        self.check(5, 42, "2011-12-02")
        self.check(5, 43, "2011-10-18")
        self.check(5, 52, "2011-12-02", bound=True)
        self.check(5, 88)
        self.check(5, 89, "2011-07-10")
        self.check(5, 38, place="england")
        for n in (1, 4, 8, 9, 20):
            self.assertEqual(self.cases[f"mwa/2011/5/schedule/paragraph/{n}", "wales"],
                             ["wholeStarted", "2011-12-02" if 4 <= n <= 8 else "2011-10-18"])

    def test_education_qualifications_and_gap(self):
        for n in (1, 9, 16, 22, 25):
            self.check(7, n)
        for n in (10, 15, 17, 21):
            self.check(7, n, "2014-04-28")
        self.check(7, 10, place="england")
        self.check(7, 26, "2011-07-10")

    def test_control_must_match_parent_and_exact_editions(self):
        item = m.FOURTH
        capture = m.read(m.ORDERS)[item]
        evidence = m.read(m.DATES)["orders"][item]
        order = {"item": item, "status": "read", "parent": evidence["owner"], "made": evidence["made"],
                 "original": capture["original"], "appointment_edition": capture["original"],
                 "order_xml": capture["original"], "authority_status": "noLaterOrderEffectRecorded",
                 "later_order_effects": [], "order_change_feed": capture["changes"]}
        for key, bad in (("parent", "mwa/2011/2"), ("authority_status", "laterOrderEffectsNeedReview"),
                         ("appointment_edition", {}), ("made", "2012-04-01"), ("later_order_effects", [{}])):
            altered = deepcopy(order)
            altered[key] = bad
            with self.assertRaisesRegex(ValueError, "not accepted as made"):
                m.validated(altered, evidence["owner"], None, evidence, capture)
