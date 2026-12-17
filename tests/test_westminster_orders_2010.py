from collections import Counter
from dataclasses import asdict, replace
from datetime import date
from types import SimpleNamespace
from unittest import TestCase
from xml.etree import ElementTree

from audit import westminster_orders_2010 as orders


class WestminsterOrdersTests(TestCase):
    def test_exact_primary_and_secondary_sets(self):
        pins = orders.read(orders.PINS)
        self.assertEqual(len(pins), 46)
        self.assertEqual({r["owner"] for r in pins.values()}, orders.OWNERS)
        totals = Counter()
        for item, record in pins.items():
            chapter = int(record["owner"].split("/")[-1])
            rows = orders.readings(chapter, item)
            self.assertTrue(rows)
            totals.update(r.quality for r in rows)
            self.assertTrue(all(r.day or r.quality == "qualified" for r in rows))
        self.assertEqual(totals, {"whole": 92, "remainder": 13, "qualified": 60, "removed": 1})
        with self.assertRaises(ValueError):
            orders.readings(7, orders.AMENDED)

    def test_cancelled_date_cannot_support_a_start(self):
        owner = "ukpga/2010/32"
        def authorities(item):
            rows = [asdict(r) | {"clause": item + "/article/" + r.article} for r in orders.readings(32, item)]
            return [a for a, _ in orders.bindings(owner, {"readings": rows, "original": {}})]

        first = authorities(orders.AMENDED)
        self.assertFalse(any(orders.audit.within(p, owner + "/section/12/4") for a in first for p in a.included))
        self.assertTrue(any(owner + "/section/12/3" in a.included and a.day == "2010-07-29" for a in first))
        later, = authorities("uksi/2011/1149")
        self.assertEqual(later.day, "2011-08-01")
        self.assertEqual(later.included, (owner + "/section/12/4",))
        with self.assertRaises(ValueError):
            orders.academy(None, [], None)

    def test_scope_and_tax_period_are_not_unconditional_commencement(self):
        q, = orders.readings(33, "uksi/2011/2391")
        self.assertEqual(q.quality, "qualified")
        self.assertEqual(q.targets, orders.paras(10, 1, 5, 6, 10))
        rows = [asdict(r) for r in orders.readings(13, "uksi/2012/736")]
        self.assertEqual(len(rows), 20)
        self.assertEqual(list(orders.bindings("ukpga/2010/13", {"readings": rows})), [])
        a, b = orders.readings(17, "uksi/2014/478")
        self.assertEqual((a.quality, b.quality), ("remainder", "whole"))
        self.assertNotIn("section/31", a.targets)
        self.assertEqual(b.targets, ("section/31",))

    def test_day_after_making_requires_the_correct_making_day_and_text(self):
        rule = orders.readings(19, "uksi/2010/1705")[0]
        element = ElementTree.Element(orders.LEG + "P1", {"id": "article-2"})
        element.text = "on the day after the day on which this Order is made"
        xml = SimpleNamespace(root=element)
        check = orders.day_evidence
        self.assertEqual(check("uksi/2010/1705", rule, xml, date(2010, 6, 29)), "dayAfterMaking")
        with self.assertRaises(ValueError):
            check("uksi/2010/1705", rule, xml, date(2010, 6, 30))
        with self.assertRaises(ValueError):
            check("uksi/2010/1705", replace(rule, day="2010-07-01"), xml, date(2010, 6, 29))
        element.text = "on the day on which this Order is made"
        with self.assertRaises(ValueError):
            check("uksi/2010/1705", rule, xml, date(2010, 6, 29))

    def test_substring_date_and_unrelated_subparagraph_cannot_validate(self):
        item = "uksi/2010/2989"
        rule = orders.readings(17, item)[0]
        element = ElementTree.Element(orders.LEG + "P1", {"id": "article-2"})
        element.text = "the day appointed is 31st January 2011"
        ElementTree.SubElement(element, orders.LEG + "P2", {"id": "article-2-a"})
        xml = SimpleNamespace(root=element)
        self.assertEqual(orders.day_evidence(item, rule, xml, date(2010, 12, 1)), "express")
        for changed in (replace(rule, day="2011-01-01"), replace(rule, article="2/z")):
            with self.assertRaises(ValueError):
                orders.day_evidence(item, changed, xml, date(2010, 12, 1))

    def test_earlier_or_purpose_limited_dates_are_preserved(self):
        for chapter, item in ((10, "uksi/2016/550"), (23, "uksi/2011/1418")):
            rule, = orders.readings(chapter, item)
            self.assertEqual((rule.quality, rule.targets), ("remainder", ("whole",)))
        rows = orders.readings(24, "uksi/2023/792")
        self.assertEqual([(r.quality, r.day) for r in rows if "section/19" in r.targets],
                         [("qualified", "2023-07-17"), ("remainder", "2024-04-06")])
        self.assertTrue(all(r.quality == "whole" for r in rows[2:]))

    def test_repeals_table_is_a_remainder(self):
        order = orders.read(orders.OUTPUT / "coverage.json")["orders"]["uksi/2011/2835"]
        self.assertEqual(order["split_repeals"]["first_limb"], "2010-12-17")
        table, = [r for r in order["readings"] if "schedule/2/part/2" in r["targets"]]
        self.assertEqual((table["quality"], table["day"]), ("remainder", "2012-03-31"))

    def test_proof_and_reviewed_material_match(self):
        data = orders.read(orders.OUTPUT / "coverage.json")
        self.assertEqual(data["proof_sha256"], orders.digest(orders.OUTPUT / "Checked.lean"))
        self.assertEqual(orders.proof(data["orders"]), (orders.OUTPUT / "Checked.lean").read_text())
        self.assertTrue(all(o["changes"]["complete"] for o in data["orders"].values()))
        self.assertEqual(data["orders"][orders.AMENDED]["amendment"]["omitted"], "2010-12-22")
        self.assertEqual(data["counts"]["readings"], 166)
        self.assertEqual(data["kernel_checks"], 188)
