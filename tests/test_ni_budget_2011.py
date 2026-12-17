import json
import unittest
from unittest.mock import patch

from audit import ni_budget_2011 as budget


class Budget2011Tests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((budget.OUTPUT / "sources.json").read_bytes())
        cls.finance = cls.data["finance"]

    def test_repeal_dates_and_authorities(self):
        dates = self.data["repeals"]
        self.assertEqual(set(dates), {budget.FIRST, budget.SECOND})
        self.assertEqual(len({entry["effect_id"] for entry in dates.values()}), 2)
        for act, entry in dates.items():
            self.assertEqual(entry["day"], "2014-07-16")
            self.assertEqual(entry["clause"], "nia/2014/10/schedule/3")
            self.assertTrue(entry["feed"]["complete"])
            self.assertEqual(entry["feed"]["unique_entries"], 1)
            self.assertTrue(entry["before"]["url"].endswith(f"/{act}/2014-07-15/data.xml"))
            self.assertTrue(entry["on_day"]["url"].endswith(f"/{act}/2014-07-16/data.xml"))
        self.assertEqual(len(self.data["interpretation"]["editions"]), 5)

    def test_reject_partial_repeal_and_ambiguous_owner(self):
        with self.assertRaises(ValueError):
            budget.verified_repeal(None, budget.REVISION)
        rows = [r[:] for r in self.finance["acts"][budget.REPEAL]["repeals"]]
        rows[1][1] = "Section 5."
        clauses = {"section/5": (self.finance["acts"][budget.REPEAL]["terms"]["section/5"],)}
        with (patch.object(budget, "table", return_value=rows),
              patch.object(budget, "source_words", return_value=clauses), self.assertRaises(ValueError)):
            budget.repeal_table(None, 2011, (14, 29), 5, 3)

    def test_departmental_cap_is_stricter_than_aggregate(self):
        caps = self.finance["historical_line_caps"]
        self.assertEqual(caps, {"agricultureAndRuralDevelopment": 1414014257, "education": 369685213})
        total = self.finance["columns"]["nia/2011/29/4/2"]["total"]
        self.assertEqual(sum(caps.values()), total)
        self.assertLess(caps["education"] + 1, total)
        self.assertEqual(self.finance["columns"]["nia/2011/29/3/2"]["total"], 2327878113)

    def test_money_parsing(self):
        self.assertEqual(budget.amount("- -", True), (0, 0))
        self.assertEqual(budget.amount("—", False), (0, None))
        self.assertEqual(budget.amount("1,234 (-123)", True), (123400, -12300))
        self.assertEqual(budget.amount("3,696,852.13", False), (369685213, None))
        for bad in ("1,00 (+1)", "100 (+1.00)", "1,000", "1,000 (123)", "1,000 (+0) other"):
            with self.assertRaises(ValueError):
                budget.amount(bad, True)

    def test_adjustment_arithmetic_and_row_identity(self):
        columns = self.finance["columns"]
        self.assertEqual(len(columns), 13)
        self.assertEqual(sum(len(c["lines"]) for c in columns.values()), 271)
        checked = 0
        for change in self.finance["revisions"]:
            self.assertEqual(budget.revised_lines(columns, change["earlier"], change["revision"]), change)
            checked += len(change["comparisons"])
        self.assertEqual(checked, 73)
        original = {"office": "Agriculture", "label": "A", "pence": 2500}
        new = {**original, "change": -100, "pence": 2400}
        for change in ({"office": "Education"}, {"label": "B"}, {"pence": 2399}, {"change": 100}):
            with self.assertRaises(ValueError):
                budget.revised_lines({"old": {"lines": [original]}, "new": {"lines": [{**new, **change}]}},
                                     ["old"], "new")

    def test_published_proof_and_report(self):
        self.assertEqual(budget.proof(self.data), (budget.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(budget.report(self.data), (budget.OUTPUT / "REPORT.md").read_text())
        for file, key in (("Checked.lean", "proof_sha256"), ("REPORT.md", "report_sha256")):
            self.assertEqual(budget.digest(budget.OUTPUT / file), self.data[key])
