import json
from unittest import TestCase

from audit.qualification_charges import EWN, OLD, OUTPUT, SCOT, area, pence, proof_source, roles, service


class QualificationCharges(TestCase):
    def test_pence_and_non_applicable_prices_are_distinct(self):
        self.assertEqual(pence("49.50"), 4950)
        self.assertEqual(pence("2,000"), 200000)
        self.assertEqual(pence("355 per delegate", True), 35500)
        self.assertIsNone(pence("Not applicable"))
        for invalid in ("355 per delegate", "0", "7.5", "1,23", "£58", "49.501"):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                pence(invalid)
        with self.assertRaises(ValueError):
            pence("355", True)

    def test_temporal_change_of_service_numbers(self):
        electronic = "The delivery of a statement of comparability or qualification reference statement."
        self.assertEqual(service("4.1", electronic, True), "electronicSignature")
        with self.assertRaises(ValueError):
            service("4.1", electronic, False)
        with self.assertRaises(ValueError):
            service("1.1", "A statement of comparability provided under a priority service.", True)
        self.assertEqual(service("2.2.5", "25", False), "bundle .refugee 25")

    def test_territories_are_read_individually(self):
        self.assertEqual(area("England and Wales and Northern Ireland."), ["england", "wales", "northernIreland"])
        self.assertEqual(area("Scotland only."), ["scotland"])
        with self.assertRaises(ValueError):
            area("Scotland and Scotland.")
        with self.assertRaises(ValueError):
            area("Great Britain.")

    def test_each_scottish_role_requires_the_correct_capacity(self):
        receipts = json.loads((OUTPUT / "sources.json").read_bytes())["instruments"]
        words = receipts[SCOT]["regulations"]
        roles(words, "regulation/8/1", True)
        words["regulation/8/1/c"] = ["the Secretary of State."]
        with self.assertRaises(ValueError):
            roles(words, "regulation/8/1", True)

    def test_entire_pinned_proof_regenerates_and_all_prices_match(self):
        results = json.loads((OUTPUT / "sources.json").read_bytes())
        self.assertEqual((OUTPUT / "Checked.lean").read_text(), proof_source(results))
        self.assertEqual(results["changes"]["incoming_count"], {OLD: 15, EWN: 0, SCOT: 0})
        schedules = results["instruments"]
        self.assertEqual(schedules[EWN]["rates"], schedules[SCOT]["rates"])
        self.assertEqual([len(schedules[item]["rates"]) for item in (OLD, EWN, SCOT)], [35, 37, 37])
        self.assertEqual(results["amounts"], 124)
        self.assertEqual(results["not_applicable"], 4)
        self.assertEqual(schedules[OLD]["rates"][-1]["pence"], [54500, 49500])
        self.assertEqual(schedules[SCOT]["rates"][-1]["pence"], [None, 200000])
