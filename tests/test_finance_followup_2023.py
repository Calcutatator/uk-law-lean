import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import commencement_followups as aggregate
from audit import finance_followup_2023 as f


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
                self.assertNotIn(key, seen)
                seen.add(key)
                self.assertEqual(aggregate.match(self.rows[key], old), ["laterEffectNeedsReview"])
        self.assertEqual(seen, self.rows.keys())
        self.assertEqual(len(seen), 28792)
        self.assertEqual(Counter(r["start"][0] for r in self.rows.values()),
                         {"wholeStarted": 18452, "fullyStartedBy": 10340})
        self.assertEqual(Counter(r["prior"][0] for r in self.rows.values()),
                         {"extentUnresolved": 696, "noWholeAuthorityLocated": 28096})

    def test_amendment_vs_source(self):
        self.assertEqual(self.route("section/334/3"), "vatInterest")
        self.assertEqual(self.route("section/320/2/a"), "earlierInstruction")
        self.assertEqual(self.route("section/319/4/a"), "earlierInstruction")
        self.assertEqual(self.route("section/319/5"), "defaultDay")
        self.assertEqual(self.route("section/36/4"), "defaultDay")
        self.assertEqual(self.route("section/36/5"), "earlierInstruction")
        self.assertEqual(self.route("section/264"), "defaultDay")
        self.assertEqual(self.route("section/278"), "defaultDay")
        self.assertEqual(self.route("schedule/21/paragraph/4"), "earlierInstruction")
        self.assertEqual(self.route("schedule/22"), "hgv")
        self.assertRaises(ValueError, f.originals, "ukpga/2023/29/section/1")

    def test_alcohol_and_trade(self):
        self.assertEqual(self.route("section/120/1"), "alcoholChapter")
        self.assertEqual(self.route("section/74"), "secondRemainder")
        self.assertEqual(self.route("section/89/2"), "secondRemainder")
        self.assertEqual(self.route("section/88"), "firstRemainder")
        self.assertEqual(self.route("schedule/13"), "secondRemainder")
        self.assertEqual(self.route("schedule/13/paragraph/20"), "firstRemainder")
        self.assertEqual(self.route("schedule/13/paragraph/21"), "secondRemainder")
        self.assertEqual(f.start(self.route("schedule/19")), ["fullyStartedBy", "2023-08-25"])
        self.assertEqual(f.start(self.route("schedule/20")), ["fullyStartedBy", "2024-05-13"])
        self.assertEqual(self.data["appointments"][f.FIRST]["changes"], 33)

    def test_dated_only_omissions_and_insertions(self):
        paths = self.data["later"]
        self.assertEqual(len(paths), 1170)
        self.assertEqual(len(self.data["original_only"]), 174)
        self.assertFalse(set(self.data["original_only"]) & paths.keys())
        self.assertEqual(Counter(t["matched"] for t in paths.values()),
                         {"matchingText": 1080, "numberedBlock": 71, "individual": 19})
        self.assertEqual(paths[f.TARGET]["instruction"], f.P25 + "52/3")
        self.assertEqual(self.data["wording"]["pdf_page"], 176)
        self.assertEqual(self.data["wording"]["printed_page"], 168)
        self.assertEqual(paths[f.ACT + "/section/241/4"]["stage"], "2024-11-07")
        self.assertEqual(paths[f.ACT + "/section/241/4"]["bound"], "2025-03-20")
        self.assertTrue(paths[f.ACT + "/section/241/4"]["omission_refs"])
        self.assertTrue(all(r["effects"] and r["stage"] <= r["bound"] for r in paths.values()))
        self.assertEqual(self.data["levy"]["rate_day"], "2026-07-01")
        self.assertEqual(self.data["levy"]["rate_assent"], "2026-07-15")

    def test_reject_changed_prior(self):
        row = {"path": f.ACT + "/section/1", "territory": "england", "act": f.ACT,
               "whole_days": [], "remainder_days": [], "start": ["noWholeAuthorityLocated"],
               "extent_reading": "insidePublishedExtent", "ordinary": ["startNeedsReview"],
               "reported_later_effects": True}
        for change in ({"reported_later_effects": False}, {"whole_days": ["2023-07-11"]},
                       {"start": ["wholeStarted", f.ASSENT]}, {"extent_reading": "unresolvedExtent"}):
            self.assertRaises(ValueError, f.transition, row | change, "defaultDay", "basis", False)

    def test_pins(self):
        for path, digest in self.data["inputs"].items():
            self.assertEqual(f.digest(Path(path)), digest)
        for file, digest in self.data["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / file), digest)
