import json
import xml.etree.ElementTree as ET
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase

from audit import appropriation_date_2011 as audit
from audit.bulk_inputs import digest
from audit.sources import LEG, META, TNA


class AppropriationDateTests(TestCase):
    def setUp(self):
        self.receipt = json.loads((audit.OUTPUT / "sources.json").read_bytes())
        self.xml = self.receipt["xml"]["text"]
        self.printed = self.receipt["print"]["text"]
        self.readings = {audit.CLAUSE: self.xml, "section/5/3": "from 23 November 2010",
                         "section/5/4": "does not affect the validity",
                         "section/5/5": "year ending with 31 March 2011", "section/5/5/a": "previous Act, or"}
        self.page = ("2 Appropriation Act 2011 (c. 2 ) 5 Appropriation of amounts\n"
                     f"(5) This subsection applies if (a) previous Act, or (b) {self.printed} (6) The payment")

    def test_receipt_and_one_character_mismatch(self):
        self.assertEqual(self.receipt["reader_sha256"], digest(Path(audit.__file__)))
        self.assertEqual(self.receipt["xml"]["sha256"], audit.ORIGINAL_SHA)
        self.assertEqual(self.receipt["print"]["sha256"], audit.PRINT_SHA)
        self.assertEqual(audit.compare(self.xml, self.readings, self.page), self.printed)
        self.assertEqual([(x, y) for x, y in zip(self.xml, self.printed, strict=True) if x != y], [(" ", "1")])

    def test_disallow_reader_loss_or_different_print(self):
        with self.assertRaisesRegex(ValueError, "authority reader"):
            audit.compare(self.xml, {**self.readings, audit.CLAUSE: self.printed}, self.page)
        for value, replacement in (("2 Appropriation", "3 Appropriation"), ("2011,", "2012,"),
                                   ("previous Act", "new Act"), ("would have", "could have")):
            with self.subTest(value=value), self.assertRaises(ValueError):
                audit.compare(self.xml, self.readings, self.page.replace(value, replacement))

    def test_unbroken_original_node(self):
        doc = SimpleNamespace(root=ET.Element("root"))
        para = ET.SubElement(doc.root, LEG + "P3", id="section-5-5-b",
                             IdURI="http://www.legislation.gov.uk/id/ukpga/2011/2/section/5/5/b")
        node = ET.SubElement(ET.SubElement(para, LEG + "P3para"), LEG + "Text")
        node.text = self.xml
        self.assertEqual(audit.original_text(doc), self.xml)
        ET.SubElement(node, LEG + "Addition").text = "1"
        with self.assertRaises(ValueError):
            audit.original_text(doc)

    def test_recheck_any_correction(self):
        doc = SimpleNamespace(root=ET.Element("root"))
        page = SimpleNamespace(root=ET.Element("html"))
        ET.SubElement(page.root, "h1", id="pageTitle").text = "Appropriation Act 2011"
        content = ET.SubElement(page.root, "div", id="content")
        ET.SubElement(content, "a", href=audit.PRINT_URL.removeprefix(TNA))
        content.text = ("Correction slips if issued will be listed separately. "
                        "There are no associated documents for this legislation.")
        audit.check_resources(doc, page)
        ET.SubElement(doc.root, META + "CorrectionSlip")
        with self.assertRaisesRegex(ValueError, "correction slips"):
            audit.check_resources(doc, page)
        doc.root.clear()
        ET.SubElement(content, "a", href="/correction.pdf")
        with self.assertRaisesRegex(ValueError, "correction slips"):
            audit.check_resources(doc, page)
