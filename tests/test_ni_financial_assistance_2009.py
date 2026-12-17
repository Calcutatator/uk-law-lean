import json
from pathlib import Path
from unittest import TestCase

from audit import ni_financial_assistance_2009 as ni


class NIFinancialAssistanceTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(ni.REVIEW.read_bytes())
        cls.journal = json.loads((ni.OUTPUT / "journal.json").read_bytes())

    def test_direct_commencement_and_change(self):
        self.assertEqual(self.data["assent"], "2009-02-04")
        self.assertEqual(self.data["operation"], "2009-02-05")
        self.assertEqual(len(self.data["clause_hashes"]), 48)
        self.assertEqual(self.data["changed_addresses"], ["section/5"])
        self.assertEqual(self.data["later"], {"limited": "2015-02-13", "general": "2015-04-01", "renamed": "2016-05-08"})

    def test_substitute_only_the_statutory_undertaker_reference(self):
        w = {"section/5": "before " + ni.OLD + " after", "section/1/1": "unchanged"}
        self.assertEqual(ni.revised(w), {"section/5": "before " + ni.NEW + " after", "section/1/1": "unchanged"})
        for value in [ni.NEW, ni.OLD + ni.OLD]:
            with self.assertRaises(ValueError):
                ni.revised({"section/5": value})

    def test_different_routes(self):
        e, n = [self.data["routes"][k] for k in ("exceptional", "objectiveNeed")]
        self.assertEqual((e["section"], e["purpose"], e["months"]), (1, "b", 3))
        self.assertEqual((n["section"], n["purpose"], n["months"]), (2, "a", 6))
        self.assertIn("negative resolution", e["scrutiny"])
        self.assertIn("approved by a resolution", n["scrutiny"])

    def test_reject_changed_route(self):
        s = ni.OfficialSources(ni.CACHE / "official", offline=True)
        try:
            w = ni.words(s.document(ni.ACT, "enacted"))
        except FileNotFoundError:
            self.skipTest("Requires archived enacted Act")
        self.assertEqual(ni.routes(w), self.data["routes"])
        for key, old, new in [("1/2", "3 months", "6 months"), ("2/2", "(1)(a)", "(1)(b)"),
                              ("1/5", "negative", "affirmative"), ("2/6", "before", "after"),
                              ("2/7", "must be in writing", "may be oral")]:
            address = "section/" + key
            with self.assertRaises(ValueError):
                ni.routes({**w, address: w[address].replace(old, new)})

    def test_two_instruments_one_determination(self):
        cases = self.data["instruments"]
        self.assertEqual({e["determination"] for e in cases.values()}, {"2024-12-17"})
        self.assertEqual((cases[ni.EXAMPLE]["made"], cases[ni.EXAMPLE]["operation"]), ("2025-02-10", "2025-03-03"))
        self.assertEqual((cases[ni.UPDATE]["made"], cases[ni.UPDATE]["operation"]), ("2025-03-07", "2025-03-18"))
        self.assertTrue(all("Executive Office approves" in e["preamble"] for e in cases.values()))

    def test_implementation_controls(self):
        controls = self.data["controls"]
        self.assertTrue(all(feed["complete"] for feed in controls["feeds"].values()))
        self.assertEqual(len(controls["feeds"]), 8)
        self.assertEqual(len(controls["regulation_starts"][ni.EXAMPLE]), 12)
        self.assertEqual(len(controls["regulation_starts"][ni.UPDATE]), 2)
        self.assertEqual(set(controls["payment_changes"]), {"2(2)(b)", "2(3)(b)(iv)", "2(3)(c)", "2(3)(d)"})

    def test_retained_article(self):
        w = self.data["wording"]
        self.assertEqual(w["address"], "nisr/2025/23/schedule/1/paragraph/2/3/c")
        self.assertEqual((w["day"], w["dated_day"]), ("2025-03-18", "2026-12-11"))
        self.assertEqual((w["print"]["pdf_page"], w["amending_print"]["pdf_page"]), (4, 1))
        self.assertEqual(ni.reconstruct(w["before"], w["direction"]), (w["replaced"], w["replacement"], w["literal"]))
        self.assertIn("link to the Northern Ireland,", w["after"])
        self.assertEqual(w["literal"], w["after"].replace("and .", "and."))
        for bad in [w["before"].replace("United Kingdom", "UK"), w["before"] + w["before"]]:
            with self.assertRaises(ValueError):
                ni.reconstruct(bad, w["direction"])
        with self.assertRaises(ValueError):
            ni.reconstruct(w["before"], w["direction"].replace("United Kingdom", "the United Kingdom"))

    def test_payment_window_is_distinct_from_sunset(self):
        w = self.data["wording"]
        self.assertEqual(w["revocations"], [])
        self.assertFalse(w["explicit_sunset"])
        self.assertEqual((w["application_cutoff"], w["last_receipt"]), ("2025-04-11", "2025-06-30"))
        self.assertEqual(w["timing_status"], "reservedInterpretation")
        self.assertEqual(w["qualification"], "historicalPaymentWindow")

    def test_generated_examples_and_hashes(self):
        for path, digest in self.journal["inputs"].items():
            self.assertEqual(ni.digest(Path(path)), digest)
        for name, digest in self.journal["outputs"].items():
            self.assertEqual(ni.digest(ni.OUTPUT / name), digest)
        source = ni.proof(self.data)
        self.assertEqual(source, (ni.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(source.count("example : "), self.journal["kernel_examples"])
        self.assertEqual(ni.report(self.data), (ni.OUTPUT / "REPORT.md").read_text())
