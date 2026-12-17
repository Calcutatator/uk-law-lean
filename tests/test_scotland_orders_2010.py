from collections import Counter
from copy import deepcopy
from pathlib import Path
from unittest import TestCase

from audit import scotland_orders_2010 as m


class ScotlandOrders2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "coverage.json")
        cls.acts = cls.data["acts"]
        cls.cases = {(p, t): answer for row in cls.acts.values() for p, t, answer in row["scope_tests"]}

    def check(self, number, path, day=None, *, place="scotland", by=False):
        if not str(path).startswith(("schedule", "part")):
            path = "section/" + str(path)
        reading = self.cases[f"asp/2010/{number}/{path}", place]
        self.assertEqual(reading, ["fullyStartedBy" if by else "wholeStarted", day]
                         if day else ["noWholeAuthorityLocated"])

    def test_receipt_and_roster(self):
        for name, sha in self.data["artifact_hashes"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), sha)
        for name, sha in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), sha)
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
        self.assertEqual(self.acts.keys(), m.ACTS.keys())
        self.assertEqual(len(self.acts), 12)
        self.assertEqual(len(self.cases), self.data["counts"]["checks"])
        rules = [a for row in self.acts.values() for a in row["appointments"]]
        self.assertEqual({a["clause"].split("/article/")[0] for a in rules}, m.review()["orders"].keys())
        self.assertEqual(len(m.review()["orders"]), 49)
        self.assertEqual(Counter(a["quality"] for a in rules),
                         {k: self.data["counts"][k] for k in ("whole", "remainder", "qualified")})
        self.assertIsNone(self.data["in_force_denominator"])
        for n in m.POWERS:
            self.check(n, 1, place="england")

    def test_arbitration_and_schools(self):
        self.check(1, 1)
        self.check(1, 17, "2010-06-07")
        self.check(1, 36)
        self.check(2, 1, "2010-04-05", by=True)
        self.check(2, 19)

    def test_tobacco_and_debtor_remainders(self):
        self.check(3, 1, "2015-04-06", by=True)
        self.check(3, 4, "2011-04-01", by=True)
        self.check(3, 9)
        self.check(3, 14, "2011-04-01")
        self.check(3, 19, "2011-10-01", by=True)
        self.check(3, "schedule/1/paragraph/3", "2011-04-01", by=True)
        self.check(6, "9/2", "2010-11-15", by=True)
        self.check(6, 13, "2010-09-07")
        revised = m.review()["tobacco"]["revised"]
        readings = [r for r in self.acts["asp/2010/3"]["appointments"] if r["clause"].startswith(m.TOBACCO)]
        self.assertEqual(len(readings), 6)
        self.assertTrue(all(r["edition"] == revised for r in readings))

    def test_marine_and_public_services_splits(self):
        self.check(5, 128)
        self.check(5, "128/4", "2010-09-01")
        self.check(5, "128/1", "2011-01-31")
        self.check(5, "schedule/4")
        self.check(5, "schedule/4/paragraph/4", "2013-11-01")
        self.check(5, "schedule/4/paragraph/10", "2011-02-24")
        self.check(8, 3, "2011-08-15")
        self.check(8, 14, "2010-08-01")
        self.check(8, 44, "2011-04-01", by=True)
        self.check(8, 108)
        self.check(8, 109)
        self.check(8, 110)
        self.check(8, "schedule/14/paragraph/35")
        self.check(8, "schedule/14/paragraph/35/a")
        self.check(8, "schedule/14/paragraph/35/b", "2011-04-01", by=True)
        with self.assertRaisesRegex(ValueError, "waiting period"):
            m.reviewed_scope(m.PUBLIC, m.WATER, None, {}, "2011-04-27",
                             m.Group("2/a", "2011-08-15", m.sec(3)))

    def test_extension_dates_and_signature_basis(self):
        data = self.data["public_services_sunset"]
        code, count = m.sunset_proof(data)
        self.assertEqual(count, 55)
        self.assertEqual(code, (m.OUTPUT / "Sunset.lean").read_text())
        rows = [data["extensions"][i] for i in m.EXTENSIONS]
        self.assertEqual([r["last_included"] for r in rows], ["2020-06-02", "2025-05-04", "2030-03-26"])
        self.assertEqual(rows[0]["day_after_period"], "2020-06-03")
        self.assertEqual(data["editorial_until"][0], "2020-06-04")
        self.assertEqual([r["day_after_period"] for r in rows[1:]], data["editorial_until"][1:])
        self.assertTrue(all(r["recites_approval"] for r in rows))
        altered = deepcopy(data)
        altered["extensions"][m.EXTENSIONS[0]]["made"] = rows[0]["effective"]
        self.assertNotEqual(m.sunset_proof(altered)[0], code)

    def test_interpretation_revoked_before_appointment(self):
        earlier = self.data["revoked_predecessor"]
        self.assertLess(earlier["revocation_recorded"], earlier["would_have_started"])
        self.assertNotIn(earlier["item"], m.review()["orders"])
        self.check(10, "27/2/a", "2011-04-06", by=True)
        self.check(10, "27/2/b", "2011-04-06")
        self.check(10, 48, "2011-04-06")

    def test_justice_discrepancies_and_withdrawal(self):
        issues = self.data["justice_discrepancies"]
        self.assertEqual(issues["section_16"]["appointment"], "2010-12-13")
        self.assertEqual(issues["section_16"]["indexed"], "2011-12-13")
        self.assertIsNone(issues["paragraph_38"]["appointment"])
        self.assertEqual(issues["paragraph_38"]["both_repealed"], "2012-10-22")
        self.assertLess(issues["section_184"]["revoked"], issues["section_184"]["unreached_day"])
        self.check(13, 16)
        self.check(13, "schedule/2/paragraph/38")
        self.check(13, 83, "2010-11-05")
        self.check(13, 141)
        self.check(13, 149)
        self.check(13, 150, "2011-06-06")
        self.check(13, "schedule/7/paragraph/64", "2011-03-28")
        self.check(13, 184, "2018-06-29", by=True)
        self.check(13, "184/1", "2010-12-13")
        self.check(13, "184/2", "2018-06-29", by=True)
        revised = m.review()["justice"]["revised"]
        changes = [r for r in self.acts["asp/2010/13"]["appointments"] if r["clause"].startswith(m.NINE)]
        self.assertTrue(changes and all(r["edition"] == revised for r in changes))
        self.assertTrue(all("asp/2010/13/section/184" not in r["included"] for r in changes))

    def test_crofting_and_legal_services(self):
        self.check(14, 3, "2012-10-30")
        self.check(14, 34, "2013-11-30", by=True)
        self.check(14, "schedule/4/paragraph/3/36/d", "2012-11-30", by=True)
        self.check(14, "schedule/4/paragraph/3/36/h", "2011-10-01")
        self.check(16, 10)
        self.check(16, "10/1", "2011-04-01")
        self.check(16, "10/2", "2012-07-02", by=True)
        self.check(16, 91)
        self.check(16, 133, "2011-06-01", by=True)

    def test_alcohol_table_qualifications(self):
        self.check(18, 1)
        self.check(18, 9)
        self.check(18, 11)
        self.check(18, "11/2")
        self.check(18, "11/2/a/i")
        self.check(18, "11/2/b/i", "2011-10-01")
        self.check(18, "11/4")
        self.check(18, 12, "2012-04-01")

    def test_reject_incomplete_or_unreviewed_order(self):
        for item, status, callback in [(m.NINE, "laterOrderEffectsNeedReview", m.reviewed_changes),
                                       (m.FIRST, "noLaterOrderEffectRecorded", m.supplemental)]:
            order = {"item": item, "status": "read", "authority_status": status}
            self.assertEqual(callback(m.PUBLIC, [order], None, None), ())
            self.assertEqual(callback("ukpga/2010/1", [order], None, None), ())
        unknown = {"item": m.ALCOHOL, "status": "read", "authority_status": "laterOrderEffectsNeedReview",
                   "order_change_feed": {"complete": True}}
        self.assertEqual(m.reviewed_changes("asp/2010/18", [unknown], None, None), ())

    def test_housing_qualifications_and_consultation(self):
        self.check(17, 143, "2011-03-01", by=True)
        self.check(17, 110)
        self.check(17, "part/9")
        self.check(17, 111, "2012-04-01", by=True)
        self.check(17, 158, "2013-06-01", by=True)
        self.check(17, "153/a", "2012-08-01", by=True)
        self.check(17, "153/b", "2012-02-22")
        self.check(17, 153, "2012-08-01", by=True)
        self.check(17, "155/a", "2012-08-01", by=True)
        self.check(17, "155/c", "2012-02-22")
        self.check(17, 161)

    def test_housing_amendment_outside_appointment_table(self):
        corrected = m.review()["housing"]["revised"]
        readings = [r for r in self.acts["asp/2010/17"]["appointments"] if r["clause"].startswith(m.HOUSING + "/")]
        self.assertEqual(len(readings), 2)
        self.assertTrue(all(r["edition"] == corrected for r in readings))
        self.assertEqual({r["quality"] for r in readings}, {"qualified", "remainder"})
        self.assertEqual(m.AMENDED.keys(), {m.HOUSING, m.NINE, m.TOBACCO})
