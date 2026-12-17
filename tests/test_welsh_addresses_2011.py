from copy import deepcopy
from unittest import TestCase
from unittest.mock import patch
from xml.etree import ElementTree as ET

from audit import welsh_addresses_2011 as reader
from audit.annual_timing_2011 import read
from audit.bulk_inputs import digest
from audit.sources import LEG, Capture


class WelshAddressesTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = read(reader.OUTPUT / "coverage.json")
        cls.dated = cls.record["views"]["dated"]

    def test_partitions_and_language_totals(self):
        self.assertIsNone(self.record["in_force_denominator"])
        self.assertEqual(self.record["proof_sha256"], digest(reader.OUTPUT / "Checked.lean"))
        for phase, entries in self.record["views"].items():
            self.assertEqual(len(entries), 7)
            for e in entries.values():
                n = e["counts"]
                common = n["same_path"] + n["matched_heading"]
                self.assertEqual(n["en"] - len(e["only_en"]), common)
                self.assertEqual(n["cy"] - len(e["only_cy"]), common)
                self.assertEqual(len(e["different_flags"]), n["different_flags"])
                self.assertEqual(len(set(e["matched_heading"].values())), n["matched_heading"])
            for k, n in self.record["totals"][phase].items():
                self.assertEqual(n, sum(e["counts"][k] for e in entries.values()))
        self.assertEqual(self.record["totals"]["dated"], {
            "en": 4032, "cy": 4020, "same_path": 3849, "matched_heading": 167,
            "only_en": 16, "only_cy": 4, "different_flags": 330,
        })

    def test_article_numbers_and_address_tails_are_preserved(self):
        pairs = self.dated[reader.CONVENTION]["matched_heading"]
        self.assertEqual(len(pairs), 167)
        for en, cy in pairs.items():
            self.assertEqual(cy.replace("/crossheading/erthygl-", "/crossheading/article-"), en)
        self.assertEqual(self.dated[reader.CONVENTION]["only_en"], [reader.CONVENTION + "/schedule/paragraph/6"])
        self.assertEqual(self.record["diagnostics"]["numbered_headings"], 58)

    def test_cannot_reuse_an_exact_address(self):
        en, cy = ("heading/" + w for w in ("article-1", "erthygl-1"))
        known = en + "/paragraph/1"
        with (
            patch.object(reader, "headings", side_effect=[{en: ("p", "1")}, {cy: ("p", "1")}]),
            self.assertRaisesRegex(ValueError, "Ambiguous"),
        ):
            reader.translated(None, None, {known: []}, {known: [], cy + "/paragraph/1": []})

    def test_transport_end_is_the_only_change_in_diagnostic(self):
        original = ET.Element(LEG + "Legislation", RestrictStartDate="2014-10-01", RestrictExtent="E+W")
        body = ET.SubElement(ET.SubElement(original, LEG + "Primary"), LEG + "Body")
        for n in range(1, 33):
            uri = f"http://www.legislation.gov.uk/id/{reader.TRANSPORT}/section/{n}"
            node = ET.SubElement(body, LEG + "P1", IdURI=uri, id=f"section-{n}")
            ET.SubElement(node, LEG + "Text").text = "Example"
        docs = [Capture("example", "", deepcopy(original)), Capture("example", "", original)]
        docs[0].root.set("RestrictEndDate", "2014-10-01")
        en, cy = [reader.publication(doc, reader.TRANSPORT, True) for doc in docs]
        effects = self.record["diagnostics"]["transport"]["changes"]
        observed = reader.diagnose(*docs, en, cy, effects)
        self.assertEqual(observed, self.record["diagnostics"]["transport"])
        self.assertEqual(docs[0].root.get("RestrictEndDate"), "2014-10-01")
        invalid = deepcopy(docs[0])
        invalid.root.set("RestrictEndDate", "2014-10-02")
        with self.assertRaisesRegex(ValueError, "transport metadata"):
            reader.diagnose(invalid, docs[1], en, cy, effects)
