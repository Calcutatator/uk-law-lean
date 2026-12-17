import json
from copy import deepcopy
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.street_trading_2010 import (
    BOURNEMOUTH,
    CONDITION,
    COUNCILS,
    MANCHESTER,
    MODEL,
    OUTPUT,
    check_act,
    proof_source,
)


class StreetTradingTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_same_conditions_but_different_councils(self):
        self.assertEqual(self.result["acts"].keys(), COUNCILS.keys())
        for item, name in COUNCILS.items():
            facts = self.result["acts"][item]
            self.assertEqual((facts["condition"], facts["council"]), (CONDITION, name))
            self.assertEqual(facts["assent"], "2010-04-08")
            self.assertEqual(facts["indexed_effects"], 0)
            self.assertIsNone(facts["specified_schedule_day"])
            self.assertFalse(facts["resolution_text_captured"])
            self.assertEqual(facts["resolution_in_force_at_review"], "unverified")

    def test_edited_condition_or_commencement_rejected(self):
        council = COUNCILS[MANCHESTER]
        words = {"section/2": "Local Government (Miscellaneous Provisions) Act 1982 (c. 30) “the council” "
                              "means the Manchester City Council;",
                 "section/3": CONDITION,
                 "section/4/1": "the provisions of Schedule 4 to the 1982 Act shall apply with the following modifications",
                 "section/4/2": "In paragraph 1(1), for the definition of “street trading”"}
        check_act(words, council)
        for override in [{"section/3": CONDITION.replace("any", "every")},
                         {"section/5": "This Act comes into force on a specified day."}]:
            with self.assertRaises(ValueError):
                check_act({**words, **override}, council)
        with self.assertRaises(ValueError):
            check_act(words, COUNCILS[BOURNEMOUTH])

    def test_reorganisation_date_distinct_from_order_start(self):
        t = self.result["transfer"]
        self.assertEqual(t["order_start"], "2018-05-26")
        self.assertEqual(t["change"], "2019-04-01")
        self.assertLess(t["regulations_start"], t["order_start"])
        self.assertLess(t["order_start"], t["change"])
        self.assertEqual(t["regulation_3_passages_matched"], 13)
        self.assertEqual(t["indexed_regulation_effects"], 126)

    def test_unverified_cannot_be_promoted_by_editorial_note(self):
        for item in COUNCILS:
            self.assertEqual(len(self.result["national"]["editorial_links"][item]), 1)
            changed = deepcopy(self.result)
            changed["acts"][item]["resolution_in_force_at_review"] = "established"
            with self.assertRaisesRegex(ValueError, "external evidence"):
                proof_source(changed)

    def test_kernel_examples_and_receipt(self):
        self.assertEqual(self.result["source_hashes"], json.loads((OUTPUT / "capture.json").read_bytes()))
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["model_and_parser_hashes"][str(MODEL)], digest(MODEL))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        code, count = proof_source(self.result)
        self.assertEqual((count, code), (self.result["checks"], (OUTPUT / "Checked.lean").read_text()))
        self.assertIn("area := .poole} = .outsideOriginalArea", code)
        self.assertIn("records := [designation], complete := false} = .condition .unverified", code)
        self.assertIn("modification {city with records := [noDate]} = .condition .unverified", code)
        self.assertIn("serviceLimb (evidenceAtReview .manchester) paid = .condition .unverified", code)
