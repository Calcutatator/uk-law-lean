import gzip
import json
from collections import Counter
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import annual_provisions as annual
from audit import annual_scope_2012 as policy
from audit import primary_series
from audit import welfare_appointments_2012 as welfare
from audit.bulk_inputs import digest
from audit.primary_span import check_artifacts


class AnnualProvisionsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.root = policy.ROOT / "provision-assessment"
        cls.receipt = annual.read(cls.root / "coverage.json")
        cls.acts = {row["act"]: row for row in cls.receipt["acts"]}
        cls.starts, cls.ends, cls.wanted = Counter(), Counter(), {}
        paths = {
            "ukpga/2012/9/section/26", "ukpga/2012/9/section/40", "ukpga/2012/7/section/288/4",
            "asp/2012/4/section/1", "ukpga/2012/6/section/2/5", "ukpga/2012/7/section/288/3",
            "ukpga/2012/5/section/45", "ukpga/2012/5/section/46/4", "ukpga/2012/5/section/124",
            "ukpga/2012/10/section/105", "ukpga/2012/12/section/1/1", "ukpga/2012/17/section/13",
            "ukpga/2012/20/section/1", "ukpga/2012/20/section/5", "ukpga/2012/21/section/18",
            "ukpga/2012/23/section/1", "ukpga/2012/23/section/17", "nia/2012/2/section/1/1",
            "nia/2012/4/section/1/1", "anaw/2012/2/schedule/2/paragraph/9/4",
        }
        with gzip.open(cls.root / "lifecycle.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                cls.starts[row["start"][0]] += 1
                cls.ends[row["ordinary"][0]] += 1
                if row["path"] in paths:
                    cls.wanted[row["path"], row["territory"]] = row

    def start(self, path, area="england"):
        return self.wanted[path, area]["start"]

    def test_all_annual_inputs_and_territories(self):
        r = self.receipt
        self.assertEqual(len(self.acts), 44)
        self.assertEqual(r["counts"]["distinct_provisions"], 36927)
        self.assertEqual(r["counts"]["publisher_start_records"] + r["counts"]["later_effects"], 8134)
        self.assertEqual(r["counts"]["publisher_start_records"], 5599)
        self.assertEqual(sum(self.starts.values()), 147708)
        self.assertEqual(dict(self.starts), r["lifecycle_counts"])
        self.assertEqual(dict(self.ends), r["ordinary_counts"])
        self.assertIsNone(r["in_force_denominator"])
        self.assertEqual(r["instruments_received"], 121)
        self.assertEqual(r["instrument_searches_complete"], 123)
        self.assertEqual({k for k, v in self.acts.items() if "welsh" in v}, {"anaw/2012/1", "anaw/2012/2"})
        self.assertEqual(check_artifacts(self.root, r), len(r["proofs"]))
        for base, key in ((self.root, "capture_hashes"), (policy.ROOT, "prior_hashes"),
                          (Path("."), "model_and_parser_hashes")):
            for name, sha in r[key].items():
                self.assertEqual(digest(base / name), sha, name)

    def test_displaced_provision_and_replacement(self):
        self.assertEqual(self.start("ukpga/2012/5/section/45"), ["wholeStarted", "2012-10-08"])
        self.assertEqual(self.start("ukpga/2012/5/section/46/4"), ["wholeStarted", "2012-10-22"])
        self.assertNotIn("2012-06-06", self.start("ukpga/2012/5/section/124"))
        order, = [o for o in self.acts[welfare.ACT]["orders"] if o["item"] == welfare.ORIGINAL]
        self.assertEqual(welfare.days(order["later_order_effects"]), ("2012-05-31", "2012-10-04"))
        wrong = deepcopy(order["later_order_effects"])
        wrong[0]["stages"][0]["day"] = "2012-10-15"
        with self.assertRaises(ValueError):
            welfare.days(wrong)
        self.assertFalse(any("article/2/6" in a["clause"] for a in order["reviewed_authorities_after_changes"]))

    def test_separate_appointing_authorities(self):
        path = "ukpga/2012/20/section/1"
        for area in ("england", "wales"):
            self.assertEqual(self.start(path, area), ["wholeStarted", "2013-10-21"])
        self.assertEqual(self.start(path, "scotland"), ["wholeStarted", "2014-03-03"])
        self.assertEqual(self.start(path, "northernIreland"), ["outsidePublishedExtent"])
        self.assertEqual(self.start("ukpga/2012/20/section/5"), ["wholeStarted", "2012-12-19"])

    def test_reserved_functions_are_not_a_national_appointment(self):
        path = "ukpga/2012/9/section/26"
        self.assertEqual(self.start(path, "england"), ["wholeStarted", "2013-09-01"])
        self.assertEqual(self.start(path, "wales"), ["noWholeAuthorityLocated"])
        self.assertEqual(self.start("ukpga/2012/9/section/40", "wales"), ["noWholeAuthorityLocated"])
        self.assertEqual(self.start("ukpga/2012/7/section/288/4"), ["fullyStartedBy", "2014-04-01"])

    def test_purpose_limited_dates_and_bounds(self):
        self.assertEqual(self.start("asp/2012/4/section/1", "scotland"), ["fullyStartedBy", "2018-05-01"])
        self.assertEqual(self.start("ukpga/2012/6/section/2/5"), ["wholeStarted", "2013-04-06"])
        self.assertEqual(self.start("ukpga/2012/7/section/288/3"), ["fullyStartedBy", "2013-04-01"])
        self.assertEqual(self.start("ukpga/2012/10/section/105"), ["wholeStarted", "2012-12-03"])
        self.assertEqual(self.start("ukpga/2012/17/section/13"), ["noWholeAuthorityLocated"])
        self.assertEqual(self.start("ukpga/2012/21/section/18"), ["fullyStartedBy", "2013-04-01"])
        self.assertEqual(self.start("ukpga/2012/23/section/1"), ["fullyStartedBy", "2013-04-06"])
        self.assertEqual(self.start("ukpga/2012/23/section/17"), ["wholeStarted", "2012-12-19"])
        self.assertEqual(self.start("anaw/2012/2/schedule/2/paragraph/9/4", "wales"), ["wholeStarted", "2018-05-08"])

    def test_repeals_do_not_erase_original_commencement(self):
        for act, start in (("nia/2012/2", "2012-03-20"), ("nia/2012/4", "2012-07-20"),
                           ("ukpga/2012/12", "2012-05-01")):
            area = "northernIreland" if act.startswith("nia") else "england"
            row = self.wanted[act + "/section/1/1", area]
            self.assertEqual(row["start"], ["wholeStarted", start])
            self.assertEqual(row["ordinary"], ["endedUnderReviewedRule"])


class SeriesTests(TestCase):
    def test_one_reclassification_per_conflict(self):
        row = {"classifications": {"conflictingWholeDates": 1, "wholeStarted": 3}, "addresses": 1,
                   "territory_rows": 4, "unresolved": 1, "whole_started": 3}
        corrected = primary_series.adjusted(row, 1)
        self.assertEqual(corrected["unresolved"], 0)
        self.assertEqual(row["unresolved"], 1)
        with self.assertRaises(ValueError):
            primary_series.adjusted(corrected, 1)

    def test_published_series_covers_each_registration_once(self):
        path = primary_series.OUTPUT
        series = annual.read(path / "coverage.json")
        self.assertEqual([r["year"] for r in series["annual"]], list(range(2012, 2026)))
        self.assertIsNone(series["in_force_denominator"])
        self.assertEqual(series["prior_conflicts_resolved"], 30)
        self.assertEqual(series["classifications"]["conflictingWholeDates"], 4)
        self.assertEqual(series["totals"], {
            "registrations": 926, "addresses": 556985, "territory_rows": 2227940,
            "whole_started": 347771, "started_by": 88994, "future": 5388,
            "outside_extent": 722990, "unresolved": 1062797, "proof_files": 3995,
        })
        for key, n in series["totals"].items():
            self.assertEqual(sum(r[key] for r in series["annual"]), n)
        for row in series["annual"]:
            self.assertEqual(digest(path.parent / row["receipt"]), row["receipt_sha256"])
        for name, sha in series["sources"].items():
            self.assertEqual(digest(Path(name)), sha)
        for name, key in (("REPORT.md", "report_sha256"), ("Checked.lean", "proof_sha256")):
            self.assertEqual(digest(path / name), series[key])
