import json
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import welsh_timing_2010 as m


class WelshTiming2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        cls.acts = cls.data["acts"]

    def test_partial_ministers_and_introducing_section_never_bound(self):
        row = self.acts[m.CHILDREN]
        early, immediate = m.bindings(m.CHILDREN, self.data)
        self.assertEqual(early["roots"], m.sections(1, 3, 74, 75, 76))
        self.assertEqual(early["day"], "2010-04-10")
        self.assertEqual(immediate["roots"], ["schedule/1/paragraph/19", "schedule/1/paragraph/20"])
        self.assertEqual(immediate["day"], "2010-02-10")
        self.assertEqual(row["effect_check"]["withheld"], ["s. 2", "s. 72"])
        self.assertNotIn("schedule/1", row["clocks"])

    def test_complete_remainders_and_order_boundaries(self):
        for number in (2, 3):
            clause, = m.bindings(f"mwa/2010/{number}", self.data)
            self.assertEqual(clause["roots"], m.sections(17, 18, 19))
        self.assertEqual(m.bindings("mwa/2010/5", self.data), [])
        self.assertEqual(self.acts["mwa/2010/6"]["addresses_withheld"], 0)
        waste, = m.bindings(m.WASTE, self.data)
        self.assertEqual(waste["day"], "2011-02-15")
        self.assertIn("schedule", waste["roots"])
        self.assertIn("section/9", waste["roots"])
        self.assertNotIn("section/3", waste["roots"])
        for owner, row in self.acts.items():
            for record in row["bindings"]:
                self.assertEqual(set(record), {"clause", "day", "basis", "roots"})
                self.assertEqual(record["basis"], "enactedClause")
                self.assertTrue(record["clause"].startswith(owner + "/section/"))
                self.assertNotIn(record["clause"], row["orders_required"])

    def test_board_schedules_and_notice(self):
        row = self.acts[m.board.ACT]
        first, later = row["bindings"]
        self.assertEqual(first["day"], "2010-07-22")
        self.assertEqual(first["roots"][-2:], ["schedule/1", "schedule/2"])
        self.assertEqual(later["day"], "2010-09-24")
        self.assertEqual(later["roots"][-1], "schedule/3")
        self.assertEqual(self.data["notice"]["laid"], "2010-09-23")
        self.assertEqual(self.data["notice"]["sha256"], m.board.SHA256)
        self.assertEqual(row["effect_check"]["compared"], 47)
        self.assertEqual(row["addresses_withheld"], 0)

    def test_mental_health_power_only_and_split_section(self):
        row = self.acts[m.MENTAL]
        self.assertEqual(set(row["clocks"]), set(m.sections(49, 50, 51, 52, "53/2", "53/3", "53/4", 55, 56)))
        self.assertEqual(row["bindings"][0]["day"], "2011-02-15")
        for path in m.sections(*m.POWERS, 53, "53/1", 54):
            self.assertNotIn(path, row["clocks"])
        self.assertEqual(len(row["effect_check"]["withheld"]), 10)

    def test_rejects_mixed_parent_and_descendant(self):
        paths = {"section/53", "section/53/1", "section/53/2"}
        good = [{"roots": ["section/53/2"]}]
        self.assertEqual(m.check_bindings(paths, paths, good), 1)
        with self.assertRaises(ValueError):
            m.check_bindings(paths, paths, [*good, {"roots": ["section/53"]}])
        with self.assertRaises(ValueError):
            m.check_bindings(paths, paths, [{"roots": ["section/53/3"]}])

    def test_timing_subset_stable_outside_measures(self):
        annual = json.loads(m.TIMING.read_bytes())
        before = m.subset(annual)
        annual["acts"]["ukpga/2010/1"] = {}
        annual["acts"][m.MENTAL]["readings"][0]["check_number"] = 100
        self.assertEqual(m.subset(annual), before)
        wrong = deepcopy(annual)
        wrong["references"]["board"]["laid"] = "2010-09-22"
        with self.assertRaises(ValueError):
            m.subset(wrong)
        annual["acts"][m.MENTAL]["readings"][0]["outcome"][-1] = "2011-02-16"
        with self.assertRaises(ValueError):
            m.subset(annual)

    def test_receipt_and_generated_evidence(self):
        self.assertEqual(self.data["totals"], {"original_addresses": 2070, "addresses_bound": 495,
                         "addresses_withheld": 1575, "bindings": 9, "roots": 72, "order_clauses": 6,
                         "compared_effects": 95, "qualified_effects": 12})
        self.assertEqual(len(self.data["sources"]), 27)
        self.assertIsNone(self.data["in_force_denominator"])
        self.assertEqual(self.data["welsh_timing_sha256"], m.SUBSET)
        for path, sha in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), sha)
        path = m.OUTPUT / "Checked.lean"
        self.assertEqual(m.digest(path), self.data["proof_sha256"])
        self.assertEqual(path.read_text(), m.proof(self.data))
        self.assertEqual((m.OUTPUT / "README.md").read_text(), m.report(self.data))
