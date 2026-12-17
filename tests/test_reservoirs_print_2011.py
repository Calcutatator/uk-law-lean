from pathlib import Path
from unittest import TestCase

from audit import reservoirs_print_2011 as m


class ReservoirsPrintTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.orders.read(m.OUTPUT / "sources.json")

    def test_print_and_resource_receipts(self):
        d = self.data
        self.assertEqual(d["print"]["pdf_page"], 66)
        self.assertEqual(d["print"]["printed_page"], 62)
        self.assertEqual(d["print"]["sha256"], m.PRINT_SHA)
        self.assertNotEqual(d["print"]["downloaded_bytes"], d["print"]["metadata_bytes"])
        self.assertEqual(d["classification"], "corroboratedSpellingInPrintAndBothXmlEditions")
        for url, sha in m.PINS.items():
            self.assertEqual(d["source_hashes"][url], sha)
        for name, sha in d["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), sha)
        self.assertEqual(m.report(d), (m.OUTPUT / "README.md").read_text())

    def test_corrected_print_cannot_corroborate_typo(self):
        clause = self.data["text"]
        page = (f"62 Reservoirs (Scotland) Act 2011 (asp 9) 116 Commencement and short title (1) {clause} "
                "(2) This Act may be cited as")
        self.assertEqual(m.print_page(page, clause), clause)
        for changed in (page.replace("Scottish Minsters", "Scottish Ministers"), page.replace("62 ", "63 ")):
            with self.assertRaises(ValueError):
                m.print_page(changed, clause)

    def test_date_extent_and_unapplied_check(self):
        d = self.data
        self.assertEqual(d["default_day"], "2011-04-13")
        self.assertEqual(d["dated_section_start"], d["default_day"])
        self.assertEqual(d["published_extent"], "S")
        self.assertEqual(d["unapplied_effects"], [m.SCHEDULE])
        self.assertEqual(d["effects_identified_for_s116"], 0)
        self.assertEqual(d["listed_correction_slips"], 0)
        self.assertEqual(len(d["orders"]), 5)
