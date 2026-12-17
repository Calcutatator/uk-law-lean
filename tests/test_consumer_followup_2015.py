import gzip
import json
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit import consumer_followup_2015 as cf


def table(name):
    with gzip.open(cf.OUTPUT / (name + ".jsonl.gz")) as stream:
        return {cf.address(x): x for x in map(json.loads, stream)}


class ConsumerFollowup2015Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.evidence = cf.read(cf.OUTPUT / "sources.json")
        cls.resolved = table("resolutions")
        cls.held = table("retained")
        cls.links = cls.evidence["inheritedExtent"]

    def result(self, addr, territory="england"):
        return self.resolved[cf.ACT + "/" + addr, territory]["start"]

    def reason(self, addr, territory="england"):
        return self.held[cf.ACT + "/" + addr, territory]["reason"]

    def test_strict_parent_partition(self):
        actual = self.resolved | self.held
        self.assertFalse(self.resolved.keys() & self.held.keys())
        self.assertEqual(len(actual), 9766)
        self.assertEqual(len(self.resolved), 7606)
        self.assertEqual(Counter(x["start"][0] for x in self.resolved.values()),
                         {"wholeStarted": 4519, "fullyStartedBy": 2926, "outsidePublishedExtent": 161})
        parent = {cf.address(r): r for r in cf.rows("lifecycle") if r["start"][0] in cf.OPEN}
        self.assertEqual(parent.keys(), actual.keys())
        for address, item in actual.items():
            self.assertEqual(item["prior"], parent[address]["start"])
            self.assertTrue(parent[address]["reported_later_effects"])
        for item in self.resolved.values():
            self.assertEqual(set(item), {"act", "path", "territory", "prior", "start", "basis"})
            self.assertEqual(cf.transition(item["basis"].split(" | ")[0]), item["start"])

    def test_both_order_substitutions_must_match(self):
        sources = cf.OfficialSources(cf.CACHE / "official", offline=True)
        made = sources.document(cf.MAIN, "made")
        consolidated = sources.document(cf.MAIN, "2016-03-22")
        self.assertEqual(cf.verify_amended(made, consolidated), self.evidence["amendedOrder"])
        paragraph = cf.element(consolidated, "article-6-2")
        words = next(paragraph.iter(cf.LEG + "Text"))
        words.text = "A spurious qualification " + (words.text or "")
        with self.assertRaises(ValueError):
            cf.verify_amended(made, consolidated)

    def test_transport_parent_has_only_an_upper_bound(self):
        self.assertEqual(self.result("section/48"), ["fullyStartedBy", "2016-10-01"])
        self.assertEqual(self.result("section/48/4"), ["fullyStartedBy", "2016-10-01"])
        self.assertEqual(self.result("section/48/5"), ["wholeStarted", "2015-03-26"])
        self.assertEqual(self.result("section/59"), ["fullyStartedBy", "2016-10-01"])
        self.assertEqual(self.result("section/60"), ["wholeStarted", "2015-10-01"])
        self.assertEqual(self.result("schedule/4/paragraph/6"), ["fullyStartedBy", "2016-10-01"])
        self.assertEqual(self.result("schedule/4/paragraph/7"), ["wholeStarted", "2015-10-01"])

    def test_only_exact_sections_support_goods_commencement(self):
        self.assertEqual(self.result("section/22/3/a"), ["wholeStarted", self.evidence["consumerGoodsDate"]])
        self.assertEqual(self.result("section/27", "scotland"), ["wholeStarted", "2015-10-01"])
        with self.assertRaises(ValueError):
            cf.decide(cf.ACT + "/section/27/1", "wales", True, self.links)
        self.assertEqual(self.result("section/77"), ["fullyStartedBy", "2015-10-01"])
        self.assertEqual(self.result("section/81"), ["fullyStartedBy", "2015-10-01"])
        self.assertEqual(self.result("schedule/8/paragraph/12"), ["fullyStartedBy", "2015-10-01"])
        self.assertEqual(self.result("schedule/5/paragraph/12"), ["wholeStarted", "2015-03-26"])

    def test_welsh_replacement_and_distinct_limits(self):
        order = self.evidence["orders"][cf.WALES]
        self.assertIn("23 November 2015", order["articles"]["article-2"])
        self.assertIn("23 Tachwedd 2015", order["welsh"]["articles"]["section-2"])
        self.assertIn("wedi ei ddirymu", order["welsh"]["articles"]["section-4"])
        self.assertEqual(self.result("section/83"), ["fullyStartedBy", "2015-05-27"])
        self.assertEqual(self.result("section/83", "wales"), ["fullyStartedBy", "2015-11-23"])
        self.assertEqual(self.result("section/88/5", "wales"), ["wholeStarted", "2015-03-26"])
        self.assertEqual(self.reason("schedule/9", "wales"), "welshSchedule")
        self.assertEqual(self.reason("schedule/10"), "ticketingSchedule")
        self.assertEqual(self.result("section/89"), ["wholeStarted", "2015-09-01"])
        self.assertEqual(self.result("section/89", "northernIreland"), ["outsidePublishedExtent"])
        self.assertNotIn((cf.ACT + "/section/89", "wales"), self.resolved)

    def test_new_addresses_and_omissions_are_never_conflated(self):
        self.assertEqual(sum(r["reason"] == "laterAddress" for r in self.held.values()), 1068)
        self.assertEqual(cf.decide(cf.ACT + "/section/22/3/a", "wales", False, self.links),
                         (None, "laterAddress"))
        original = [r for r in self.resolved.values() if r["prior"] == ["extentUnresolved"]]
        self.assertEqual(len(original), 40)
        self.assertTrue(all(r["path"].startswith(cf.ACT + "/schedule/5/paragraph/4/") and
                            r["start"] == ["fullyStartedBy", "2015-10-01"] for r in original))
        self.assertEqual(self.reason("schedule/5/paragraph/10"), "sameDayChange")
        self.assertEqual(self.reason("schedule/5"), "sameDayChange")

    def test_only_express_statutory_exclusions(self):
        for row in self.resolved.values():
            if row["start"] == ["outsidePublishedExtent"]:
                link = self.links[row["basis"].split(" via ")[1]]
                self.assertTrue(link["explicitExclusions"])
                self.assertIn(link["target"], ("ukpga/2004/8", "ukpga/1977/50", "ukpga/1982/29"))
                self.assertIsNotNone(link["targetPart"])
        self.assertEqual(self.result("schedule/4/paragraph/14"), ["outsidePublishedExtent"])
        self.assertEqual(self.result("schedule/1/paragraph/39", "scotland"), ["outsidePublishedExtent"])
        self.assertEqual(self.reason("schedule/1/paragraph/10", "scotland"), "unconfirmedExclusion")
        self.assertEqual(self.reason("schedule/6/paragraph/65"), "mixedAmendment")
        self.assertEqual(cf.decide(cf.ACT + "/section/89", "england", True, {}), (None, "mixedAmendment"))

    def test_controls_and_model_pins(self):
        self.assertEqual(cf.inputs()[1], self.evidence["inputs"])
        self.assertEqual(len(self.evidence["orders"]), 9)
        self.assertEqual(len(self.evidence["actChanges"]["unresolvedTargets"]), 24)
        self.assertEqual(self.evidence["actChanges"]["appointmentRecords"], 564)
        for file, recorded in self.evidence["readerAndModels"].items():
            self.assertEqual(cf.digest(Path(file)), recorded)
        for file, recorded in self.evidence["files"].items():
            self.assertEqual(cf.digest(cf.OUTPUT / file), recorded)

    def test_byte_replay_detects_drift(self):
        with TemporaryDirectory() as work, TemporaryDirectory() as expected:
            left, right = Path(work), Path(expected)
            (left / "proof").write_text("ok", encoding="utf-8")
            (right / "proof").write_text("ok", encoding="utf-8")
            cf.verify_files(left, right)
            (right / "proof").write_text("ok\n", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Byte mismatch"):
                cf.verify_files(left, right)
            (left / "extra").write_text("unexpected", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "file list"):
                cf.verify_files(left, right)
