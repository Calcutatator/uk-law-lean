import json
from unittest import TestCase

from audit import equality_orders_2010 as eq


class EqualityOrders2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads(eq.REVIEW.read_bytes())
        cls.orders = cls.data["orders"]

    def claims(self, path, territory="england"):
        return sorted((item, a["article"], a["day"], a["quality"]) for item, spec in self.orders.items()
                      for a in spec["appointments"] if territory in a["territories"]
                      and any(eq.within(root, path) for root in a["included"])
                      and not any(eq.within(p, path) or eq.within(path, p) for p in a["excluded"]))

    def test_population_and_reserved_rows(self):
        self.assertEqual(self.data["counts"], {"orders": 16, "effects": 1248, "appointment_rows": 647,
            "matched_rows": 533, "reserved_rows": 114, "authorities": {"whole": 51, "remainder": 34, "qualified": 50}})
        positive = {r["id"] for r in self.data["comparison"]}
        reserved = {r["id"] for r in self.data["schedule_26"]["records"]}
        self.assertFalse(positive & reserved)
        self.assertEqual(len(positive | reserved), 647)
        self.assertEqual(len(self.data["comparison"]), 535)
        self.assertEqual({r["target"] for r in self.data["comparison"] if r["repeated_remainder"]},
                         {"Sch. 17 para. 7", "Sch. 17 para. 10"})

    def test_renumbering_is_not_a_same_number_fallback(self):
        proof = self.data["schedule_26"]
        moved = {v: k for k, v in proof["mapping"].items() if v}
        self.assertEqual(set(moved), set(range(1, 31)))
        self.assertEqual(moved[10], "65")
        self.assertEqual(moved[5], "15")
        self.assertEqual(moved[30], "85")
        self.assertTrue(all(int(k) != n and eq.old_number(k) == n for n, k in moved.items()))
        self.assertIsNone(eq.old_number("106A"))
        self.assertEqual(sum(r["original_paragraph"] is None for r in proof["records"]), 78)
        self.assertEqual(sum(r["maritime_limit"] for r in proof["records"]), 5)
        self.assertFalse(any(r["exported"] for r in proof["records"]))
        self.assertFalse(any(p.startswith("schedule/26") for item in self.orders
                             for rule in eq.scopes(item) for p in rule.roots))
        with self.assertRaises(ValueError):
            eq.old_number(108)

    def test_country_and_devolved_limits(self):
        for place, totals in self.data["matrix"]["counts"].items():
            self.assertEqual(sum(totals.values()), 4955)
            self.assertEqual(sum(g["count"] for g in self.data["matrix"]["groups"] if g["territory"] == place), 4955)
        self.assertEqual(len(self.data["matrix"]["shared"]), 2)
        self.assertTrue(eq.inside("section/105/4", "northernIreland"))
        self.assertFalse(eq.inside("section/105/2", "northernIreland"))
        self.assertFalse(eq.inside("section/190", "scotland"))
        self.assertEqual(self.claims("section/190", "scotland"), [])
        self.assertEqual(self.claims("section/105/1", "northernIreland"), [])
        self.assertEqual(self.claims("section/105/3", "northernIreland")[-1][2:], ("2012-10-01", "remainder"))
        self.assertEqual(self.claims("section/2", "wales")[0][2:], ("2019-11-22", "qualified"))
        self.assertEqual(self.claims("section/1/1", "wales")[0][2:], ("2021-03-31", "qualified"))
        self.assertEqual(self.claims("section/1/3", "scotland")[0][2:], ("2018-04-01", "qualified"))
        self.assertFalse(self.claims("section/1/4", "scotland"))
        self.assertFalse(self.claims("section/1/1", "england"))

    def test_whole_dates_and_earlier_purpose(self):
        self.assertEqual(self.claims("section/39/1/c"), [(eq.MAIN, "article/2/5/a", "2010-10-01", "whole")])
        self.assertEqual([r[2:] for r in self.claims("section/165")],
                         [("2010-10-01", "qualified"), ("2017-04-06", "remainder")])
        self.assertEqual(self.claims("section/167/6")[0][2:], ("2010-10-01", "whole"))
        self.assertEqual(self.claims("section/31/9")[-1][2:], ("2012-09-01", "remainder"))
        self.assertEqual(self.claims("section/31/8")[-1][2:], ("2012-10-01", "remainder"))
        self.assertTrue(all(c[3] == "qualified" for c in self.claims("schedule/22")))
        self.assertEqual(self.claims("section/136/6/f")[0][2:], ("2011-03-18", "whole"))
        self.assertEqual(self.claims("section/136/6/e")[0][2:], ("2010-10-01", "whole"))

    def test_changed_text_exclusions(self):
        for path in ("section/87/1", "section/108/4", "schedule/11/paragraph/4/4", "schedule/11/paragraph/4",
                     "schedule/18/paragraph/2/2/h", "section/198", "section/186/2"):
            self.assertFalse(self.claims(path))
        self.assertTrue(self.claims("schedule/11/paragraph/4/1"))

    def test_later_changes(self):
        self.assertTrue(all(o["changes"]["complete"] for o in self.orders.values()))
        self.assertEqual([k for k, o in self.orders.items() if o["later_effect_ids"]], [eq.MAIN])
        self.assertEqual(len(self.orders[eq.MAIN]["later_effect_ids"]), 2)
        changes = self.data["amendments"]
        self.assertIn("Employment Tribunals", changes["added_saving"]["insertion"])
        self.assertIn("governed by the EU Regulation", changes["article_10_exclusion"]["text"])
        self.assertEqual(self.orders[eq.DEVOLVED]["appointments"], [])
        with self.assertRaises(ValueError):
            eq.main_controls(None, [])

    def test_incomplete_or_wrong_controls_withheld(self):
        order = {"item": eq.MAIN, "status": "read", "authority_status": "laterOrderEffectsNeedReview",
                 "order_change_feed": self.orders[eq.MAIN]["changes"], "later_order_effects": []}
        self.assertFalse(eq.reviewed_changes(eq.ACT, [order], None, None))
        self.assertFalse(eq.supplemental(eq.ACT, [order], None, None))
        sample = dict(order, item=eq.FIRST, authority_status="noLaterOrderEffectRecorded")
        self.assertFalse(eq.supplemental(eq.ACT, [sample], None, None))
        self.assertFalse(eq.supplemental(eq.ACT, [dict(sample, order_change_feed=None)], None, None))
        self.assertFalse(eq.supplemental("ukpga/2010/16", [sample], None, None))

    def test_numeric_and_letter_ranges(self):
        root = eq.ACT + "/section/136/6/"
        self.assertEqual(eq.targets({"affected_refs": [{"path": root + "a", "up_to": root + "e"}]}),
                         [root + k for k in "abcde"])
        with self.assertRaises(ValueError):
            eq.targets({"affected_refs": [{"path": root + "a", "up_to": eq.ACT + "/section/136/7/e"}]})

    def test_print_and_nonbreaking_space(self):
        printed = self.data["wording"]
        self.assertEqual([f["printed_page"] for f in printed["findings"]], [3, 4])
        self.assertTrue(all(f["closing"] == f["opening"] + 1 for f in printed["findings"]))
        self.assertEqual(printed["excluded"]["reason"], "explicitNonBreakingSpace")
        self.assertEqual(printed["correction_slips_listed"], 0)

    def test_reproducibility(self):
        for file, key, build in (("Checked.lean", "proof_sha256", eq.proof),
                                 ("REPORT.md", "report_sha256", eq.report)):
            self.assertEqual(build(self.data), (eq.OUTPUT / file).read_text())
            self.assertEqual(eq.digest(eq.OUTPUT / file), self.data[key])
