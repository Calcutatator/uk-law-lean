import json
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.welsh_school_funding import PARENT, amended_text, proof_text, table


class WelshFundingTests(TestCase):
    def setUp(self):
        self.path = PARENT / "school-funding"
        self.data = json.loads((self.path / "sources.json").read_bytes())

    def test_deadlines_reproduce_across_the_2028_leap_year(self):
        proof, count = proof_text(self.data)
        self.assertEqual(count, self.data["checks"])
        self.assertEqual(proof, (self.path / "Checked.lean").read_text())
        self.assertEqual(digest(self.path / "Checked.lean"), self.data["proof_sha256"])
        self.assertIn("2028, 7, 31", proof)
        self.assertIn("2028, 7, 30", proof)

    def test_incomplete_or_additional_2010_amendment_needs_review(self):
        with self.assertRaises(ValueError):
            amended_text({}, {}, {})
        with self.assertRaises(ValueError):
            amended_text({}, {"regulation/13/2/a": ("text",)}, {})

    def test_translation_cannot_silently_extend_partial_revocation(self):
        words, cy = ["heading"], ["pennawd"]
        for row in self.data["revocations"]:
            words.extend((row["title"], row["number"], row["extent"]))
            cy.extend((row["welsh_title"], row["number"], row["welsh_extent"]))
        path = "schedule/1/paragraph/1"
        self.assertEqual(table({path: words}, {path: cy}), self.data["revocations"])
        cy[9] = "Yn llwyr"
        with self.assertRaises(ValueError):
            table({path: words}, {path: cy})
