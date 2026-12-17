from pathlib import Path
from unittest import TestCase

from audit import church_2011 as church
from audit.bulk_inputs import digest


class AppointmentsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.record = church.read(church.OUTPUT / "coverage.json")
        cls.inputs = church.inputs(church.OUTPUT / "sources.json")

    def test_four_original_instruments_and_unavailable_searches(self):
        r = self.record
        self.assertEqual(self.inputs.keys(), church.POWERS.keys())
        self.assertEqual(r["counts"], {church.FIRST: 10, church.REST: 2, church.MISSION: 189, church.CATHEDRALS: 73})
        self.assertEqual(r["changes_verified"], 0)
        self.assertEqual(r["no_list"], 73)
        for key, reading in r["readings"].items():
            self.assertLess(reading["made"], reading["day"])
            self.assertFalse(reading["later_changes_verified"])
            self.assertFalse(self.inputs[key]["changes"]["complete"])
            self.assertIsNone(self.inputs[key]["changes"]["total_reported"])
            for entry in r["groups"][key]:
                self.assertEqual(entry["day"], reading["day"])
        self.assertEqual(r["proof_sha256"], digest(church.OUTPUT / "Checked.lean"))
        self.assertEqual(r["capture_sha256"], digest(church.OUTPUT / "sources.json"))
        for name, sha in r["dependencies"].items():
            self.assertEqual(digest(Path(name)), sha)

    def test_mixed_section_and_remainder(self):
        fees = {r["target"]: r["day"] for item in (church.FIRST, church.REST) for r in self.record["groups"][item]}
        self.assertEqual(fees["s. 5(2)(3)"], "2011-07-01")
        self.assertEqual(fees["s. 5(1)"], "2011-10-01")
        self.assertEqual(set(fees), church.JULY | church.OCTOBER)
        self.assertNotIn("s. 5", fees)

    def test_missing_list_and_whole_measure_are_distinct(self):
        readings = self.record["readings"]
        sentence, = readings[church.CATHEDRALS]["appointment"]
        self.assertIn("following provisions", sentence)
        self.assertEqual(readings[church.MISSION]["appointment"],
                         ["The day appointed for the coming into force of the Measure is 1st July 2012."])
