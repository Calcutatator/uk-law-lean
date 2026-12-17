import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import order_clauses as oc
from audit import territory_orders as merged
from audit.sources import CACHE, OfficialSources

tp = oc.tp


class OrderClauses(TestCase):
    sources = OfficialSources(CACHE / "official", offline=True)

    def clause(self, act, clause, made=None):
        item = "/".join(clause.split("/")[:3])
        doc = self.sources.document(item, "made")
        parent = {c: p for p in doc.root.iter() for c in p}
        node, = [e for e in doc.root.iter() if oc.targets.is_prov(e) and e.get("IdURI").endswith("/id/" + clause)]
        text = oc.targets.squash(" ".join(doc.root.itertext()))
        heading = oc.targets.squash(next(e.text for e in doc.root.iter("{http://purl.org/dc/elements/1.1/}title")))
        return oc.read(oc.Act(act, self.sources.document(act, "enacted")), node, parent, text, made, heading), text

    def test_brackets_dates_and_reach(self):
        self.assertEqual(oc.strip_brackets("section 5(1) (power to make orders) and Schedule 2"),
                         ("section 5(1)   and Schedule 2", False))
        self.assertEqual(oc.strip_brackets("section 5 (so far as it relates to Wales)"), (None, False))
        self.assertTrue(oc.strip_brackets("the Act (so far as not already in force) comes")[1])
        self.assertEqual([oc.day_of(m) for m in oc.DATE.finditer("on 1stMarch2016 and 31st October 2012")],
                         ["2016-03-01", "2012-10-31"])
        self.assertTrue(oc.ALREADY.search("the Act, insofar as not already in force, is"))
        self.assertIsNone(oc.reach("The following provisions come into force."))
        self.assertEqual(oc.reach("These Regulations extend to England and Wales only."), {"england", "wales"})
        self.assertIs(oc.reach("Regulation 4, for the purposes of section 33, extends to Northern Ireland only."), False)
        self.assertIs(oc.reach("This Order applies in relation to England, except article 3."), False)

    def test_a_whole_act_and_a_list_item_are_read_and_limits_stop_the_reading(self):
        act = "asp/2016/21"
        (found, how), _ = self.clause(act, "ssi/2016/294/regulation/2")
        self.assertEqual((found, how), (("2016-11-30", [act], False, []), "read"))
        (found, how), _ = self.clause("asp/2012/9", "ssi/2013/322/article/2/a")
        self.assertEqual((how, found[0], found[2]), ("read", "2013-11-28", False))
        self.assertIn("asp/2012/9/section/7", found[1])
        self.assertNotIn("asp/2012/9/section/8", found[1])
        (found, how), text = self.clause("ukpga/2022/10", "uksi/2022/876/regulation/4/a")
        self.assertIs(oc.reach(text), False)
        (found, how), _ = self.clause("ukpga/2017/22", "uksi/2018/1224/regulation/2/cc")
        self.assertIsNone(found)

    def test_an_acts_own_clauses(self):
        welfare = oc.Act("ukpga/2012/5", self.sources.document("ukpga/2012/5", "enacted"))
        found, text = welfare.roots("Part 2 of Schedule 14")
        self.assertIsNone(found)  # a table of repeals without paragraphs: left unread, never the Act's Part 2
        found, _ = oc.Act("ukpga/2017/4", self.sources.document("ukpga/2017/4", "enacted")).roots("Part 1 of Schedule 6")
        self.assertTrue(found and all(p.startswith("ukpga/2017/4/schedule/6/paragraph/") for p in found))
        self.assertIsInstance(welfare.cover("ukpga/2012/5/section/62/2"), str)
        self.assertEqual(oc.own_day("at the end of the period of two months beginning with the day on which this Act is passed",
                                    "2015-02-12")[1], {"2015-04-12"})
        self.assertEqual(oc.own_day("on the day after the day on which this Act receives Royal Assent", "2021-01-20")[1],
                         {"2021-01-21"})
        self.assertIsNone(oc.own_day("at the end of the period of two months beginning with the day on which this Act is passed",
                                     "2020-12-31")[1])
        corporation = oc.Act("ukpga/2010/4", self.sources.document("ukpga/2010/4", "enacted"))
        self.assertEqual({n.get("IdURI").split("/section/")[1].split("/")[0] for n in corporation.clauses}, {"1184"})

    def test_brackets_tables_and_general_days(self):
        self.assertEqual(oc.strip_brackets("section 33 (pilot schemes relating to domestic violence provisions)")[0].split(),
                         ["section", "33"])
        for limited in ("section 69 (so far as relating to the power in section 70)", "section 4 (except subsection (2))",
                        "Schedule 2 (for the purposes of making regulations)", "section 9 (England only)"):
            left = oc.strip_brackets(limited)[0]  # rejected outright, or the limiting words survive to be rejected later
            self.assertTrue(left is None or {"except", "far", "purposes", "only"} & set(left.replace("(", " ").split()), limited)
        self.assertEqual(oc.own_day("on the day after Royal Assent", "2016-01-21")[1], {"2016-01-22"})
        self.assertEqual(oc.own_day("on the day this Act is passed", "2019-03-26")[1], {"2019-03-26"})
        tenancies = oc.Act("asp/2016/19", self.sources.document("asp/2016/19", "enacted"))
        doc = self.sources.document("ssi/2017/346", "made")
        text = oc.targets.squash(" ".join(doc.root.itertext()))
        title = oc.targets.squash(next(e.text for e in doc.root.iter("{http://purl.org/dc/elements/1.1/}title")))
        rows, how = oc.table(tenancies, doc, None, "reg. 2 Sch.", text, None, title)
        self.assertEqual(how, "read")
        self.assertTrue(all(day == "2017-12-01" for day, _, _ in rows))
        named = {a for _, addresses, _ in rows for a in addresses}
        self.assertIn("asp/2016/19/schedule/3", named)
        self.assertEqual(oc.table(tenancies, doc, None, "reg. 2(1)(a)", text, None, title), (None, "tableLabelUnread"))
        (found, how), _ = self.clause("anaw/2016/6", "wsi/2018/33/article/2/c")
        self.assertEqual((found, how), (None, "exceptionUnread"))  # "101(3) and (4)": the bare "(4)" is not matched
        (found, how), _ = self.clause("asc/2023/3", "wsi/2024/860/article/3/b")
        self.assertEqual((how, found[0], found[2], found[3]), ("read", "2024-11-04", True, ["asc/2023/3/section/147"]))
        (found, how), _ = self.clause("anaw/2017/1", "wsi/2018/34/article/3")
        self.assertEqual((how, found[0], found[1], found[2]), ("read", "2018-04-01", ["anaw/2017/1"], True))
        self.assertEqual(self.clause("ukpga/2019/3", "uksi/2020/792/regulation/2/g")[0][0], None)
        corporation = oc.Act("ukpga/2010/4", self.sources.document("ukpga/2010/4", "enacted"))
        self.assertEqual(corporation.general(), ("2010-04-01", "ukpga/2010/4/section/1184/1"))
        self.assertIsNone(oc.Act("ukpga/2012/5", self.sources.document("ukpga/2012/5", "enacted")).general())

    def test_an_act_that_divides_commencement_or_extent_is_not_dated(self):
        freedoms = oc.Act("ukpga/2012/9", self.sources.document("ukpga/2012/9", "enacted"))
        self.assertIn("ukpga/2012/9/section/41", freedoms.split)
        judicial = oc.Act("ukpga/2022/10", self.sources.document("ukpga/2022/10", "enacted"))
        self.assertIn("ukpga/2022/10/section/33", judicial.split)

    def test_published_results(self):
        inv = tp.span.read(oc.OUTPUT / "coverage.json")
        self.assertEqual((inv["resolved"], inv["counts"]), (89932, {"wholeStarted": 17014, "fullyStartedBy": 72918}))
        self.assertEqual(inv["own_clause_pairs"], 23350)
        self.assertIsNone(inv["in_force_denominator"])
        for name, sha in inv["outputs"].items():
            self.assertEqual(oc.digest(oc.OUTPUT / name), sha)
        with gzip.open(oc.OUTPUT / oc.LEDGER) as stream:
            records = list(map(json.loads, stream))
        self.assertEqual(len({(r["path"], r["territory"]) for r in records}), inv["resolved"])
        self.assertEqual(Counter(r["act"] for r in records), inv["by_act"])
        self.assertTrue(all(r["prior"] == [oc.OPEN] for r in records))
        self.assertEqual(sum(r["basis"].startswith(r["act"] + "/") for r in records), 23350)
        self.assertEqual(sum(r["basis"].endswith("/schedule") for r in records), 3199)
        self.assertTrue(all(r["start"][1] <= "2026-12-11" for r in records))
        self.assertFalse([r for r in records if r["path"].startswith("ukpga/2012/5/section/62")])
        self.assertFalse([r for r in records if r["path"].startswith(("ukpga/2022/10/section/33", "ukpga/2012/9/section/41"))])
        self.assertEqual(oc.report(inv), (oc.OUTPUT / "REPORT.md").read_text())
        self.assertEqual(oc.proof(inv), (oc.OUTPUT / "Checked.lean").read_text())
        total = tp.span.read(merged.OUTPUT / "coverage.json")
        before = tp.span.read(oc.BASE / "coverage.json")
        self.assertEqual(total["before_final"], before["totals"])
        self.assertEqual((total["resolved"], total["changes"]), (116896, {"orders": 89932, "unstarted": 9161, "legislature": 17803}))
        self.assertEqual(total["totals"]["unresolved"], before["totals"]["unresolved"] - 116896)
        self.assertEqual(total["totals"]["unresolved"], 732532)
        self.assertEqual(json.loads(merged.PINS.read_bytes()),
                         {study.name: oc.digest(study / "coverage.json")
                          for study in (oc.BASE, oc.OUTPUT, *(m.OUTPUT for m, _ in merged.LATER.values()))})
