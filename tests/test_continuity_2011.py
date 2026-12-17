import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import continuity_2011 as review
from audit.bulk_inputs import digest


class ContinuityTests(TestCase):
    def test_partial_or_ambiguous_evidence_is_never_promoted(self):
        for reading in ("absent", "ambiguous", "different", "matching"):
            self.assertEqual(review.classify(False, [], reading), "displayNeedsReview")
            self.assertEqual(review.classify(True, ["change"], reading), "changeNeedsReview")
        self.assertEqual(review.classify(True, [], "matching"), "matchingPassages")
        self.assertEqual(review.classify(True, [], "different"), "changedPassage")
        self.assertEqual(review.compare(("a", ("text",)), ("b", ("text",))), "ambiguous")
        self.assertEqual(review.compare(("a", ()), ("a", ())), "absent")
        self.assertEqual(review.compare(("a", ("a", "b")), ("a", ("a b",))), "different")

    def test_both_ancestor_and_descendant_effects_require_review(self):
        changes = [("a", ["x/s/13"]), ("b", ["x/s/13/4/d"]), ("c", ["x/s/13/41"]), ("d", [])]
        self.assertEqual(review.overlaps("x/s/13/4", changes), ["a", "b", "d"])

    def test_check_published_findings_and_original_inputs(self):
        source = review.annual.OUTPUT / "coverage.json"
        summary = review.span.read(source)
        report = review.span.read(review.OUTPUT / "coverage.json")
        self.assertEqual(report["annual_sha256"], digest(source))
        self.assertEqual(digest(review.OUTPUT / "Checked.lean"), report["proof_sha256"])
        path = review.OUTPUT / "pairs.jsonl.gz"
        self.assertEqual(digest(path), report["pairs_sha256"])
        with gzip.open(path) as file:
            rows = list(map(json.loads, file))
        self.assertEqual(Counter(r["finding"] for r in rows), report["counts"])
        keys = {(r["path"], r["territory"]) for r in rows}
        self.assertEqual(len(keys), len(rows))
        self.assertEqual(len(keys), summary["ordinary_counts"][review.SELECT])
        for r in rows:
            if r["finding"] == "matchingPassages":
                self.assertEqual(r["dated_wording"], ["displayedWording"])
                self.assertFalse(r["changes_without_territorial_filter"])
                self.assertTrue(r["original_blocks_sha256"])
                self.assertEqual(r["original_blocks_sha256"], r["dated_blocks_sha256"])
        self.assertEqual(Counter(r["finding"] for r in rows if r["dated_wording"] != ["displayedWording"]),
                         {"displayNeedsReview": 64, "changeNeedsReview": 38})
        removal = "key-4b2985482d92645b77f7735ad9e9c7f9"
        affected = [r for r in rows if removal in r["changes_without_territorial_filter"]]
        self.assertEqual(len(affected), 38)
        self.assertTrue(all(r["territory"] == "england" and r["act"] == "mwa/2011/7" for r in affected))
