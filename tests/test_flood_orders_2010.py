import json
from collections import Counter
from copy import deepcopy
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase

from audit import flood_orders_2010 as m


class FloodOrders2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.state = json.loads((m.OUTPUT / "sources.json").read_bytes())
        cls.data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        cls.rows = cls.data["bindings"]
        cls.roots = {(r["stage"], path): r for r in cls.rows for path in r["roots"]}
        cls.orders = cls.data["orders"]

    def test_strict_source_identity_and_controls(self):
        m.validate_capture(self.state)
        for order, field in ((m.AMENDED, "revised"), (m.AMENDED, "amendment"), ("wsi/2012/2048", "original_cy"),
                             ("uksi/2024/363", "changes")):
            state = deepcopy(self.state)
            del state["orders"][order][field]
            with self.assertRaises(ValueError):
                m.validate_capture(state)
        self.assertEqual(list(m.supplemental("ukpga/2010/28", [], None, None)), [])
        self.assertEqual(list(m.reviewed_changes("ukpga/2010/28", [], None, None)), [])

    def test_each_published_group_is_matched_once(self):
        self.assertEqual(set(self.orders), set(m.ITEMS))
        for item, order in self.orders.items():
            published = {(st["target"], st["authority"]): st["stage"] for st in order["stages"]}
            self.assertEqual(len(published), len(order["stages"]))
            self.assertEqual(m.target_groups(item), published)
            words = {lang: entry["articles"] for lang, entry in order["text"].items()}
            for name, info in order["clocks"].items():
                m.check_words(name, words)
                self.assertEqual(m.clock(name, order["made"], words), info["day"])
        self.assertEqual(self.data["counts"], {"orders": 15, "entries": 338, "clocks": 21, "days": 19,
                         "bindings": 94, "roots": {"whole": 194, "remainder": 63, "qualified": 94}})
        self.assertEqual(len(self.roots), 351)

    def test_first_order_territories(self):
        for path, territory in (("16/1", "england"), ("16/2", "wales"), ("46/1", "scotland")):
            self.assertEqual(self.roots["october", "section/" + path]["territories"], [territory])
        self.assertNotIn(("october", "section/46"), self.roots)
        for n in range(2, 6):
            self.assertEqual(self.roots["october", f"section/46/{n}"]["quality"], m.LIMIT)
        cross_border = self.roots["reservoirPowers", "schedule/4/paragraph/43"]
        self.assertEqual(cross_border["territories"], ["england", "wales", "scotland"])
        self.assertEqual(self.roots["englishCoast", "section/11"]["day"], "2011-07-19")
        self.assertEqual(self.roots["strategies", "section/11"]["territories"], ["wales"])

    def test_undertakers_and_reservoirs(self):
        for stage, sec in (("agreements", 42), ("charges", 45), ("october", 35), ("october", 43)):
            self.assertEqual(self.roots[stage, f"section/{sec}"]["quality"], m.LIMIT)
        for stage, numbers in (("welshReservoirs", {12, 15, 16, 17, 18, 19}), ("englishReservoirs", {2, 10, 25})):
            qualified = {int(p.split("/")[-1]) for (s, p), b in self.roots.items()
                         if s == stage and p.startswith("schedule/4") and b["quality"] == m.LIMIT}
            self.assertEqual(qualified, numbers)
        charges = self.roots["charges", "section/45"]
        self.assertTrue(charges["clause_cy"].endswith("/section/2"))
        self.assertTrue(charges["clause"].endswith("/article/2"))

    def test_remainders_and_non_contiguous_drainage(self):
        self.assertEqual(self.roots["controls", "section/15"]["quality"], m.LIMIT)
        sanctions = self.roots["welshSanctions", "section/15"]
        self.assertEqual((sanctions["quality"], sanctions["territories"]), (m.REST, ["wales"]))
        paths = {p for (s, p) in self.roots if s == "drainage" and p.startswith("schedule/2/paragraph/32")}
        self.assertEqual(paths, {f"schedule/2/paragraph/32/{i}" for i in range(1, 8) if i != 4})
        self.assertNotIn(("drainage", "section/32"), self.roots)
        self.assertEqual(self.roots["sustainablePowers", "section/32"]["day"], "2018-05-02")
        self.assertEqual(self.roots["sustainableRest", "section/32"]["day"], "2019-01-07")
        self.assertNotIn(("sustainableRest", "schedule/3/paragraph/19A"), self.roots)
        self.assertNotIn(("administration", "schedule/5/paragraph/6"), self.roots)
        self.assertEqual(self.roots["administrationLast", "schedule/5/paragraph/6"]["day"], "2024-03-15")

    def test_changes_and_published_discrepancies(self):
        review = self.orders[m.AMENDED]["order_change_review"]
        self.assertEqual(review["changed"], ["article/5/2/a", "article/5/2/b"])
        self.assertFalse(review["appointments_changed"])
        self.assertEqual(self.data["annotations"]["exact"], 333)
        self.assertEqual(len(self.data["annotations"]["no_note"]), 4)
        self.assertEqual(self.data["annotations"]["different_label"]["attached_to"], "schedule/2/paragraph/32")
        observation = self.state["prints"]["wsi/2012/2048"]["observations"][1]
        self.assertNotEqual(observation["english_gloss"], observation["welsh"])
        self.assertEqual(self.state["prints"]["wsi/2016/79"]["observations"][0]["pdf_page"], 9)

    def test_mutated_date_and_subject_are_rejected(self):
        words = deepcopy(self.orders["wsi/2016/79"]["text"]["cy"]["articles"])
        en = self.orders["wsi/2016/79"]["text"]["en"]["articles"]
        words["article/2"] = ["2 Ebrill 2016"]
        with self.assertRaises(ValueError):
            m.clock("welshReservoirs", "2016-02-01", {"cy": words, "en": en})
        words["article/3/3/a"] = ["29 o ddiwrnodau"]
        with self.assertRaises(ValueError):
            m.check_words("welshReservoirs", {"cy": words, "en": en})
        with self.assertRaises(ValueError):
            m.authority(self.rows[0], SimpleNamespace(paths=[]))

    def test_receipt_reconstruction(self):
        self.assertIsNone(self.data["in_force_denominator"])
        counts = Counter(b["quality"] for b in self.rows for _ in b["roots"])
        self.assertEqual(counts, self.data["counts"]["roots"])
        for row in self.rows:
            self.assertEqual(row["basis"], "appointmentWithOrderChangesChecked")
            self.assertEqual(row["url"], m.TNA + "/" + row["clause"] + "/made")
            self.assertTrue(row["clause"].startswith(row["order"] + "/article/"))
        self.assertEqual(m.proof(self.data), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(self.data, self.state), (m.OUTPUT / "README.md").read_text())
        self.assertEqual(self.data["capture_sha256"], m.digest(m.OUTPUT / "sources.json"))
        for path, digest in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), digest)
