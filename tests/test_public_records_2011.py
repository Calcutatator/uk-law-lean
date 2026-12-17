import json
from pathlib import Path
from unittest import TestCase

from audit import public_records_2011 as m


class PublicRecordsTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "sources.json").read_bytes())

    def test_orders_and_order_amendment(self):
        d = self.data
        self.assertLess(d["days"][m.FIX], d["days"][m.FIRST])
        self.assertIn("sch.", d["labels"][m.FIRST])
        self.assertIn("s. 1(4)-(6)", d["labels"][m.FIRST])
        self.assertIn("s. 1(1)-(3)(7)-(9)", d["labels"][m.SECOND])
        with self.assertRaises(ValueError):
            m.appointment_text(d["early_appointment"], "", d["early_appointment"])

    def test_substantive_clauses(self):
        words = self.data["normalized_clauses"]
        self.assertEqual(len(words), 101)
        self.assertIn("each authority", words["section/8/2/a/i"])
        self.assertIn("affected", words["section/1/6/a/i"])
        self.assertIn("Keeper may determine", words["section/4/1"])
        self.assertIn("opportunity", words["section/4/6/b"])
        self.assertIn("two or more", words["section/1/9"])

    def test_non_textual_rules(self):
        self.assertEqual(self.data["days"][m.NCF], "2014-07-01")
        self.assertEqual(self.data["days"][m.END], "2021-06-28")
        self.assertEqual(len(set(self.data["special_effects"])), 2)
        self.assertEqual(sum(self.data["effects"].values()), 68)
        self.assertIn("forumBasis dissolution = .continuing", m.witness())

    def test_model_and_receipts(self):
        d = self.data
        self.assertEqual(m.digest(m.MODEL), d["model_sha256"])
        self.assertEqual(m.digest(Path(m.__file__)), d["reader_sha256"])
        self.assertEqual(m.digest(m.OUTPUT / "Checked.lean"), d["proof_sha256"])
        self.assertEqual((m.OUTPUT / "Checked.lean").read_text(), m.witness())
        self.assertEqual((m.OUTPUT / "README.md").read_text(), m.REPORT)
        for group in (m.PINS, m.DATED, m.FEEDS):
            self.assertTrue(set(group.values()) <= set(d["source_hashes"].values()))
