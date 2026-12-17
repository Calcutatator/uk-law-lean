import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import original_timing_2009 as a


class AnnualTimingTests(TestCase):
    def setUp(self):
        self.act = "ukpga/2009/22"
        self.path = self.act + "/section/1"
        self.initial = {"act": self.act, "path": self.path, "kind": "open", "day": None,
                        "source_ids": ["one"], "basis": "appointment", "study": "late-timing"}
        self.patch = self.initial | {"study": "education-appointments", "kind": "exact",
                                    "day": "2011-04-06", "basis": "2011/200"}

    def test_each_followup_must_match_one_open_base_row(self):
        rows = {}
        with self.assertRaises(ValueError):
            a.insert(rows, self.patch, self.act)
        a.insert(rows, self.initial)
        with self.assertRaises(ValueError):
            a.insert(rows, self.initial)
        for change in ({"source_ids": ["two"]}, {"act": "ukpga/2009/23"}, {"kind": "open"}):
            with self.assertRaises(ValueError):
                a.insert(rows, self.patch | change, self.act)
        a.insert(rows, self.patch, self.act)
        self.assertEqual(rows[self.path]["prior_basis"], self.initial["basis"])
        with self.assertRaises(ValueError):
            a.insert(rows, self.patch, self.act)

    def test_never_started_is_an_express_finding(self):
        row = self.initial | {"act": a.CTA, "path": a.CTA + "/schedule/2/paragraph/71/2", "route": "neverStarted"}
        self.assertEqual(a.as_record(row, "tax-timing")["kind"], "never")
        for change in ({"path": a.CTA + "/schedule/2/paragraph/710"}, {"route": "reserved"},
                       {"kind": "by", "day": "2011-02-02"}):
            with self.assertRaises(ValueError):
                a.as_record(row | change, "tax-timing")

    def test_wrong_date_or_contradictory_record(self):
        for change in ({"day": "2026-12-12"}, {"day": None}, {"source_ids": []},
                       {"start": ["fullyStartedBy", "2011-04-06"]}, {"start": ["wholeStarted", "2011-04-05"]}):
            with self.assertRaises(ValueError):
                a.as_record(self.patch | change, "education-appointments")

    def test_measure_hierarchy(self):
        self.assertEqual(a.measure_subject(a.MEASURE + "/section/11"), ".sectionEleven")
        self.assertEqual(a.measure_subject(a.MEASURE + "/section/11/4/a"), ".first (.subsection11 4)")
        self.assertEqual(a.measure_subject(a.MEASURE + "/schedule/2/paragraph/13/1"), ".first (.secondSchedule 13)")
        self.assertEqual(a.measure_subject(a.PENSIONS + "/section/2/4"), ".pensions")

    def test_complete_reconciliation(self):
        data = a.read(a.OUTPUT / "coverage.json")
        with gzip.open(a.OUTPUT / "timing.jsonl.gz") as stream:
            rows = list(map(json.loads, stream))
        self.assertEqual(len({r["act"] for r in rows}), 56)
        self.assertEqual(len(rows), 52076)
        self.assertEqual(len({r["path"] for r in rows}), 52076)
        self.assertEqual(sum(len(r["source_ids"]) for r in rows), 52250)
        self.assertEqual(Counter(r["kind"] for r in rows), data["counts"])
        self.assertEqual(data["counts"]["never"], 14)
        self.assertIsNone(data["in_force_denominator"])
        self.assertEqual(sum(bool(r.get("as_made_only")) for r in rows), 200)
        for study, act in a.ADDITIONAL.items():
            batch = [r for r in rows if r["study"] == study]
            self.assertTrue(batch and all(r["act"] == act and r["prior_basis"] for r in batch))
            self.assertEqual(Counter(r["kind"] for r in batch), data["studies"][study]["counts"])
        self.assertEqual(a.proof(data), (a.OUTPUT / "Checked.lean").read_text())
        for p, sha in data["inputs"].items():
            self.assertEqual(a.digest(Path(p)), sha)
        for p, sha in data["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / p), sha)
