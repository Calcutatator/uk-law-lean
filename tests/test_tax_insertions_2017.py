import gzip
import json
from collections import Counter
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import tax_insertions_2017 as audit


class TaxTests(TestCase):
    def test_reserved_roots_and_parents_do_not_inherit_the_default(self):
        for clause in ("section/44/4", "section/59", "section/61/1", "section/66", "schedule/1",
                       "schedule/4", "schedule/4/paragraph/94", "schedule/4/paragraph/193",
                       "schedule/14/paragraph/1", "schedule/16/paragraph/42/1", "schedule/7/paragraph/30"):
            self.assertFalse(audit.selected(clause), clause)
        for clause in ("section/20", "schedule/4/paragraph/190/2/a", "schedule/5/paragraph/25/2"):
            self.assertTrue(audit.selected(clause), clause)

    def test_formula_structure_and_whitespace(self):
        def signature(xml):
            return audit.signature(ET.fromstring(
                '<P1 xmlns="http://www.legislation.gov.uk/namespaces/legislation" '
                'xmlns:m="http://www.w3.org/1998/Math/MathML"><Pnumber>399</Pnumber>' + xml + '</P1>'))
        self.assertEqual(signature('<Text>“tax”</Text>'), signature('  <Text>"tax"</Text>'))
        self.assertNotEqual(signature('<Text>an amount</Text>'), signature('<Text>anamount</Text>'))
        self.assertNotEqual(signature('<m:mfrac><m:mi>A</m:mi><m:mi>B</m:mi></m:mfrac>'),
                            signature('<m:mrow><m:mi>A</m:mi><m:mi>B</m:mi></m:mrow>'))
        self.assertNotEqual(signature('<P2><P3/></P2>'), signature('<P2/><P3/>'))

    def test_prior_numbers_and_moved_addresses(self):
        data = json.loads((audit.OUTPUT / "coverage.json").read_bytes())
        study = data["studies"][audit.TIOPA]
        self.assertEqual(study["moved"]["372"], 499)
        self.assertNotIn("375", study["moved"])
        self.assertIn(audit.TIOPA + "/section/372", study["address_reuse"])
        self.assertIn("454A", study["blocks"]["part-10"]["different_or_added"])
        counts = Counter()
        with gzip.open(audit.OUTPUT / "resolutions.jsonl.gz") as lines:
            for row in map(json.loads, lines):
                self.assertEqual(row["prior"], audit.OLD)
                self.assertEqual(row["start"], ["wholeStarted", audit.DAY])
                self.assertNotIn(row["path"], study["address_reuse"])
                counts[row["act"]] += 1
        self.assertEqual(counts, {audit.FINANCE: 9332, audit.CTA: 4292, audit.TIOPA: 8028})
        self.assertEqual(data["resolved"], counts.total())

    def test_guidance_is_tracked_separately(self):
        data = json.loads((audit.OUTPUT / "coverage.json").read_bytes())
        example = data["guidance"]["third_example"]
        self.assertEqual(example["statutory_base"] * example["rate_percent"], example["printed_result"] * 100)
        self.assertNotEqual(example["label_result"], example["printed_result"])
        with self.assertRaises(ValueError):
            audit.manual('<h4 id="example-1"></h4><h4 id="example-3"></h4><table></table>')
