import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import commencement_followups as review


class FollowupTests(TestCase):
    def setUp(self):
        self.row = {"act": "ukpga/2017/32", "path": "ukpga/2017/32/section/20", "prior": ["noWholeAuthorityLocated"],
                    "territory": "wales", "start": ["wholeStarted", "2017-11-16"], "basis": "1978 c.30 s.4(b)"}

    def test_only_new_historical_findings_can_replace_open_rows(self):
        self.assertEqual(review.validate(self.row, review.NAMES), (self.row["path"], "wales"))
        for change in ({"prior": ["wholeStarted", "2010-03-18"]}, {"prior": ["conflictingWholeDates"]},
                       {"start": ["wholeStarted", "2027-01-01"]}, {"start": ["fullyStartedBy", "2017-04-31"]},
                       {"start": ["wholeStarted"]}, {"basis": ""}, {"territory": "uk"},
                       {"path": "ukpga/2017/321/section/20"}, {"start": ["outsidePublishedExtent", "2017-11-16"]}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                review.validate(self.row | change, review.NAMES)

    def test_review_preserves_later_change_flag_and_rejects_conflicts(self):
        old = self.row | {"start": self.row["prior"], "reported_later_effects": True, "whole_days": [],
                          "remainder_days": [], "extent_reading": "insidePublishedExtent"}
        self.assertEqual(review.match(self.row, old), ["laterEffectNeedsReview"])
        for change in ({"reported_later_effects": False}, {"whole_days": ["2017-11-15"]},
                       {"extent_reading": "unresolvedExtent"}, {"start": ["extentUnresolved"]},
                       {"territory": "england"}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                review.match(self.row, old | change)

    def test_combined_ledger_and_receipt(self):
        receipt = json.loads((review.OUTPUT / "coverage.json").read_bytes())
        self.assertIsNone(receipt["in_force_denominator"])
        for name, sha in receipt["outputs"].items():
            self.assertEqual(review.digest(review.OUTPUT / name), sha)
        ledger, _ = review.load_ledgers()
        self.assertEqual(receipt["resolved"], len(ledger))
        groups = Counter()
        with gzip.open(review.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                self.assertTrue(row.pop("reported_later_effects"))
                ordinary = row.pop("ordinary")
                self.assertEqual(ordinary, ["outsidePublishedExtent"] if row["start"][0] == "outsidePublishedExtent"
                                 else ["laterEffectNeedsReview"])
                self.assertEqual(row, ledger.pop((row["path"], row["territory"])))
                groups[row["start"][0]] += 1
        self.assertFalse(ledger)
        self.assertEqual(receipt["before"]["unresolved"] - receipt["totals"]["unresolved"], groups.total())
        for status, metric in review.DESTINATION.items():
            self.assertEqual(groups[status], receipt["totals"][metric] - receipt["before"][metric])
        self.assertEqual(receipt["totals"]["territory_rows"], 4 * receipt["totals"]["addresses"])
