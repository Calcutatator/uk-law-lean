from collections import Counter
from unittest import TestCase

from audit import originals_2010 as stage


class Originals2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = stage.read(stage.OUTPUT / "coverage.json")
        cls.acts = cls.data["acts"]

    def test_inventory_and_hashes(self):
        self.assertEqual(self.data["registrations"], 91)
        self.assertEqual(Counter(k.split("/")[0] for k in self.acts), stage.COUNTS)
        self.assertEqual(self.data["original_english_addresses"], sum(r["address_count"] for r in self.acts.values()))
        self.assertIsNone(self.data["in_force_denominator"])
        self.assertEqual(self.data["source_sha256"], stage.digest(stage.OUTPUT / "sources.json"))
        self.assertEqual(self.data["proof_sha256"], stage.digest(stage.OUTPUT / "Checked.lean"))
        self.assertEqual(stage.proof(self.acts), (stage.OUTPUT / "Checked.lean").read_text())

    def test_welsh_approval_and_passage_are_different_questions(self):
        rows = [r for r in self.acts.values() if "welsh" in r]
        self.assertEqual(len(rows), 8)
        self.assertEqual(sum(r["welsh"]["both_passage_dates"] for r in rows), 7)
        self.assertEqual(sum(r["catalogue_date"] != r["day"] for r in rows), 7)
        for r in rows:
            v = r["welsh"]["editions"]
            self.assertEqual(v["original"]["preamble_dates"]["approved_in_council"], r["day"])
            self.assertEqual(v["original_cy"]["preamble_dates"]["approved_in_council"], r["day"])

    def test_welsh_missing_year_remains_unknown(self):
        item = "mwa/2010/1"
        versions = self.acts[item]["welsh"]["editions"]
        raw = versions["original_cy"]["preamble"]
        expected = stage.exceptional_dates(item, raw)
        self.assertIsNone(expected["passed"])
        self.assertEqual(expected["approved_in_council"], "2010-02-10")
        self.assertEqual(versions["original"]["preamble_dates"]["passed"], "2009-11-10")
        for changed in ("10 Tachwedd 2009", "10 Tachwedd 2010", "11 Tachwedd"):
            with self.assertRaises(ValueError):
                stage.exceptional_dates(item, raw.replace("10 Tachwedd", changed))

    def test_measure_seven_reading_is_confined_to_the_recorded_form(self):
        item = "mwa/2010/7"
        raw = self.acts[item]["welsh"]["editions"]["original_cy"]["preamble"]
        self.assertEqual(stage.exceptional_dates(item, raw),
                         {"passed": "2010-11-02", "approved_in_council": "2010-12-15"})
        for altered in (raw.replace("an Ei Chyngor", "yn Ei Chyngor"), raw.replace("15 Rhagfyr", "12 Rhagfyr")):
            with self.assertRaises(ValueError):
                stage.exceptional_dates(item, altered)
