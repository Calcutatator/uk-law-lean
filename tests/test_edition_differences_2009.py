from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import edition_differences_2009 as m


class EditionDifferencesTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "sources.json")
        cls.items = cls.data["items"]

    def test_full_partition(self):
        self.assertEqual(len(self.items), 24)
        self.assertEqual(
            Counter(x["kind"] for x in self.items.values()),
            {"operator": 8, "quotation": 2, "tableOrder": 1, "definitionLabels": 2, "ancestor": 11},
        )
        self.assertEqual(self.data["ledger_rows_changed"], 0)
        self.assertEqual(len(self.data["editions"][m.A]), 3)
        for p, h in self.data["inputs"].items():
            self.assertEqual(m.digest(Path(p)), h)

    def test_print_and_target(self):
        rows = [r for r in self.items.values() if r["kind"] == "operator"]
        self.assertEqual(len({r["target"]["ref"] for r in rows}), 8)
        self.assertEqual(Counter(r["target"]["tag"] for r in rows), {"Addition": 6, "Substitution": 2})
        for row in rows:
            self.assertEqual(m.compact(row["original"]).replace("insert", "substitute"), m.compact(row["dated"]))
            self.assertIn("inserted (14.11.2010)", row["target"]["annotation"])
            self.assertEqual(row["printed_page"] + 2, row["pdf_page"])
            self.assertIn(row["target"]["text"], row["original"])
        self.assertEqual(self.data["print"]["listed_correction_slips"], 0)

    def test_reject_additional_operator_change(self):
        with self.assertRaises(ValueError):
            m.leaf("1/2", "2insert X", "2substitute Y", [], None)

    def test_ancestor_must_be_accounted_for(self):
        child = [{"original": "a insert", "dated": "a substitute"}]
        m.inherited("s a insert x", "s a substitute x", child)
        with self.assertRaises(ValueError):
            m.inherited("s a insert x", "s a substitute y", child)
        with self.assertRaises(ValueError):
            m.inherited("s a insert x", "s a substitute x", [])
        self.assertEqual(len(self.items[m.A + "/section/1"]["children"]), 7)

    def test_other_kinds(self):
        self.assertEqual(
            self.items[m.B + "/schedule/4"]["amounts_gbp"], ["6,100,000", "100", "800,000", "22,000,000"]
        )
        self.assertEqual(self.items[m.N + "/section/3/3"]["labels"], ["a", "b"])
        self.assertEqual(self.items[m.N + "/section/3"], self.items[m.N + "/section/3/3"])
        self.assertIn("s. 9 substituted", self.data["controls"]["annotations"][0])
        self.assertEqual(self.data["controls"]["effects"]["total_reported"], 26)
