import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import welfare_appointments_2009 as m


class WelfareAppointmentsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "coverage.json")
        with gzip.open(m.LEDGER, "rt") as stream:
            cls.before = {r["path"]: r for r in map(json.loads, stream) if r["act"] == m.OWNER}
        with gzip.open(m.OUTPUT / "timing.jsonl.gz", "rt") as stream:
            cls.rows = list(map(json.loads, stream))
        cls.added = {r["path"].removeprefix(m.OWNER + "/"): r for r in cls.rows}

    def check(self, path, kind, day):
        row = self.added[path]
        self.assertEqual((row["kind"], row["day"]), (kind, day))
        self.assertEqual(row["start"], [m.START[kind], day])
        self.assertEqual(m.choose(path), (kind, day, row["basis"]))

    def test_only_prior_open_with_same_sources(self):
        self.assertEqual(len(self.before), 827)
        self.assertEqual(len(self.rows), len(self.added))
        self.assertEqual(len(self.rows), 122)
        self.assertEqual(self.data["previous_open"], 504)
        self.assertEqual(self.data["remaining_open"], 382)
        self.assertEqual(Counter(r["kind"] for r in self.rows), {"exact": 28, "by": 94})
        self.assertIsNone(self.data["in_force_denominator"])
        for row in self.rows:
            prior = self.before[row["path"]]
            self.assertEqual(prior["kind"], "open")
            self.assertEqual(row["source_ids"], prior["source_ids"])
            self.assertEqual(row["act"], m.OWNER)

    def test_all_ten_orders_checked(self):
        orders = self.data["orders"]
        self.assertEqual(len(orders), 10)
        self.assertEqual({k: v["sha256"] for k, v in orders.items()}, m.ORDERS)
        self.assertEqual(sum(len(o["records"]) for o in orders.values()), 63)
        for order in orders.values():
            self.assertTrue(order["feed"]["complete"])
            self.assertEqual(order["feed"]["unique_entries"], 0)

    def test_group_weights_match_each_projection(self):
        expected = Counter()
        for full, r in self.before.items():
            if r["kind"] != "open":
                continue
            path = full.removeprefix(m.OWNER + "/")
            item = self.added.get(path, {})
            expected[m.subject(path), item.get("kind", "open"), item.get("day")] += 1
        self.assertEqual(len(expected), 92)
        self.assertEqual(
            expected, {(tuple(g["subject"]), g["kind"], g["day"]): g["count"] for g in self.data["groups"]}
        )

    def test_loss_of_benefit_split(self):
        subset = [k for k in self.added if k.startswith(("section/24", "schedule/4"))]
        self.assertEqual(len(subset), 57)
        for path in subset:
            self.check(path, "by", "2010-04-01")
        self.check("section/14", "by", "2011-04-11")
        self.check("section/33", "by", "2010-04-06")
        self.check("section/35", "exact", "2010-02-10")

    def test_restriction_overrides_whole_index(self):
        o = self.data["orders"]["uksi/2010/293"]
        self.assertEqual([r["stages"] for r in o["records"] if r["label"] == "s. 26"], [[["2010-03-22", "whole"]]])
        self.assertIn("first day of the first benefit week", o["body"])
        self.assertNotIn("section/26", self.added)

    def test_no_promotion_from_narrow_appointments(self):
        for key in (
            "section/3",
            "section/3/1",
            "section/12",
            "section/12/5",
            "section/13",
            "section/13/5",
            "section/13/5/c",
            "section/32",
            "section/32/1",
            "section/56",
            "section/58/1",
            "schedule/6",
            "schedule/6/paragraph/12",
            "schedule/6/paragraph/12/3",
            "schedule/7",
        ):
            self.assertNotIn(key, self.added)
            self.assertEqual(m.choose(key), ("open", None, None))
        self.check("section/13/5/a", "exact", "2011-11-29")
        self.check("section/13/4", "by", "2010-11-01")
        self.check("section/3/3", "exact", "2011-10-31")
        self.check("section/3/2", "by", "2011-10-31")

    def test_birth_registration_conflict_is_bounded(self):
        o = self.data["orders"]["uksi/2012/1256"]
        self.assertEqual(len(o["dated_conflicts"]), 10)
        self.assertTrue(all("21.5.2012" in note for note in o["dated_conflicts"]))
        self.assertIn("28th May 2012", o["body"])
        self.assertEqual(sum(r["day"] == "2012-05-28" for r in self.rows), 14)
        self.assertFalse(any(r["day"] == "2012-05-21" for r in self.rows))
        self.check("schedule/6/paragraph/12/4", "by", "2012-05-28")
        for n in (1, 17):
            self.check(f"schedule/6/paragraph/{n}", "exact", "2016-09-19")

    def test_making_date_and_commencement_distinct(self):
        order = self.data["orders"]["uksi/2012/68"]
        self.assertEqual(order["made"], "2011-01-11")
        self.assertIn("11th January 2012", order["body"])
        self.check("section/29", "exact", "2012-01-19")

    def test_earlier_subsection_beats_parent_bound(self):
        self.check("section/55/3", "exact", "2010-01-14")
        for path in ("section/54", "section/55", "section/55/1", "section/55/2"):
            self.check(path, "by", "2012-10-08")

    def test_receipt_and_generated_lean(self):
        for path, h in self.data["inputs"].items():
            self.assertEqual(m.digest(Path(path)), h)
        for name, h in self.data["outputs"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), h)
        script = m.proof(self.data)
        self.assertEqual((m.OUTPUT / "Checked.lean").read_text(), script)
        self.assertIn("weight (fun r => r matches .fullyStartedBy _) = 94", script)
        self.assertEqual(script.count("example :"), self.data["kernel_checks"])
        self.assertEqual((m.OUTPUT / "REPORT.md").read_text(), m.report(self.data))
