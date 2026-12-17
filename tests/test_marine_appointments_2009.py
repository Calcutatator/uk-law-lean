import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import marine_appointments_2009 as marine


class MarineAppointmentsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((marine.OUTPUT/"coverage.json").read_bytes())
        with gzip.open(marine.OUTPUT/"timing.jsonl.gz") as journal:
            cls.rows = list(map(json.loads, journal))
        cls.current = {e["path"].removeprefix(marine.OWNER+"/"): e for e in cls.rows}

    def test_strictly_new_coverage(self):
        with gzip.open(marine.base.OUTPUT/"timing.jsonl.gz") as journal:
            baseline = {e["path"]: e for e in map(json.loads, journal) if e["act"] == marine.OWNER}
        self.assertEqual(len(baseline), 5121)
        self.assertEqual(len(self.rows), len(self.current))
        self.assertEqual(len(self.rows), 3500)
        self.assertEqual(Counter(e["kind"] for e in self.rows), {"exact": 1374, "by": 2126})
        self.assertEqual(self.receipt["combined"], {"exact": 1548, "by": 2906, "open": 667})
        for row in self.rows:
            before = baseline[row["path"]]
            self.assertEqual(before["kind"], "open")
            self.assertEqual(before["source_ids"], row["source_ids"])
            self.assertEqual(row["act"], marine.OWNER)
            self.assertEqual(row["start"], [marine.base.OUTCOMES[row["kind"]], row["day"]])
        self.assertEqual({e["path"] for e in self.rows} | set(self.receipt["outstanding"]),
                         {path for path, e in baseline.items() if e["kind"] == "open"})
        for name, checksum in self.receipt["outputs"].items():
            self.assertEqual(marine.digest(marine.OUTPUT/name), checksum)

    def test_correct_article_instead_of_wrong_published_cross_reference(self):
        records = self.receipt["citation_review"]
        self.assertEqual(len(records), 27)
        self.assertEqual(len({entry["id"] for entry in records}), 27)
        self.assertEqual(Counter(e["schedule_paragraph"].split("/")[-1] for e in records), {"13": 25, "14": 2})
        for e in records:
            self.assertEqual(e["published_article"], "uksi/2010/298/article/2")
            self.assertEqual(e["operative_article"], "uksi/2010/298/article/3")
            self.assertIn("art. 2", e["note"])
        self.assertIn("2010/298 art.3", self.current["section/219"]["basis"])
        self.assertIn("2010/298 art.2", self.current["section/9"]["basis"])
        self.assertEqual(self.current["section/219"]["day"], "2011-01-01")
        self.assertEqual(self.current["section/9"]["day"], "2010-04-01")

    def test_split_subsections_and_preparatory_exercise(self):
        self.assertEqual(self.current["section/176/1"]["start"], ["wholeStarted", "2010-10-01"])
        self.assertEqual(self.current["section/176/2"]["start"], ["wholeStarted", "2011-04-01"])
        self.assertEqual(self.current["section/176"]["start"], ["fullyStartedBy", "2011-04-01"])
        self.assertEqual(self.current["section/179"]["day"], "2010-10-01")
        self.assertIn("only for the purpose of preparing", self.receipt["orders"][marine.FOURTH]["operative_text"])
        self.assertEqual(self.current["section/186"]["start"], ["fullyStartedBy", "2011-04-01"])
        self.assertEqual(self.current["section/159"]["kind"], "by")

    def test_nested_exceptions_and_remainder(self):
        for path in ("section/217/3", "section/223/2", "section/233/2", "schedule/16/paragraph/16/9"):
            self.assertEqual(self.current[path]["start"], ["fullyStartedBy", "2010-01-12"])
        for path in ("section/217", "section/223/1", "section/233", "schedule/16/paragraph/16/10",
                     "schedule/16/paragraph/8", "schedule/16"):
            self.assertEqual(self.current[path]["start"], ["fullyStartedBy", "2011-01-01"])
        self.assertEqual(self.current["schedule/8/paragraph/7"]["day"], "2010-04-01")
        self.assertEqual(self.current["schedule/8"]["day"], "2011-04-06")
        self.assertEqual(self.current["schedule/4/paragraph/6"]["day"], "2010-01-12")
        self.assertEqual(self.current["schedule/4/paragraph/5"]["day"], "2014-03-31")

    def test_limits_and_changed_addresses(self):
        for path in ("section/12", "section/12/5", "section/12/5/c", "section/75/1", "section/158/6/d",
                     "section/187", "section/321", "schedule/22", "schedule/10", "section/116",
                     "section/149", "section/152", "section/188", "section/189"):
            self.assertNotIn(path, self.current)
            self.assertIn(marine.OWNER+"/"+path, self.receipt["outstanding"])
        self.assertEqual(self.current["section/12/5/a"]["day"], "2010-04-01")
        self.assertEqual(self.current["section/158/6/c"]["day"], "2011-04-01")
        self.assertNotIn("section/324", self.current)
        self.assertNotIn("section/190", self.current)
        self.assertEqual(len(self.receipt["orders"][marine.JOINT]["changes"]), 49)
        self.assertEqual(len(self.receipt["section_187"]), 2)

    def test_repeated_labels_share_an_express_appointment(self):
        self.assertEqual(len(self.receipt["repeated_address_uris"]), 5)
        for label in ("6/2", "6/2/a", "6/2/b", "6/2/c", "13/5"):
            row = self.current["schedule/7/paragraph/"+label]
            self.assertEqual(len(set(row["source_ids"])), 2)
            self.assertEqual(row["start"], ["fullyStartedBy", "2011-04-06"])
        self.assertNotIn("schedule/10/paragraph/9/5", self.current)

    def test_partial_or_late_stage_fails_closed(self):
        event = {"id": "test", "affecting_act": marine.FOURTH,
                 "affected_refs": [{"path": marine.OWNER+"/section/179", "up_to": ""}],
                 "stages": [{"day": "2010-10-01", "qualification": "qualified"}]}
        self.assertRaisesRegex(ValueError, "Conflicting exact day", marine.feed_controls, marine.rules(), [event])
        event["stages"][0] = {"day": "2011-10-01", "qualification": "whole"}
        self.assertRaisesRegex(ValueError, "Later stage", marine.feed_controls, marine.rules(), [event])
        self.assertRaisesRegex(ValueError, "joint order", marine.check_joint, None, [])
        self.assertRaisesRegex(ValueError, "cached", marine.verify, marine.OfficialSources(marine.CACHE, offline=False))
