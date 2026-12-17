from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import scottish_timing_2009 as m


class ScottishTimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "sources.json")
        cls.acts = cls.data["acts"]

    def unit(self, n, section, sub=0):
        (record,) = [
            x
            for x in self.data["directions"][f"asp/2009/{n}"]
            if (x["section"], x["subsection"]) == (section, sub)
        ]
        return record

    def test_inventory_and_partition(self):
        self.assertEqual(list(self.acts), m.ACTS)
        totals = self.data["summary"]
        self.assertEqual((totals["sections"], totals["units"], totals["clauses"]), (341, 353, 20))
        self.assertEqual(
            totals["units_by_route"], {"mixed": 2, "dated": 36, "default": 31, "order": 275, "event": 9}
        )
        for i, k in enumerate(m.ACTS, 1):
            row = self.acts[k]
            self.assertEqual(row["body"], m.partition(i, row["default"]["scope"], row["clauses"]))

    def test_defaults_are_preserved_1999_clocks(self):
        self.assertEqual(self.data["law"]["cutover"], "2010-06-04")
        self.assertEqual(len(self.data["earlier_changes"]["entries"]), 10)
        self.assertEqual(len(self.data["earlier_changes"]["definitions"]), 5)
        for act in self.acts.values():
            self.assertEqual(act["regime"], "pre2010ScottishAct")
            if act["default"]["scope"]:
                self.assertEqual(act["day"], act["default"]["day"])
                self.assertEqual(act["default"]["authority"], "uksi/1999/1379/schedule/1/paragraph/2/b")
        self.assertEqual(self.acts[m.ACTS[1]]["default"]["scope"], ["whole"])
        self.assertEqual(self.acts[m.ACTS[1]]["default"]["day"], "2009-03-10")
        self.assertEqual(self.acts[m.ACTS[2]]["clauses"]["section/15/2"]["day"], "2009-10-01")

    def test_reject_whole_intro_and_overlap(self):
        row = self.acts[m.ACTS[0]]
        self.assertEqual(row["limits"]["remaining"], "2009-09-01")
        self.assertEqual(row["limits"]["assent"], "2009-02-25")
        clauses = deepcopy(row["clauses"])
        clauses["section/5/1"]["scope"].append("section/1/1")
        with self.assertRaisesRegex(ValueError, "mixed"):
            m.partition(1, [], clauses)
        with self.assertRaisesRegex(ValueError, "overlapping"):
            m.partition(1, ["section/3"], row["clauses"])

    def test_appointment_reconciliation(self):
        records = self.data["summary"]
        self.assertEqual((records["commencement_orders"], records["other_instruments"]), (13, 2))
        self.assertEqual(records["coming_into_force_records"], 374)
        self.assertEqual(records["index_labels"], {"whole": 367, "qualified": 6, "remainder": 1})
        self.assertEqual(
            records["directions"],
            {"named": 172, "pilotOnly": 3, "untraced": 13, "staged": 5, "remainder": 81, "purposeOnly": 1},
        )
        self.assertEqual(self.data["directions"], m.directions(self.acts, self.data["orders"]))

    def test_health_board_conditions(self):
        result = self.data["pilot"]
        self.assertIsNone(result["exact_first_trigger"])
        self.assertEqual(result["day_if_first_trigger"], "2013-12-31")
        self.assertEqual(
            result["sole_schedule"], ["asp/2009/5/schedule/paragraph/1", "asp/2009/5/schedule/paragraph/2"]
        )
        self.assertEqual(self.unit(5, 2)["direction"], "pilotOnly")
        self.assertEqual(self.unit(5, 8)["direction"], "untraced")
        self.assertEqual(self.unit(5, 8)["days"], [])
        self.assertIsNone(self.acts[m.ACTS[4]]["clauses"]["section/11/3"]["day"])

    def test_flood_stages(self):
        self.assertEqual(self.unit(6, 79)["days"], ["2009-11-26", "2010-12-24", "2011-06-01"])
        self.assertEqual(self.unit(6, 82)["days"], ["2009-11-26", "2010-12-24"])
        self.assertEqual(self.unit(6, 96)["days"], ["2009-11-26", "2010-12-24"])
        self.assertEqual(
            [x["section"] for x in self.data["directions"][m.ACTS[5]] if x["direction"] == "untraced"],
            [42, 62, 63, 64, 84, 85, 86, 87, 88, 89, 90],
        )

    def test_general_words_vs_individual_entries(self):
        self.assertEqual(self.unit(4, 4, 2)["days"], ["2009-06-17"])
        self.assertIsNone(self.unit(4, 4, 3)["trace"][0]["label"])
        self.assertIsNone(self.unit(9, 15)["trace"][0]["label"])
        self.assertEqual(self.unit(9, 15)["days"], ["2010-12-01"])
        self.assertEqual(self.unit(9, 53)["days"], ["2010-12-01", "2013-12-16"])
        self.assertEqual(
            [r["subsection"] for r in self.data["directions"][m.ACTS[8]] if r["section"] == 1], [1, 2, 3]
        )

    def test_only_unique_substitution_in_order_succeeds(self):
        evidence = self.data["education"]
        versions = evidence["versions"]
        initial = versions["2010-11-13"]["tokens"]
        result = versions["2010-11-14"]["tokens"]
        first, second = evidence["edits"]
        self.assertEqual([first["path"], second["path"]], ["section/19/2", "section/18/2"])

        def single(body, edit):
            k = len(edit["old"])
            (i,) = [index for index in range(len(body)) if body[index : index + k] == edit["old"]]
            return body[:i] + edit["new"] + body[i + k :]

        self.assertEqual(single(single(initial, first), second), result)
        with self.assertRaises(ValueError):
            single(single(initial, second), first)
        with self.assertRaises(ValueError):
            single(initial + initial, first)
        with self.assertRaisesRegex(ValueError, "drops text"):
            m.tokens("or (iv) @")

    def test_climate_limit_is_not_a_designation(self):
        row = self.acts[m.ACTS[11]]
        self.assertIsNone(row["limits"]["designation_day"])
        self.assertIsNone(row["clauses"]["section/100/3"]["day"])
        self.assertEqual(row["limits"]["section/100/2"]["latest_appointment"], "2011-02-04")
        self.assertEqual(self.unit(12, 44)["days"], ["2011-01-01"])
        self.assertEqual(self.unit(12, 99)["direction"], "purposeOnly")
        self.assertEqual(self.unit(12, 25)["direction"], "untraced")

    def test_proof_reproduces_and_reacts_to_mutation(self):
        proof = (m.OUTPUT / "Checked.lean").read_text()
        self.assertEqual(m.proof(self.data), proof)
        altered = deepcopy(self.data)
        altered["directions"]["asp/2009/5"][0]["direction"] = "named"
        self.assertNotEqual(m.proof(altered), proof)
        self.assertEqual(proof.count(" := by decide +kernel"), 177)

    def test_receipt_files_and_dependencies(self):
        c = m.read(m.OUTPUT / "coverage.json")
        self.assertEqual(c["source_count"], 72)
        self.assertIsNone(c["in_force_denominator"])
        for path, sha in (c["inputs"] | c["code"]).items():
            self.assertEqual(m.digest(Path(path)), sha, path)
        for name, sha in c["outputs"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), sha, name)
