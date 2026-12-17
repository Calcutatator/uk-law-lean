import json
from pathlib import Path
from unittest import TestCase

from audit import annual_timing_2012 as timing
from audit.bulk_inputs import digest


class AnnualTimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.root = timing.ROOT / "primary-timing"
        cls.receipt = json.loads((cls.root / "coverage.json").read_bytes())
        cls.acts = cls.receipt["acts"]

    def readings(self, act, clause):
        return [r for r in self.acts[act]["readings"] if r["clause"] == clause]

    def test_hashes_and_roster(self):
        self.assertEqual(self.acts.keys(), json.loads(timing.ORIGINALS.read_bytes())["acts"].keys())
        self.assertEqual(digest(timing.ORIGINALS), timing.CAPTURE)
        self.assertEqual(len(self.acts), 44)
        self.assertEqual(sum(self.receipt["counts"].values()), 118)
        self.assertEqual(sum(p["checks"] for p in self.receipt["proofs"] if p["file"].startswith("Verified")), 118)
        self.assertTrue(all(a["readings"] for a in self.acts.values()))
        self.assertIsNone(self.receipt["in_force_denominator"])
        for path, sha in self.receipt["model_and_parser_hashes"].items():
            self.assertEqual(digest(Path(path)), sha)
        for proof in self.receipt["proofs"]:
            self.assertEqual(digest(self.root / proof["file"]), proof["sha256"])

    def test_default_is_distinct_from_the_olympic_suspension(self):
        self.assertEqual({act for act in self.acts if self.readings(act, None)}, timing.DEFAULTS)
        self.assertEqual(self.readings("ukpga/2012/12", None)[0]["outcome"], ["dated", "commencement", "2012-05-01"])
        invalid = dict(self.acts["ukpga/2012/12"], readings=[])
        with self.assertRaises(ValueError):
            timing.refine(invalid, {"section/3": "This Act comes into force on a specified day."}, None, {}, [], {})

    def test_leap_day_and_other_provisions(self):
        early, = self.readings("nia/2012/1", "section/7/1")
        later, = self.readings("nia/2012/1", "section/7/2")
        self.assertEqual(early["outcome"][-1], "2012-02-29")
        self.assertEqual(later["outcome"][-1], "2012-04-01")
        self.assertFalse(set(early["included"]) & set(later["included"]))
        self.assertEqual(set(early["included"] + later["included"]), set(timing.sections(*range(1, 9))))

    def test_historical_dates_do_not_start_the_parent_act(self):
        deemed, = self.readings("nia/2012/3", "section/27/5")
        self.assertEqual(deemed["outcome"], ["dated", "deemedCommencement", "1997-01-01"])
        self.assertFalse(deemed["included"])
        conditional, = self.readings("nia/2012/3", "section/27/6")
        self.assertEqual(conditional["candidate_days"], ["2008-12-15", "2010-07-05"])
        self.assertEqual(conditional["outcome"], ["eventUnobserved"])
        limitation, = self.readings("ukpga/2012/5", "section/108/4")
        self.assertEqual(limitation["outcome"], ["dated", "deemedCommencement", "1981-05-01"])
        self.assertIn("earlier proceedings", limitation["subject"])

    def test_case_conditions_remain_open(self):
        definition, = self.readings("ukpga/2012/9", "section/25/9")
        self.assertEqual(definition["outcome"], ["dated", "temporalApplication", "2013-10-31"])
        self.assertFalse(definition["included"])
        trigger, = self.readings("ukpga/2012/14", "schedule/24/paragraph/28/1")
        self.assertEqual(trigger["outcome"], ["eventUnobserved"])
        self.assertIsNone(self.receipt["references"]["tax_condition"]["legally_satisfied"])
        self.assertEqual(self.receipt["references"]["orders"]["uksi/2013/1813"]["unique_entries"], 20)

    def test_joint_appointment_and_london_sequence(self):
        direct, by_order = self.readings("ukcm/2012/1", "section/3/2")
        self.assertEqual(direct["included"], ["section/2", "section/3"])
        self.assertEqual(by_order["outcome"], ["delegatedAppointment"])
        self.assertEqual(by_order["included"], ["section/1"])
        act, rest = self.readings("ukla/2012/2", "section/1/3")
        self.assertEqual(act["excluded"], rest["included"])
        self.assertEqual(act["outcome"][-1], "2012-05-27")
        self.assertEqual(rest["outcome"], ["dated", "deemedCommencement", "2012-05-27"])

    def test_change_inventory_keeps_the_church_instrument_separate(self):
        inventory = self.receipt["effect_inventory"]
        self.assertEqual(self.acts.keys(), inventory["by_act"].keys())
        self.assertEqual(sum(inventory["by_act"].values()), 8134)
        self.assertEqual(sum(inventory["types"].values()), 8134)
        self.assertEqual(inventory["types"]["coming into force"], 5599)
        self.assertEqual(len(set(inventory["candidate_instruments"])), 121)
        self.assertEqual(inventory["other_cited_authorities"], {"ukci/2013/1": 1})
        church = self.receipt["references"]["church"]
        self.assertEqual(church["published_day"], church["day"])
        self.assertFalse(church["later_changes_verified"])
