from unittest import TestCase
from xml.etree import ElementTree

from audit import bribery_2010 as review


class Bribery2010Tests(TestCase):
    def test_selected_provisions_and_changes(self):
        r = review.read(review.OUTPUT / "sources.json")
        self.assertEqual(len(r["passages"]), 158)
        self.assertEqual(r["comparison"], {"same": 145, "definitionQuoteSpacing": 13})
        self.assertEqual(len(r["selected_start_entries"]), 12)
        self.assertEqual(len(r["other_effects"]), 15)
        self.assertEqual(r["order"]["readings"][0]["quality"], "remainder")
        self.assertEqual(r["order"]["readings"][0]["day"], "2011-07-01")
        self.assertEqual(r["order"]["changes"]["unique_entries"], 0)

    def test_comparison_rejects_replaced_or_missing_text(self):
        before = {"a": "“written law”"}
        same = review.compare(before, {"a": "“ written law ”"})
        self.assertEqual(same["a"]["comparison"], "definitionQuoteSpacing")
        for after in ({}, {"a": "“unwritten law”"}, {"a": "written law"}, {"a": "“writtenlaw”"}):
            with self.assertRaises(ValueError):
                review.compare(before, after)

    def test_repeated_identity_is_rejected(self):
        root = ElementTree.Element("Legislation")
        u = "http://www.legislation.gov.uk/id/" + review.ACT + "/section/1"
        for _ in range(2):
            ElementTree.SubElement(root, review.LEG + "P1", {"id": "section-1", "IdURI": u})
        with self.assertRaisesRegex(ValueError, "duplicate provision"):
            review.passages(type("Document", (), {"root": root}))

    def test_link_text_does_not_replace_an_obligation(self):
        r = review.read(review.OUTPUT / "sources.json")
        for n in (2, 3):
            p = review.ACT + "/section/13/" + str(n)
            self.assertNotEqual(r["passages"][p]["enacted"], review.hashlib.sha256(f"({n})".encode()).hexdigest())

    def test_examples_are_reproducible(self):
        r = review.read(review.OUTPUT / "sources.json")
        code = review.proof()
        self.assertEqual(code, (review.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(r["kernel_examples"], code.count("example :"))
        self.assertEqual(r["proof_sha256"], review.digest(review.OUTPUT / "Checked.lean"))
        self.assertNotIn("native_decide", code)
