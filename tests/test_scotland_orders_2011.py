from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import scotland_orders_2011 as m


class ScotlandOrdersTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = m.read(m.OUTPUT / "coverage.json")
        cls.acts = cls.data["acts"]
        cls.cases = {(p, t): reading for row in cls.acts.values() for p, t, reading in row["scope_tests"]}

    def check(self, number, path, day=None, *, place="scotland", bound=False):
        if not str(path).startswith("schedule"):
            path = "section/" + str(path)
        reading = self.cases[f"asp/2011/{number}/{path}", place]
        self.assertEqual(reading, ["fullyStartedBy" if bound else "wholeStarted", day]
                         if day else ["noWholeAuthorityLocated"])

    def test_receipts_and_roster(self):
        for name, sha in self.data["artifact_hashes"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), sha)
        for name, sha in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), sha)
        self.assertEqual(m.report(self.data), (m.OUTPUT / "README.md").read_text())
        self.assertEqual(self.acts.keys(), m.ACTS.keys())
        self.assertEqual(len(self.acts), 13)
        self.assertNotIn("asp/2011/8", self.acts)
        self.assertEqual(len(self.cases), 959)
        appointments = [a for row in self.acts.values() for a in row["appointments"]]
        self.assertEqual({a["clause"].split("/article/")[0] for a in appointments}, m.review()["orders"].keys())
        self.assertEqual(Counter(a["quality"] for a in appointments), {"whole": 69, "remainder": 19, "qualified": 31})
        self.assertEqual(self.data["change_histories_in_this_review"], [m.WILDLIFE])
        self.assertIsNone(self.data["in_force_denominator"])
        for n in m.AUTHORITY:
            self.check(n, 1, place="england")

    def test_forth_crossing_and_scope_exceptions(self):
        for n in range(1, 8):
            self.check(2, n, "2011-03-18")
        self.check(2, 21, "2011-02-03")
        self.check(2, 76, "2011-02-03", bound=True)
        self.check(2, 77)
        self.check(2, 79)
        self.check(2, "schedule/1")
        self.check(3, 6, "2011-12-01", bound=True)
        self.check(3, "29/1", "2011-06-30")
        self.check(3, "29/2")
        self.check(3, 29)

    def test_childrens_hearings_qualifications_and_late_split(self):
        self.check(1, 1, "2011-01-19")
        self.check(1, "schedule/1/paragraph/8/7", "2011-01-19")
        self.check(1, "schedule/1/paragraph/8/8", "2011-04-18")
        self.check(1, "schedule/1/paragraph/10/2/a", "2012-09-19")
        self.check(1, "schedule/1/paragraph/10/2/b", "2013-03-31")
        self.check(1, 191, "2013-06-24", bound=True)
        self.check(1, "schedule/5/paragraph/2/8", "2013-06-24", bound=True)
        self.check(1, "schedule/5/paragraph/2/10")
        self.check(1, "schedule/5")
        self.check(1, "203/1")
        self.check(1, 187)
        self.check(1, 188)
        self.check(1, 122)
        self.check(1, "122/4", "2020-09-07")
        self.check(1, "122/3", "2020-11-21")

    def test_wildlife_requires_both_replacements(self):
        self.check(6, "13/2", "2012-01-01")
        self.check(6, "13/5", "2012-11-22")
        self.check(6, "13/5/a", "2012-11-22")
        self.check(6, "13/3", "2013-04-01", bound=True)
        self.check(6, 13, "2013-04-01", bound=True)
        self.check(6, 25)
        amended = [a for a in self.acts["asp/2011/6"]["appointments"] if a["clause"].startswith(m.WILDLIFE + "/")]
        self.assertEqual({a["edition"]["sha256"] for a in amended}, {m.review()["wildlife"]["revised"]["sha256"]})
        self.assertNotIn("2013-01-01", {a["day"] for a in amended})

    def test_reservoirs_exclusions(self):
        self.check(9, "5/1/o", "2015-04-01")
        self.check(9, "5/1", "2016-04-01", bound=True)
        self.check(9, 12)
        self.check(9, 17)
        self.check(9, 58)
        self.check(9, "27/a", "2015-02-20", bound=True)
        self.check(9, "91/2/b", "2015-10-01")
        self.check(9, 91, "2016-04-01", bound=True)
        self.check(9, "schedule")

    def test_known_purposes_and_remainders(self):
        self.check(5, 23, "2012-04-01")
        self.check(5, 24)
        self.check(5, 8, "2012-10-01", bound=True)
        self.check(11, "1/1", "2015-05-13", bound=True)
        self.check(11, "1/3", "2013-06-08")
        self.check(12, "1/4", "2012-02-24")
        self.check(12, "1/1", "2013-01-01", bound=True)
        self.check(14, "4/a", "2012-07-01", bound=True)
        self.check(14, "4/b", "2011-08-31")
        self.check(14, "35/4", "2015-12-01", bound=True)
        self.check(14, "35/8", "2015-09-22")
        self.check(14, 35)

    def test_wrong_date_or_absent_article_rejected(self):
        group = m.Group("2/a", "2020-09-07", m.sec("122/4"))
        for words in ({}, {"article/2/a": ("21 November 2020 is the appointed day",)}):
            with self.assertRaises(ValueError):
                m.appointment("asp/2011/1", "ssi/2020/243", None, words, "2020-08-17", group)

    def test_reject_incomplete_amendment_history(self):
        order = {"item": m.WILDLIFE, "status": "read", "authority_status": "laterOrderEffectsNeedReview"}
        self.assertEqual(m.reviewed_changes("asp/2011/6", [order], None, None), ())
        self.assertEqual(m.supplemental("asp/2011/8", [order], None, None), ())
        self.assertEqual(m.supplemental("ukpga/2011/1", [order], None, None), ())
