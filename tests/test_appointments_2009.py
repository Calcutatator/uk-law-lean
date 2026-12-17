from copy import deepcopy
from unittest import TestCase

from audit import appointments_2009 as a


class Appointment2009Tests(TestCase):
    def test_inventory(self):
        linked, earlier = a.targets()
        self.assertEqual(len(linked), 214)
        self.assertEqual(len(linked[a.CHURCH]), 1)
        self.assertEqual(sum(map(len, linked.values())), 4404)
        self.assertEqual(len(earlier), 12)

    def test_revocation_is_limited_to_article_three(self):
        key = "uksi/2010/1151"
        linked, _ = a.targets()
        self.assertGreater(len(linked[key]), 1)
        r, = a.stopped(key, linked[key], "2010-06-28")
        self.assertEqual(r["target"], "s. 155")
        with self.assertRaises(ValueError):
            a.stopped(key, linked[key], "2010-07-01")

    def test_whole_order(self):
        key = "uksi/2010/921"
        linked, _ = a.targets()
        self.assertEqual(len(a.stopped(key, linked[key], "2010-06-22")), 28)

    def test_limited_revocation_cannot_be_generalised(self):
        key = "uksi/2010/1151"
        row = {"type": "revoked", "affecting_act": "uksi/2010/1702", "affected_act": key,
               "affected_label": "art. 3", "affecting_path": "uksi/2010/1702/article/2",
               "affected_path": key + "/article/3",
               "stages": [{"day": "2010-06-28", "qualification": "whole",
                           "result": "recordedWholeByDay", "additional_scope": False}]}
        self.assertEqual(a.reviewed_revocation(key, [row]), "2010-06-28")
        for field in ("additional_scope", "qualification"):
            bad = deepcopy(row)
            bad["stages"][0][field] = True if field == "additional_scope" else "qualified"
            with self.assertRaises(ValueError):
                a.reviewed_revocation(key, [bad])
        with self.assertRaises(ValueError):
            a.reviewed_revocation(key, [row | {"affected_label": "Order"}])

    def test_duplicate_order_change_rejected(self):
        row = {"id": "a", "affecting_act": "other", "attributes": {"URI": "a"}}
        with self.assertRaises(ValueError):
            a.check_unique([row, row], 2)
        with self.assertRaises(ValueError):
            a.check_unique([row, row | {"id": "b"}], 2)

    def test_primary_amendments_cannot_be_matched_by_count_alone(self):
        _, earlier = a.targets()
        histories = {"uksi/2014/3269": [{"affecting_act": "uksi/2014/123", "id": "x"}]}
        with self.assertRaises(ValueError):
            a.crosswalk(earlier, histories)

    def test_training_omissions_must_be_complete(self):
        linked, _ = a.targets()
        key, amender = "uksi/2010/303", "uksi/2011/882"
        changes = [{"affecting_act": amender, "type": "omitted", "affected_path": key + target,
                    "affecting_path": amender + "/article/2/" + clause,
                    "stages": [{"day": "2011-03-21", "qualification": "whole",
                                "result": "recordedWholeByDay", "additional_scope": False}]}
                   for target, clause in (("/article/7", "a"), ("/schedule/6", "b"))]
        self.assertEqual(len(a.training_omissions(linked[key], changes)), 17)
        with self.assertRaises(ValueError):
            a.training_omissions(linked[key], changes[:1])
        changes[0]["stages"][0]["day"] = "2011-04-06"
        with self.assertRaises(ValueError):
            a.training_omissions(linked[key], changes)

    def test_verified_results(self):
        result = a.read(a.OUTPUT / "coverage.json")
        self.assertEqual(len(result["orders"]), 213)
        self.assertEqual(sum(r["incoming"] for r in result["orders"].values()), 352)
        self.assertEqual(len({r["id"] for r in result["review"]["withdrawn"]}), 46)
        self.assertEqual(a.proof(result), (a.OUTPUT / "Checked.lean").read_text())
        for p, sha in result["inputs"].items():
            self.assertEqual(a.digest(a.Path(p)), sha)
        for p, sha in result["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / p), sha)
