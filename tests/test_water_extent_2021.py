import json
from collections import Counter
from unittest import TestCase

from audit import water_extent_2021 as water


class WaterExtentTests(TestCase):
    def test_exceptions_are_checked_at_the_amended_provision(self):
        for suffix in ("section/86", "section/86/7", "section/87", "section/84", "section/92"):
            for territory in water.TERRITORIES:
                self.assertIsNone(water.basis(f"{water.ACT}/{suffix}", territory))
        for suffix in ("section/86/6", "schedule/13"):
            self.assertEqual(water.basis(f"{water.ACT}/{suffix}", "scotland"), "industry")
        for suffix in ("", "/2", "/3"):
            path = f"{water.ACT}/section/88{suffix}"
            self.assertIsNone(water.basis(path, "scotland"))
            self.assertIsNotNone(water.basis(path, "northernIreland"))
        self.assertEqual(water.basis(water.ACT + "/section/88/1", "scotland"), "resources")
        self.assertIsNone(water.basis(water.ACT + "/section/95", "england"))
        self.assertIsNone(water.basis("ukpga/2021/3/section/78", "scotland"))

    def test_ledger_requires_every_territory_exactly_once(self):
        path = water.ACT + "/section/78"
        rows = [
            {
                "act": water.ACT,
                "path": path,
                "territory": t,
                "extent_reading": "insidePublishedExtent",
                "reported_later_effects": True,
                "start": ["noWholeAuthorityLocated"],
            }
            for t in water.TERRITORIES
        ]
        self.assertEqual(len(water.decide({path}, rows)), 2)
        for invalid in (
            rows[1:],
            rows + rows[:1],
            rows[:-1] + [rows[-1] | {"start": ["outsidePublishedExtent"]}],
            rows[:-1] + [rows[-1] | {"reported_later_effects": False}],
        ):
            with self.assertRaises(ValueError):
                water.decide({path}, invalid)

    def test_published_proof_tables_and_receipt(self):
        data = json.loads((water.OUTPUT / "coverage.json").read_bytes())
        decisions = data["decisions"]
        self.assertEqual(len(data["sources"]), 17)
        self.assertEqual(data["reviewed_addresses"], 87)
        self.assertEqual(len(decisions), 165)
        self.assertEqual(len({(r["path"], r["territory"]) for r in decisions}), len(decisions))
        self.assertEqual(Counter(r["territory"] for r in decisions), {"scotland": 81, "northernIreland": 84})
        self.assertEqual(Counter(r["prior"][0] for r in decisions), data["counts"])
        self.assertEqual(data["counts"], {"noWholeAuthorityLocated": 114, "wholeStarted": 49, "fullyStartedBy": 2})
        for row in decisions:
            self.assertEqual(row["act"], water.ACT)
            self.assertEqual(row["start"], ["outsidePublishedExtent"])
            self.assertEqual(row["start"], row["ordinary"])
            self.assertTrue(row["reported_later_effects"])
            rule = water.basis(row["path"], row["territory"])
            self.assertEqual(row["basis"], water.PARENT + " and " + water.BASIS[rule])
        for file, value in data["outputs"].items():
            self.assertEqual(water.digest(water.OUTPUT / file), value)
