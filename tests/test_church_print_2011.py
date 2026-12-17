import json
import xml.etree.ElementTree as ET
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase
from unittest.mock import patch

from audit import church_print_2011 as church
from audit.bulk_inputs import digest
from audit.sources import ATOM, LEG, META, TNA


class ChurchPrintTests(TestCase):
    def setUp(self):
        self.receipt = json.loads((church.OUTPUT / "sources.json").read_bytes())
        self.doc = SimpleNamespace(root=ET.Element(LEG + "Legislation"))

    def test_receipt_pins(self):
        self.assertEqual(self.receipt["reader_sha256"], digest(Path(church.__file__)))
        self.assertEqual({k: r["sha256"] for k, r in self.receipt["made"].items()}, church.PINS)
        self.assertEqual(self.receipt[church.MISSION]["matches"], "ukci/2011/1/section/1")

    def test_citation_location_and_match(self):
        item = self.receipt[church.MISSION]
        para = ET.SubElement(ET.SubElement(self.doc.root, LEG + "P1", id="section-1"), LEG + "P1para")
        ET.SubElement(para, LEG + "P2", id="section-1-1")
        ET.SubElement(para, LEG + "Text").text = item["unnumbered"]
        ET.SubElement(para, LEG + "P2", id="section-1-2")
        words = {"section/1": (item["unnumbered"],), "section/1/1": (item["numbered"],),
                 "section/1/2": (item["definition"],)}
        with patch.object(church, "source_words", return_value=words):
            self.assertEqual(church.citation(self.doc, None), item)
            para[1].text += " changed"
            with self.assertRaisesRegex(ValueError, "duplicated"):
                church.citation(self.doc, None)
            para.remove(para[1])
            with self.assertRaisesRegex(ValueError, "position"):
                church.citation(self.doc, None)

    def test_detect_new_list_or_note_change(self):
        item = self.receipt[church.CARE]
        sec = ET.SubElement(self.doc.root, LEG + "Secondary")
        ET.SubElement(sec, LEG + "SecondaryPrelims")
        body = ET.SubElement(sec, LEG + "Body")
        ET.SubElement(body, LEG + "P1group")
        part = ET.SubElement(ET.SubElement(body, LEG + "P1group"), LEG + "P1", id="section-2")
        ET.SubElement(part, LEG + "Pnumber").text = "2"
        para = ET.SubElement(part, LEG + "P1para")
        ET.SubElement(para, LEG + "Text").text = item["section_2"]
        ET.SubElement(body, LEG + "SignedSection")
        note = ET.SubElement(sec, LEG + "ExplanatoryNotes")
        note.text = item["note_only"] + " More text."
        self.assertEqual(church.absent_list(self.doc), item)
        note.text = "Changed"
        with self.assertRaisesRegex(ValueError, "note"):
            church.absent_list(self.doc)
        ET.SubElement(para, LEG + "OrderedList")
        with self.assertRaisesRegex(ValueError, "list"):
            church.absent_list(self.doc)

    def test_new_original_print_requires_review(self):
        key = church.CARE
        ET.SubElement(self.doc.root, ATOM + "link", href=f"{TNA}/{key}/sld/made/data.pdf",
                      type="application/pdf", rel="alternate")
        page = SimpleNamespace(root=ET.Element("html"), url="page", digest="digest")
        ET.SubElement(page.root, "a", href=f"/{key}/data.pdf")
        page.root.text = "There are no associated documents for this legislation."
        self.assertFalse(church.listings(self.doc, page, key)["separate_original_print_listed"])
        ET.SubElement(self.doc.root, META + "Alternative")
        with self.assertRaisesRegex(ValueError, "independent print"):
            church.listings(self.doc, page, key)
