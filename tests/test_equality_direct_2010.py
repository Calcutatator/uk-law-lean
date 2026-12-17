import json
from copy import deepcopy
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.equality_direct_2010 import (
    AMEND,
    CIVIL,
    FIRST,
    INSTRUMENTS,
    MODEL,
    ORDER,
    OUTPUT,
    POSITIVE,
    SAME_SEX,
    cross_check,
    normalize,
    proof_source,
    select,
    source_pins,
)


class EqualityDirectTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_appointment_and_later_stages(self):
        self.assertEqual(self.result["dates"], {
            "appointed": "2010-10-01", "positiveActionFull": "2011-04-06", "marriageChange": "2014-03-13",
            "civilPartnerChange": "2019-12-02", "maternityChange": "2024-01-01", "reviewed": "2026-12-11"})
        controls = self.result["instruments"]
        self.assertEqual(set(controls), set(INSTRUMENTS))
        self.assertEqual([x[0] for x in controls[ORDER]["other_effects"]], ["art. 10", "art. 11(5)"])
        self.assertEqual([x[0] for x in controls[CIVIL]["other_effects"]], ["Sch. 3 para. 58"])
        for item in [FIRST, POSITIVE, SAME_SEX, AMEND]:
            self.assertEqual(controls[item], {"self_commencements": 0, "other_effects": []})

    def test_reconstructed_addresses(self):
        before, after = (self.result[k + "_clause_sha256"] for k in ("enacted", "reviewed"))
        self.assertEqual((len(before), len(after), self.result["initial_part_2_clauses"]), (96, 98, 34))
        changed = sorted(k for k in set(before) | set(after) if before.get(k) != after.get(k))
        self.assertEqual(changed, self.result["changed_addresses"])
        self.assertEqual(set(before) - set(after), {"section/13/7", "section/18/5"})
        self.assertEqual(set(after) - set(before), {
            "section/18/6/aa", "section/18/6A", "section/23/4", "schedule/9/paragraph/1/2/h"})
        for key in ["section/13/6/b", "section/18/7/a", "section/23/1"]:
            self.assertIn(key, changed)
        for key in ["section/13/2", "section/23/3", "section/24/1", "section/39/1/c",
                    "section/159/4/b", "schedule/9/paragraph/1/4"]:
            self.assertEqual(before[key], after[key])

    def test_missing_and_changed_comparison_fail_closed(self):
        expected = {"section/23/3": "civil partner", "section/23/4": "same sex"}
        for altered in [{}, {**expected, "section/23/4": "opposite sex"}, {**expected, "section/23/5": "extra"}]:
            with self.assertRaisesRegex(ValueError, "Dated text differs"):
                cross_check(expected, altered)
        self.assertNotEqual(normalize("married ... is"), normalize("married is"))
        self.assertEqual(normalize("A’s  job"), "A's job")

    def test_exact_address_selection(self):
        values = {"section/13/3": "one", "section/130/3": "two"}
        self.assertEqual(select(values, ("section/13",)), {"section/13/3": "one"})
        with self.assertRaisesRegex(ValueError, "Missing provision"):
            select(values, ("section/13", "section/24"))

    def test_seldon_is_an_interpretive_control(self):
        case = self.result["judgment"]
        self.assertEqual(case["citation"], "[2012] UKSC 16")
        self.assertIn("2006 Regulations", case["scope"])
        self.assertIn("left open", case["result"])
        self.assertEqual(set(case["paragraphs"]), {"1", "51", "55", "59", "60", "61", "62", "68", "69", "70"})

    def test_kernel_cases_and_receipt(self):
        self.assertEqual(source_pins(self.result), json.loads((OUTPUT / "capture.json").read_bytes()))
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["model_and_parser_hashes"][str(MODEL)], digest(MODEL))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        code, count = proof_source(self.result)
        self.assertEqual(code, (OUTPUT / "Checked.lean").read_text())
        self.assertEqual(count, self.result["checks"])
        self.assertEqual(code.count("by decide +kernel\n"), count)
        self.assertIn("place := .northernIreland", code)
        self.assertIn("noLess} = .noDirectOnThisBasis", code)
        self.assertIn("positiveAction := .raised policy", code)
        self.assertIn("age with age := {aim with reasonablyNecessary := .ruledOut}", code)
        changed = deepcopy(self.result)
        changed["dates"]["appointed"] = "2010-10-02"
        self.assertNotEqual(proof_source(changed)[0], code)
