import json
from copy import deepcopy
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.scottish_minimum_price_2012 import (
    ACT,
    CONTINUE,
    ORDERS,
    OUTPUT,
    PRICE,
    RAISE,
    TRADE,
    amount,
    order_chain,
    price_test,
    proof_source,
    source_pins,
    sunset,
)


class ScottishMinimumPriceTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_sunset_uses_full_start(self):
        days = self.result["dates"]
        self.assertEqual(sunset(days["full"]), ["2023-04-30", "2024-04-30"])
        self.assertNotEqual(sunset(days["orderPowers"]), sunset(days["full"]))
        self.assertEqual(days["continuationMade"], "2024-04-23")
        self.assertEqual(days["continuationEffective"], days["lastSix"])
        self.assertLess(days["continuationEffective"], days["increased"])

    def test_rate_and_amendment_are_separate(self):
        orders = self.result["orders"]
        self.assertEqual(amount(orders[PRICE]["articles"]["article/2"]), 50)
        self.assertEqual(self.result["rates"], [50, 65])
        for item, clause, phrase in [(CONTINUE, "article/2", "continue in effect"),
                                    (RAISE, "article/2/2", "50 pence")]:
            changed = deepcopy(orders)
            text = changed[item]["articles"][clause]
            changed[item]["articles"][clause] = text.replace(phrase, "51 pence")
            with self.assertRaises(ValueError):
                order_chain(None, changed)

    def test_trade_exception_needs_both_clauses(self):
        orders = self.result["orders"]
        self.assertEqual(orders[TRADE]["effective"], "2020-04-03")
        for index in (0, 1):
            changed = deepcopy(orders)
            changed[TRADE]["insertions"][index] = ""
            with self.assertRaisesRegex(ValueError, "trade purpose"):
                order_chain(None, changed)

    def test_whole_penny_floor_without_intermediate_rounding(self):
        self.assertEqual(price_test(65, 1250, 750)["pence"], "4875/8")
        self.assertEqual(price_test(65, 1250, 750)["least_pence"], 610)
        self.assertEqual(price_test(65, 4000, 700)["least_pence"], 1820)
        self.assertEqual(price_test(50, 4000, 700)["least_pence"], 1400)
        for row in self.result["examples"]:
            scaled = row["rate"] * row["basis_points"] * row["ml"]
            self.assertLess((row["least_pence"] - 1) * 100000, scaled)
            self.assertGreaterEqual(row["least_pence"] * 100000, scaled)

    def test_licensing_conditions_persist_across_versions(self):
        hashes = set()
        for edition in self.result["conditions"].values():
            self.assertEqual(set(edition), {"schedule-3-paragraph-6A", "schedule-4-paragraph-5A"})
            hashes.add(tuple(row["compact_text_sha256"] for row in edition.values()))
        self.assertEqual(len(hashes), 1)
        self.assertEqual(len(self.result["conditions"]), 3)

    def test_complete_order_controls(self):
        changes = self.result["changes_affecting"]
        self.assertEqual(len(changes[ACT]), 5)
        self.assertEqual(len(changes[PRICE]), 3)
        self.assertEqual([o for o in ORDERS if changes[o]], [PRICE])

    def test_judgment_is_limited_to_proposal(self):
        judgment = self.result["judgment"]
        self.assertEqual(judgment["citation"], "[2017] UKSC 76")
        self.assertEqual(set(judgment["paragraphs"]), {"1", "63", "64"})
        self.assertLess(judgment["day"], self.result["dates"]["orderPowers"])
        self.assertEqual(judgment["disposition"], "appeal dismissed")

    def test_replayable_sources_and_kernel_examples(self):
        self.assertEqual(source_pins(self.result), json.loads((OUTPUT / "capture.json").read_bytes()))
        self.assertEqual(self.result["capture_sha256"], digest(OUTPUT / "capture.json"))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        code, count = proof_source(self.result)
        self.assertEqual(count, self.result["checks"])
        self.assertEqual(code, (OUTPUT / "Checked.lean").read_text())
        self.assertIn("whiskyAppeal .increasedRate2024 = .notDecidedHere", code)
        self.assertNotEqual(proof_source({**self.result, "rates": [50, 66]})[0], code)
