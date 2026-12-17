import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import commencement_followups as aggregate
from audit import finance_followup_2016 as f


class FinanceTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = f.read(f.OUTPUT / "coverage.json")
        with gzip.open(f.OUTPUT / "resolutions.jsonl.gz") as stream:
            cls.rows = {aggregate.validate(r, [f.ACT]): r for r in map(json.loads, stream)}

    def route(self, path):
        return f.originals(f.ACT + "/" + path)[1]

    def test_exact_annual_population(self):
        seen = set()
        with gzip.open(f.LEDGER) as stream:
            for line in stream:
                if f.ACT.encode() not in line:
                    continue
                old = json.loads(line)
                if old["act"] != f.ACT:
                    continue
                key = old["path"], old["territory"]
                if old["start"][0] in {"outsidePublishedExtent", "wholeStarted"} or old["path"] in self.data["held"]:
                    self.assertNotIn(key, self.rows)
                    continue
                self.assertNotIn(key, seen)
                seen.add(key)
                self.assertEqual(aggregate.match(self.rows[key], old), ["laterEffectNeedsReview"])
        self.assertEqual(seen, self.rows.keys())
        self.assertEqual(len(seen), 19724)
        self.assertEqual(Counter(r["start"][0] for r in self.rows.values()),
                         {"wholeStarted": 18412, "fullyStartedBy": 1312})
        self.assertEqual(Counter(r["prior"][0] for r in self.rows.values()),
                         {"extentUnresolved": 284, "noWholeAuthorityLocated": 19440})

    def test_splits(self):
        for label, route in [
            ("section/6/24", "defaultDay"), ("section/6/23", "scottishRates"),
            ("section/20/3", "pensions"), ("section/20/6/b", "defaultDay"),
            ("section/126/1", "defaultDay"), ("section/154/1", "earlierAmendment"),
            ("section/162", "facilitation"), ("section/162/1", "facilitationAll"),
            ("section/179/1", "tobaccoMixed"), ("section/179/2", "tobacco"), ("section/179/5", "defaultDay"),
            ("schedule/17", "oil"), ("schedule/5/paragraph/6", "nextDay"),
            ("schedule/22/paragraph/8", "stagedPenalty"), ("schedule/22/paragraph/9", "assetPenalty"),
        ]:
            self.assertEqual(self.route(label), route)
        self.assertEqual(f.start("tobaccoMixed"), ["fullyStartedBy", "2017-04-01"])
        self.assertEqual(f.start("tobacco"), ["fullyStartedBy", "2016-12-06"])

    def test_held(self):
        for label in ["section/144", "section/144/2/b", "schedule/23", "schedule/23/paragraph/9/2"]:
            self.assertEqual(self.route(label), "hold")
            self.assertIn(f.ACT + "/" + label, self.data["held"])
        self.assertEqual(len(self.data["held"]), 18)
        self.assertRaises(ValueError, f.start, "hold")
        self.assertRaises(ValueError, f.originals, "ukpga/2016/11/section/13")
        self.assertRaises(ValueError, f.originals, f.ACT + "/schedule/26")

    def test_later_and_extent(self):
        paths = self.data["later"]
        self.assertEqual(len(paths), 110)
        self.assertEqual(len(self.data["original_only"]), 71)
        self.assertFalse(set(self.data["original_only"]) & paths.keys())
        self.assertEqual(Counter(t["matched"] for t in paths.values()),
                         {"matchingText": 84, "numberedBlock": 6, "renumbered": 12, "qualifiedOnly": 8})
        self.assertIsNone(paths[f.ACT + "/schedule/22/paragraph/2/4B/a"]["bound"])
        self.assertEqual(paths[f.ACT + "/schedule/18/paragraph/4/1/a"]["bound"], "2018-01-01")
        for sec, extent in f.LIMITS.items():
            found = {t for p, t in self.rows if p == f.ACT + "/section/" + sec}
            self.assertEqual(found, set(extent))
        self.assertEqual(self.rows[(f.ACT + "/section/188/1", "wales")]["start"], ["wholeStarted", "2016-11-28"])
        self.assertEqual(len(self.data["appointments"]), 11)
        self.assertEqual(self.data["levy"]["rate"], [1, 200])
        self.assertEqual(self.data["levy"]["first_tax_year"], 2017)

    def test_reject_changed_prior(self):
        row = {"path": f.ACT + "/section/1", "territory": "england", "act": f.ACT,
               "whole_days": [], "remainder_days": [], "start": ["noWholeAuthorityLocated"],
               "extent_reading": "insidePublishedExtent", "ordinary": ["startNeedsReview"],
               "reported_later_effects": True}
        for change in ({"reported_later_effects": False}, {"whole_days": ["2016-09-15"]},
                       {"start": ["wholeStarted", f.ASSENT]}, {"extent_reading": "unresolvedExtent"}):
            self.assertRaises(ValueError, f.transition, row | change, "defaultDay", "basis", False)

    def test_pins(self):
        for path, digest in self.data["inputs"].items():
            self.assertEqual(f.digest(Path(path)), digest)
        for file, digest in self.data["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / file), digest)
