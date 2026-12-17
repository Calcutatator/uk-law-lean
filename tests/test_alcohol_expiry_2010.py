import json
from copy import deepcopy
from unittest import TestCase

from audit.alcohol_expiry_2010 import (
    ACT,
    FIRST,
    FULL,
    MODEL,
    OUTPUT,
    PRIOR,
    REPEAL,
    check_original,
    check_repeal,
    check_schedule,
    proof_source,
)
from audit.bulk_inputs import digest


class AlcoholExpiryTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_two_missing_targets_one_affected_section(self):
        facts = self.result["original"]
        self.assertTrue(facts["print_matches_xml_after_space_normalisation"])
        self.assertEqual(facts["print_pdf_page"], 3)
        self.assertEqual(facts["explanations"][ACT]["paragraph"], 4)
        self.assertEqual(facts["explanations"][REPEAL]["paragraph"], 22)
        words, heading = facts["passages"], facts["heading"]
        page = "1 " + heading + " " + " ".join(
            f"({i}) {words[f'section/1/{i}']}" for i in range(1, 6)) + " 2 Minimum price of packages"
        check_original(heading, words, page)
        with self.assertRaisesRegex(ValueError, "Print and XML"):
            check_original(heading, words, page.replace("section expire", "section 2 expire"))
        for key, fragment in [("section/1/1", "section expire"), ("section/1/5", "section comes")]:
            changed = words[key].replace(fragment, fragment.replace("section", "section 2"))
            with self.assertRaisesRegex(ValueError, "reference"):
                check_original(heading, {**words, key: changed}, page.replace(words[key], changed))

    def test_no_assumed_target_or_appointment(self):
        for key in ("amending_section", "clock_section"):
            altered = deepcopy(self.result)
            altered["original"][key] = 2
            with self.assertRaisesRegex(ValueError, "missing targets"):
                proof_source(altered)
        self.result["order_2011"]["section_one_appointment_found"] = True
        with self.assertRaisesRegex(ValueError, "appointment"):
            proof_source(self.result)

    def test_schedule_column_four_preserved(self):
        rows = self.result["order_2011"]["schedule"]
        check_schedule(rows)
        self.assertEqual(len(rows), 21)
        self.assertEqual(self.result["order_2011"]["indexed_section_starts"], 15)
        self.assertIn("11(2)(a)", rows[10]["purpose"])
        with self.assertRaisesRegex(ValueError, "subjects"):
            check_schedule([{"provision": "1"}, *rows])
        rows[10]["purpose"] = ""
        with self.assertRaisesRegex(ValueError, "purpose"):
            check_schedule(rows)

    def test_ellipsis_predates_authority(self):
        end = self.result["repeal"]
        self.assertEqual(self.result["indexed_effect_counts"], {ACT: 20, REPEAL: 5, FIRST: 0, PRIOR: 0, FULL: 0})
        self.assertLess("2011-10-01", end["assent"])
        self.assertEqual(end["effective"], "2018-05-01")
        self.assertEqual(end["prior_limited_section_1"], "2017-12-06")
        old, reviewed = (self.result["display"][k] for k in ("2011-10-01", self.result["through"]))
        self.assertTrue(old["only_ellipsis"])
        self.assertEqual(old, reviewed)
        self.assertIn("1.5.2018", reviewed["commentary"])

    def test_full_scope_repeal_distinct_from_prior_limited_appointment(self):
        day = self.result["repeal"]["effective"]
        stage = {"day": day, "qualification": "whole", "result": "recordedWholeByDay",
                 "additional_scope": False, "commencing_savings": []}
        source = FULL + "/article/2"
        row = {"type": "repealed", "affected_path": ACT + "/section/1", "affecting_path": REPEAL + "/section/4",
               "savings": [], "commencement_authority_refs": [{"path": REPEAL + "/section/5/2"}],
               "stages": [{"day": "", "prospective": True}, {**stage, "commencing_refs": [{"path": source}]}]}
        start = {"type": "coming into force", "affected_path": REPEAL + "/section/4", "affecting_path": source,
                 "savings": [], "stages": [stage]}
        check_repeal(row, start, day)
        for override in ({"affecting_path": PRIOR + "/article/2"}, {"stages": [{**stage, "qualification": "qualified"}]},
                         {"savings": ["saving"]}, {"affected_path": REPEAL + "/section/1"}):
            with self.assertRaises(ValueError):
                check_repeal(row, {**start, **override}, day)
        with self.assertRaises(ValueError):
            check_repeal(row, start, self.result["repeal"]["prior_limited_section_1"])

    def test_receipt_and_generated_kernel_checks(self):
        self.assertEqual(self.result["source_hashes"], json.loads((OUTPUT / "capture.json").read_bytes()))
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["model_and_parser_hashes"][str(MODEL)], digest(MODEL))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        code, count = proof_source(self.result)
        self.assertEqual(count, 32)
        self.assertEqual((count, code), (self.result["checks"], (OUTPUT / "Checked.lean").read_text()))
