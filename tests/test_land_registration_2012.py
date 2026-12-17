import json
from types import SimpleNamespace
from unittest import TestCase
from unittest.mock import Mock, patch

from audit import land_registration_2012 as land
from audit.bulk_inputs import digest
from audit.provision_assessment import Authority, Stage, wholly_covers
from audit.sources import xml_url


class LandRegistrationTests(TestCase):
    def setUp(self):
        self.result = json.loads((land.OUTPUT / "sources.json").read_bytes())

    def test_six_month_interval_uses_making_day(self):
        self.assertTrue(land.clear_interval("2014-05-14", "2014-12-08"))
        self.assertTrue(land.clear_interval("2014-05-14", "2014-11-15"))
        self.assertFalse(land.clear_interval("2014-05-14", "2014-11-14"))
        self.assertFalse(land.clear_interval("2014-05-14", "2014-10-31"))

    def test_no_whole_start_for_split_or_removed_text(self):
        row, = [a for a in self.result["verified_supplemental"] if a["clause"] == land.DESIGNATION + "/article/2"]
        authority = Authority(**row)

        def covered(path, area="scotland"):
            stage = Stage(f"{land.ACT}/{path}", authority.clause, land.DESIGNATED, (area,), "whole")
            return wholly_covers(authority, stage)

        for path in ("section/53", "section/53/4", "section/64", "section/114/1", "section/97",
                     "schedule/3", "schedule/5/paragraph/18/7", *land.WITHHELD):
            self.assertFalse(covered(path), path)
        for path in ("section/53/1", "section/53/5", "section/114/2", "schedule/5/paragraph/18/7/b"):
            self.assertTrue(covered(path), path)
            self.assertFalse(covered(path, "england"), path)

    def test_conditional_order_stays_conditional(self):
        rules = list(land.subjects(land.SECOND, land.DESIGNATED))
        self.assertEqual([r[3] for r in rules if r[2] == "whole"], [("section/99", "section/100")])
        self.assertIn("schedule/3/paragraph/19/a/viii", rules[-1][3])
        self.assertNotIn("section/97", rules[-1][3])
        self.assertEqual(len(list(land.subjects(land.SECOND, None))), 3)
        self.assertEqual(next(land.subjects(land.THIRD, None))[2], "qualified")
        with self.assertRaises(ValueError):
            list(land.subjects(land.SECOND, "2014-05-28"))

    def order(self, item):
        made, _, expected = land.ORDERS[item]
        pin = {"url": xml_url(item, "made"), "sha256": expected}
        return {"item": item, "parent": land.ACT, "made": made, "order_xml": pin, "appointment_edition": pin,
                "enabling_acts": [land.ACT], "order_change_feed": self.result["order_controls"][item],
                "later_order_effects": [], "status": "read", "authority_status": "noLaterOrderEffectRecorded",
                "appointments": []}

    def test_no_controls_no_appointment(self):
        row = self.order(land.DESIGNATION)
        for update in ({"order_change_feed": {}}, {"authority_status": "orderEffectCoverageIncomplete"},
                       {"later_order_effects": ["new"]}, {"status": "originalUnavailable"}):
            self.assertEqual(land.supplemental(land.ACT, [{**row, **update}], None, None), ())
        self.assertEqual(land.supplemental("asp/2012/4", [row], None, None), ())

    def test_cross_order_dependency_and_pin(self):
        def fake_capture(item, sources):
            return SimpleNamespace(url=xml_url(item, "made"), digest=land.ORDERS[item][2]), {}

        def feed(sources, item):
            return self.result["order_controls"][item]

        paths = {p.removeprefix(land.ACT + "/") for a in self.result["verified_supplemental"]
                 for p in a["included"] + a["excluded"]}
        index = SimpleNamespace(paths=paths)
        second, designation = self.order(land.SECOND), self.order(land.DESIGNATION)
        with (patch.object(land, "check_act"), patch.object(land, "order_text", fake_capture),
              patch.object(land, "feed_for", feed)):
            single = land.supplemental(land.ACT, [second], index, Mock())
            self.assertNotIn(land.DESIGNATED, [a.day for a, _ in single])
            both = land.supplemental(land.ACT, [second, designation], index, Mock())
            self.assertEqual(sum(a.day == land.DESIGNATED for a, _ in both), 2)
            for change in ({"made": "2014-05-28"}, {"parent": "asp/2012/4"}, {"appointment_edition": {}}):
                with self.assertRaises(ValueError):
                    land.supplemental(land.ACT, [{**designation, **change}], index, Mock())

    def test_index_gap_is_in_publisher_record(self):
        gap = self.result["publisher"]["index_gap"]
        self.assertNotIn("(viii)", gap["label"])
        self.assertIn("(viii)", self.result["orders"][land.SECOND]["schedule/part/3"])
        self.assertEqual(self.result["publisher"]["commencements"], 269)
        self.assertEqual(len(self.result["verified_supplemental"]), 6)
        self.assertEqual(len(self.result["prints"]), 4)

    def test_strict_proof_regeneration(self):
        code, count = land.proof_source(self.result)
        self.assertEqual(code, (land.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(count, self.result["checks"])
        self.assertEqual(digest(land.OUTPUT / "Checked.lean"), self.result["proof_sha256"])
        self.assertEqual(digest(land.MODEL), self.result["model_and_parser_hashes"][str(land.MODEL)])
        self.assertEqual(code.count(" : start "), 124)
