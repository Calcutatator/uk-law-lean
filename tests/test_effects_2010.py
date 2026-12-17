from collections import Counter
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.effects_2010 import OUTPUT, PENSION, PILOT, TAX, read


class Effects2010Tests(TestCase):
    def setUp(self):
        self.data = read(OUTPUT / "coverage.json")

    def test_primary_inventory_and_each_category(self):
        data = self.data
        self.assertEqual(len(data["feeds"]), 91)
        self.assertEqual(len(data["inventory"]["candidate_instruments"]), 161)
        self.assertEqual(data["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertIsNone(data["in_force_denominator"])
        counts = Counter()
        for owner, feed in data["feeds"].items():
            subset = data["by_act"][owner]
            self.assertTrue(feed["complete"])
            self.assertEqual(feed["total_reported"], sum(subset.values()))
            self.assertEqual(feed["unique_entries"], data["inventory"]["by_act"][owner])
            counts.update(subset)
        self.assertEqual(counts, data["counts"])
        self.assertEqual(counts.total(), 10911)
        self.assertEqual(sum(counts[k] for k in ("self", "church", "secondary", "other_act")), 4631)
        self.assertEqual(sum(data["starts_by_authority"].values()), 4631)

    def test_pilots_do_not_supply_a_whole_territory_start(self):
        pilots = self.data["pilots"]
        self.assertEqual(self.data["by_act"][PILOT]["temporary"], 14)
        self.assertEqual({row["start"] for row in pilots.values()}, {"2011-06-30", "2011-10-07"})
        self.assertEqual({row["last_day"] for row in pilots.values()}, {"2012-06-29"})
        self.assertEqual(len({entry for row in pilots.values() for entry in row["effects"]}), 14)
        for row in pilots.values():
            self.assertTrue(row["areas"])
            self.assertEqual(len(row["effects"]), 7)

    def test_deemed_purposes_and_repeal_condition(self):
        data = self.data["deemed"]
        self.assertTrue(data["no_whole_schedule_date"])
        self.assertEqual(self.data["by_act"][TAX]["amendments"], 18)
        self.assertEqual(data["drinks_10"], list(range(1, 12)))
        self.assertEqual(data["packaging_10"], [*range(2, 10), 11])
        self.assertIn("6 April 2014", data["repeal_condition"])
        self.assertEqual(data["packaging_non_regulatory"], "2022-04-01")

    def test_conditional_sunset_displaced_by_repeal_with_two_savings(self):
        data = self.data["pension"]
        self.assertEqual(self.data["by_act"][PENSION], {"other": 1})
        self.assertLess(data["start"], data["general_repeal"])
        self.assertLess(data["general_repeal"], data["conditional_expiry"])
        self.assertIn("before its expiry or repeal", data["loss_saving"])
        self.assertIn("except in so far", data["scheme_saving"])
        self.assertTrue(data["dated_text_displayed"])
