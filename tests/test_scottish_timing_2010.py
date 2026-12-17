import json
from pathlib import Path
from unittest import TestCase

from audit import scottish_timing_2010 as m


class ScottishTimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "sources.json").read_bytes())
        cls.acts = cls.data["acts"]

    def test_change_at_fourth_june_and_reform_itself(self):
        self.assertEqual(self.data["law"]["cutover"], "2010-06-04")
        self.assertEqual(set(self.acts), {f"asp/2010/{n}" for n in range(1, 19)})
        for n in range(1, 19):
            row = self.acts[f"asp/2010/{n}"]
            self.assertEqual(row["regime"], m.EARLY if n < 10 else m.LATE)
        reform = self.acts[m.REFORM]
        self.assertEqual(reform["day"], "2010-06-03")
        self.assertIsNone(reform["default"]["day"])
        self.assertEqual(reform["clauses"]["section/58/2"]["day"], "2010-06-04")
        self.assertIsNone(reform["clauses"]["section/58/3"]["day"])

    def test_defaults_are_provision_specific(self):
        for n, day, paths in (
            (4, "2010-03-10", ["whole"]),
            (5, "2010-03-10", m.sections(1, 2, 19, 64, 65, 66, 106, 133, 157, 165, 166, 168)),
            (9, "2010-05-26", m.sections(18)),
            (12, "2010-07-28", m.sections(5)),
            (13, "2010-08-07", m.sections(201, 202, 204, 205, 206)),
            (14, "2010-08-07", m.sections(53, 54, 57)),
            (18, "2010-12-16", m.sections(17, 18)),
        ):
            default = self.acts[f"asp/2010/{n}"]["default"]
            self.assertEqual(default["scope"], paths)
            self.assertEqual(default["day"], day)
            self.assertEqual(default["authority"], "uksi/1999/1379/schedule/1/paragraph/2/b" if n < 10
                             else "asp/2010/10/section/2/2")

    def test_later_months_do_not_change_governing_regime(self):
        for n, path, day in ((7, "4/2", "2010-06-09"), (9, "18/2", "2011-02-26"), (12, "5/2", "2010-09-27")):
            row = self.acts[f"asp/2010/{n}"]
            self.assertEqual(row["clauses"]["section/" + path]["day"], day)
            self.assertEqual(row["regime"], m.EARLY if n <= 9 else m.LATE)
        controls = self.data["earlier_order_controls"]
        self.assertEqual(len(controls["entries"]), 10)
        self.assertEqual(len(controls["definitions"]), 5)

    def test_order_making_limit_is_separate(self):
        row = self.acts["asp/2010/8"]
        limit = row["limits"]["section/134/8"]
        self.assertEqual(limit["first_permitted_making"], "2011-04-28")
        self.assertEqual(limit["scope"], [*m.sections(3, 130, 131), "schedule/2", "schedule/3"])
        self.assertIsNone(row["clauses"]["section/134/7"]["day"])
        self.assertNotIn("section/134/3", row["clauses"])
        for act in self.acts.values():
            for clock in act["clauses"].values():
                self.assertEqual(clock["day"] is None, clock["kind"] == "byAppointment")

    def test_partial_insertion_and_split_subsections(self):
        row = self.acts["asp/2010/11"]
        self.assertEqual(row["clauses"]["section/31/3"]["qualification"], "onlyInsertionOf10C")
        self.assertEqual(row["clauses"]["section/31/3"]["day"], "2010-08-01")
        self.assertEqual(row["clauses"]["section/31/5"]["day"], "2011-04-01")
        self.assertEqual(row["body"]["bands"][-2:], [[31, 1, 5, 1], [31, 6, 1, 4]])
        self.assertIn([55, 3, 1, 2], self.acts[m.REFORM]["body"]["bands"])

    def test_rejects_gaps_and_overlap(self):
        for default, clauses in (([], {}), (["section/4"], {"x": {"scope": ["whole"]}}),
                                 (["whole"], {"x": {"scope": ["section/5"]}}),
                                 ([], {"x": {"scope": ["remainder"]}, "y": {"scope": ["remainder"]}})):
            with self.assertRaises(ValueError):
                m.partition(7, default, clauses)

    def test_rejects_changed_exclusion(self):
        row = self.acts["asp/2010/13"]
        item = row["clauses"]["section/206/1"]
        with self.assertRaises(ValueError):
            m.checked_clocks(13, {"section/206/1": item["text"].replace("202", "203")}, row["day"])

    def test_exact_partition_and_totals(self):
        self.assertEqual(m.summary(self.acts), self.data["summary"])
        self.assertEqual(self.data["summary"], {"sections": 1155, "units": 1164,
                         "units_by_route": {"appointment": 982, "dated": 148, "default": 34}, "clauses": 28,
                         "appointment_clauses": 12, "acts_using_default": 7})
        for owner, row in self.acts.items():
            n = int(owner.split("/")[-1])
            self.assertEqual(m.partition(n, row["default"]["scope"], row["clauses"]), row["body"])

    def test_pins_and_reproduction(self):
        hashes = self.data["source_hashes"]
        self.assertEqual(len(hashes), 28)
        self.assertEqual(m.digest(m.ORIGINALS), self.data["intake_sha256"])
        for row in self.acts.values():
            self.assertEqual(hashes[row["original"]["url"]], row["original"]["sha256"])
        for url, sha in m.PINS.items():
            self.assertEqual(hashes[url], sha)
        for path, sha in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), sha)
        self.assertEqual(m.digest(m.OUTPUT / "Checked.lean"), self.data["proof_sha256"])
        self.assertEqual(m.proof(self.data), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
