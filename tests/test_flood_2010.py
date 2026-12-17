from unittest import TestCase

from audit.bulk_inputs import digest
from audit.flood_2010 import OUTPUT, read, reconstruct, verdict


class FloodDefinitionTests(TestCase):
    def test_inclusion_does_not_define_the_converse(self):
        self.assertIsNone(verdict(False, False, False, False))
        self.assertIsNone(verdict(True, True, None, False))
        self.assertIs(verdict(True, True, True, False), True)
        self.assertIs(verdict(True, None, True, False), True)
        self.assertIs(verdict(None, True, False, None), False)
        self.assertIs(verdict(True, True, True, True), False)

    def test_licensing_amendment_needs_each_target_once(self):
        capture = read(OUTPUT / "sources.json")
        definition = capture["water_main"]
        early = definition["2010-10-01"]
        self.assertEqual(reconstruct(early), definition[capture["as_of"]])
        for wording in (early + early, early.replace("or supplier", "or licensee")):
            with self.assertRaises(ValueError):
                reconstruct(wording)

    def test_full_decision_table_and_both_causes(self):
        data = read(OUTPUT / "sources.json")
        self.assertEqual(data["labels"], list("abcdee"))
        self.assertEqual(data["classification_cases"], {"established": 5, "ruledOut": 33, "unverified": 43})
        self.assertEqual(data["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual([x[-1] for x in data["s2_appointments"]], ["qualified", "remainder"])
