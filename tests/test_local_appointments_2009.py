import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import local_appointments_2009 as app


class LocalAppointmentTests(TestCase):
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
        self.assertEqual(len(self.rows), 1411)
        self.assertEqual(Counter(r["kind"] for r in self.rows), {"exact": 1410, "by": 1})
        self.assertEqual(set(self.items), {p for p, r in self.prior.items() if app.classify(p, r["kind"])[1]})
        for path, row in self.items.items():
            prior = self.prior[path]
            self.assertEqual(prior["kind"], "open")
            self.assertEqual(
                (row["act"], row["path"], row["source_ids"]), (app.ACT, prior["path"], prior["source_ids"])
            )
            stage, basis = app.classify(path, "open")
            self.assertEqual((stage, basis), (row["stage"], row["basis"]))
            self.assertEqual((row["kind"], row["day"]), app.DATES[stage])
        self.assertEqual(len(self.prior), 2397)
        self.assertEqual(sum(self.info["remaining"].values()), 573)
        self.assertIsNone(self.info["in_force_denominator"])

    def test_mixed_section(self):
        section = self.items["section/69"]
        self.assertEqual(section["start"], [app.BOUND, app.APR])
        self.assertEqual(section["also"], [app.O1 + "/article/2/a"])
        for n in range(1, 9):
            self.assertEqual(
                self.items[f"section/69/{n}"]["start"], [app.EXACT, app.NOV if n in [3, 6, 7, 8] else app.APR]
            )
        self.assertNotIn("section/69/5A", self.items)
        self.assertEqual(self.items["section/69/3/a"]["day"], app.NOV)
        self.assertEqual(self.items["section/69/5/c"]["day"], app.APR)

    def test_named_day_and_day_after_making(self):
        for n in [71, 84, 86, 87]:
            self.assertEqual(self.items[f"section/{n}"]["day"], app.NOV)
        for n in range(88, 121):
            self.assertEqual(self.items[f"section/{n}"]["day"], app.JAN if 114 <= n <= 117 else app.DEC)
        self.assertEqual(self.items["section/85"]["basis"], app.O2 + "/article/4/cc")
        self.assertEqual(self.items["schedule/6/paragraph/130"]["day"], app.DEC)
        self.assertEqual(self.info["days"], {app.NOV: 44, app.DEC: 580, app.JAN: 34, app.APR: 753})

    def test_no_prior_duplicates_or_split_schedule(self):
        for n in (25, 26, 27, 30, 32, 33, 62, 64, 68, 121, 138, 145, 148):
            self.assertNotIn(f"section/{n}", self.items)
        for n in (3, 7):
            self.assertNotIn(f"schedule/{n}", self.items)
        self.assertEqual(app.classify("section/69/3", "by"), ("previouslyCovered", None))
        self.assertEqual(app.classify("section/69/3", "exact"), ("previouslyCovered", None))

    def test_distinct_uris_same_appointment(self):
        row = self.items[app.DUP]
        self.assertEqual(row["basis"], app.O2 + "/article/4/ff")
        self.assertEqual(row["source_ids"], self.prior[app.DUP]["source_ids"])
        self.assertEqual([u.split("/")[-1] for u in row["source_ids"]], ["3n1", "3n2"])
        ev = self.info["duplicate"]
        self.assertEqual([q["uri"] for q in ev["original"]], row["source_ids"])
        for early, late in zip(ev["original"], ev["dated"], strict=True):
            self.assertEqual(early["text"].replace(" ", ""), late["text"].replace(" ", ""))
        self.assertNotEqual(ev["original"][0]["text"], ev["original"][1]["text"])

    def test_petition_staging_and_repeal_separate(self):
        for n in range(1, 23):
            self.assertNotIn(f"section/{n}", self.items)
        for path, stage in {
            "section/10/1": "petitionDecember",
            "section/10/3": "petitionJune",
            "section/12/1": "petitionSplit",
            "section/12/1/c": "petitionJune",
            "section/12/1/d": "petitionDecember",
            "section/12/3/b": "petitionDecember",
            "section/14/4": "petitionAfterPower",
            "section/14/5": "petitionJune",
            "section/22": "petitionAfterPower",
        }.items():
            self.assertEqual(app.classify(path, "open"), (stage, None))
        self.assertEqual(self.info["remaining"]["petitions"], 168)
        self.assertEqual(self.info["repeals"]["chapter1"], "2012-01-15")
        self.assertEqual(self.info["repeals"]["chapter2"], "2012-04-01")

    def test_changes_partition(self):
        feed = self.info["effects"]
        self.assertEqual(feed["starts"], 353)
        self.assertEqual(set(feed["by_order"]), app.ORDERS | {app.ACT})
        self.assertEqual(len({r["id"] for r in feed["reviewed"]}), 302)
        self.assertEqual(
            set(app.expected_stages()),
            {(r["target"], r["authority"], r["day"], r["scope"]) for r in feed["reviewed"]},
        )
        self.assertEqual(self.info["controls"][app.O2]["effects"], 4)

    def test_reproducibility(self):
        self.assertEqual(app.proof(self.info), (app.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(app.report(self.info), (app.OUTPUT / "REPORT.md").read_text())
        for fn, sha in self.info["outputs"].items():
            self.assertEqual(app.digest(app.OUTPUT / fn), sha)
        self.assertEqual(sum(g["count"] for g in self.info["groups"]), 2397)
