import json
from dataclasses import replace
from unittest import TestCase

from audit import annual_extent as extent
from audit import annual_provisions as annual
from audit.bulk_inputs import digest
from audit.provision_versions import Scope, Variant


class HistoricalExtentTests(TestCase):
    def setUp(self):
        self.day = "2013-04-08"
        self.area = ("england", "wales")
        self.visible = Variant(Scope(extent=self.area), extent.ALL, False, False)

    def test_exact_displayed_text_only(self):
        observation = (self.day, self.visible, True)
        self.assertEqual(extent.recover(False, [observation, observation]), self.area)
        self.assertIsNone(extent.recover(True, [observation]))
        self.assertIsNone(extent.recover(False, [(self.day, self.visible, False)]))
        for scope in (Scope(), Scope(extent=()), Scope(self.area, marker="prospective"),
                      Scope(self.area, start="2013-04-09"), Scope(self.area, next_version=self.day),
                      Scope(self.area, issues=("conflicting_extents",))):
            self.assertIsNone(extent.observed(self.day, replace(self.visible, scope=scope), True))

    def test_conflicting_snapshots_and_placeholders(self):
        alt = replace(self.visible, scope=Scope(("scotland",)))
        self.assertIsNone(extent.recover(False, [(self.day, self.visible, True), (self.day, alt, True)]))
        self.assertIsNone(extent.observed(self.day, replace(self.visible, dotted_text=True), True))
        self.assertIsNone(extent.observed(self.day, replace(self.visible, retained_repeal=True), True))

    def test_prior_publication_is_preserved(self):
        owner = "ukpga/2012/7"
        address = owner + "/section/1"
        original = {address: [{"extent": None}]}
        review = {"absent_addresses": 1, "recovered": {address: list(self.area)}}
        (amended, _) = annual.apply_extent(owner, (original, {}), review)
        self.assertEqual(amended[address][0]["extent"], self.area)
        self.assertIsNone(original[address][0]["extent"])
        with self.assertRaises(ValueError):
            annual.apply_extent(owner, (original, original), review)

    def test_published_receipt(self):
        r = json.loads((extent.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(r["counts"], {"displayedEarlier": 1552, "expressClause": 134, "unresolved": 1002})
        self.assertEqual(sum(r["counts"].values()), 2688)
        self.assertEqual(r["proof_rows"], 2554)
        self.assertEqual(sum(len(a["recovered"]) for a in r["acts"].values()), 1686)
        self.assertEqual(r["proof_sha256"], digest(extent.OUTPUT / "Checked.lean"))
        self.assertEqual(r["acts"]["ukpga/2012/12"]["recovered"]["ukpga/2012/12/section/1/1"], list(self.area))
        self.assertNotIn("ukla/2012/1", r["acts"])
