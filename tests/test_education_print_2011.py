import json
from pathlib import Path
from unittest import TestCase

from audit import education_print_2011 as m


class EducationPrintTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "sources.json").read_bytes())

    def test_title_print_and_links(self):
        d = self.data
        self.assertEqual(d["clause"], "uksi/2012/1087/article/1/2")
        self.assertEqual(d["target"], "ukpga/2009/22/section/270/1")
        self.assertEqual(d["defined_title"], "Apprenticeships, Skills, Learning and Children Act 2009")
        self.assertEqual(d["statutory_short_title"], "Apprenticeships, Skills, Children and Learning Act 2009")
        self.assertEqual(d["print"]["sha256"], m.PRINT_SHA)
        self.assertNotEqual(d["print"]["downloaded_bytes"], d["print"]["metadata_bytes"])
        self.assertEqual(d["listed_correction_slips"], 0)
        self.assertEqual(d["uses"], ["article/2", "article/6"])

    def test_corrected_print_or_wrong_footnote_would_fail(self):
        first = ("2012 No. 1087 (C. 33) Citation and interpretation 1.—(1) (2) In this Order— "
                 f"“ASCLA 2009” means the {m.ORIGINAL}(b); (b) 2009 c. 22.")
        second = f"EXPLANATORY NOTE (This note is not part of the Order) {m.CORRECT} (“ASCLA 2009”)"
        m.print_evidence(first, second, m.ORIGINAL, m.CORRECT)
        for changed in (first.replace(m.ORIGINAL, m.CORRECT), first.replace("2009 c. 22", "2009 c. 23")):
            with self.assertRaises(ValueError):
                m.print_evidence(changed, second, m.ORIGINAL, m.CORRECT)

    def test_article_start_is_distinct_from_parent_appointments(self):
        d = self.data
        self.assertEqual(d["start"], "2012-04-12")
        self.assertEqual(d["extent"], "E+W+S+N.I.")
        self.assertEqual(d["application"], "E+W")
        self.assertEqual(d["appointed_days_for_parent"], {"article/2": "2012-08-01", "article/3": "2012-09-01"})
        self.assertEqual(len(set(d["effect_ids"])), 7)
        self.assertIn(d["later_revocation"]["effect"], d["effect_ids"])
        self.assertEqual(d["later_revocation"]["day"], "2018-07-09")
        self.assertEqual(d["later_revocation"]["article"], 5)

    def test_proof_and_receipt(self):
        d = self.data
        for url, sha in m.PINS.items():
            self.assertEqual(d["source_hashes"][url], sha)
        self.assertIn(m.EFFECTS, d["source_hashes"].values())
        for name, sha in d["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), sha)
        self.assertEqual(m.digest(m.OUTPUT / "Checked.lean"), d["proof_sha256"])
        self.assertEqual(m.proof(d), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(d), (m.OUTPUT / "README.md").read_text())
