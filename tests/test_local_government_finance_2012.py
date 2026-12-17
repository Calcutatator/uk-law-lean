import json
import unittest
from types import SimpleNamespace
from xml.etree import ElementTree as ET

from audit import local_government_finance_2012 as finance


class LocalGovernmentFinanceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((finance.OUTPUT / "sources.json").read_bytes())

    def test_only_section_thirteen_excluded(self):
        record = self.data["default"]
        self.assertEqual(record["authority"]["clause"], "ukpga/1978/30/section/4/b")
        self.assertEqual(record["authority"]["day"], "2012-10-31")
        rule = finance.Authority(**record["authority"])
        for n in range(1, 23):
            for suffix in ("", "/1", "/2"):
                path = f"{finance.ACT}/section/{n}{suffix}"
                self.assertEqual(finance.life.scope_covers(rule, path, "england"), n != 13)
        for n in range(1, 5):
            self.assertTrue(finance.life.scope_covers(rule, f"{finance.ACT}/schedule/{n}", "wales"))
        self.assertFalse(finance.life.scope_covers(rule, finance.ACT, "england"))

    def test_financial_year_constraints_preserved(self):
        self.assertEqual(sum(finance.FINANCIAL.values()), 193)
        self.assertEqual(sum(self.data["outgoing"]["assent_day"].values()), 241)
        self.assertEqual(len(self.data["outgoing"]["prospective"]), 2)
        for pending in self.data["outgoing"]["prospective"]:
            self.assertEqual(pending["stage"], "undatedProspective")
            self.assertEqual(pending["authority"], "ukpga/2012/17/section/13/2")
        self.assertEqual(self.data["incoming"]["day"], "2015-04-01")
        self.assertEqual(self.data["incoming"]["saving_scope"], "unresolved")

    def test_other_act_skipped(self):
        self.assertEqual(finance.defaults("ukpga/2012/16", None, None, None, None), ())

    def test_different_statutory_basis_rejected(self):
        with self.assertRaises(ValueError):
            finance.default_text(None, {"parliamentAct": ("ukpga/1978/30/section/4/a", "other")})

    def test_recheck_if_edition_becomes_current(self):
        root = ET.Element("root")
        for n in range(1, 23):
            group = ET.SubElement(root, finance.LEG + "P1group", RestrictStartDate=finance.ASSENT)
            ET.SubElement(group, finance.LEG + "P1", id=f"section-{n}")
        with self.assertRaisesRegex(ValueError, "section 13"):
            finance.verify_edition(SimpleNamespace(root=root))

    def test_source_bound_proof(self):
        path = finance.OUTPUT / "Checked.lean"
        self.assertEqual(path.read_text(), finance.proof(self.data))
        self.assertEqual(finance.digest(path), self.data["proof_sha256"])
