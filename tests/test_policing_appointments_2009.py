import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import policing_appointments_2009 as app


class PolicingAppointmentsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.info = app.read(app.OUTPUT / "coverage.json")
        with gzip.open(app.OUTPUT / "timing.jsonl.gz", "rt") as stream:
            cls.rows = list(map(json.loads, stream))
        cls.items = {r["path"].removeprefix(app.ACT + "/"): r for r in cls.rows}
        with gzip.open(app.base.OUTPUT / "timing.jsonl.gz", "rt") as stream:
            cls.prior = {
                r["path"].removeprefix(app.ACT + "/"): r for r in map(json.loads, stream) if r["act"] == app.ACT
            }

    def test_strictly_additive(self):
        self.assertEqual(len(self.rows), len(self.items))
        self.assertEqual(len(self.rows), 634)
        self.assertEqual(Counter(r["kind"] for r in self.rows), {"exact": 562, "by": 72})
        policy = app.roots()
        for path, row in self.items.items():
            prior = self.prior[path]
            self.assertEqual(prior["kind"], "open")
            self.assertEqual(
                (row["act"], row["path"], row["source_ids"]), (app.ACT, prior["path"], prior["source_ids"])
            )
            self.assertEqual(app.classify(path, "open", policy), (row["stage"], row["basis"], row["also"]))
            self.assertEqual(row["day"], app.DAYS[row["stage"]])
        self.assertEqual(len(self.prior), 1259)
        self.assertEqual(self.info["remaining"], 453)
        self.assertIsNone(self.info["in_force_denominator"])

    def test_amended_order(self):
        row = self.items["section/2/2"]
        self.assertEqual(row["start"], ["wholeStarted", "2010-09-01"])
        self.assertEqual(row["basis"], app.H + "/article/4")
        self.assertEqual(row["also"], [app.C + "/article/3"])
        for path in ["section/2", "section/2/1", "section/2/3", "section/2/4"]:
            self.assertNotIn(path, self.items)

    def test_split_routes(self):
        for path in ["section/79", "section/80", "schedule/6", "schedule/6/paragraph/15"]:
            row = self.items[path]
            self.assertEqual(row["start"], ["fullyStartedBy", "2010-04-01"])
            self.assertTrue(row["basis"].startswith(app.E + "/"))
            self.assertTrue(row["also"][0].startswith(app.B + "/"))
        for path in ["section/108", "section/108/4", "section/108/5"]:
            self.assertEqual(self.items[path]["also"], [app.E + "/article/3"])
            self.assertEqual(self.items[path]["kind"], "by")
        for sub in (1, 2, 3, 6):
            self.assertEqual(self.items[f"section/108/{sub}"]["kind"], "exact")

    def test_incomplete_scopes_and_duplicates(self):
        for n in (21, 27, 81, 84, 96, 100, 111, 112, 113, 116):
            self.assertNotIn(f"section/{n}", self.items)
        for path in [
            "section/112/1",
            "section/112/2",
            "schedule/2",
            "schedule/3",
            "schedule/7",
            "schedule/7/paragraph/23",
            "schedule/7/paragraph/122",
            "schedule/8",
        ]:
            self.assertNotIn(path, self.items)

    def test_part_boundaries_and_authorities(self):
        for n in range(34, 51):
            self.assertEqual(self.items[f"section/{n}"]["day"], "2011-01-31")
        self.assertEqual(self.items["schedule/5/paragraph/7"]["day"], "2011-01-31")
        self.assertEqual(self.items["section/51"]["day"], "2010-01-25")
        for n in [98, 99, 101]:
            self.assertEqual(self.items[f"section/{n}"]["basis"], app.F + "/article/2")
        self.assertIn("consent of the Scottish Ministers", self.info["controls"][app.E]["preamble"])
        for para, tag in [
            (11, "mar12"),
            (12, "jan25"),
            (17, "jan25"),
            (18, "apr1"),
            (25, "jan25"),
            (26, "apr1"),
            (27, "jan29"),
            (44, "jan29"),
            (117, "jan25"),
            (121, "apr1"),
        ]:
            self.assertEqual(self.items[f"schedule/7/paragraph/{para}"]["stage"], tag)

    def test_receipt(self):
        effects = self.info["effects"]
        self.assertEqual(effects["starts"], 357)
        self.assertEqual(len({r["id"] for r in effects["bound"]}), 172)
        self.assertEqual(
            app.expected(), {(r["target"], r["basis"], r["day"], r["scope"]) for r in effects["bound"]}
        )
        self.assertEqual(app.proof(self.info), (app.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(app.report(self.info), (app.OUTPUT / "REPORT.md").read_text())
        for fn, sha in self.info["outputs"].items():
            self.assertEqual(app.digest(app.OUTPUT / fn), sha)
        self.assertEqual(sum(g["count"] for g in self.info["groups"]), 1259)
