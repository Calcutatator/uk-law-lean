import json
from copy import deepcopy
from unittest import TestCase
from unittest.mock import patch

from audit import ni_budget_2010 as budget


class NorthernIrelandBudget2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((budget.OUTPUT / "sources.json").read_bytes())
        cls.finance = cls.data["finance"]
        cls.columns = cls.finance["columns"]

    def test_default_and_effective_days_separate(self):
        transfer = self.data["devolution"]
        self.assertEqual(self.finance["acts"][budget.SECOND]["assent"], "2010-03-26")
        self.assertEqual(transfer["order"], "uksi/2010/977")
        self.assertEqual(transfer["made"], "2010-03-31")
        self.assertEqual(transfer["day"], "2010-04-12")
        self.assertEqual(transfer["clause"], "uksi/2010/977/article/1/2")
        self.assertEqual(transfer["feed"]["unique_entries"], 0)
        self.assertEqual(len(self.data["interpretation"]["editions"]), 6)
        self.assertIn("ascertained in any other manner", self.data["interpretation"]["terms"]["section/14/2"])

    def test_repeals_and_supersession(self):
        rows = self.data["repeals"]
        self.assertEqual(set(rows), set(budget.BUDGETS))
        self.assertEqual(len({r["effect_id"] for r in rows.values()}), 3)
        for act, row in rows.items():
            self.assertEqual(row["day"], "2013-07-18")
            self.assertEqual(row["clauses"], ["nia/2013/9/section/5", "nia/2013/9/schedule/3"])
            self.assertEqual(row["revision_day"], "2011-03-22")
            self.assertTrue(row["feed"]["complete"])
            self.assertEqual(row["feed"]["unique_entries"], 1 + len(budget.REPLACED[act]))
            self.assertEqual(set(row["revision_authorities"]), {f"{act}/section/{n}" for n in budget.REPLACED[act]})
        with self.assertRaises(ValueError):
            budget.verified_repeal(None, budget.REVISION)

    def test_reject_partial_repeal(self):
        rows = deepcopy(self.finance["acts"][budget.REPEAL]["repeals"])
        rows[2][1] = "Section 5."
        expected = ("The statutory provisions mentioned in Schedule 3 are hereby repealed to the extent "
                    "specified in the second column of that Schedule.")
        with (patch.object(budget, "source_words", return_value={"section/5": (expected,)}),
              patch.object(budget, "table", return_value=rows), self.assertRaises(ValueError)):
            budget.repeal_table(None)

    def test_print_and_enacted_xml_remain_distinct(self):
        column = self.columns["nia/2010/6/4/2"]
        delta = column["discrepancy"]
        self.assertEqual(delta["xml_sum"], 665211400000)
        self.assertEqual(delta["statutory_total"], 666211400000)
        self.assertEqual(delta["difference"], 1000000000)
        self.assertEqual((delta["print"]["printed_page"], delta["print"]["pdf_page"]), (27, 28))
        lines = deepcopy(column["lines"])
        self.assertEqual(lines[3]["pence"], 1909200000)
        self.assertEqual(lines[3]["cell"], "9,092,000")
        lines[3]["pence"] = lines[3]["enacted_xml_pence"]
        for i, change in [(0, {"pence": 0}), (3, {"label": "A"}), (3, {"pence": 909200001})]:
            damaged = deepcopy(lines)
            damaged[i].update(change)
            with self.assertRaises(ValueError):
                budget.reconcile_print(damaged, column["total"], delta["print"])
        self.assertEqual(budget.reconcile_print(lines, column["total"], delta["print"]), delta)

    def test_revision_requires_the_right_department_and_amount(self):
        self.assertEqual(sum(len(c["lines"]) for c in self.columns.values()), 265)
        self.assertEqual(sum(len(c["comparisons"]) for c in self.finance["revisions"]), 75)
        row = self.finance["revisions"][1]
        self.assertEqual(budget.revised_lines(self.columns, row["earlier"], row["revision"]), row)
        for change in ({"pence": 909200000}, {"office": "Other"}, {"occurrence": 2}):
            damaged = deepcopy(self.columns)
            damaged["nia/2010/6/4/2"]["lines"][3].update(change)
            with self.assertRaises(ValueError):
                budget.revised_lines(damaged, row["earlier"], row["revision"])

    def test_borrowing_and_excess_supply(self):
        figures = self.finance["figures"]
        credits = [(r["source"], r["section"], r["pence"]) for r in figures if r["head"] == "borrowing"]
        self.assertEqual(credits, [("march", 5, 309898500000), ("june", 2, 350958100000)])
        self.assertEqual([r["pence"] for r in figures if r["year"] == 2009], [1627204974])
        self.assertEqual(self.columns["nia/2010/8/2/3"]["total"], 4400600000)

    def test_proof_and_report_reproduce(self):
        for file, key, build in (("Checked.lean", "proof_sha256", budget.proof),
                                 ("REPORT.md", "report_sha256", budget.report)):
            self.assertEqual(build(self.data), (budget.OUTPUT / file).read_text())
            self.assertEqual(budget.digest(budget.OUTPUT / file), self.data[key])
