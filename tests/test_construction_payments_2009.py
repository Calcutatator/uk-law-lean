from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import construction_payments_2009 as a
from audit.sources import LEG, Capture


class Payment2009Tests(TestCase):
    def test_seven_insertions_and_renumbered_xml(self):
        result = a.read(a.OUTPUT / "coverage.json")
        self.assertEqual(len(result["insertions"]), 7)
        self.assertEqual(result["insertions"]["111"]["receivers"],
                         {"2011-11-01": "section-111", "2026-12-11": "section-111n1"})
        self.assertEqual(result["cases"], 32)
        self.assertEqual(a.digest(a.OUTPUT / "REPORT.md"), result["report_sha256"])
        for k, v in result["inputs"].items():
            self.assertEqual(a.digest(Path(k)), v)

    def test_tag_alone_is_insufficient(self):
        root = ET.Element(LEG + "Body")
        node = ET.SubElement(root, LEG + "P1", {"id": "section-111n1"})
        label = ET.SubElement(node, LEG + "Pnumber")
        label.text = "112"
        doc = Capture("example", "digest", root)
        with self.assertRaises(ValueError):
            a.received(doc, "111", "section-111n1")
        label.text = "111"
        self.assertIs(a.received(doc, "111", "section-111n1"), node)

    def test_spacing_may_change_but_words_must_remain(self):
        n = ET.fromstring("<n>payee’s  notice</n>")
        self.assertEqual(a.normalized(n), "payee'snotice")
        self.assertNotEqual(a.normalized(n), a.normalized(ET.fromstring("<n>payer's notice</n>")))
