from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit import editions_2011 as editions
from audit import welsh_orders_2011 as orders
from audit.annual_timing_2011 import ROOT, read
from audit.bulk import json_file
from audit.bulk_inputs import digest


class EditionsTests(TestCase):
    def test_receipt_complete_for_all_primary_registrations(self):
        data = read(editions.OUTPUT / "dated-sources.json")
        self.assertEqual(len(data["by_act"]), 80)
        self.assertEqual(data["by_act"].keys(), read(editions.TIMING)["acts"].keys())
        self.assertEqual(data["language_for_totals"], "en")
        self.assertEqual(data["without_dated"], [])
        self.assertIsNone(data["in_force_denominator"])
        self.assertEqual(data["totals"], {"original": 54436, "dated": 55440, "shared": 51700,
                                         "only_original": 2736, "only_dated": 3740, "no_comparison": 0, "distinct": 58176})
        for key, n in data["totals"].items():
            self.assertEqual(sum(r[key] for r in data["address_counts"].values()), n)
        self.assertEqual(data["proof_sha256"], digest(editions.OUTPUT / "EditionCoverage.lean"))
        for file, sha in data["dependencies"].items():
            self.assertEqual(digest(Path(file)), sha, file)

    def test_recovery_requires_correct_url_and_consistent_hash(self):
        owner = "ukpga/2011/7"
        url = editions.xml_url(owner, str(editions.AS_OF))
        canonical = {"url": url, "sha256": "a" * 64}
        with TemporaryDirectory() as temp:
            path = Path(temp)
            json_file(path / "sources.json", {"year": 2011, "audit_date": str(editions.AS_OF),
                      "acts": {owner: {"dated": {"url": url, "error": "timeout"}}}})
            with self.assertRaisesRegex(ValueError, "Unresolved capture"):
                editions.dates(path, {owner: {}}, {})
            json_file(path / "dated-recovered.json", {owner: canonical})
            self.assertEqual(editions.dates(path, {owner: {}}, {}), {owner: canonical})
            for key, value in (("url", "different"), ("sha256", "b" * 64)):
                json_file(path / "dated-rechecked.json", {owner: {**canonical, key: value}})
                with self.assertRaises(ValueError):
                    editions.dates(path, {owner: {}}, {})


class WelshOrderTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = read(orders.OUTPUT / "coverage.json")
        cls.orders = cls.receipt["orders"]

    def test_order_and_feed_counts(self):
        annual = read(ROOT / "published-effects/coverage.json")
        self.assertEqual(self.receipt["counts"], {"orders": 19, "entries": 551, "stages": 554, "dates": 22})
        self.assertIsNone(self.receipt["in_force_denominator"])
        self.assertEqual(self.receipt["proof_sha256"], digest(orders.OUTPUT / "Checked.lean"))
        self.assertEqual(self.receipt["capture_sha256"], digest(orders.OUTPUT / "sources.json"))
        for item, case in self.orders.items():
            self.assertEqual({s["day"] for s in case["stages"]}, set(case["days"]))
            self.assertEqual(len({s["id"] for s in case["stages"]}), annual["starts_by_authority"][item])
        self.assertEqual(sum(o["effects_on_order"] for o in self.orders.values()), 2)
        self.assertEqual(self.orders["wsi/2012/969"]["effects_on_order"], 2)

    def test_clock_time_cannot_be_removed(self):
        record = self.orders[orders.CLOCK]
        self.assertEqual(record["stages"][0]["qualifications"]["OtherQualification"], "at 16:00 hours")
        path, text = record["clauses"][0]
        self.assertEqual(orders.appointments(orders.CLOCK, {path: [text]})[0], ["2015-03-25"])
        with self.assertRaisesRegex(ValueError, "Changed time"):
            orders.appointments(orders.CLOCK, {path: [text.replace("16:00", "06:00")]})

    def test_education_gap_and_saving_clause(self):
        observed = {x["target"] for k in orders.EDUCATION for x in self.orders[k]["stages"]}
        self.assertEqual(observed, {f"s. {n}" for n in range(1, 26) if n != 16})
        self.assertEqual(self.orders["wsi/2012/1187"]["days"], ["2012-04-30"])
        self.assertEqual(self.orders["wsi/2013/2727"]["days"], ["2014-04-30", "2016-01-01"])
