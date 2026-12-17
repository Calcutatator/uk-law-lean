import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import coroners_appointments_2009 as c


class CoronersAppointmentsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((c.OUTPUT/"coverage.json").read_bytes())
        with gzip.open(c.OUTPUT/"timing.jsonl.gz") as journal:
            cls.rows = list(map(json.loads, journal))
        cls.current = {e["path"].removeprefix(c.OWNER+"/"): e for e in cls.rows}

    def test_only_previously_open(self):
        with gzip.open(c.base.OUTPUT/"timing.jsonl.gz") as journal:
            baseline = {e["path"]: e for e in map(json.loads, journal) if e["act"] == c.OWNER}
        self.assertEqual(len(baseline), 3320)
        self.assertEqual(len(self.rows), len(self.current))
        self.assertEqual(Counter(e["kind"] for e in self.rows), {"exact": 1880, "by": 39})
        self.assertEqual(self.receipt["combined"], {"exact": 2377, "by": 39, "open": 904})
        for row in self.rows:
            before = baseline[row["path"]]
            self.assertEqual(before["kind"], "open")
            self.assertEqual(before["source_ids"], row["source_ids"])
            self.assertEqual(row["act"], c.OWNER)
            self.assertEqual(row["start"], [c.base.OUTCOMES[row["kind"]], row["day"]])
        self.assertEqual({e["path"] for e in self.rows} | set(self.receipt["outstanding"]),
                         {path for path, e in baseline.items() if e["kind"] == "open"})
        for name, checksum in self.receipt["outputs"].items():
            self.assertEqual(c.digest(c.OUTPUT/name), checksum)

    def test_appointment_purposes_precede_remainder(self):
        self.assertEqual(self.current["schedule/15/paragraph/1"]["start"], ["wholeStarted", "2010-02-01"])
        self.assertEqual(self.current["schedule/15/paragraph/5"]["start"], ["fullyStartedBy", "2010-04-06"])
        self.assertEqual(self.current["schedule/15"]["kind"], "by")
        self.assertEqual(self.current["section/118"]["kind"], "by")
        self.assertEqual(self.current["section/173"]["kind"], "by")
        self.assertEqual(self.current["section/119"]["day"], "2010-04-06")

    def test_local_and_whole_dates(self):
        self.assertEqual(self.current["section/106/2"]["start"], ["wholeStarted", "2009-12-14"])
        self.assertEqual(self.current["section/106/3"]["start"], ["fullyStartedBy", "2012-10-08"])
        self.assertEqual(self.current["section/106"]["kind"], "by")
        self.assertEqual(self.current["section/12"]["day"], "2012-09-24")
        self.assertEqual(self.current["section/56/2/a"]["day"], "2010-10-04")
        self.assertNotIn("section/56", self.current)
        self.assertNotIn("section/56/1", self.current)
        self.assertNotIn("section/75", self.current)
        self.assertNotIn("section/142", self.current)

    def test_2013_partial_and_changed_text(self):
        self.assertEqual(self.current["section/1"]["day"], "2013-07-25")
        self.assertEqual(self.current["schedule/5/paragraph/6"]["day"], "2013-07-25")
        self.assertIn("schedule/21/paragraph/15/3", self.current)
        for key in ("section/24", "section/32", "section/36", "section/41", "section/42",
                    "schedule/21/paragraph/15/2", "schedule/1/paragraph/1", "schedule/5", "schedule/23"):
            self.assertNotIn(key, self.current)
        self.assertEqual(self.current["section/148"]["day"], "2013-11-18")

    def test_amendment_boundaries(self):
        orders = self.receipt["orders"]
        self.assertEqual(len(orders), 12)
        for key, target in (("uksi/2010/145", "Sch. para. 27(a)"), ("uksi/2010/816", "art. 7(2)")):
            self.assertEqual([e["affected_label"] for e in orders[key]["changes"] if e["affecting_act"] != key],
                             [target])
        self.assertNotIn("section/178", self.current)
        self.assertIn("must consult", self.receipt["clauses"]["dated/section/182/7"])

    def test_fail_closed(self):
        event = {"id": "test", "affecting_act": "uksi/2010/816",
                 "affected_refs": [{"path": c.OWNER+"/section/119", "up_to": ""}],
                 "stages": [{"day": "2010-04-06", "qualification": "qualified"}]}
        self.assertRaisesRegex(ValueError, "Conflicting exact day", c.feed_controls, c.rules(), [event])
        self.assertRaisesRegex(ValueError, "cached", c.verify, c.OfficialSources(c.CACHE, offline=False))
