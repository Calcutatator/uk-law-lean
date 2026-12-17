from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import localism_start_2011 as f


class LocalismTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = f.read(f.OUTPUT / "coverage.json")
        annual = f.read(f.ANNUAL / "coverage.json")
        cls.authorities = next(row["direct_authorities"] for row in annual["acts"] if row["act"] == f.ACT)

    def test_exact_english_start_only(self):
        item, = self.record["decisions"]
        self.assertEqual(item["path"], "ukpga/2011/20/section/46")
        self.assertEqual(item["territory"], "england")
        self.assertEqual(item["prior"], ["fullyStartedBy", "2012-04-01"])
        self.assertEqual(item["start"], ["wholeStarted", "2012-04-01"])
        self.assertEqual(item["ordinary"], ["laterEffectNeedsReview"])
        self.assertIs(item["reported_later_effects"], True)
        self.assertEqual(f.decision(self.record["prior_rows"], self.authorities), item)
        self.assertIsNone(self.record["in_force_denominator"])

    def test_reject_different_inputs(self):
        for delta in [{"reported_later_effects": False}, {"ordinary": ["startedWithNoApplicableEndingLocated"]},
                      {"start": ["wholeStarted", f.DAY]}, {"remainder_days": []}, {"path": f.ACT + "/section/69"},
                      {"territory": "wales"}, {"primary_authority_indexes": [80]}]:
            with self.subTest(delta=delta):
                rows = [r | delta if r["territory"] == "england" else r for r in self.record["prior_rows"]]
                self.assertRaises(ValueError, f.decision, rows, self.authorities)
        self.assertRaises(ValueError, f.decision, self.record["prior_rows"][1:], self.authorities)

    def test_scope_and_savings(self):
        scopes = self.record["prior_checks"]
        self.assertEqual(len(scopes), 12)
        self.assertTrue(f.no_prior(46, scopes))
        for section in (45, 47, 69):
            self.assertFalse(f.no_prior(section, scopes))
        changed = deepcopy(scopes)
        changed[0]["ranges"].append([46, 46])
        self.assertFalse(f.no_prior(46, changed))
        evidence = self.record["appointment"]
        self.assertIn("Subject to articles 9 and 10", evidence["english"])
        self.assertIn("as amended by section 69", evidence["relief"])
        self.assertIn("section 46", evidence["welsh"])
        self.assertEqual(evidence["later_note"], ["Section 46 as to England", "1st April 2012", "2012/628"])

    def test_effects_and_controls(self):
        self.assertEqual(len(self.record["effects"]["orders"]), 15)
        self.assertEqual(self.record["effects"]["earlier"], 316)
        self.assertEqual(self.record["effects"]["starts"], 1028)
        self.assertEqual(self.record["target"]["territories"], ["england", "wales"])
        self.assertIn("repealed (1.4.2012 for E.W.)", self.record["target"]["annotation"])
        self.assertTrue(self.record["target"]["undated_prospective_stage"])
        for key in f.ORDERS:
            self.assertEqual(len(self.record["controls"][key]["noncommencement"]), int(key == f.FOURTH))

    def test_offline_witness(self):
        actual = f.verify(f.OfficialSources(f.CACHE / "official", offline=True))
        self.assertEqual(actual, {k: v for k, v in self.record.items() if k != "outputs"})
        self.assertEqual(f.proof(actual), (f.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(f.report(actual), (f.OUTPUT / "REPORT.md").read_text())
        for path, sha in actual["dependencies"].items():
            self.assertEqual(f.digest(Path(path)), sha)
        for path, sha in self.record["outputs"].items():
            self.assertEqual(f.digest(f.OUTPUT / path), sha)
