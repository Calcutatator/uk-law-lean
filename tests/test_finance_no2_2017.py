import gzip
import json
import unittest
from collections import Counter

from audit import finance_no2_2017 as f


class FinanceNo2Tests(unittest.TestCase):
    def start(self, path, new=False):
        return f.route(path, not new)[1]

    def test_postponement_revocation_and_narrower_appointment(self):
        for path in ("section/61", "section/61/1", "schedule/14", "schedule/14/paragraph/46/5"):
            self.assertEqual(self.start(path), ())
        self.assertEqual(self.start("schedule/14/paragraph/10Bn1", True), ())
        for s, subs in ((60, [1, 2, 3]), (61, [2, 3, 4, 5])):
            for p in subs:
                self.assertEqual(self.start(f"section/{s}/{p}"), (f.WHOLE, f.DIGITAL))
        self.assertEqual(self.start("section/60"), (f.BY, f.DIGITAL))
        self.assertEqual(self.start("section/61/6"), (f.WHOLE, f.ASSENT))

    def test_earlier_power_and_later_trigger(self):
        self.assertEqual(self.start("section/62/3/b"), (f.WHOLE, f.ASSENT))
        for path in ("section/62", "section/62/3", "section/62/3/a", "section/62/4"):
            self.assertEqual(self.start(path), (f.BY, f.REST))
        self.assertEqual(self.start("section/56/2"), (f.BY, f.REVIEWS))
        self.assertEqual(self.start("section/56/3"), (f.BY, f.REVIEWS))
        self.assertEqual(self.start("section/56"), (f.BY, f.REST))
        self.assertEqual(self.start("schedule/13/paragraph/1"), (f.BY, f.REST))
        self.assertEqual(self.start("section/48/4A", True), (f.BY, f.EXIT))
        self.assertEqual(self.start("section/48/4"), (f.BY, f.REST))

    def test_avoid_backdating_and_identify_prospective_children(self):
        for path in ("section/44", "section/44/1", "section/44/3", "schedule/1", "schedule/1/paragraph/10/4"):
            self.assertEqual(self.start(path), (f.BY, f.ASSENT))
        self.assertEqual(self.start("section/44/4"), (f.WHOLE, f.ASSENT))
        self.assertEqual(self.start("section/65"), (f.WHOLE, f.ASSENT))
        for path in (
            "schedule/2",
            "schedule/2/paragraph/59",
            "schedule/12/paragraph/2/7/b",
            "schedule/16",
            "schedule/16/paragraph/42/5",
            "schedule/16/paragraph/43",
        ):
            self.assertEqual(self.start(path), ())
        self.assertEqual(self.start("schedule/16/paragraph/42/1A", True), ())

    def test_distinct_changes_and_address_variants(self):
        for path in ("schedule/11/paragraph/35A/3", "schedule/12/paragraph/21"):
            self.assertEqual(self.start(path, True), (f.BY, f.LOANS))
        for path in ("section/19/8/za", "schedule/11/paragraph/35n1", "schedule/12/paragraph/1/3A/b"):
            self.assertEqual(self.start(path, True), (f.BY, f.FA20))
        self.assertEqual(self.start("schedule/16/paragraph/21"), (f.WHOLE, f.ASSENT))
        self.assertEqual(self.start("schedule/16/paragraph/21/2A", True), (f.BY, f.REFORM))
        self.assertEqual(self.start("schedule/17/paragraph/36"), (f.BY, f.INDIRECT))
        self.assertEqual(self.start("schedule/17/paragraph/36/4A", True), (f.BY, f.REFORM))
        self.assertEqual(self.start("schedule/17/paragraph/36/6/b/i", True), (f.BY, f.FA26))
        with self.assertRaises(ValueError):
            self.start("schedule/11/paragraph/35Y", True)

    def test_only_unresolved_cells_and_one_row_per_cell(self):
        old = f.prior_profiles()
        seen = set()
        by_prior, by_result = Counter(), Counter()
        with gzip.open(f.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                key = f.tp.latest.validate(row, (f.ACT,))
                self.assertNotIn(key, seen)
                seen.add(key)
                status, day, ordinary, _, source = old[key]
                self.assertEqual(
                    (row["prior"], day, ordinary, source), ([status], "", "startNeedsReview", "annual")
                )
                by_prior[status] += 1
                by_result[row["start"][0]] += 1
        self.assertEqual(by_prior, {"extentUnresolved": 600, "noWholeAuthorityLocated": 9528})
        self.assertEqual(by_result, {f.WHOLE: 5340, f.BY: 4788})
        self.assertEqual(len(seen), 10128)
        held = [k for k in old.keys() - seen if old[k][0] in f.tp.OPEN]
        self.assertEqual(len(held), 1120)
        self.assertEqual(sum(old[k][0] == "extentUnresolved" for k in held), 736)
        self.assertEqual(sum(v[4] == "first" for v in old.values()), 9332)

    def test_receipt_and_pinned_appointment_history(self):
        receipt = json.loads((f.OUTPUT / "coverage.json").read_bytes())
        self.assertIsNone(receipt["in_force_denominator"])
        self.assertEqual(receipt["resolved"] + receipt["remaining_open"], 11248)
        self.assertEqual(receipt["held"], {f.RESERVED: 968, f.PROSPECTIVE: 152})
        self.assertEqual(
            receipt["controls"]["commencements"],
            {"uksi/2018/298": 12, "uksi/2021/1079": 51, "uksi/2026/356": 2},
        )
        self.assertEqual(len(receipt["wording"]["intermediate_only_addresses"]), 12)
        for filename, sha in receipt["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / filename), sha)
