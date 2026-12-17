import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import tax_timing_2009 as tt


class TaxTimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.info = tt.read(tt.OUTPUT / "coverage.json")
        with gzip.open(tt.OUTPUT / "timing.jsonl.gz", "rt") as stream:
            cls.rows = {r["path"]: r for r in map(json.loads, stream)}

    def get(self, relative, act=tt.TAX):
        return self.rows[act + "/" + relative]

    def test_inventory_and_routes(self):
        self.assertEqual(len(self.rows), 20637)
        self.assertEqual(self.info["counts"], {"exact": 19703, "by": 431, "open": 503})
        self.assertIsNone(self.info["in_force_denominator"])
        self.assertEqual(Counter(r["kind"] for r in self.rows.values()), self.info["counts"])
        for owner in tt.OWNERS:
            rows = [r for r in self.rows.values() if r["act"] == owner]
            a = self.info["acts"][owner]
            self.assertEqual(Counter(r["kind"] for r in rows), a["counts"])
            self.assertEqual(sum(r["count"] for r in a["groups"]), len(rows))
            self.assertEqual(
                tt.sha256("".join(p + "\n" for p in sorted(r["path"] for r in rows)).encode()).hexdigest(),
                a["address_sha256"],
            )
            for r in rows:
                self.assertEqual(len(r["source_ids"]), 1)
                self.assertEqual(r["start"][0], tt.STATUS[r["kind"]])
                self.assertEqual(r["kind"] == "open", r["day"] is None)
                expected = tt.row_for(owner, r["path"], r["source_ids"])
                self.assertEqual(r, {**expected, "subject": list(expected["subject"])})
        for name, expected in self.info["outputs"].items():
            self.assertEqual(tt.digest(tt.OUTPUT / name), expected)
        self.assertEqual(tt.proof(self.info), (tt.OUTPUT / "Checked.lean").read_text())

    def test_prospective_repeals_never_activated(self):
        self.assertEqual(self.info["prospective"]["omitted"], "2015-11-18")
        self.assertEqual(len(self.info["prospective"]["effect_ids"]), 5)
        for p in (71, 99):
            self.assertEqual(self.get(f"schedule/2/paragraph/{p}", tt.CTA)["route"], "neverStarted")
        for p in ["section/1325", "section/1325/1", "section/1326", "schedule/2", "schedule/3"]:
            self.assertEqual(self.get(p, tt.CTA)["route"], "ctaMixed")
        for p in ["section/1325/2", "section/1325/3", "section/1329/3"]:
            self.assertEqual(self.get(p, tt.CTA)["day"], tt.MARCH)
        self.assertEqual(self.get("schedule/2/paragraph/42", tt.CTA)["day"], tt.APRIL)

    def test_amendment_clock_separate_from_source(self):
        tobacco = self.get("section/12/1")
        self.assertEqual(tobacco["amendment_clock"]["time"], "18:00")
        self.assertEqual(tobacco["start"], ["fullyStartedBy", tt.JULY])
        self.assertIsNone(self.get("section/12/3")["amendment_clock"])
        self.assertIsNone(self.get("section/15/2")["amendment_clock"])
        for limb in "abcd":
            self.assertEqual(
                self.get("section/15/2/" + limb)["amendment_clock"]["day"],
                "2009-05-01" if limb in "bc" else tt.APRIL,
            )
        self.assertEqual(self.get("section/16")["day"], "2009-09-01")
        self.assertEqual(self.get("section/16/9")["day"], tt.JULY)
        self.assertEqual(self.get("schedule/26")["amendment_clock"]["day"], "2009-04-29")
        self.assertIsNone(self.get("section/50")["amendment_clock"])

    def test_no_offshore_assumption(self):
        base = "schedule/22/paragraph/11/"
        self.assertEqual(self.get(base + "1/a")["day"], "2009-12-01")
        self.assertEqual(self.get(base + "1/b")["day"], tt.JULY)
        self.assertEqual(self.get(base + "3")["day"], tt.JULY)
        for sub in ("2", "4", "5"):
            r = self.get(base + sub)
            self.assertEqual(r["kind"], "open")
            self.assertIn(tt.FUND + "/article/2", r["selected_controls"])
            self.assertTrue(r["basis"].endswith("paragraph/13/2"))

    def test_application_dates_not_starts(self):
        for p in [
            "section/10",
            "section/83",
            "schedule/24/paragraph/2/2",
            "schedule/27/paragraph/11/2",
            "schedule/36/paragraph/16",
            "schedule/61/paragraph/26",
        ]:
            r = self.get(p)
            self.assertEqual(r["start"], ["wholeStarted", tt.JULY])
            self.assertEqual(r["basis"], tt.IA + "/b")
            self.assertTrue(r["selected_controls"])
        self.assertEqual(self.get("schedule/61/paragraph/2")["route"], "listedAtAssent")
        self.assertEqual(self.get("schedule/61/paragraph/1")["kind"], "by")
        self.assertEqual(self.get("schedule/36/paragraph/7")["day"], "2010-01-01")

    def test_split_schedules_and_publication_threshold(self):
        for p in (1, 4, 5, 26, 27, 43):
            r = self.get(f"schedule/51/paragraph/{p}")
            self.assertEqual(r["start"], ["fullyStartedBy", tt.A11 if 5 <= p <= 26 else tt.A10])
        self.assertEqual(self.get("schedule/51")["start"], ["fullyStartedBy", tt.A11])
        self.assertEqual(self.get("section/96/1")["day"], tt.A10)
        self.assertEqual(self.get("section/96/2")["day"], tt.JULY)
        r = self.get("section/94/1/b")
        self.assertEqual(r["start"], ["wholeStarted", tt.A10])
        self.assertIn(tt.THRESHOLD + "/article/2", r["selected_controls"])

    def test_interest_and_penalty_limits(self):
        record = self.info["appointments"]
        self.assertEqual((record["records"], record["stages"]), (517, 559))
        self.assertEqual(record["earlier_primary"]["whole"], 0)
        self.assertEqual(record["earlier_primary"]["all"], 122)
        self.assertEqual(self.get("section/103")["start"], ["fullyStartedBy", "2011-10-31"])
        self.assertNotIn(tt.TAX + "/schedule/55/paragraph/6C", self.rows)
        for p in ["section/101", "section/102", "schedule/53", "schedule/54", "schedule/55", "schedule/56"]:
            self.assertEqual(self.get(p)["kind"], "open")
        self.assertTrue(self.get("schedule/55")["basis"].endswith("/section/106/2"))
        self.assertTrue(self.get("schedule/56")["basis"].endswith("/section/107/2"))

    def test_bad_inputs_fail_closed(self):
        with self.assertRaises(ValueError):
            tt.clock("newRoute")
        with self.assertRaises(ValueError):
            tt.partition(tt.CTA, {tt.CTA + "/section/15": [{"uri": "a"}, {"uri": "b"}]}, None)
        with self.assertRaises(ValueError):
            tt.route("ukpga/2009/1", ("body", 1, 0, 0))
