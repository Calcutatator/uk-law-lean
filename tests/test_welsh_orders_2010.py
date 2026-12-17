import json
from copy import deepcopy
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase

from audit import welsh_orders_2010 as m


class WelshOrders2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        cls.orders = cls.data["orders"]
        cls.rows = [b for owner in cls.data["acts"] for b in m.bindings(owner, cls.data)]

    def test_receipt_requires_welsh_text_and_change_controls(self):
        state = json.loads((m.OUTPUT / "sources.json").read_bytes())
        m.validate_capture(state)
        for field in ("original_cy", "original", "changes"):
            other = deepcopy(state)
            del other["orders"][m.WEST][field]
            with self.assertRaises(ValueError):
                m.validate_capture(other)

    def test_citations_and_territorial_limits(self):
        self.assertEqual(len(self.rows), 101)
        for row in self.rows:
            self.assertEqual(row["basis"], "appointmentWithOrderChangesChecked")
            self.assertEqual(row["territories"], ["wales"])
            self.assertEqual(row["url"], m.TNA + "/" + row["clause"] + "/made")
            self.assertEqual(row["url_cy"], m.TNA + "/" + row["clause_cy"] + "/made/welsh")
            self.assertEqual(self.orders[row["order"]]["owner"], row["owner"])
        duty, = [b for b in self.rows if b["stage"] == "playDuty"]
        self.assertTrue(duty["clause_cy"].endswith("/section/2/2"))
        self.assertEqual(duty["roots"], m.s("11/3", "11/4"))
        latest, = self.orders["wsi/2025/1193"]["stages"]
        self.assertIsNone(latest["application"])
        self.assertEqual(latest["extent"], "E+W")

    def test_locations_never_promoted_to_whole_dates(self):
        local = [r for r in self.rows if r["stage"] in m.LOCAL]
        self.assertEqual(len(local), 6)
        for row in local:
            self.assertEqual(row["quality"], "qualified")
            self.assertIn("section/58/6/d", row["excluded"])
        west = next(b for b in local if b["stage"] == "west")
        index = SimpleNamespace(paths=west["roots"] + west["excluded"])
        self.assertEqual(m.authority(west, index).quality, "qualified")
        with self.assertRaises(ValueError):
            m.authority(west, SimpleNamespace(paths=west["roots"]))
        self.assertEqual(self.data["print_checks"][m.WEST]["county_table"][0], "Carmarthenshire Sir Gaerfyrddin")

    def test_amended_order_and_children_schedule_boundaries(self):
        amended = self.orders[m.AMENDED]
        self.assertEqual(len(amended["changes"]), 4)
        self.assertEqual(amended["days"], ["2011-04-01"])
        paras, = [r for r in self.rows if r["stage"] == "childCare" and r["roots"][0].startswith("schedule/1")]
        self.assertEqual(paras["roots"], m.p(*range(1, 19), *range(21, 29)))
        self.assertEqual(len(self.data["print_checks"]), 4)

    def test_qualified_starts_and_remainders(self):
        stages = {(b["stage"], path): b["quality"] for b in self.rows for path in b["roots"]}
        self.assertEqual(stages["care", "section/17"], "qualified")
        self.assertEqual(stages["primaryCare", "section/17"], "remainder")
        self.assertEqual(stages["schemes", "section/45"], "remainder")
        self.assertEqual(stages["levyRemainder", "schedule/2"], "qualified")
        self.assertNotIn(("levyRemainder", "section/4/3"), stages)
        self.assertNotIn(("carerEarly", "section/2/2"), stages)
        self.assertEqual(stages["carerLater", "section/2/2"], "whole")

    def test_dates_require_both_languages(self):
        for order in self.orders.values():
            for name, info in order["clocks"].items():
                self.assertEqual(m.clock(name, order["made"], info["english"], info["welsh"]), info["day"])
                with self.assertRaises(ValueError):
                    m.clock(name, order["made"], info["english"], "different")

    def test_checked_evidence(self):
        self.assertEqual(self.data["counts"]["roots_by_quality"], {"whole": 169, "remainder": 30, "qualified": 70})
        self.assertEqual(len(self.orders), 17)
        self.assertEqual(sum(len(x["stages"]) for x in self.orders.values()), 293)
        self.assertIsNone(self.data["in_force_denominator"])
        self.assertEqual(m.proof(self.data), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
        self.assertEqual(self.data["capture_sha256"], m.digest(m.OUTPUT / "sources.json"))
        for path, digest in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), digest)
