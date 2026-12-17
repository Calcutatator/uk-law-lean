import json
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import finance_timing_2010 as m


class FinanceTiming2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        cls.acts = cls.data["acts"]

    def test_domain_and_nonoverlapping_coverage(self):
        self.assertEqual(self.data["totals"], {"original_addresses": 2637, "addresses_bound": 2194,
                                               "addresses_withheld": 443, "roots": 200, "bindings": 4,
                                               "narrow_effects": 14, "order_clauses": 9})
        self.assertIsNone(self.data["in_force_denominator"])
        self.assertEqual(set(self.acts), set(m.OWNERS))
        for owner, row in self.acts.items():
            direct = m.bindings(owner, self.data)
            self.assertEqual(direct[0]["clause"], m.DEFAULT)
            self.assertEqual((direct[0]["basis"], direct[0]["day"]), ("statutoryDefault", row["assent"]))
            self.assertEqual(len(row["withheld"]), row["addresses_withheld"])
            for record in direct:
                self.assertEqual(set(record), {"clause", "roots", "day", "basis"})
                self.assertTrue(set(record["roots"]) <= set(row["domain"]))
            roots = [p for r in direct for p in r["roots"]]
            self.assertFalse(any(m.within(p, q) for p in roots for q in row["withheld"]))
            self.assertTrue(all(sum(m.within(p, q) for p in roots) == 1 for q in roots))
            direct[0]["roots"].clear()
            self.assertTrue(row["bindings"][0]["roots"])

    def test_april_amendment_clocks_and_partial_scopes(self):
        april = self.acts[m.APRIL]
        duties = {x["name"]: x for x in april["narrow_effects"]}
        self.assertEqual(duties["tobacco"]["day"], "2010-03-24")
        self.assertEqual(duties["tobacco"]["time"], "18:00:00")
        self.assertEqual(duties["tobacco"]["role"], "deemedCommencement")
        self.assertEqual(duties["alcoholSecond"]["day"], "2010-06-30")
        self.assertEqual(duties["incomeParagraph6"]["day"], "2009-04-01")
        self.assertEqual(duties["repealsParagraph14"]["day"], "2010-04-01")
        self.assertEqual(april["applications"]["section/39/3/b"], "2010-09-24")
        self.assertEqual(april["applications"]["schedule/6/paragraph/34/1/a"], "2010-04-06")
        default = set(april["bindings"][0]["roots"])
        self.assertTrue({"section/10/2", "section/39/3", "schedule/6/paragraph/29", "schedule/6/paragraph/33",
                         "schedule/17/paragraph/11"} <= default)
        self.assertTrue({"section/10", "section/10/1", "section/39/1", "schedule/6/paragraph/1",
                         "schedule/6/paragraph/23/6", "schedule/12/paragraph/1", "schedule/12/paragraph/14",
                         "schedule/10", "schedule/17/paragraph/1"} <= set(april["withheld"]))

    def test_premiums_and_repeal_dates_are_distinct(self):
        ref = self.data["premium_tax"]
        self.assertEqual((ref["amendment_start"], ref["premiums_from"]), ("2010-07-27", "2011-01-04"))
        self.assertFalse(ref["versions"]["2010-07-26"]["section125_omitted"])
        self.assertTrue(ref["versions"]["2010-07-27"]["section125_omitted"])
        self.assertEqual(self.acts[m.JULY]["applications"], {"section/4/2": "2011-01-04"})
        self.assertEqual(self.acts[m.JULY]["addresses_withheld"], 0)

    def test_december_explicit_vat_and_order_limits(self):
        default, explicit = m.bindings(m.DECEMBER, self.data)
        self.assertEqual(explicit, {"clause": m.DECEMBER + "/" + m.VAT + "/2", "day": "2011-01-01",
                                    "basis": "enactedClause", "roots": [m.VAT]})
        self.assertEqual(self.data["appointment"]["application_day"], "2011-04-06")
        self.assertTrue({"section/25", "section/26", "section/27", "section/29", "schedule/2/paragraph/8",
                         "schedule/8/paragraph/1/3"} <= set(default["roots"]))
        withheld = set(self.acts[m.DECEMBER]["withheld"])
        self.assertTrue({"section/23", "schedule/2/paragraph/6", "schedule/2/paragraph/7", "schedule/9",
                         "schedule/10", "schedule/11", "schedule/13", "schedule/8/paragraph/1/4",
                         "schedule/14/paragraph/1/2", "schedule/14/paragraph/2/3"} <= withheld)

    def test_metadata_is_not_a_legal_date(self):
        april = self.acts[m.APRIL]["assent_edition"]
        self.assertEqual(april["schedules_container_start"], "2011-07-19")
        self.assertEqual(april["original_states"]["outsideEditionDates"], 1025)
        self.assertEqual(april["omissions"], [f"section/58/{n}" for n in range(2, 6)])
        dec = self.acts[m.DECEMBER]["assent_edition"]
        self.assertEqual(dec["additional_addresses"], ["schedule/10/paragraph/2/2A"])
        self.assertEqual(dec["vat_paragraph"], {"path": m.VAT, "restrict_start": "2010-12-16",
                                                 "explicit_start": "2011-01-01"})

    def test_new_children_and_amended_receipts_are_rejected(self):
        row = self.acts[m.JULY]
        with self.assertRaises(ValueError):
            m.scope(m.JULY, row["assent"], {*row["domain"], "section/11A"})
        timing = m.originals_2010.read(m.TIMING)
        timing["acts"][m.APRIL]["express_times"]["section/10/2"] = "00:00:00"
        with self.assertRaises(ValueError):
            m.subset(timing)

    def test_receipt_recreates_lean_and_dependency_hashes(self):
        self.assertEqual(len(self.data["sources"]), 15)
        self.assertEqual(m.proof(self.data), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(self.data["proof_sha256"], m.digest(m.OUTPUT / "Checked.lean"))
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
        for path, digest in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), digest, path)
        modified = deepcopy(self.data)
        modified["acts"][m.DECEMBER]["bindings"][1]["day"] = "2010-12-16"
        self.assertNotEqual(m.proof(modified), m.proof(self.data))
