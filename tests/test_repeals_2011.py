import json
import unittest
from copy import deepcopy
from unittest.mock import patch

from audit import repeals_2011 as rr


class RepealTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((rr.OUTPUT / "sources.json").read_bytes())
        cls.cases = cls.data["repeals"]

    def test_strict_report_and_proof_bindings(self):
        for name, key, build in (("REPORT.md", "report_sha256", rr.report), ("Checked.lean", "proof_sha256", rr.proof)):
            path = rr.OUTPUT / name
            self.assertEqual(path.read_text(encoding="utf-8"), build(self.data))
            self.assertEqual(rr.digest(path), self.data[key])

    def test_unknown_and_missing_are_withheld(self):
        self.assertIsNone(rr.verified_repeal(None, "ukpga/2011/1"))
        with patch.object(rr, "feed_for", side_effect=FileNotFoundError):
            for item in rr.CASES:
                self.assertIsNone(rr.verified_repeal(None, item))
        with patch.object(rr, "feed_for", return_value={"path": "truncated", "complete": False}):
            self.assertIsNone(rr.verified_repeal(None, rr.FIRE))

    def test_savings_even_if_feed_silent(self):
        case = self.cases[rr.FIXED]
        self.assertEqual(case["day"], case["event_day"])
        self.assertEqual(case["day"], "2022-03-24")
        self.assertEqual(case["stages"], [["2022-03-24", "whole", False, [], []]])
        self.assertIn("ukpga/2022/11/section/5/2", case["savings"])
        self.assertIn("amendments and repeals", case["authority"]["terms"]["section/5/2"])
        earlier, = [r for r in case["intervening"] if r["target"] == "s. 5"]
        self.assertEqual(earlier["stages"], [["2015-02-17", "whole"]])

    def test_welsh_body_and_both_laws(self):
        case = self.cases[rr.FIRE]
        self.assertEqual(case["day"], "2025-09-10")
        self.assertEqual(case["clause"], "asc/2025/3/schedule/1/paragraph/26")
        self.assertIn("paragraph 22", case["authority"]["terms"]["section/9/3"])
        self.assertIn("paragraff 22", case["welsh"]["terms"]["section/9/3"])
        self.assertIn("wedi ei diddymu", case["welsh_edition"]["annotation"])
        self.assertEqual(len(case["intervening"]), 8)
        self.assertIn("anaw/2019/4/section/34", case["savings"])

    def test_instant_and_civil_day_are_distinct(self):
        case = self.cases[rr.EU]
        self.assertEqual(case["earlier_day"], "2018-07-04")
        self.assertEqual((case["event_day"], case["second_of_day"]), ("2020-12-31", 82800))
        self.assertEqual(case["day"], "2021-01-01")
        self.assertIn("is exit day", case["appointments"]["order"]["terms"]["regulation/4"])
        self.assertIn("is IP completion day", case["appointments"]["revised"]["terms"]["regulation/4"])
        self.assertIn("uksi/2018/808/regulation/8", case["savings"])
        self.assertEqual(case["appointments"]["controls"][rr.ORDER]["unique_entries"], 3)

    def test_early_group_does_not_absorb_siblings(self):
        case = self.cases[rr.EU]
        groups = case["scope"]["passages_before_and_after"]
        self.assertEqual((sum(a for a, _ in groups.values()), sum(b for _, b in groups.values())), (237, 69))
        self.assertEqual(set(case["earlier_paths"]), {p for p, (_, n) in groups.items() if not n})
        for p in ("section/14/1", "section/14/a", "section/14/b", "section/15/1", "schedule/1"):
            self.assertIn(p, case["earlier_paths"])
        for p in ("section/14/2", "section/14/3", "section/15/2", "schedule/2"):
            self.assertNotIn(p, case["earlier_paths"])

    def row(self, item):
        case = self.cases[item]
        refs = [case["clause"]]
        if item == rr.FIRE:
            refs.insert(0, "asc/2025/3/schedule/1")

        def paths(items):
            return [{"path": p} for p in items]

        return {"affected_act": item, "affected_label": "Measure" if item == rr.FIRE else "Act",
                "affecting_act": case["clause"].rsplit("/", 4 if item == rr.FIRE else 2)[0],
                "type": "repealed", "id": case["effect_id"], "affecting_refs": paths(refs),
                "commencement_authority_refs": paths([case["commencement"]]),
                "attributes": {"URI": case["uri"], "EffectId": case["effect_id"], "Applied": "true",
                               "AffectingEffectsExtent": "E+W" if item == rr.FIRE else rr.SAME,
                               "AffectingTerritorialApplication": "W" if item == rr.FIRE else None, "WelshApplied": "true"},
                "savings": paths(["ukpga/2018/16/section/19", "ukpga/2018/16/schedule/8",
                                  "ukpga/2018/16/schedule/8/paragraph/37"] if item == rr.EU else []),
                "stages": [{"day": day, "qualification": scope, "prospective": prospective,
                            "commencing_refs": paths(refs), "commencing_savings": paths(savings),
                            "additional_scope": True, "invalid_date": False}
                           for day, scope, prospective, refs, savings in case["stages"]]}

    def test_reject_earlier_whole_repeal_missing_saving_or_heading_only(self):
        row = self.row(rr.EU)
        self.assertEqual(rr.review_stages(rr.EU, row), self.cases[rr.EU]["stages"])
        for i, patch_ in ((1, {"qualification": "whole"}), (1, {"commencing_savings": []}),
                          (2, {"day": "2020-01-31"}), (2, {"commencing_refs": [{"path": "heading"}]})):
            changed = deepcopy(row)
            changed["stages"][i].update(patch_)
            with self.assertRaises(ValueError):
                rr.review_stages(rr.EU, changed)

    def test_reject_measures_with_wrong_scope_or_cross_reference(self):
        row = self.row(rr.FIRE)
        self.assertEqual(rr.review_stages(rr.FIRE, row), self.cases[rr.FIRE]["stages"])
        for key, value in (("WelshApplied", "false"), ("AffectingTerritorialApplication", "E+W")):
            changed = deepcopy(row)
            changed["attributes"][key] = value
            with self.assertRaises(ValueError):
                rr.review_stages(rr.FIRE, changed)
        row["affecting_refs"][-1]["path"] = "asc/2025/3/schedule/1/paragraph/22"
        with self.assertRaises(ValueError):
            rr.review_stages(rr.FIRE, row)

    def test_reject_partial_repeal_in_table(self):
        with patch.object(rr, "original", return_value=(None, {})), patch.object(
            rr, "table", return_value=[["European Union Act 2011", "Sections 1 to 13."]]
        ), self.assertRaises(ValueError):
            rr.european(None)


if __name__ == "__main__":
    unittest.main()
