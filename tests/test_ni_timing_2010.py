import json
from unittest import TestCase

from audit import ni_timing_2010 as ni


class NorthernIrelandTiming2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((ni.OUTPUT / "coverage.json").read_bytes())
        cls.acts = {int(k.rsplit("/", 1)[-1]): r for k, r in cls.data["acts"].items()}

    def test_inventory_and_totals(self):
        self.assertEqual(set(self.acts), set(range(1, 17)) - {6, 8, 11})
        self.assertEqual(self.data["inventory_sha256"], ni.digest(ni.ORIGINALS))
        self.assertEqual(self.data["counts"]["sections"], 256)
        self.assertEqual(self.data["counts"]["schedules"], 24)
        self.assertEqual(self.data["counts"]["addresses"], 2416)
        self.assertEqual(self.data["counts"]["dated"], 627)
        self.assertEqual(self.data["counts"]["routes"], {ni.DEFAULT: 43, ni.ON: 219, ni.NEXT: 285,
                                                         ni.TWO: 80, ni.ORDER: 1762, ni.MIX: 27})
        self.assertEqual(len(self.data["law"]), 9)
        for act in self.acts.values():
            self.assertEqual(sum(r["addresses"] for r in act["groups"]), act["addresses"])
            self.assertEqual(len(act["mixed_or_qualified"]), act["counts"].get(ni.MIX, 0))

    def test_bindings_exclude_partial_or_appointed_subjects(self):
        for act in self.acts.values():
            dated = {p: b["day"] for b in act["bindings"] for p in b["roots"]}
            self.assertEqual(len(dated), sum(len(b["roots"]) for b in act["bindings"]))
            reserved = act["mixed_or_qualified"] + [p for c in act["clauses"].values()
                                                    if c["day"] is None for p in c["scope"]]
            self.assertTrue(all(ni.classify(p, dated) == ni.MIX for p in reserved))
        with self.assertRaises(ValueError):
            ni.classify("section/1/1", {"section/1": ni.ORDER, "section/1/1": ni.NEXT})

    def test_clocks_and_defaults(self):
        self.assertEqual(self.acts[1]["default"]["scope"], ["section/22", "section/23"])
        self.assertEqual(self.acts[3]["default"]["scope"], ["section/3"])
        self.assertEqual(self.acts[5]["default"]["day"], "2010-03-12")
        self.assertEqual(set(self.acts[10]["default"]["scope"]), set(ni.sections(35, 36, 37, 39, 40)))
        self.assertEqual(self.acts[15]["bindings"][0]["day"], "2011-02-15")
        self.assertEqual(set(self.acts[16]["default"]["scope"]), set(ni.sections(5, 7, 8, 9)))
        with self.assertRaises(ValueError):
            ni.verify_clock(ni.ON, self.acts[15]["clauses"]["section/9/2"]["text"])
        with self.assertRaises(ValueError):
            ni.verify_clock(ni.NEXT, "An operator's licence comes into force on Royal Assent.")

    def test_local_government_powers_are_not_the_whole_section(self):
        record = self.acts[7]
        binding, = record["bindings"]
        self.assertEqual(binding["day"], "2010-03-27")
        self.assertEqual(set(binding["roots"]), set(ni.sections("3/7", *range(9, 28))))
        self.assertIn("section/3", record["mixed_or_qualified"])
        self.assertIn("section/3/2/f", record["mixed_or_qualified"])

    def test_welfare_table_and_effect(self):
        self.assertEqual(self.acts[13]["day"], "2010-08-13")
        self.assertEqual(self.data["tables"]["welfare_effect"], "2010-08-14")
        self.assertEqual(set(self.acts[13]["mixed_or_qualified"]), {"section/32", "section/34", "schedule/4"})
        rows = self.data["tables"]["welfare"]
        self.assertEqual(len(rows), 16)
        self.assertEqual([m["member"] for m in rows[3]["members"] if m["route"] == ni.ON], [90])
        self.assertEqual([m["member"] for m in rows[7]["members"] if m["route"] == ni.ON], [7])
        self.assertIn("section/32/3", self.acts[13]["bindings"][0]["roots"])
        self.assertNotIn("section/32/2", self.acts[13]["bindings"][0]["roots"])

    def test_roads_partial_schedule_and_continuation_lines(self):
        rows = self.data["tables"]["roads"]
        self.assertEqual([r["row"] for r in rows if r["route"] == ni.ORDER], [3, 4, 10])
        self.assertEqual(rows[2]["title"], rows[3]["title"])
        record = self.acts[14]
        self.assertEqual(set(record["mixed_or_qualified"]), {"section/8", "section/8/1", "section/8/2",
                                                           "schedule/2", "schedule/2/paragraph/6", "schedule/3"})
        self.assertIn("schedule/2/paragraph/6/3", record["bindings"][0]["roots"])
        self.assertNotIn("schedule/2/paragraph/6/2", record["bindings"][0]["roots"])

    def test_correction_is_specific_to_original_xml(self):
        correction = self.data["correction"]
        self.assertEqual(correction["slip"]["date"], "2010-11-23")
        self.assertEqual(correction["printed"]["pdf_page"], 42)
        self.assertEqual(correction["printed_page"], 39)
        self.assertIn("S.I. 2003 No. 212", correction["enacted_text"])
        self.assertTrue(correction["enacted_link"].endswith("/uksi/2003/212"))
        self.assertEqual(correction["correct_reference"], "nisr/2003/212/article/2")
        self.assertIn("S.R. 2003 No. 212", correction["dated_text"])
        self.assertNotIn("S.I. 2003 No. 212", correction["dated_text"])

    def test_reproducibility(self):
        for file, key, build in (("Checked.lean", "proof_sha256", ni.proof),
                                 ("REPORT.md", "report_sha256", ni.report)):
            self.assertEqual(build(self.data), (ni.OUTPUT / file).read_text())
            self.assertEqual(ni.digest(ni.OUTPUT / file), self.data[key])
