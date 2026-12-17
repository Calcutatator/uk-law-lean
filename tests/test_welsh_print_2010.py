import json
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import welsh_print_2010 as m


class WelshPreambleTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "sources.json").read_bytes())
        cls.rows = cls.data["measures"]

    def test_passage_year_omitted_in_all_welsh_copies(self):
        row = self.rows[m.FIRST]
        for edition in ("enacted", m.AS_OF):
            self.assertEqual(row["xml"][edition]["passage_year"], 2009)
            self.assertIsNone(row["xml"][edition + "/welsh"]["passage_year"])
        for paper in row["print"].values():
            self.assertIsNone(paper["readings"]["cy"]["passage_year"])
        self.assertEqual(row["print"]["mi"]["readings"]["en"]["passage_year"], 2009)

    def test_distinguishes_print_from_xml(self):
        row = self.rows[m.SEVENTH]
        for src in [row["xml"][edition + "/welsh"] for edition in ("enacted", m.AS_OF)]:
            self.assertEqual((src["verb"], src["preposition"]), ("gymeradwywd", "an"))
        for paper in row["print"].values():
            src = paper["readings"]["cy"]
            self.assertEqual((src["verb"], src["preposition"]), ("gymeradwywd", "yn"))
        self.assertEqual(self.data["commenced_provision_findings"], 0)

    def test_unnoticed_edits_rejected(self):
        for item, old, new in ((m.FIRST, "Tachwedd", "Tachwedd 2009"),
                               (m.SEVENTH, "gymeradwywd", "gymeradwywyd"),
                               (m.SEVENTH, "an Ei Chyngor", "yn Ei Chyngor")):
            row = deepcopy(self.rows[item])
            for version in ("enacted/welsh", m.AS_OF + "/welsh"):
                row["xml"][version] = m.preamble(row["xml"][version]["text"].replace(old, new), "cy")
            with self.assertRaises(ValueError):
                m.compare(item, row["xml"], row["print"])

    def test_unique_preamble_required(self):
        original = self.rows[m.FIRST]["xml"]["enacted/welsh"]["text"]
        with self.assertRaises(ValueError):
            m.preamble(original + " " + original, "cy", page=True)
        with self.assertRaises(ValueError):
            m.preamble(original, "en")
        with self.assertRaises(ValueError):
            m.preamble(original.replace("10 Chwefror", "30 Chwefror"), "cy")

    def test_metadata_does_not_override_approval(self):
        for item, approved in ((m.FIRST, "2010-02-10"), (m.SEVENTH, "2010-12-15")):
            row = self.rows[item]
            for version, reading in row["xml"].items():
                self.assertEqual(reading["approval"], approved)
                self.assertNotEqual(row["enactment_date_metadata"][version], approved)
            self.assertIsNone(row["enactment_date_metadata"][m.AS_OF])
            self.assertEqual(row["listed_correction_slips"], 0)

    def test_reconstruct_from_receipt(self):
        self.assertEqual(len(self.data["source_hashes"]), 10)
        for item, row in self.rows.items():
            for kind, url in row["urls"].items():
                self.assertEqual(self.data["source_hashes"][url], m.PINS[item][kind])
            for kind, pdf in row["print"].items():
                self.assertEqual(pdf["sha256"], m.PINS[item][kind])
                self.assertEqual(pdf["pdf_pages"], m.PAGES[item][kind])
            self.assertEqual(m.compare(item, row["xml"], row["print"]), row["comparison"])
        for path, sha in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), sha)
        self.assertEqual(m.digest(m.OUTPUT / "Checked.lean"), self.data["proof_sha256"])
        self.assertEqual(m.proof(self.data), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
