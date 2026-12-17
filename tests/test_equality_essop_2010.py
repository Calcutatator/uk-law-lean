import json
from pathlib import Path
from unittest import TestCase

from audit import equality_essop_2010 as eq


class AppealReviewTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(eq.REVIEW.read_bytes())
        cls.court = cls.data["court"]
        cls.law = cls.data["legislation"]

    def test_two_dockets_one_judgment(self):
        self.assertEqual([d["key"] for d in self.court["dockets"]], list(eq.KEYS))
        self.assertEqual(self.court["sha256"], eq.COURT_SHA)
        self.assertEqual(self.court["day"], "2017-04-05")
        self.assertEqual(len(self.court["paragraphs"]), 48)
        self.assertEqual(self.court["paragraphs"]["8"]["pdf_pages"], [5, 6])
        self.assertEqual(self.court["paragraphs"]["46"]["printed_pages"], [16, 17])

    def test_essop_is_not_finding_of_liability(self):
        case = self.court["cases"]["essop"]
        self.assertEqual(case["study_year"], 2010)
        self.assertIsNone(case["individual_test_dates"])
        self.assertEqual(case["pass_ratio_per_thousand"], {"pooledEthnicity": 403, "from35": 374})
        self.assertEqual(case["reported_chance_per_thousand"], 1)
        self.assertEqual(case["minimum_age"], 35)
        self.assertEqual((case["decision"], case["merits"]), ("allowAndRemit", "openQuestions"))

    def test_naeem_comparison_and_justification(self):
        case = self.court["cases"]["naeem"]
        self.assertEqual(case["pay_day"], "2011-04-01")
        self.assertEqual(case["ground_modelled"], "religion")
        self.assertEqual(case["difference_gbp"], 1964)
        self.assertEqual((case["decision"], case["merits"]), ("dismiss", "justified"))
        self.assertIn("peculiarCauseTest naeem = .ruledOut", eq.proof(self.data))
        self.assertIn("alternatives := .omissionHeldError", eq.proof(self.data))

    def test_section_19_preserved_and_comparison_revised(self):
        earlier, later = (self.law["clause_hashes"][v] for v in ("original", "amended"))
        self.assertEqual((len(earlier), len(later)), (41, 51))
        self.assertEqual([k for k, v in earlier.items() if later[k] != v], ["section/23/1"])
        self.assertEqual(len(set(later) - set(earlier)), 10)
        self.assertTrue(all(k.startswith("section/19A/") for k in set(later) - set(earlier)))
        self.assertEqual({day for day, edition in self.law["editions"].items() if edition["s19A"]},
                         {"2024-01-01", "2026-12-11"})
        self.assertEqual(self.data["memo"]["paragraphs"][-1], "7.12")

    def test_effect_paths_and_days(self):
        effects = self.law["selected_effects"]
        self.assertEqual(len(effects), 9)
        self.assertEqual({key for key, r in effects.items() if r["day"] == eq.NEW}, {"s. 19A", "s. 23(1)"})
        self.assertTrue(all(row["day"] == eq.START for row in effects.values() if row["item"] == eq.ORDER))
        self.assertEqual(effects["s. 19"]["clause"], "art. 2(2)(d)")
        self.assertEqual(effects["s. 136(1)-(5)(6)(a)-(e)"]["clause"], "art. 2(9)(g)")
        self.assertEqual(effects["s. 19A"]["clause"], "reg. 3(2)")
        self.assertTrue(all(feed["complete"] for feed in self.law["feeds"].values()))

    def test_refuse_drift_in_appointment_scope_or_date(self):
        rows = [{"affected_label": k, "affecting_label": v["clause"], "type": v["type"], "id": v["id"],
                 "affecting_act": v["item"], "savings": v["savings"],
                 "stages": [{"day": v["day"], "qualification": "whole"}]}
                for k, v in self.law["selected_effects"].items()]
        self.assertEqual(eq.check_effects(rows), self.law["selected_effects"])
        for bad in [rows[:-1], [*rows, rows[0]], [*rows, dict(rows[0], affected_label="s. 19(2)(b)")],
                    [dict(rows[0], stages=[{"day": "2011-01-01", "qualification": "whole"}]), *rows[1:]],
                    [dict(rows[0], affecting_act="uksi/2010/999"), *rows[1:]]]:
            with self.assertRaises(ValueError):
                eq.check_effects(bad)

    def test_refuse_rewriting_the_amendment(self):
        original = {"section/23/1": "13, 14, or 19", "section/19/3": "list— race"}
        self.assertEqual(eq.revise(original, {"section/19A/2": "list— race"})["section/23/1"],
                         "13, 14, 19 or 19A")
        with self.assertRaises(ValueError):
            eq.revise(original, {"section/19A/2": "list— age"})
        with self.assertRaises(ValueError):
            eq.revise({**original, "section/23/1": "13, 14"}, {"section/19A/2": "list— race"})

    def test_replayable_proof_and_report(self):
        proof = eq.proof(self.data)
        self.assertEqual(proof.count(":= by decide +kernel"), self.data["kernel_examples"])
        self.assertEqual(proof, (eq.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(eq.report(self.data), (eq.OUTPUT / "REPORT.md").read_text())
        for field, path in [("model", eq.MODEL), ("dependency", eq.DIRECT), ("reader", Path(eq.__file__)),
                            ("report", eq.OUTPUT / "REPORT.md"), ("proof", eq.OUTPUT / "Checked.lean")]:
            self.assertEqual(eq.digest(path), self.data[field + "_sha256"])

    def test_line_boundaries_and_page_controls(self):
        pages = ["", "", "1. Grade 7. A further assessment.\n1995. Earlier events.\nPage 2",
                 "\n".join(f"{n}. Paragraph {n}" for n in range(2, 49)) + "\nPage 3"]
        paragraphs, index = eq.paragraph_index(pages)
        self.assertIn("Grade 7.", paragraphs[1])
        self.assertIn("1995.", paragraphs[1])
        self.assertEqual(index["7"]["pdf_pages"], [4])
        for corrupt in ["2. duplicate\n" + pages[3], pages[3].replace("Page 3", "Page 4")]:
            with self.assertRaises(ValueError):
                eq.paragraph_index([*pages[:-1], corrupt])

    def test_judgment_matches_the_statutory_test(self):
        record = self.court["section19_quotation"]
        self.assertEqual(record["paragraph"], 2)
        self.assertEqual(len(record["addresses"]), 6)
        original = {key: key.split("/")[-1] for key in record["addresses"]}
        p = {2: "text “(1) 1 (2) 2 (a) a (b) b (c) c (d) d” tail"}
        self.assertEqual(eq.compare_statute(p, original)["addresses"], record["addresses"])
        with self.assertRaises(ValueError):
            eq.compare_statute(p, {**original, "section/19/2/c": "different disadvantage"})

    def test_changed_facts_or_outcome_are_rejected(self):
        path = eq.Publication(self.court["url"], "pdf", tuple(eq.KEYS)).path(eq.JUDGMENTS)
        if not path.exists():
            self.skipTest("Local court PDF required to exercise the extraction")
        paragraphs, _ = eq.paragraph_index(eq.pdf_pages(path))
        self.assertEqual(eq.court_facts(paragraphs), self.court["cases"])
        for n, old, new in [(9, "40.3%", "43.0%"), (9, "37.4%", "36.4%"),
                            (14, "1 April 2011", "2 April 2011"), (14, "31,847", "30,847"),
                            (36, "allow", "dismiss"), (42, "were satisfied", "failed"),
                            (48, "dismiss", "allow")]:
            with self.assertRaises(ValueError):
                eq.court_facts({**paragraphs, n: paragraphs[n].replace(old, new)})
