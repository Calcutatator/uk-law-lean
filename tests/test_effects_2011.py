from pathlib import Path
from unittest import TestCase

from audit import annual_timing_2011 as timing
from audit import effects_2011 as effects
from audit.bulk_inputs import digest


class EffectsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = timing.read(effects.OUTPUT / "coverage.json")
        cls.inv = cls.record["inventory"]

    def test_primary_coverage_and_provenance(self):
        r = self.record
        self.assertIsNone(r["in_force_denominator"])
        self.assertEqual(self.inv["by_act"].keys(), timing.read(timing.ROOT / "primary-timing/coverage.json")["acts"].keys())
        self.assertEqual(len(self.inv["by_act"]), 80)
        self.assertEqual(self.inv["total"], 11304)
        self.assertEqual(sum(self.inv["by_act"].values()), self.inv["total"])
        self.assertEqual(sum(self.inv["types"].values()), self.inv["total"])
        self.assertEqual(r["proof_sha256"], digest(effects.OUTPUT / "Checked.lean"))
        for name, sha in r["hashes"].items():
            self.assertEqual(digest(Path(name)), sha, name)

    def test_authorities_have_distinct_roles(self):
        starts = self.record["starts_by_authority"]
        self.assertEqual(sum(starts.values()), self.inv["types"]["coming into force"])
        self.assertEqual(sum(starts.values()), 7391)
        self.assertEqual(sum(starts.get(k, 0) for k in self.inv["by_act"]), 683)
        self.assertEqual(len(set(self.inv["candidate_instruments"])), 168)
        self.assertEqual(sum(starts[k] for k in self.inv["candidate_instruments"]), 6433)
        self.assertEqual(sum(starts[k] for k in self.record["church_orders"]), 274)
        self.assertEqual(len(self.record["supplement"]), 23)
        self.assertEqual({k.split("/")[0] for k in self.record["supplement"]}, {"wsi", "ukci"})

    def test_missing_scottish_identifier_is_preserved(self):
        self.assertEqual(self.record["starts_by_authority"][effects.FOREIGN], 1)
        self.assertNotIn(effects.FOREIGN, self.inv["by_act"])
        reviewed = self.record["property_factors"]
        self.assertEqual(reviewed["record"]["affected_path"], "asp/2011/8/section/12")
        self.assertEqual(reviewed["record"]["affecting_path"], "asp/2011/88/section/33/2")
        self.assertEqual(reviewed["record"]["stages"][0]["day"], "2012-10-01")
        self.assertEqual(reviewed["annotation"], reviewed["record"]["attributes"]["SuggestedCommentary"])
        self.assertEqual(set(reviewed["orders"]), {"ssi/2011/328", "ssi/2012/149"})
        for order in reviewed["orders"].values():
            self.assertEqual(order["later_changes"]["total_reported"], 0)
            self.assertNotIn("Section 12", [r[0] for r in order["schedule"]])
        self.assertIn("section12(1)", reviewed["orders"]["ssi/2012/149"]["articles"]["article/3"][0])
