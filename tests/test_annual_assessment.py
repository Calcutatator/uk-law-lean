import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import annual_assessment as audit
from audit import annual_scope_2013 as policy
from audit.bulk_inputs import digest
from audit.primary_lifecycle import Ending


class AnnualAssessmentTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.coverage = audit.read(audit.TARGET / "coverage.json")
        cls.acts = {row["act"]: row for row in cls.coverage["acts"]}
        paths = {
            "anaw/2013/2/section/2", "anaw/2013/2/section/2/5", "anaw/2013/2/section/2/6",
            "anaw/2013/4/schedule/3", "anaw/2013/5/section/15/3/c", "anaw/2013/5/section/14/3/b",
            "anaw/2013/5/section/15/4/e", "anaw/2013/5/section/7", "ukpga/2013/3/section/1",
            "ukpga/2013/22/schedule/8/paragraph/13", "ukpga/2013/22/section/22", "ukpga/2013/22/section/56",
            "ukpga/2013/24/section/15/10", "ukpga/2013/26/section/1", "ukpga/2013/26/section/6",
            "ukpga/2013/27/section/7/5", "ukpga/2013/33/schedule/9/paragraph/4", "nia/2013/7/section/13/1",
            "nia/2013/8/section/2/1",
        }
        cls.rows = {}
        cls.counts = Counter()
        with gzip.open(audit.TARGET / "lifecycle.jsonl.gz") as stream:
            for line in stream:
                row = json.loads(line)
                cls.counts[row["ordinary"][0]] += 1
                if row["path"] in paths:
                    cls.rows[row["path"], row["territory"]] = row

    def start(self, path, territory="england"):
        return self.rows[path, territory]["start"]

    def test_artifacts_match_receipts(self):
        for name, sha in self.coverage["model_and_parser_hashes"].items():
            self.assertEqual(digest(Path(name)), sha, name)
        for group, base in (("capture_hashes", audit.TARGET), ("prior_hashes", policy.ROOT), ("ledger_hashes", audit.TARGET)):
            for name, sha in self.coverage[group].items():
                self.assertEqual(digest(base / name), sha, name)
        for proof in self.coverage["proofs"]:
            self.assertEqual(digest(audit.TARGET / "proofs" / proof["file"]), proof["sha256"])
        self.assertEqual(len(self.acts), 73)
        self.assertEqual(self.counts, self.coverage["ordinary_counts"])
        self.assertEqual(self.counts.total(), 4 * 44901)
        self.assertIsNone(self.coverage["in_force_denominator"])

    def test_all_orders_and_original_changes_present(self):
        records = audit.read(audit.TARGET / "sources.json")
        searches = audit.read(audit.TARGET / "order-changes.json")
        candidates = audit.read(policy.ROOT / "primary-timing/coverage.json")["effect_inventory"]["candidate_instruments"]
        self.assertEqual(records["orders"].keys(), set(candidates))
        self.assertEqual(searches["orders"].keys(), set(candidates))
        self.assertEqual(len(candidates), 136)
        self.assertEqual(self.coverage["counts"]["later_effects"] + self.coverage["counts"]["publisher_start_records"], 7855)
        self.assertEqual(self.coverage["counts"]["dated_edition_available"], 66)
        self.assertEqual(len([a for a in self.acts.values() if "welsh" in a]), 7)

    def test_distinct_territorial_orders(self):
        self.assertEqual(self.start("ukpga/2013/3/section/1"), ["wholeStarted", "2013-10-15"])
        self.assertEqual(self.start("ukpga/2013/3/section/1", "wales"), ["wholeStarted", "2013-11-05"])
        self.assertEqual(self.start("ukpga/2013/26/section/1"), ["wholeStarted", "2014-01-01"])
        self.assertEqual(self.start("ukpga/2013/26/section/6", "scotland"), ["wholeStarted", "2014-01-01"])
        self.assertEqual(self.start("ukpga/2013/22/section/56"), ["wholeStarted", "2015-03-02"])
        self.assertEqual(self.start("ukpga/2013/22/section/56", "scotland"), ["wholeStarted", "2018-03-01"])

    def test_nested_exception_cannot_commence_parent_early(self):
        for path in ("section/2", "section/2/5"):
            self.assertEqual(self.start("anaw/2013/2/" + path, "wales"), ["fullyStartedBy", "2014-11-28"])
        self.assertEqual(self.start("anaw/2013/2/section/2/6", "wales"), ["wholeStarted", "2013-11-28"])

    def test_regulation_powers_and_unappointed_exceptions(self):
        self.assertEqual(self.start("anaw/2013/5/section/15/3/c", "wales"), ["wholeStarted", "2015-09-12"])
        self.assertEqual(self.start("anaw/2013/5/section/7", "wales"), ["fullyStartedBy", "2015-12-01"])
        for path in ("14/3/b", "15/4/e"):
            self.assertEqual(self.start("anaw/2013/5/section/" + path, "wales"), ["noWholeAuthorityLocated"])

    def test_express_removal_and_unresolved_overlap_are_different(self):
        self.assertEqual(self.start("ukpga/2013/22/section/22"), ["wholeStarted", "2013-11-01"])
        self.assertEqual(self.start("ukpga/2013/22/schedule/8/paragraph/13"), ["conflictingWholeDates"])
        review = self.acts["ukpga/2013/22"]["review"]["repeated_appointments"]
        self.assertEqual(review["overlap"], [13])
        self.assertEqual((review["later_range_length"], review["later_published_entries"]), (181, 180))

    def test_clear_statutory_bound_and_two_open_ni_problems(self):
        self.assertEqual(self.start("ukpga/2013/24/section/15/10"), ["fullyStartedBy", "2013-06-25"])
        for path in ("nia/2013/7/section/13/1", "nia/2013/8/section/2/1"):
            self.assertEqual(self.rows[path, "northernIreland"]["ordinary"], ["startNeedsReview"])

    def test_expiry_object_and_affected_path_must_match(self):
        self.assertEqual(self.acts["ukpga/2013/10"]["endings"][0]["kind"], "licenceExpiryOnly")
        self.assertFalse(self.acts["ukpga/2013/10"]["ending_effects"])
        owner = "ukpga/2013/27"
        path = owner + "/section/7/5"
        self.assertEqual(self.rows[path, "england"]["ordinary"], ["endedUnderReviewedRule"])
        record = {"affected_label": "s. 7(5)", "affecting_label": "s. 7(4)", "type": "repealed",
                  "affecting_act": owner, "stages": [{"day": "2016-05-01", "qualification": "whole"}]}
        with self.assertRaises(ValueError):
            audit.record_endings(owner, {path: Ending("endsDay", "2016-04-30")},
                                 [{"record": record, "targets": (owner + "/section/7",)}])


class ProofBatchTests(TestCase):
    def test_large_appointments_split_only_for_unconditional_scope(self):
        paths = [f"schedule/8/paragraph/{n}" for n in range(1, 182)]
        original = {"included": paths, "excluded": []}
        excluded = dict(original, excluded=["schedule/8/paragraph/10"])
        limited = dict(original, textually_limited_provisions=["schedule/8/paragraph/20"])
        orders = [{"appointments": [original, excluded, limited]}]
        groups = audit.kernel_batches(orders)[0]["appointments"]
        self.assertEqual([p for g in groups[:-2] for p in g["included"]], paths)
        self.assertEqual(groups[-2:], [excluded, limited])
        self.assertEqual(len(orders[0]["appointments"]), 3)
