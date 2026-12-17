import json
from pathlib import Path
from unittest import TestCase

from audit import marketing_wording_2017 as f


class WordingChecks(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources = f.OfficialSources(f.CACHE / "official", offline=True)
        cls.receipt = f.verify(cls.sources)

    def test_receipt(self):
        expected = json.loads((f.OUTPUT / "coverage.json").read_bytes())
        for name, sha in expected.pop("outputs").items():
            self.assertEqual(f.digest(f.OUTPUT / name), sha)
        self.assertEqual(self.receipt, expected)
        for file, sha in expected["dependencies"].items():
            self.assertEqual(f.digest(Path(file)), sha)
        self.assertEqual(expected["source_hashes"], self.sources.used)

    def test_neighbor_and_referent(self):
        self.assertEqual(self.receipt["phrase"], f.PHRASE)
        self.assertIn("meaning give by", f.PHRASE)
        self.assertIn("meaning given by", f.COMPARATOR)
        self.assertEqual(self.receipt["referent"], "ukpga/2017/32/schedule/17/paragraph/10/2")
        self.assertEqual(self.receipt["dated"], f.PHRASE)
        self.assertEqual(self.receipt["enacted"], f.PHRASE)
        self.assertEqual(self.receipt["print"]["phrase"], f.PHRASE)
        self.assertEqual(self.receipt["print"]["pdf_page"], 652)
        self.assertEqual(self.receipt["print"]["printed_page"], 644)
        self.assertEqual(self.receipt["listed_correction_slips"], 0)

    def test_guard_print(self):
        page = ("644 Finance (No. 2) Act 2017 (c. 32) Schedule 17 PART 4 SUPPLEMENTAL "
                "Interpretation 57 In this Schedule— " + f.COMPARATOR + " " + f.PHRASE)
        self.assertEqual(f.check_page(page), f.PHRASE)
        for bad in (page.replace("give by", "given by"), page.replace("644", "643"),
                    page.replace(f.COMPARATOR, ""), page.replace("Interpretation 57", "Interpretation 56")):
            self.assertRaises(ValueError, f.check_page, bad)

    def test_changes_and_timing(self):
        history = self.receipt["history"]
        self.assertEqual(history["entries"], 301)
        self.assertEqual(history["scope_unapplied"], 0)
        self.assertEqual(history["changed_definition"], "reference number")
        self.assertEqual(self.receipt["assent"], "2017-11-16")
        self.assertEqual(self.receipt["whole_by"], "2018-01-01")
        self.assertEqual(self.receipt["authority"], "ukpga/2017/32/section/66/4")
        self.assertEqual(self.receipt["extent"], "E+W+S+N.I.")
