import json
from dataclasses import asdict
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase
from unittest.mock import Mock, patch

from audit import finance_scope_2011 as finance
from audit.bulk_inputs import digest
from audit.sources import xml_url


class FinanceScopeTests(TestCase):
    def setUp(self):
        self.receipt = json.loads((finance.OUTPUT / "sources.json").read_bytes())
        self.table = finance.partition()
        self.direct = finance.direct(self.table, xml_url(finance.ACT, "enacted"), xml_url(finance.BASIS, finance.ASSENT))
        self.words = {p: "plain text" for p in self.table}
        self.words.update(self.receipt["timing_phrases"])
        self.words.update(self.receipt["application_and_savings"])
        self.words["schedule/23/paragraph/65/1"] = "This Schedule—"

    def covered(self, path, territory="wales"):
        return [r.authority.day for r in self.direct if
                finance.life.scope_covers(r.authority, f"{finance.ACT}/{path}", territory)]

    def test_receipt_partition_and_exact_rules(self):
        self.assertEqual(self.receipt["reader_sha256"], digest(Path(finance.__file__)))
        self.assertEqual(self.receipt["root_decisions"], self.table)
        self.assertEqual(len(self.direct), 102)
        self.assertEqual(self.receipt["direct_rules"], json.loads(json.dumps([asdict(r) for r in self.direct])))
        self.assertEqual(sum(self.receipt["address_counts"].values()), 3960)
        self.assertEqual(len(self.receipt["historical"]["absent_original_addresses"]), 20)
        with patch.dict(finance.RESERVED, {"overlap": (3,)}), self.assertRaisesRegex(ValueError, "Overlapping"):
            finance.partition()

    def test_exact_boundaries_and_effect_dates(self):
        for territory in finance.TERRITORIES:
            self.assertEqual(self.covered("section/84/3", territory), ["2011-07-24"])
            self.assertEqual(self.covered("schedule/23/paragraph/65/2", territory), ["2012-04-01"])
            self.assertEqual(self.covered("section/86/1", territory), [finance.ASSENT])
            self.assertEqual(self.covered("schedule/19/paragraph/4/8", territory), [finance.ASSENT])
        for path in ("section/24", "section/29/1", "section/68", "section/79/2", "section/16/2", "section/19/7",
                     "section/42", "section/43", "section/49/6", "section/88", "section/89/1", "section/94"):
            self.assertEqual(self.covered(path), [], path)

    def test_exclusions_block_parent_and_descendants(self):
        for p in self.receipt["exceptions"]:
            for path in (finance.root_of(p), p, p + "/1"):
                self.assertEqual(self.covered(path), [], path)
        for p in self.receipt["historical"]["absent_original_addresses"]:
            self.assertEqual(finance.classify(p, self.table), "scheduleException")
        for p in ("schedule/19/paragraph/17", "schedule/16/paragraph/60", "schedule/24/paragraph/3"):
            self.assertEqual(self.covered(p), [finance.ASSENT])

    def test_reader_rejects_moved_threshold_or_extra_commencement(self):
        self.assertEqual(finance.host_checks(self.words, self.table), self.receipt["timing_phrases"])
        for path in ("section/84/4", "section/16/2", "section/19/7", "section/43/13", "section/42/8",
                     "section/49/6", "schedule/5/paragraph/7/2/e", "schedule/23/paragraph/65/1",
                     "schedule/23/paragraph/65/1/b", "schedule/23/paragraph/65/2"):
            with self.subTest(path=path), self.assertRaises(ValueError):
                finance.host_checks({**self.words, path: "other"}, self.table)
        with self.assertRaisesRegex(ValueError, "commencement words"):
            finance.host_checks({**self.words, "section/40": "This section comes into force later"}, self.table)

    def order(self, item):
        _, _, made, _, pin = finance.ORDERS[item]
        ref = {"url": xml_url(item, "made"), "sha256": pin}
        return {"item": item, "status": "read", "parent": finance.ACT, "made": made, "enabling_acts": [finance.ACT],
                "order_xml": ref, "appointment_edition": ref, "authority_status": "noLaterOrderEffectRecorded",
                "later_order_effects": [], "order_change_feed": self.receipt["order_controls"][item]}

    def test_appointments_do_not_bypass_change_control(self):
        for item in finance.ORDERS:
            order = self.order(item)
            feed = order["order_change_feed"]
            self.assertEqual(finance.supplemental("ukpga/2011/10", [order], None, None), ())
            for update in ({"authority_status": "laterOrderEffectsNeedReview"}, {"status": "originalUnavailable"},
                           {"order_change_feed": {}}, {"order_change_feed": {**feed, "unique_entries": 1}},
                           {"later_order_effects": ["new"]}):
                self.assertEqual(finance.supplemental(finance.ACT, [{**order, **update}], None, None), ())
            with (patch.object(finance, "feed_for", return_value={}),
                  self.assertRaisesRegex(ValueError, "later effects")):
                finance.supplemental(finance.ACT, [order], None, None)

    def test_appointment_dates_and_identity(self):
        sources = Mock()
        parsed = {row["clause"]: row for row in self.receipt["orders"]}
        for item, (n, _, _, day, _) in finance.ORDERS.items():
            row = self.order(item)
            self.assertEqual(parsed[item + "/article/2"]["included"], [f"{finance.ACT}/section/{n}"])
            self.assertEqual(parsed[item + "/article/2"]["day"], day)
            sources.document.return_value = SimpleNamespace(url=row["order_xml"]["url"], digest=row["order_xml"]["sha256"])
            for update in ({"made": day}, {"parent": "ukpga/2011/10"}, {"appointment_edition": {}}):
                with self.assertRaisesRegex(ValueError, "order identity"):
                    finance.check_order({**row, **update}, {}, sources)

    def test_edition_or_effect_drift(self):
        doc = SimpleNamespace(digest="other")
        with self.assertRaisesRegex(ValueError, "Original Act changed"):
            finance.rules(doc, None, None)
        with patch.object(finance, "feed_for", return_value={"complete": False}), self.assertRaisesRegex(ValueError, "feed"):
            finance.check_feeds(None)
        fake = Mock()
        fake.document.return_value = SimpleNamespace(digest="other", url=xml_url(finance.ACT, finance.FIRST))
        with self.assertRaisesRegex(ValueError, "historical edition"):
            finance.historical(doc, self.table, fake)
