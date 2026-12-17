import json
from pathlib import Path
from unittest import TestCase

from audit import energy_print_2011 as m


class EnergyPrintTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "sources.json").read_bytes())

    def test_part_discrepancy_and_correct_neighbours(self):
        d = self.data
        self.assertEqual(d["clause"], "uksi/2012/873/article/2/b/iii")
        self.assertEqual(d["stated_part"], 2)
        self.assertEqual(d["section"], 108)
        self.assertEqual(d["target"], "ukpga/2011/16/section/108")
        for edition in ("enacted_parent", "dated_parent"):
            self.assertEqual(d[edition]["actual_part"], 3)
            self.assertIn("108", d[edition]["part_3"])
            self.assertNotIn("108", d[edition]["part_2"])
            self.assertTrue({str(n) for n in range(82, 93)} <= set(d[edition]["part_2"]))

    def test_corresponding_edit_is_not_corroboration(self):
        intro, clause = self.data["lead"], self.data["limb"]
        page = (f"(b) {intro} (i) sections 82 to 91 (text) (ii) section 92 (text) (iii) {clause} (c) in Part 5 "
                "20th March 2012 Department of Energy and Climate Change 2008 c.32 2")
        m.printed(page, intro, clause)
        for changed in (page.replace("Part 2", "Part 3"), page.replace("108", "103")):
            with self.assertRaises(ValueError):
                m.printed(changed, intro, clause)

    def test_editorial_and_source_derived_days_separate(self):
        d = self.data
        self.assertEqual(d["editorial_start"], "2012-03-21")
        self.assertEqual(d["editorial_start"], d["computed_day_if_section_identifies_target"])
        self.assertEqual(d["editorial_extent"], "E+W+S")
        self.assertEqual(d["raw_qualification"], "wholly in force")
        self.assertEqual(d["changes_to_order"], 0)
        self.assertEqual(d["listed_correction_slips"], 0)
        self.assertIsNone(d["dated_order"])
        self.assertIsNone(d["independent_whole_start"])

    def test_proof_and_receipt(self):
        d = self.data
        for url, sha in m.PINS.items():
            self.assertEqual(d["source_hashes"][url], sha)
        for hashes in m.FEEDS.values():
            self.assertTrue(set(hashes) <= set(d["source_hashes"].values()))
        self.assertEqual(d["print"]["sha256"], m.PRINT_SHA)
        for name, sha in d["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), sha)
        self.assertEqual(m.digest(m.OUTPUT / "Checked.lean"), d["proof_sha256"])
        self.assertEqual(m.proof(d), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(d), (m.OUTPUT / "README.md").read_text())
