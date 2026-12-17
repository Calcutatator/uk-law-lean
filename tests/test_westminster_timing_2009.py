import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import westminster_timing_2009 as w


class WestminsterTimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((w.OUTPUT / "coverage.json").read_bytes())
        with gzip.open(w.OUTPUT / "timing.jsonl.gz") as stream:
            cls.entries = list(map(json.loads, stream))
        cls.rows = {e["path"]: e for e in cls.entries}

    def row(self, n, relative):
        return self.rows[w.OWNERS[n]+"/"+relative]

    def test_representation_and_coverage(self):
        self.assertEqual(len(self.receipt["acts"]), 18)
        self.assertEqual(set(self.receipt["acts"]), set(w.OWNERS.values()))
        self.assertEqual(len(self.entries), 6705)
        self.assertEqual(len(self.rows), len(self.entries))
        self.assertEqual(Counter(e["kind"] for e in self.entries), {"exact": 2421, "by": 2827, "open": 1457})
        self.assertEqual(sum(len(e["source_ids"]) for e in self.entries), 6871)
        self.assertEqual(len(self.row(1, "section/26/3/a")["source_ids"]), 2)
        for letter in "abc":
            self.assertEqual(len(self.row(9, "schedule/2/"+letter)["source_ids"]), 56)
        for e in self.entries:
            self.assertEqual(e["start"], [w.STARTS[e["kind"]]] + ([e["day"]] if e["day"] else []))
            self.assertEqual(e["kind"] == "open", e["day"] is None)
        for name, checksum in self.receipt["outputs"].items():
            self.assertEqual(w.digest(w.OUTPUT / name), checksum)

    def test_revocation_precedes_both_proposed_starts(self):
        record = self.receipt["revocation"]
        self.assertEqual(record["day"], "2010-06-22")
        self.assertEqual(record["authority"], "uksi/2010/1640/article/2")
        self.assertEqual(len(record["feed_record_ids"]), 28)
        self.assertTrue(all(day > record["day"] for day in record["proposed"]))
        for relative in ("section/1", "section/2/1", "section/23/1/b", "section/24", "section/25"):
            self.assertEqual(self.row(8, relative)["kind"], "open")
        for relative in ("section/4/1", "section/5/1", "section/18", "section/23/1/a"):
            self.assertEqual(self.row(8, relative)["start"], ["wholeStarted", "2010-01-01"])
        self.assertEqual(self.row(8, "section/29")["day"], "2009-07-02")
        self.assertRaisesRegex(ValueError, "Rejected order", w.check_rule, 8,
                               ("appointed", "2010-07-01", ("2010/921", 2), ""), {}, "2009-07-02")

    def test_direct_and_staged_bank_dates(self):
        self.assertEqual(self.row(1, "section/254")["day"], "2009-04-12")
        self.assertEqual(self.row(1, "section/263")["day"], "2009-02-12")
        self.assertEqual(self.row(1, "section/169")["start"], ["fullyStartedBy", "2009-02-21"])
        for section in ("170", "172"):
            self.assertEqual(self.row(1, "section/"+section)["kind"], "open")
        for limb in ("1/a", "4/b"):
            self.assertEqual(self.row(1, "section/204/"+limb)["start"], ["wholeStarted", "2009-08-04"])
        for limb in ("", "/1", "/1/b", "/4", "/4/e"):
            self.assertEqual(self.row(1, "section/204"+limb)["start"], ["fullyStartedBy", "2009-12-31"])
        self.assertEqual(self.row(1, "section/255")["day"], "2016-05-25")

    def test_limited_purposes_and_mixed_parents(self):
        self.assertEqual(self.row(3, "section/3/2")["start"], ["wholeStarted", "2009-03-12"])
        self.assertEqual(self.row(3, "section/3")["start"], ["fullyStartedBy", "2010-04-12"])
        self.assertEqual(self.row(3, "schedule/4/paragraph/35/1")["start"], ["fullyStartedBy", "2010-04-12"])
        self.assertEqual(self.row(11, "section/41/5")["kind"], "open")
        self.assertEqual(self.row(11, "section/52")["day"], "2014-10-27")
        self.assertEqual(self.row(11, "section/53")["day"], "2011-08-08")
        self.assertEqual(self.row(12, "section/27")["start"], ["fullyStartedBy", "2014-01-01"])
        self.assertEqual(self.row(12, "section/27/1")["day"], "2013-01-22")
        self.assertEqual(self.row(12, "section/27/3")["day"], "2014-01-01")
        self.assertEqual(self.row(17, "schedule/1/paragraph/7")["start"], ["fullyStartedBy", "2012-07-06"])
        self.assertEqual(self.row(17, "schedule/1/paragraph/1")["kind"], "exact")
        self.assertEqual(self.row(17, "section/4/2")["kind"], "open")

    def test_event_and_full_out_exception(self):
        self.assertEqual(self.receipt["poll"]["record"]["Polling date"], "2010-05-06")
        self.assertEqual(self.row(13, "section/4")["day"], "2010-05-07")
        self.assertEqual(self.row(13, "schedule/1/paragraph/18/1")["kind"], "open")
        self.assertEqual(self.row(13, "schedule/1/paragraph/18/1/c")["day"], "2010-05-07")
        self.assertEqual(self.row(13, "schedule/1/paragraph/18/2/b")["kind"], "open")
        absent = w.policy(13, "2009-07-21", None)
        self.assertIsNone(w.classify("section/4", *absent)[1])
        self.assertEqual(w.classify("section/7", *absent)[1], "2010-05-07")

    def test_no_england_or_notice_overreach(self):
        rates = self.receipt["support"]["business_rates"]
        self.assertEqual(rates["stages"]["uksi/2014/1860"], "2014-07-16")
        self.assertEqual({k: len(v) for k, v in rates["by"].items()}, {"2009-08-19": 417, "2014-12-02": 114})
        self.assertIn(w.OWNERS[7]+"/section/16", rates["by"]["2014-12-02"])
        self.assertIn(w.OWNERS[7]+"/section/16/1", rates["by"]["2009-08-19"])
        self.assertTrue(all(self.rows[path]["kind"] == "open" for batch in rates["by"].values() for path in batch))
        self.assertEqual(self.row(7, "section/28")["day"], "2009-07-02")
        self.assertEqual(self.row(0, "section/25")["day"], "2009-07-02")
        self.assertEqual(self.row(0, "section/26")["kind"], "open")
        self.assertEqual(self.row(0, "schedule/8")["kind"], "open")
        self.assertEqual(self.row(6, "schedule")["kind"], "open")

    def test_defaults_and_deeming(self):
        self.assertEqual(len(self.receipt["historical_controls"]), 6)
        self.assertEqual(len(self.receipt["orders"]), 31)
        self.assertEqual(self.row(2, "section/5/4")["day"], "2009-03-12")
        self.assertEqual(self.row(9, "section/3/3")["day"], "2009-07-21")
        for n in (14, 15, 19):
            self.assertEqual(self.row(n, "section/1")["day"], "2010-01-12")

    def test_different_appointment_stage_fails_closed(self):
        owner = w.OWNERS[8]
        path = owner+"/section/5/1"
        stage = {"day": "2010-01-01", "qualification": "qualified"}
        event = {"type": "coming into force", "affected_path": path, "affected_refs": [{}],
                 "affecting_act": "uksi/2009/3332", "stages": [stage]}
        self.assertRaisesRegex(ValueError, "Conflicting direct stage", w.crosscheck,
                               owner, [event], {path}, *w.policy(8, "2009-07-02"))
        stage.update(day="2010-07-01", qualification="whole")
        self.assertRaisesRegex(ValueError, "Conflicting direct stage", w.crosscheck,
                               owner, [event], {path}, *w.policy(8, "2009-07-02"))
