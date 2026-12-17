import json
import unittest
from collections import Counter
from pathlib import Path

from audit import civil_aviation_2012 as law
from audit.primary_cohort import appointment_sources
from audit.primary_cohort_sources import feed_for
from audit.primary_commencement import AS_OF
from audit.provision_assessment import effect_record, raw_effects, targets, within
from audit.recovered_appointments import provisions
from audit.sources import CACHE, OfficialSources


class OrderGates(unittest.TestCase):
    def test_orders_need_verified_controls(self):
        for item in law.ORDERS:
            feed = {"complete": True, "path": f"/changes/affected/{item}/data.feed", "unique_entries": 0}
            row = {"item": item, "status": "read", "order_change_feed": feed,
                   "authority_status": "noLaterOrderEffectRecorded", "later_order_effects": []}
            self.assertEqual(law.supplemental("ukpga/2012/10", [row], None, None), ())
            for update in ({"status": "failed"}, {"later_order_effects": ["modification"]},
                           {"authority_status": "laterOrderEffectsNeedReview"},
                           {"order_change_feed": {**feed, "complete": False}},
                           {"order_change_feed": {**feed, "path": "/wrong/"}},
                           {"order_change_feed": {**feed, "unique_entries": 1}}):
                self.assertEqual(law.supplemental(law.ACT, [{**row, **update}], None, None), ())


class CachedOrders(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        sources = OfficialSources(CACHE / "official", offline=True)
        try:
            original = law.parent(sources)
            index = provisions(original)
            captures = {k: {"url": law.xml_url(k, "made"), "sha256": v[1]} for k, v in law.ORDERS.items()}
            controls = {item: feed_for(sources, item) for item in law.ORDERS}
            if not all(f["complete"] for f in controls.values()):
                raise unittest.SkipTest("The optional official order feeds are unavailable")
            orders = appointment_sources(law.ACT, original, law.ORDERS, captures, controls, sources, index, {})
            cls.rules = [r for r, _ in law.supplemental(law.ACT, orders, index, sources)]
        except FileNotFoundError as e:
            raise unittest.SkipTest("The optional official XML cache is unavailable") from e
        cls.orders = orders
        cls.index = index
        cls.sources = sources

    def covers(self, path):
        return [(rule.day, rule.quality) for rule in self.rules
                if any(within(root, f"{law.ACT}/{path}") for root in rule.included)]

    def test_staged_starts(self):
        early = [("2013-04-06", "whole")]
        late = [("2014-04-01", "remainder")]
        partial = [("2013-04-06", "qualified"), *late]
        for path in ("section/3", "schedule/10/paragraph/3", "section/76/2", "section/76/3", "section/77",
                     "schedule/1", "schedule/8"):
            self.assertEqual(self.covers(path), early)
        for path in ("section/76/1", "section/76/4", "schedule/9/paragraph/17"):
            self.assertEqual(self.covers(path), partial)
        self.assertEqual(self.covers("section/76/5"), [("2013-04-06", "remainder")])
        for path in ("3/2/b", "3/3/b", "14/1", "14/2/b", "14/3/b", 2, 5, 8, 10, 13, 15, 16):
            self.assertEqual(self.covers(f"schedule/9/paragraph/{path}"), early + late)
        for path in ("3", "3/2/a", "3/3/a", "14", "14/2/a", "14/3/a", 1, 4, 9):
            self.assertEqual(self.covers(f"schedule/9/paragraph/{path}"), late)
        for path in ("section/82", "schedule/12"):
            self.assertEqual(self.covers(path), [("2014-03-11", "whole")])
        for path in ("part/1", "section/76", "section/100", "section/102", "section/103", "section/104",
                     "section/78", "section/81", "schedule/11", "schedule/10/paragraph/1", "schedule/10/paragraph/7"):
            self.assertEqual(self.covers(path), [])

    def test_identity_and_disjoint_parser_clauses(self):
        twice = law.supplemental(law.ACT, self.orders * 2, self.index, self.sources)
        self.assertEqual(len(twice), 8)
        self.assertEqual([r for r, _ in twice], self.rules)
        parsed = {o["item"] + "/" + s["clause"] for o in self.orders for s in o["appointments"]}
        self.assertTrue(parsed.isdisjoint(r.clause for r in self.rules))
        for order in self.orders:
            for update in ({"parent": "ukpga/2012/10"}, {"made": "2012-12-19"}, {"order_xml": {}}):
                with self.assertRaises(ValueError):
                    law.supplemental(law.ACT, [{**order, **update}], self.index, self.sources)
            covered = {**order, "appointments": [{"clause": "article/2"}, {"clause": "article/5"}]}
            self.assertEqual(law.supplemental(law.ACT, [covered], self.index, self.sources), ())

    def test_provision_counts(self):
        reads = [self.covers(path) for path in self.index.paths]
        exact = Counter(day for values in reads for day, quality in values if quality == "whole")
        self.assertEqual(exact, {"2013-04-06": 1851, "2014-03-11": 51})
        self.assertEqual(sum(bool(values) for values in reads), 1925)
        self.assertTrue(all(sum(q == "whole" for _, q in values) <= 1 for values in reads))

    def test_publisher_range_against_order(self):
        # The range "art. 2(1)-(3)" has no single article URI. Test it
        # separately without changing the audit's exact citation agreement.
        path = Path(".audit-cache/primary-cohorts/2012/sources.json")
        if not path.exists():
            self.skipTest("Optional annual feed manifest unavailable")
        feed = json.loads(path.read_bytes())["acts"][law.ACT]["effects"]
        addresses = {law.ACT + "/" + p for p in self.index.paths}
        counts = Counter()
        for _, _, _, element in raw_effects(self.sources, feed):
            row = effect_record(element, AS_OF)
            if row["affecting_act"] != law.FIRST or row["affecting_label"] != "art. 2(1)-(3)":
                continue
            self.assertEqual(row["type"], "coming into force")
            stage, = row["stages"]
            counts["entries"] += 1
            roots, _ = targets(element, row, self.index, addresses)
            self.assertTrue(roots)
            for root in roots:
                self.assertIn((stage["day"], stage["qualification"]), self.covers(root.removeprefix(law.ACT + "/")))
                counts[stage["qualification"]] += 1
        self.assertEqual(counts, {"entries": 168, "whole": 167, "qualified": 1, "remainder": 1})
