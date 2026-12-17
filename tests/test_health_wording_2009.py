from pathlib import Path
from unittest import TestCase

from audit import health_wording_2009 as m


class HealthWordingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "sources.json")

    def match(self, item, lang, key):
        (row,) = [r for r in self.data["matches"] if (r["item"], r["language"], r["xml_id"]) == (item, lang, key)]
        return row

    def test_two_exclusions_and_enabling_conditions(self):
        en = self.match(m.W, "en", "article-2-b")
        cy = self.match(m.W, "cy", "article-2-b")
        self.assertEqual((en["phrase"], cy["phrase"]), (m.EXCLUSION, m.WELSH))
        self.assertEqual((en["column"], cy["column"]), ("right", "left"))
        self.assertEqual(en["phrase"], self.match(m.E, "en", "article-2-e")["phrase"])
        self.assertIn("ac eithrio", cy["phrase"])
        power = self.match(m.A, "en", "section-40-2-a")
        self.assertEqual((power["printed_page"], power["pdf_page"]), (38, 41))
        self.assertIn(m.TARGET, power["phrase"])
        self.assertNotIn("except", power["phrase"])
        self.assertFalse(self.data["legal_effect_decided"])

    def test_reject_implicit_normalization(self):
        for original, changed in (
            (m.EXCLUSION, m.EXCLUSION.replace("except in ", "")),
            (m.GLITCH, m.GLITCH.replace("at is", "as it")),
        ):
            with self.assertRaises(ValueError):
                m.compare(original, changed, "", original)
            with self.assertRaises(ValueError):
                m.compare(changed, original, "", original)
            with self.assertRaises(ValueError):
                m.compare(original, original + original, "", original)

    def test_section_38(self):
        row = self.match(m.U, "en", "article-2-e")
        self.assertIn("in so far at is relates", row["phrase"])
        self.assertEqual(row["pdf_page"], 1)
        self.assertIsNone(row["printed_page"])
        self.assertIn("not already in force", self.data["context"]["article_2"][m.U + " en"])

    def test_numbering(self):
        index = self.data["article_numbering"]
        self.assertEqual(len(index["dated_notes"]), 7)
        self.assertEqual(len({r["id"] for r in index["references"]}), 7)
        for r in index["references"]:
            self.assertTrue(r["cited"].startswith(m.V + "/article/3/"))
            self.assertEqual(r["printed_address"], r["cited"].replace("/article/3/", "/article/2/3/"))
            self.assertEqual(set(r["xml"]), {"en", "cy"})
        for lang in ("en", "cy"):
            self.assertEqual([self.match(m.V, lang, f"article-2-{n}")["pdf_page"] for n in (1, 2, 3)], [5, 5, 6])

    def test_definition_has_separate_pages(self):
        self.assertIn("which used neither", self.match(m.V, "en", "article-1-3")["phrase"])
        self.assertEqual(self.match(m.V, "cy", "article-1-3")["printed_page"], 4)

    def test_receipt(self):
        self.assertEqual(len(self.data["matches"]), 16)
        self.assertEqual(
            {k: r["sha256"] for k, r in self.data["prints"].items()}, {k: v[1] for k, v in m.FILES.items()}
        )
        for p, h in self.data["inputs"].items():
            self.assertEqual(m.digest(Path(p)), h)
        self.assertEqual(set(self.data["controls"]), {m.W, m.U, m.V})
        for row in self.data["controls"].values():
            self.assertEqual(row["listed_correction_slips"], 0)
            self.assertTrue(row["incoming_effects"]["complete"])
            self.assertEqual(row["incoming_effects"]["total_reported"], 0)
