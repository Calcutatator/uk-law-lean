import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import health_appointments_2009 as app


class HealthAppointmentsTests(TestCase):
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
        self.assertEqual(len(self.rows), 307)
        self.assertEqual(Counter(r["kind"] for r in self.rows), {"exact": 269, "by": 38})
        policy = app.roots()
        for path, row in self.items.items():
            prior = self.prior[path]
            self.assertEqual(prior["kind"], "open")
            self.assertEqual(
                (row["act"], row["path"], row["source_ids"]), (app.ACT, prior["path"], prior["source_ids"])
            )
            self.assertEqual(app.classify(path, "open", policy), (row["stage"], row["basis"], row["also"]))
            self.assertEqual(row["day"], app.DAYS[row["stage"]])
        self.assertEqual(len(self.prior), 463)
        self.assertEqual(self.info["remaining"], 76)
        self.assertIsNone(self.info["in_force_denominator"])

    def test_quality_powers_do_not_advance_the_whole_start(self):
        for path in ["section/8", "section/9", "section/9/5", "section/9/5/d", "section/10"]:
            self.assertEqual(self.items[path]["start"], ["fullyStartedBy", app.APR])
            self.assertEqual(self.items[path]["also"], [app.ACT + "/section/40/6/a"])
        for path in ["section/9/2/a", "section/9/4", "section/9/6", "section/9/9"]:
            self.assertEqual(self.items[path]["start"], ["wholeStarted", app.APR])
        self.assertEqual(len(self.info["effects"]["s8_exclusions"]), 2)

    def test_partial_appointments(self):
        for section in (14, 15, 18, 19, 21, 24, 30, 31, 32, 34, 38, 40):
            self.assertNotIn(f"section/{section}", self.items)
        for path in [
            "section/15/1",
            "section/15/2",
            "section/18/5",
            "section/18/8",
            "section/18/8/b",
            "section/18/8/c",
            "section/18/9",
            "section/18/12",
            "schedule/2",
            "schedule/4",
            "schedule/6",
        ]:
            self.assertNotIn(path, self.items)
        self.assertEqual(self.items["section/18/8/a"]["day"], app.FEB)
        self.assertEqual(self.items["section/18/11"]["day"], app.FEB)

    def test_welsh_exception(self):
        self.assertIn("consulted the Secretary of State", self.info["controls"][app.W1]["preamble"])
        for p in range(1, 18):
            self.assertEqual(self.items[f"schedule/3/paragraph/{p}"]["day"], app.JAN if p < 14 else app.APR)
        self.assertEqual(self.items["schedule/3/paragraph/18/1/a"]["day"], app.JAN)
        for p in [
            "schedule/3",
            "schedule/3/paragraph/18",
            "schedule/3/paragraph/18/1/b",
            "schedule/3/paragraph/19",
        ]:
            self.assertNotIn(p, self.items)

    def test_territorial_stages(self):
        self.assertEqual(self.items["section/23"]["start"], ["fullyStartedBy", "2012-03-01"])
        self.assertEqual(self.items["section/22"]["start"], ["fullyStartedBy", "2012-02-01"])
        self.assertEqual(self.items["section/20"]["start"], ["fullyStartedBy", "2015-04-06"])
        self.assertEqual(self.items["section/20"]["basis"], app.W3 + "/article/2/3/a")
        self.assertIn(app.AMEND + "/article/2/c", self.items["section/20"]["also"])
        self.assertEqual(self.info["controls"][app.DISPLAY]["history"]["unique_entries"], 5)
        mismatches = self.info["effects"]["welsh_reference_review"]
        self.assertEqual(len(mismatches), 7)
        self.assertTrue(
            all(r["feed"].startswith("art. 3") and r["made"].startswith("art. 2(3)") for r in mismatches)
        )
        self.assertNotIn("section/31/1", self.items)
        self.assertEqual(self.items["section/31/2"]["day"], "2023-09-26")

    def test_pharmacy_appointments(self):
        self.assertEqual(self.items["section/25"]["start"], ["fullyStartedBy", app.MAY])
        self.assertEqual(self.items["section/25"]["also"], [app.PHARM + "/article/2/1"])
        for n in range(26, 30):
            self.assertEqual(self.items[f"section/{n}"]["start"], ["wholeStarted", app.SEP])
        self.assertTrue(self.info["controls"][app.LISTS]["history"]["complete"])

    def test_receipt(self):
        effects = self.info["effects"]
        self.assertEqual(effects["starts"], 146)
        self.assertEqual(len(effects["instruments"]), 12)
        self.assertEqual(len(self.info["controls"]), 13)
        self.assertEqual(
            set(app.matched()), {(r["target"], r["basis"], r["day"], r["scope"]) for r in effects["matched"]}
        )
        self.assertEqual(app.proof(self.info), (app.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(app.report(self.info), (app.OUTPUT / "REPORT.md").read_text())
        for fn, sha in self.info["outputs"].items():
            self.assertEqual(app.digest(app.OUTPUT / fn), sha)
        self.assertEqual(sum(g["count"] for g in self.info["groups"]), 463)
