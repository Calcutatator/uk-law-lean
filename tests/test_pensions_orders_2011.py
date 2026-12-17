import json
import unittest
from copy import deepcopy
from types import SimpleNamespace
from unittest.mock import patch

from audit import pensions_orders_2011 as po


class PensionsOrderTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((po.OUTPUT / "sources.json").read_bytes())
        cls.rules = {a["clause"]: a for a in cls.data["bindings"]}

    def test_receipt_and_generated_outputs(self):
        for name, key, build in (("REPORT.md", "report_sha256", po.report), ("Checked.lean", "proof_sha256", po.proof)):
            path = po.OUTPUT / name
            self.assertEqual(path.read_text(encoding="utf-8"), build(self.data))
            self.assertEqual(po.digest(path), self.data[key])
        self.assertEqual(len(self.rules), 46)
        self.assertEqual(len({r["effect_id"] for r in self.data["comparisons"]}), 79)
        self.assertEqual(set(self.data["orders"]), set(po.PINS))
        self.assertEqual(self.data["counts"], {"whole": 24, "remainder": 12, "qualified": 10})
        self.assertEqual(self.data["addresses_before_extent"],
                         {"whole": 301, "remainder": 68, "qualified": 8, "outside_orders": 142})
        for item, feed in self.data["later_changes"].items():
            self.assertEqual(feed["path"], f"/changes/affected/{item}/data.feed")
            self.assertTrue(feed["complete"])
            self.assertEqual(feed["unique_entries"], 0)

    def test_power_only_scope_excludes_resolution_and_indemnity(self):
        direct = self.data["power_only"]
        self.assertEqual((direct["day"], direct["quality"]), ("2011-11-03", "qualified"))
        self.assertEqual(direct["clause"], po.ACT + "/section/38/1")
        for p in ("section/4/3", "section/7", "section/10/2", "section/18"):
            self.assertIn(f"{po.ACT}/{p}", direct["included"])
        for n in (5, 16, 17):
            self.assertFalse(any(po.within(f"{po.ACT}/section/{n}", t) for t in direct["included"]))
        self.assertEqual(self.rules[po.SIX + "/article/2"]["quality"], "remainder")
        self.assertFalse(any(f"{po.ACT}/section/18" in r["included"] for r in self.rules.values()))

    def test_operative_qualification_and_annotation_are_distinct(self):
        differences = [r for r in self.data["comparisons"] if r["reviewed"] != r["recorded"]]
        self.assertEqual({r["label"] for r in differences}, {"s. 5", "s. 16", "s. 17"})
        self.assertTrue(all((r["reviewed"], r["recorded"]) == ("whole", "remainder") for r in differences))
        for letter in "abcde":
            self.assertEqual(self.rules[f"{po.THREE}/article/2/1/{letter}"]["quality"], "remainder")
        words = {"2/2": "The following provisions come into force on 30th June 2012—",
                 "2/2/a": "section 5;"}
        self.assertEqual(po.checked_day(po.THREE, "2/2/a", "whole", words), "2012-06-30")
        with self.assertRaises(ValueError):
            po.checked_day(po.THREE, "2/2/a", "remainder", words)

    def test_wrong_date_or_whole_scope_fails(self):
        with self.assertRaises(ValueError):
            po.checked_day(po.SIX, "2", "remainder", {"2": "comes into force on 1st April 2014"})
        with self.assertRaises(ValueError):
            po.checked_day(po.SIX, "2", "whole",
                           {"2": "comes into force in so far as it is not already in force on 1st April 2015"})

    def test_separate_schedule_siblings(self):
        record, = [r for r in self.data["comparisons"] if r["label"] == "Sch. 2 para. 4(a)(d)"]
        base = f"{po.ACT}/schedule/2/paragraph/4/"
        self.assertEqual(record["linked_paths"][-1], base + "a/d")
        self.assertEqual(record["targets"], [base + "a", base + "d"])
        self.assertEqual(self.rules[po.ONE + "/article/4/f/iv"]["included"], record["targets"])
        self.assertEqual(self.rules[po.ONE + "/article/4/b"]["included"], [po.ACT + "/section/2/5"])
        self.assertEqual(self.rules[po.ONE + "/article/3/j"]["included"], [po.ACT + "/schedule/5"])
        included = self.rules[po.ONE + "/article/4/a"]["included"]
        self.assertEqual(included, [f"{po.ACT}/section/2/{n}" for n in (1, 2, 3, 4, 9, 10)])

    def test_introductory_provision_covered_in_stages(self):
        for part in ("section/22", "schedule/4/paragraph/1"):
            hits = sorted((a["day"], a["quality"]) for a in self.rules.values() if f"{po.ACT}/{part}" in a["included"])
            self.assertEqual(hits, [("2012-01-03", "qualified"), ("2012-07-23", "qualified"),
                                    ("2013-03-13", "remainder")])
        data = deepcopy(self.data)
        data["bindings"] = [a for a in data["bindings"] if a["clause"] != po.ONE + "/article/3/i/v"]
        with self.assertRaises(ValueError):
            po.proof(data)

    def test_section_29_and_transition(self):
        rule = self.rules[po.FIVE + "/article/2"]
        self.assertEqual((rule["day"], rule["quality"]), ("2014-07-24", "whole"))
        self.assertEqual(rule["included"], [po.ACT + "/section/29"])
        terms = self.data["transition_as_made"]["terms"]
        self.assertIn("immediately after section 29", terms["regulation/1/1"])
        self.assertIn("Imperial Home Decor Scheme", terms["regulation/6"])
        self.assertIn("regulation 64(2)", terms["regulation/69/2"])

    def test_controlled_orders_only(self):
        ref = self.data["orders"][po.FIVE]
        feed = self.data["later_changes"][po.FIVE]
        order = {"item": po.FIVE, "parent": po.ACT, "status": "read", "order_change_feed": feed,
                 "order_xml": ref, "appointment_edition": ref, "made": "2014-06-30", "enabling_acts": [po.ACT],
                 "later_order_effects": [], "authority_status": "noLaterOrderEffectRecorded"}
        index = SimpleNamespace(paths=("section/29",))
        self.assertEqual(po.supplemental(po.PREVIOUS, [order], index, None), ())
        for updates in ({"authority_status": "laterOrderEffectsNeedReview"}, {"status": "makingDayUnresolved"},
                        {"order_change_feed": {}}, {"later_order_effects": [{}]},
                        {"order_change_feed": {**feed, "complete": False}},
                        {"order_change_feed": {**feed, "unique_entries": 1}}):
            self.assertEqual(po.supplemental(po.ACT, [{**order, **updates}], index, None), ())
        doc = SimpleNamespace(url=ref["url"], digest=ref["sha256"])
        with (patch.object(po, "parent"), patch.object(po, "feed_for", return_value=feed),
              patch.object(po, "order_text", return_value=(doc, {"2": "comes into force on 24th July 2014"}))):
            self.assertEqual(len(po.supplemental(po.ACT, [order, order], index, None)), 1)
            for updates in ({"made": "2014-07-31"}, {"enabling_acts": [po.PREVIOUS]}, {"appointment_edition": {}}):
                with self.assertRaises(ValueError):
                    po.supplemental(po.ACT, [{**order, **updates}], index, None)


if __name__ == "__main__":
    unittest.main()
