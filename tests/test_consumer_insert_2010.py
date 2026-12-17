import json
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import consumer_insert_2010 as stage
from audit.sources import Capture


class ConsumerInsertTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = json.loads((stage.OUTPUT / "sources.json").read_bytes())

    def test_amending_text_and_receiving_text(self):
        r = self.record
        self.assertEqual(r["start"], "2010-04-08")
        self.assertEqual(r["address"], "ukpga/2010/28/schedule/2/paragraph/32")
        self.assertEqual(r["original"]["sections"], ["425A", "425B"])
        self.assertEqual(r["dated"]["sections"], ["425A"])
        self.assertIn("or if does not have one", r["dated"]["wording"])
        self.assertEqual(r["receiving"]["425B_text_matches_insert"], [r["start"], r["review_day"]])
        self.assertFalse(r["receiving"]["phrase_in_reviewed_receiving_text"])

    def test_chronology(self):
        r = self.record
        samples = r["receiving"]["425A_7"]
        self.assertEqual([x["day"] for x in samples], list(stage.DAYS))
        self.assertEqual([x["contains_phrase"] for x in samples], [True] * 4 + [False] * 2)
        self.assertEqual(samples[1]["directive_in_a"], "banking consolidation directive")
        self.assertEqual(samples[2]["directive_in_a"], "capital requirements directive")
        self.assertEqual(r["timing"]["omission"], "2020-12-31")
        self.assertEqual(r["timing"]["uk_second"], 23 * 60 * 60)
        self.assertTrue(r["timing"]["conditional_on_no_applicable_exception"])

    def test_original_print_cannot_be_silently_repaired(self):
        first = "32 After section 425 insert— “425A Consumers: regulated activities"
        second = ("58 Financial Services Act 2010 (c. 28) Schedule 2 (7) In this section— "
                  "“credit institution” means— (a) ... (b) an institution which would satisfy the requirements "
                  + stage.SENTENCE + " 425B Consumers: regulated activities carried on by others "
                  "section 425A if the activities were carried on by authorised persons.” 33")
        stage.printed(first, second)
        for altered in (second.replace("if does", "if it does"), second.replace("425B", "425A"),
                        second.replace("(b)", "(c)"), second + " " + stage.PHRASE):
            with self.assertRaises(ValueError):
                stage.printed(first, altered)

    def test_duplicate_425b_is_not_an_omission(self):
        root = ET.Element(stage.LEG + "Legislation")
        primary = ET.SubElement(root, stage.LEG + "Primary")
        n = ET.SubElement(primary, stage.LEG + "P1", IdURI=f"{stage.TNA}/id/{stage.ADDRESS}")
        n.text = "32 After section 425 insert—"
        block = ET.SubElement(n, stage.LEG + "BlockAmendment")
        for section in ("425A", "425B"):
            inner = ET.SubElement(block, stage.LEG + "P1")
            ET.SubElement(inner, stage.LEG + "Pnumber").text = section
            if section == "425A":
                ET.SubElement(inner, stage.LEG + "Text").text = stage.SENTENCE
        doc = Capture("example", "", root)
        stage.inserted(doc, ["425A", "425B"])
        with self.assertRaises(ValueError):
            stage.inserted(doc, ["425A"])
        block.append(inner)
        with self.assertRaises(ValueError):
            stage.inserted(doc, ["425A", "425B"])

    def test_checks_are_generated_from_the_evidence(self):
        self.assertEqual(stage.proof(self.record), (stage.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(self.record["listed_correction_slips"], 0)
        self.assertEqual(self.record["print"]["sha256"], stage.PRINT_SHA)
        self.assertEqual(self.record["print"]["pdf_page"], 60)
        self.assertEqual(len(self.record["source_hashes"]), 24)
        self.assertEqual(self.record["changes"]["entries"], {
            "ukpga/2010/28": 25, "uksi/2019/632": 297, "uksi/2020/75": 0})
