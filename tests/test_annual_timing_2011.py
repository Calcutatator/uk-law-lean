from collections import Counter
from copy import deepcopy
from datetime import date
from pathlib import Path
from unittest import TestCase

from audit import annual_timing_2011 as annual
from audit import investments_2011 as funds
from audit.bulk_inputs import digest


class OriginalTimingTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.root = annual.ROOT / "primary-timing"
        cls.receipt = annual.read(cls.root / "coverage.json")
        cls.acts = cls.receipt["acts"]

    def outcome(self, owner, clause):
        match, = [r for r in self.acts[owner]["readings"] if r["clause"] == clause]
        return match["outcome"]

    def test_roster_and_proof_bindings(self):
        r = self.receipt
        self.assertEqual(len(self.acts), 80)
        self.assertEqual(r["series"], {"asp": 16, "mwa": 7, "nia": 29, "ukcm": 3, "ukpga": 25})
        self.assertEqual(r["events"], {"royalAssent": 73, "approvalInCouncil": 7})
        self.assertIsNone(r["in_force_denominator"])
        self.assertEqual(r["default_readings"], 8)
        self.assertEqual(r["unparsed_passages"], 12)
        counts, slots = Counter(), []
        for act in self.acts.values():
            for case in act["readings"]:
                counts[":".join(case["outcome"][:2])] += 1
                slots.append((case["proof_file"], case["check_number"]))
                if case["outcome"][:2] == ["dated", "commencement"]:
                    self.assertGreaterEqual(case["outcome"][2], act["day"])
        self.assertEqual(sum(counts.values()), 159)
        self.assertEqual(counts, r["counts"])
        self.assertEqual(len(set(slots)), len(slots))
        self.assertEqual(slots, [(f["file"], n+1) for f in r["proofs"] if f["file"].startswith("Verified")
                                 for n in range(f["checks"])])
        self.assertEqual(r["proofs"][-1]["checks"], 82)
        for proof in r["proofs"]:
            self.assertEqual(digest(self.root / proof["file"]), proof["sha256"])
        for key in ("sources", "model_and_parser_hashes"):
            for file, sha in r[key].items():
                self.assertEqual(digest(Path(file)), sha, file)

    def test_approval_is_the_welsh_anchor(self):
        bilingual = annual.read(annual.WELSH / "coverage.json")["measures"]
        for owner, reviewed in bilingual.items():
            row = self.acts[owner]
            self.assertEqual(row["day"], reviewed["original_dates"]["approved_in_council"])
            self.assertNotEqual(row["day"], reviewed["catalogue_creation_date"])
            self.assertEqual(set(row["welsh_authority_text"]), {r["clause"] for r in row["readings"]})
        self.assertEqual(self.outcome("mwa/2011/2", "section/11")[-1], "2011-05-16")
        self.assertEqual(self.outcome("mwa/2011/6", "section/16/1")[-1], "2014-10-01")
        self.assertEqual(self.outcome("mwa/2011/6", "section/16/2")[-1], "2011-07-10")

    def test_statutory_defaults_and_qualifications(self):
        self.assertEqual(self.outcome("asp/2011/4", None)[-1], "2011-03-17")
        self.assertEqual(self.outcome("nia/2011/14", None)[-1], "2011-03-22")
        self.assertEqual(self.outcome("ukpga/2011/2", None)[-1], "2011-03-16")
        self.assertEqual(self.outcome("ukpga/2011/2", "section/5/3"), ["dated", "temporalApplication", "2010-11-23"])
        self.assertEqual(self.outcome("asp/2011/8", "section/33/2"), ["dated", "fallback", "2012-10-01"])
        self.assertEqual(self.outcome("ukpga/2011/7", "section/4/3"), ["dated", "earliestAppointment", "2011-10-12"])
        self.assertEqual(self.outcome("ukpga/2011/9", "section/1/3"), ["eventUnobserved"])

    def test_pensions_deeming_is_distinct_from_commencement(self):
        days = self.receipt["references"]["pensions"]
        self.assertEqual(days["section29_actual"], "2014-07-24")
        for subsection, day in ((7, "1997-01-01"), (8, "2010-07-05")):
            self.assertEqual(self.outcome("ukpga/2011/19", f"section/29/{subsection}"),
                             ["dated", "deemedCommencement", day])

    def test_derivation_uses_the_appointment(self):
        self.assertEqual(self.receipt["references"]["tourism"]["trigger"], "2011-04-11")
        self.assertEqual(self.outcome("nia/2011/3", "section/6/3"), ["dated", "commencement", "2014-04-11"])
        self.assertEqual(self.outcome("nia/2011/3", "section/6/4"), ["delegatedAppointment"])

    def test_first_sunday_excludes_passing_day(self):
        self.assertEqual(funds.sunday_after(date(2011, 7, 19)), date(2011, 7, 24))
        self.assertEqual(funds.sunday_after(date(2011, 7, 24)), date(2011, 7, 31))
        self.assertEqual(funds.sunday_after(date(2011, 12, 31)), date(2012, 1, 1))
        self.assertEqual(self.outcome(funds.ACT, "section/84/4")[-1], "2011-07-24")
        editions = self.receipt["references"]["funds"]["target_editions"]
        self.assertNotIn("5C", editions["2011-07-23"]["clauses"])
        self.assertEqual(editions["2011-07-24"]["clauses"], editions["2026-12-11"]["clauses"])

    def test_missing_qualification_fails(self):
        rows = deepcopy(self.acts)
        for row in rows.values():
            for case in row["readings"]:
                case["outcome"] = tuple(case["outcome"])
        annual.conditions(rows)
        rows["asp/2011/2"]["authority_text"]["section/80/3"] = "Different days may be appointed."
        with self.assertRaisesRegex(ValueError, "Condition changed"):
            annual.conditions(rows)
