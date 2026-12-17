from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from unittest import TestCase

from audit import annual_timing_2010 as annual
from audit import remuneration_board_2010 as board
from audit.bulk_inputs import digest


class TimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = annual.read(annual.OUTPUT / "coverage.json")
        cls.acts = cls.receipt["acts"]

    def outcome(self, owner, path):
        r, = [v for v in self.acts[owner]["readings"] if v["clause"] == path]
        return r["outcome"]

    def test_exact_roster_hashes_and_unique_proof_locations(self):
        prior = annual.read(annual.ORIGINALS)
        self.assertEqual(self.acts.keys(), prior["acts"].keys())
        self.assertEqual(self.receipt["events"], {"royalAssent": 83, "approvalInCouncil": 8})
        self.assertEqual(self.receipt["default_readings"], 26)
        self.assertEqual(self.receipt["relative_conditions"], 9)
        self.assertIsNone(self.receipt["in_force_denominator"])
        counts, slots = Counter(), []
        for act, row in self.acts.items():
            self.assertEqual(row["original"], prior["acts"][act]["original"])
            self.assertEqual(row["day"], prior["acts"][act]["day"])
            self.assertTrue(row["readings"])
            for case in row["readings"]:
                result = case["outcome"]
                if result[:2] == ["dated", "commencement"]:
                    self.assertGreaterEqual(result[2], row["day"])
                counts[":".join(result[:2])] += 1
                slots.append((case["proof_file"], case["check_number"]))
        self.assertEqual(counts, self.receipt["counts"])
        self.assertEqual(sum(counts.values()), 199)
        self.assertEqual(counts["delegatedAppointment"], 71)
        self.assertEqual(counts["dated:commencement"], 102)
        self.assertEqual(len(slots), len(set(slots)))
        self.assertEqual(slots, [(f["file"], n + 1) for f in self.receipt["proofs"]
                                 if f["file"].startswith("Verified") for n in range(f["checks"])])
        for proof in self.receipt["proofs"]:
            self.assertEqual(digest(annual.OUTPUT / proof["file"]), proof["sha256"])
        for group in ("sources", "model_and_parser_hashes"):
            for name, sha in self.receipt[group].items():
                self.assertEqual(digest(Path(name)), sha, name)

    def test_scotland_distinct_routes(self):
        for n in range(1, 19):
            act = f"asp/2010/{n}"
            row = self.acts[act]
            self.assertEqual(row["regime"], "pre2010ScottishAct" if n < 10 else "scottishParliamentAct")
            if row["default_scope"]:
                d = date.fromisoformat(row["day"]) + timedelta(days=int(n >= 10))
                self.assertEqual(self.outcome(act, None)[2], str(d))
        self.assertEqual(self.outcome("asp/2010/10", "section/58/2")[2], "2010-06-04")
        self.assertEqual(self.acts["asp/2010/11"]["qualifications"]["section/31/3"], "onlyInsertionOf10C")

    def test_devolution_is_not_assent(self):
        self.assertEqual(self.outcome("nia/2010/8", None), ["dated", "commencement", "2010-03-26"])
        self.assertEqual(self.outcome("nia/2010/8", "section/1/2"), ["dated", "temporalApplication", "2010-04-12"])

    def test_welsh_approval_and_notice(self):
        for owner, row in self.acts.items():
            if owner.startswith("mwa/"):
                self.assertEqual(row["event"], "approvalInCouncil")
                self.assertEqual(set(row["welsh_authority_text"]),
                                 {r["clause"] for r in row["readings"]} | row["qualifications"].keys())
        self.assertEqual(self.outcome(board.ACT, "section/20/2")[2], "2010-07-22")
        self.assertEqual(self.outcome(board.ACT, "section/20/3")[2], "2010-09-24")
        b = self.receipt["references"]["board"]
        self.assertEqual(sorted(b["initial_sections"] + b["remaining_sections"]), list(range(1, 21)))
        self.assertEqual(b["sha256"], board.SHA256)
        self.assertEqual(len(b["appointments"]), 5)

    def test_reject_incomplete_or_contradictory_notice(self):
        sample = """In accordance with section 20(4) of that Measure I hereby give notice
National Assembly for Wales Commission has now appointed the members
o A – Chairman
o B
o C
o D
o E
By reason of the laying of this notice all provisions other than those already in force
come into force on the 24 September 2010 (the day after that on which this notice was laid)
Claire Clancy Chief Executive and Clerk of the Assembly 23 September 2010"""
        self.assertEqual(board.read_notice(sample)["laid"], "2010-09-23")
        for old, new in (("o E", "o B"), ("o C", ""), ("Chairman", "Other"), ("Clerk", "Author"),
                         ("24 September", "25 September"), ("20(4)", "20(3)")):
            with self.subTest(change=old), self.assertRaises(ValueError):
                board.read_notice(sample.replace(old, new))

    def test_finance_dates_and_conditions(self):
        self.assertEqual(self.outcome("ukpga/2010/12", "section/1/1"),
                         ["dated", "temporalApplication", "2009-12-16"])
        self.assertEqual(self.outcome("ukpga/2010/4", "section/1184/1")[2], "2010-04-01")
        self.assertEqual(self.outcome("ukpga/2010/4", "section/1184/2")[2], "2010-03-03")
        self.assertEqual(self.acts["ukpga/2010/33"]["default_scope"], ["residueOnly"])
        self.assertIn("schedule/1/paragraph/30/1", self.acts["ukpga/2010/13"]["relative_conditions"])
        self.assertEqual(self.outcome("ukpga/2010/33", "schedule/14/paragraph/2/4"),
                         ["dated", "deemedCommencement", "2006-04-06"])

    def test_delegation_and_time_of_day(self):
        flood = self.acts["ukpga/2010/29"]["readings"]
        self.assertEqual(len(flood), 11)
        self.assertEqual([x["clause"][-1] for x in flood if x["rule"]["value"] == "Welsh Ministers"], list("cegi"))
        self.assertEqual(self.outcome("ukpga/2010/29", "section/49/3/k")[2], "2010-04-08")
        self.assertEqual(self.acts["ukpga/2010/2"]["instant_unverified"], ["section/3/2"])
        for n in (2, 3):
            self.assertEqual(self.outcome(f"ukla/2010/{n}", "section/3"), ["eventUnobserved"])

    def test_announcement_change_and_charge_can_differ(self):
        self.assertEqual(self.outcome("ukpga/2010/31", "section/4/4"), ["dated", "commencement", "2010-07-27"])
        self.assertEqual(self.outcome("ukpga/2010/31", "section/4/2"), ["dated", "temporalApplication", "2011-01-04"])
        self.assertEqual(self.receipt["references"]["premium_tax"]["versions"]["2010-07-26"]["higher"], "17.5")

    def test_amendment_clocks_and_actor(self):
        self.assertEqual(self.acts["ukpga/2010/13"]["express_times"]["section/10/2"], "18:00:00")
        self.assertEqual(self.outcome("ukpga/2010/13", "section/39/3/a"), ["dated", "commencement", "2010-09-24"])
        self.assertEqual(self.outcome("ukpga/2010/13", "section/39/3/b"), ["dated", "temporalApplication", "2010-09-24"])
        self.assertEqual(self.outcome("ukpga/2010/13", "section/35/2"), ["delegatedAppointment"])
        rule, = [a["rule"] for a in self.acts["ukpga/2010/17"]["readings"] if a["clause"] == "section/59/3"]
        self.assertEqual(rule["value"], "Scottish Ministers")

    def test_sunsets(self):
        event = self.receipt["references"]["debt_relief"]
        self.assertEqual(event["commencement"], self.outcome("ukpga/2010/22", "section/10/1")[2])
        self.assertLess(event["effective"], event["initial_sunset_displaced"])
        self.assertEqual(self.outcome("ukpga/2010/37", "section/4/4"), ["dated", "conditionalExpiry", "2011-12-16"])
