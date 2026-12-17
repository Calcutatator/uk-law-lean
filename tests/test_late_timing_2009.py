import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import late_timing_2009 as a


class LateTiming2009Tests(TestCase):
    def result(self, chapter, path):
        return a.classify(chapter, path, a.rules(chapter))[:3]

    def test_partial_and_split_starts(self):
        self.assertEqual(self.result(21, "section/9/5/a"), ("limited", "open", None))
        self.assertEqual(self.result(21, "schedule/4/paragraph/9/2")[2], "2009-11-12")
        self.assertEqual(self.result(21, "schedule/4/paragraph/9/3")[2], "2010-01-12")
        self.assertEqual(self.result(21, "schedule/4/paragraph/9")[1], "open")
        self.assertEqual(self.result(22, "section/91")[1], "open")
        self.assertEqual(self.result(22, "section/266")[1], "open")

    def test_bounds_and_precedence(self):
        self.assertEqual(self.result(20, "section/144/1")[1:], ("by", "2011-11-01"))
        self.assertEqual(self.result(20, "schedule/7")[1], "open")
        self.assertEqual(self.result(23, "schedule/5/paragraph/4/1")[1:], ("exact", "2009-11-12"))
        self.assertEqual(self.result(23, "schedule/5/paragraph/4")[1:], ("by", "2010-01-12"))
        self.assertEqual(self.result(23, "section/321")[1], "open")

    def test_new_year_and_two_months(self):
        self.assertEqual(self.result(25, "section/97")[2], "2010-01-01")
        self.assertEqual(self.result(25, "section/98")[2], None)
        self.assertEqual(self.result(25, "section/138")[2], "2010-01-12")
        self.assertEqual(self.result(26, "schedule/7/paragraph/121")[2], None)
        self.assertEqual(self.result(26, "schedule/7/paragraph/122")[2], "2010-01-12")
        self.assertEqual(self.result(27, "section/5")[2], "2009-12-16")

    def test_ledger(self):
        result = a.read(a.OUTPUT / "coverage.json")
        with gzip.open(a.OUTPUT / "timing.jsonl.gz") as stream:
            rows = list(map(json.loads, stream))
        self.assertEqual(len(rows), len({r["path"] for r in rows}))
        self.assertEqual(Counter(r["kind"] for r in rows), {"exact": 1738, "by": 814, "open": 14191})
        self.assertEqual(len(result["repeated"]), 7)
        self.assertEqual(sum(r["kind"] != "open" for r in rows if len(r["source_ids"]) > 1), 0)
        self.assertEqual(a.proof(result), (a.OUTPUT / "Checked.lean").read_text())
        for p, sha in result["inputs"].items():
            self.assertEqual(a.digest(Path(p)), sha)
        for p, sha in result["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / p), sha)
