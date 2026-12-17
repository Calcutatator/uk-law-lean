import json
from copy import deepcopy
from unittest import TestCase

from audit import westminster_timing_2010 as w


class WestminsterTiming2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((w.OUTPUT / "coverage.json").read_bytes())
        cls.acts = {int(k.rsplit("/", 1)[-1]): r for k, r in cls.data["acts"].items()}

    def starts(self, n):
        return {p: b["day"] for b in self.acts[n]["bindings"] for p in b["roots"]}

    def test_population(self):
        self.assertEqual(set(self.acts), set(range(1, 42)) - {4, 5, 8, 12, 13, 30, 31, 33})
        self.assertEqual(self.data["inventory_sha256"], w.digest(w.ORIGINALS))
        self.assertEqual(self.data["counts"], {
            "acts": 33, "sections": 802, "schedules": 69, "addresses": 12896, "fragments": 12908,
            "dated": 3691, "bindings": 39, "units": 464,
            "routes": {w.DEFAULT: 107, w.ON: 1843, w.INSTANT: 30, w.NEXT: 545,
                       w.ONE: 186, w.TWO: 890, w.YEAR: 120, w.ORDER: 8466, w.MIX: 709},
        })
        self.assertEqual(sum(len(r["shared_addresses"]) for r in self.acts.values()), 9)
        for act in self.acts.values():
            self.assertEqual(sum(r["addresses"] for r in act["groups"]), act["addresses"])
            self.assertEqual(len(act["mixed_or_qualified"]), act["counts"].get(w.MIX, 0))

    def test_semantic_pins_ignore_only_proof_positions(self):
        timing = json.loads(w.TIMING.read_bytes())["acts"]
        for n in self.acts:
            row = deepcopy(timing[f"ukpga/2010/{n}"])
            pin = self.acts[n]["timing_record_sha256"]
            self.assertEqual(w.stamp(row), pin)
            row["readings"][0].update(proof_file="New", check_number=-1)
            self.assertEqual(w.stamp(row), pin)
            row["readings"][0]["rule"]["value"] = "changed"
            self.assertNotEqual(w.stamp(row), pin)

    def test_disjoint_bindings(self):
        for n, act in self.acts.items():
            direct = self.starts(n)
            self.assertEqual(len(direct), sum(len(b["roots"]) for b in act["bindings"]))
            reserved = act["mixed_or_qualified"] + list(act["shared_addresses"])
            reserved.extend(p for c in act["clauses"].values() if c["route"] in (w.ORDER, w.INSTANT) for p in c["scope"])
            reserved.extend(p for c in act["joint_or_split_order_routes"] for p in c["roots"])
            self.assertTrue(all(w.classify(p, direct) == w.MIX for p in reserved))
            self.assertTrue(all(w.classify(p, direct) == day for p, day in direct.items()))
        with self.assertRaises(ValueError):
            w.classify("section/2/1", {"section/2": w.ON, "section/2/1": w.ORDER})
        self.assertEqual(w.classify("section/20", {"section/2": w.ON}), w.MIX)

    def test_defaults_and_instant(self):
        self.assertEqual({n for n, act in self.acts.items() if act["default"]["scope"]}, {3, 7, 14, 19, 34, 39})
        self.assertEqual(self.starts(7), {"section/8": "2010-03-18"})
        self.assertEqual(self.starts(19), {"section/4": "2010-04-08"})
        self.assertEqual(self.starts(2), {})
        self.assertEqual(self.acts[2]["clauses"]["section/3/2"]["route"], w.INSTANT)
        self.assertEqual(self.starts(10), {})
        self.assertEqual(self.starts(18), {})
        self.assertEqual(len(self.data["law"]), 5)

    def test_makers_and_pilot_authority(self):
        for n, k, maker in [(15, "216/2", "Lord Chancellor"), (15, "216/3", "a Minister of the Crown"),
                            (17, "59/3", "Scottish Ministers"),
                            (25, "52/2", "a Minister of the Crown, or two or more Ministers of the Crown acting jointly"),
                            (28, "26/3", "the Treasury or the Secretary of State")]:
            record = self.acts[n]["clauses"]["section/" + k]
            self.assertEqual(record["value"], maker)
            self.assertIn(maker, record["text"])
            self.assertIsNone(record["day"])
        with self.assertRaises(ValueError):
            w.route(17, w.Rule("commencement", "byAppointment", "Secretary of State"), "Scottish Ministers by order")
        self.assertIn("does not affect", self.acts[17]["authority_text"]["section/33/4"])
        self.assertEqual(self.starts(17)["section/33"], "2010-04-08")
        self.assertNotIn("section/32", self.starts(17))

    def test_body_and_schedule_divisions(self):
        self.assertEqual(self.starts(9)["section/26"], "2010-05-25")
        self.assertEqual(self.starts(9)["schedule/2"], "2010-03-25")
        self.assertIn("section/186/2", self.starts(15))
        for p in ("section/186", "section/186/1", "section/202", "section/206", "section/211", "schedule/24"):
            self.assertNotIn(p, self.starts(15))
        self.assertEqual(self.starts(23)["section/17/10"], "2010-04-08")
        self.assertNotIn("section/19/5", self.starts(23))
        self.assertIn("section/19/4", self.starts(23))
        self.assertEqual(self.starts(24)["section/28/8"], "2010-06-08")
        self.assertNotIn("section/28/7", self.starts(24))
        self.assertIn("schedule/1/paragraph/10/4", self.starts(24))
        self.assertNotIn("schedule/1/paragraph/10/2", self.starts(24))
        self.assertNotIn("section/41/2", self.starts(24))
        self.assertIn("section/23", self.starts(26))
        self.assertNotIn("section/25", self.starts(26))
        self.assertIn("schedule/paragraph/6", self.starts(27))
        self.assertNotIn("schedule/paragraph/7", self.starts(27))
        self.assertNotIn("section/35", self.starts(27))

    def test_financial_services_split_and_nested_exceptions(self):
        d = self.starts(28)
        self.assertIn("schedule/1/paragraph/2", d)
        self.assertNotIn("schedule/1/paragraph/1", d)
        self.assertNotIn("section/2/6", d)
        self.assertEqual(d["section/3/1"], "2010-04-08")
        self.assertEqual(d["section/3/2"], "2010-06-08")
        self.assertEqual(d["schedule/2/paragraph/33/3"], "2010-04-08")
        self.assertEqual(d["schedule/2/paragraph/33/4"], "2010-06-08")
        self.assertNotIn("schedule/2/paragraph/33/2", d)
        self.assertNotIn("schedule/2/paragraph/24/3", d)
        self.assertNotIn("section/24/1", d)

    def test_flood_print_and_dated_wording(self):
        from_disk = self.data["numbering"]["ukpga/2010/29"]
        self.assertEqual(from_disk["finding"], "printedAndDated")
        self.assertEqual(from_disk["printed"]["pdf_page"], 4)
        self.assertEqual(from_disk["correction_slips"], [])
        self.assertEqual(from_disk["territories"], ["E", "W"])
        for k in ("printed", "enacted", "dated"):
            self.assertEqual(from_disk[k]["labels"], list("abcdee"))
            self.assertEqual(from_disk[k]["wording"][-2:], ["groundwater, or",
                                                            "anything else (including any combination of factors)."])
        self.assertEqual(from_disk["checked_effects"], 435)
        self.assertEqual(from_disk["order"]["limited_day"], "2010-09-01")
        self.assertEqual(from_disk["order"]["remainder_day"], "2010-10-01")
        self.assertEqual(from_disk["order_effects"]["unique_entries"], 0)
        self.assertEqual(set(self.starts(29)), {"section/48", "section/49"})
        self.assertIn("schedule/4/paragraph/43", self.acts[29]["clauses"]["section/49/3/a"]["scope"])

    def test_xml_only_and_repeal(self):
        item = self.data["numbering"]["ukpga/2010/17"]
        self.assertEqual(item["finding"], "xmlOnly")
        self.assertEqual(item["printed"]["labels"], list("234"))
        self.assertEqual(item["enacted"]["labels"], list("224"))
        self.assertEqual(item["dated"]["labels"], [])
        self.assertEqual(item["repeal"]["day"], "2013-10-31")

    def test_conditional_and_remainder(self):
        self.assertNotIn("section/4/4", self.acts[37]["clauses"])
        self.assertEqual(self.starts(37)["section/3"], "2010-12-16")
        self.assertEqual(self.starts(38)["schedule/1/paragraph/10"], "2010-12-17")
        self.assertNotIn("schedule/1/paragraph/11", self.starts(38))
        self.assertNotIn("section/52", self.starts(38))
        self.assertEqual(self.starts(38)["section/53"], "2010-12-16")
        self.assertEqual(self.starts(40)["schedule"], "2011-01-21")

    def test_reproducibility(self):
        for name, key, build in (("Checked.lean", "proof_sha256", w.proof),
                                 ("REPORT.md", "report_sha256", w.report)):
            self.assertEqual(build(self.data), (w.OUTPUT / name).read_text())
            self.assertEqual(w.digest(w.OUTPUT / name), self.data[key])
