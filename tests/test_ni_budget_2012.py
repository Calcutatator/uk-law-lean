import json
import unittest
from unittest.mock import patch

from audit import ni_budget_2012 as budget


class BudgetTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((budget.OUTPUT / "sources.json").read_bytes())

    def test_exact_pounds_and_pence(self):
        self.assertEqual(budget.pennies("13,004,918.26"), 1300491826)
        self.assertEqual(budget.pennies("-622,000"), -62200000)
        for text in ("1,00", "1.1", "1.100", "Nil"):
            with self.assertRaises(ValueError):
                budget.pennies(text)

    def test_invalid_column_totals_rejected(self):
        rows = [["Purpose", "Sums Granted"], ["(£)"], ["Item", "498.99 (+5)"], ["TOTAL", "499.00 (+5)"]]
        with patch.object(budget, "table", return_value=rows), self.assertRaises(ValueError):
            budget.column(self, 1, 2)

    @property
    def url(self):
        return "mock"

    def test_two_whole_repeals(self):
        endings = self.receipt["repeals"]
        self.assertEqual(set(endings), {budget.FIRST, budget.SECOND})
        self.assertEqual(len({r["effect_id"] for r in endings.values()}), 2)
        for row in endings.values():
            self.assertEqual(row["day"], "2015-07-24")
            self.assertEqual(row["clause"], "nia/2015/7/schedule/4")
            self.assertIn("2015-07-23", row["before"]["url"])
            self.assertIn("2015-07-24", row["on_day"]["url"])

    def test_all_revisions_match(self):
        data = self.receipt["finance"]
        comparisons = 0
        for revision in data["revisions"]:
            revised = data["columns"][revision["revision"]]
            prior = [data["columns"][name] for name in revision["earlier"]]
            for i, line in enumerate(revised["lines"]):
                comparisons += 1
                self.assertEqual(line["pence"], line["change"] + sum(old["lines"][i]["pence"] for old in prior))
        self.assertEqual(comparisons, 146)

    def test_regulation_only_stage(self):
        stages = [(day, quality) for day, _, quality, paths in budget.subjects("nisr/2012/265")
                  if "schedule/4/paragraph/5" in paths]
        self.assertEqual(stages, [("2012-07-02", "qualified"), ("2012-07-23", "remainder")])

    def test_reject_incomplete_or_duplicate_orders(self):
        row = {"item": "nisr/2012/445", "status": "read", "order_change_feed": {"complete": True},
               "authority_status": "noLaterOrderEffectRecorded"}
        for update in ({"appointments": [True]}, {"later_order_effects": [True]}, {"order_change_feed": {}},
                       {"authority_status": "unreviewed"}):
            self.assertEqual(budget.supplemental(budget.DUTY, [{**row, **update}], None, None), ())

    def test_order_and_pdf_scope(self):
        duty = self.receipt["appointments"][budget.DUTY]
        rule, = duty["rules"]
        self.assertEqual(rule["quality"], "remainder")
        self.assertEqual(rule["included"], ["nia/2012/5/section/1", "nia/2012/5/section/2"])
        self.assertEqual(self.receipt["prints"][budget.DUTY]["pdf_page"], 6)
        self.assertEqual(self.receipt["prints"]["nisr/2012/445"]["pdf_page"], 1)

    def test_published_proof(self):
        path = budget.OUTPUT / "Checked.lean"
        self.assertEqual(budget.proof(self.receipt), path.read_text())
        self.assertEqual(budget.digest(path), self.receipt["proof_sha256"])
