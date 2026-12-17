from pathlib import Path
from unittest import TestCase

from audit import debt_relief_2010 as debt
from audit.bulk_inputs import digest


class DebtReliefTests(TestCase):
    def test_source_pins(self):
        receipt = debt.timing.read(debt.OUTPUT / "sources.json")
        self.assertEqual(receipt["proof_sha256"], digest(debt.OUTPUT / "Checked.lean"))
        self.assertEqual(receipt["treaty"]["sha256"], debt.HASH)
        self.assertEqual(receipt["cutoff"], "2020-12-31T23:00:00Z")
        self.assertEqual(receipt["original_passages"], 101)
        self.assertEqual(len(receipt["normalized_dated_hashes"]), 99)
        self.assertFalse(receipt["all_legal_effects_established"])
        for name, sha in receipt["dependencies"].items():
            self.assertEqual(digest(Path(name)), sha)

    def test_exact_reconstruction(self):
        original = {"section/7/1": debt.BEFORE, **dict.fromkeys(debt.OMITTED, "x"), "section/1/1": "unchanged"}
        dated = {"section/7/1": debt.AFTER, "section/1/1": "unchanged"}
        self.assertEqual(len(debt.reconstruct(original, dated)), 2)
        for mutation in ({"section/7/1": debt.BEFORE}, {"section/7/2/a": "x"}, {"section/1/1": "other"}):
            with self.subTest(change=mutation), self.assertRaises(ValueError):
                debt.reconstruct(original, dated | mutation)
        with self.assertRaises(ValueError):
            debt.reconstruct(original | {"section/7/1": debt.BEFORE * 2}, dated)
