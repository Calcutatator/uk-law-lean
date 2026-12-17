import json
from pathlib import Path
from unittest import TestCase

from audit import loss_relief_numbering_2010 as m


class LossReliefNumbering2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((m.OUTPUT / "sources.json").read_bytes())

    def test_receipt_and_source_bound_proof(self):
        record = self.record
        self.assertEqual(record["address"], "ukpga/2010/4/section/269ZY/9")
        self.assertEqual(m.proof(record), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(record), (m.OUTPUT / "README.md").read_text())
        self.assertEqual(record["print"]["pdf_page"], 207)
        self.assertEqual(record["print"]["printed_page"], 199)
        self.assertEqual(record["listed_correction_slips"], 0)
        for path, digest in record["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), digest, path)

    def test_label_is_duplicated_even_though_uris_are_unique(self):
        row = self.record
        for edition in [*row["earlier"], row["dated"]]:
            self.assertEqual(edition["labels"], ["a", "a"])
            self.assertEqual(edition["wording"], row["inserted"]["wording"])
            self.assertEqual(edition["uris"], [m.ADDRESS + "/a", m.ADDRESS + "/an1"])
            self.assertIn("mentioned in paragraph (a)", edition["wording"][1])
            self.assertEqual(edition["extent"], "E+W+S+N.I.")

    def test_assent_and_application_are_distinct(self):
        first, second = self.record["earlier"]
        self.assertEqual(first["start"], self.record["start"])
        self.assertEqual(first["start"], "2017-11-16")
        self.assertEqual(self.record["application_from"], "2017-04-01")
        self.assertEqual(first["end_exclusive"], second["start"])
        self.assertEqual(second["end_exclusive"], self.record["dated"]["start"])
        self.assertIsNone(self.record["dated"]["end_exclusive"])

    def test_later_changes_preserve_subsection_nine(self):
        row = self.record
        self.assertEqual(row["controls"][m.ACT]["entries"], 2202)
        self.assertEqual(row["controls"][m.INSERTING]["entries"], 301)
        labels = [r["affected_label"] for r in row["changes"]]
        self.assertEqual(labels.count("Pt. 7ZA"), 6)
        self.assertIn("s. 269ZY(9A)", labels)
        self.assertNotIn("s. 269ZY(9)", labels)

    def test_reject_normalised_second_label_and_wrong_subsection(self):
        doc = m.OfficialSources(m.CACHE / "official", offline=True).document(m.ACT, str(m.AS_OF))
        section = m.named(doc.root, "section-269ZY")
        self.assertEqual(m.limbs(section), self.record["inserted"])
        label = m.named(section, "section-269ZY-9-an1").find(m.LEG + "Pnumber")
        label.clear()
        label.text = "b"
        with self.assertRaises(ValueError):
            m.limbs(section)
        with self.assertRaises(ValueError):
            m.limbs(m.named(doc.root, "section-269ZYZA"))
