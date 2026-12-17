from collections import Counter
from dataclasses import replace
from types import SimpleNamespace
from unittest import TestCase

from audit import annual_scope_2011 as scope
from audit import assessment_2011 as assessment
from audit import authority_evidence as support
from audit import historical_extent_2011 as extent
from audit import justice_commencement_2011 as justice
from audit import olympic_amendment_2011 as olympic
from audit import primary_lifecycle as life
from audit import uk_orders_2011 as uk
from audit.bulk_inputs import digest
from audit.provision_assessment import Authority


class ScopeTests(TestCase):
    def test_chapter_with_exceptions_does_not_cover_its_container(self):
        owner = "ukpga/2011/20"
        chapter = "part/8/chapter/2"
        index = SimpleNamespace(chapters={chapter: scope.sections(*range(196, 223)),
                                           "part/1/chapter/8": scope.sections(*range(38, 44))})
        _, targets, excluded, areas = next(r for r in scope.additions(owner, "section/240/1", index) if r[0] == "l")
        a = Authority("section/240/1/l", "2011-11-15", targets, excluded, areas, "whole")
        for path in (chapter, "section/197", "section/197/3", "section/197/3/e", "section/197/3/f", "section/197/5"):
            self.assertFalse(life.scope_covers(a, path, "england"), path)
        for path in ("section/196", "section/197/3/a", "section/198"):
            self.assertTrue(life.scope_covers(a, path, "england"), path)

    def test_exceptions_in_a_schedule_also_exclude_the_separately_addressed_part(self):
        owner = "ukpga/2011/5"
        part = "schedule/12/part/1"
        index = SimpleNamespace(parts={part: uk.para(12, 37, 38, 39)}, chapters={})
        original = Authority("art.3", "2011-10-01", (owner,), (owner + "/schedule/12/paragraph/38",), None, "remainder")
        adjusted = scope.exclude_partial_groups(owner, index, original)
        self.assertIn(owner + "/" + part, adjusted.excluded)
        self.assertFalse(life.scope_covers(adjusted, owner + "/schedule/12", "wales"))
        self.assertTrue(life.scope_covers(adjusted, owner + "/schedule/12/paragraph/37", "wales"))
        self.assertEqual(scope.exclude_partial_groups(owner, index, adjusted), adjusted)

    def test_intraday_and_scheme_conditions_are_preserved(self):
        found = []

        def put(limb, day, roots, quality="whole", excluded=(), **kw):
            found.append((limb, day, roots, quality, excluded, kw.get("clock")))

        uk.other("uksi/2012/1662", None, put)
        self.assertIn(("2/2", "2012-07-01", uk.s("30/1", "30/2"), "qualified", (), "00:02"), found)
        uk.budget_and_post("uksi/2011/2329", None, put)
        self.assertEqual(found[-2][3:], ("qualified", (), "made"))
        self.assertIn("part/1", found[-1][4])
        uk.budget_and_post("uksi/2012/1095", None, put)
        self.assertEqual(found[-1][4], uk.para(12, "39/2"))

    def test_energy_part_mismatch_withholds_whole_start(self):
        found = []
        uk.energy("uksi/2012/873", lambda *a, **_: found.append(a))
        self.assertEqual([a for a in found if "section/108" in a[2]],
                         [("2/b/iii", "2012-03-21", ("section/108",), "qualified")])

    def test_repeated_justice_appointment_keeps_independent_subject(self):
        ref = {"url": f"https://www.legislation.gov.uk/{justice.ITEM}/made/data.xml"}
        clause = justice.ITEM + "/article/2"
        para = Authority(clause, justice.DATE, (justice.PARA,), (), None, "whole")
        section = replace(para, included=(justice.ACT + "/section/54",))
        bindings = {clause: [(para, ref), (section, ref)], clause + "/i": [(replace(para, clause=clause + "/i"), ref)]}
        justice.adjust(bindings)
        self.assertEqual(bindings[clause], [(section, ref)])
        self.assertFalse(bindings[clause + "/i"])
        with self.assertRaises(ValueError):
            justice.adjust({clause: [(replace(para, day=justice.DIRECT), ref)]})


class AuthorityEvidenceTests(TestCase):
    def setUp(self):
        self.pub = {"path": "owner/section/4", "act": "owner", "territory": "england",
                    "edition_reading": "displayedWording", "in_original": True}
        self.rule = Authority("a", "2011-08-01", ("owner/section/4",), (), ("england",), "whole")
        self.row = dict(self.pub, extent_reading="insidePublishedExtent", primary_authority_indexes=[0],
                        whole_days=[self.rule.day], remainder_days=[], start=["wholeStarted", self.rule.day])

    def test_partial_segment_cannot_supply_a_date(self):
        self.assertFalse(list(support.candidates("owner/section/40", [self.rule])))
        rules = [self.rule, replace(self.rule, territories=("scotland",)),
                 replace(self.rule, excluded=("owner/section/4/b",))]
        counts = Counter()
        key = support.compare(self.pub, self.row, tuple(enumerate(rules)), counts)
        self.assertEqual(len(counts), 3)
        self.assertEqual([q[2] for q in key[2]], [False, False, True])

    def test_missing_and_spurious_authorities_rejected(self):
        for changed in ({"primary_authority_indexes": []}, {"primary_authority_indexes": [0, 0]},
                        {"territory": "wales"}, {"whole_days": ["2011-08-02"]}, {"remainder_days": [self.rule.day]}):
            with self.subTest(changed=changed), self.assertRaises(ValueError):
                support.compare(self.pub, self.row | changed, [(0, self.rule)], Counter())
        with self.assertRaises(ValueError):
            support.compare(dict(self.pub, in_original=False), self.row, [(0, self.rule)], Counter())

    def test_remainder_cannot_supply_whole_day(self):
        rule = replace(self.rule, quality="remainder")
        with self.assertRaises(ValueError):
            support.compare(self.pub, self.row, [(0, rule)], Counter())

    def test_extent_text_comparison_preserves_meaningful_edits(self):
        self.assertTrue(extent.matching("the “new” section", "the “ new ” section"))
        self.assertTrue(extent.matching("Council’s", "Council's"))
        for left, right in (("", ""), ("may", "must"), ("section 4", "section 40"), ("x y", "xy")):
            self.assertFalse(extent.matching(left, right))

    def test_extent_proofs_cover_every_reviewable_original_only_address(self):
        row = assessment.read(extent.OUTPUT / "coverage.json")
        counts = row["counts"]
        self.assertEqual(sum(counts.values()), 2736)
        self.assertEqual(row["proof_rows"] + counts["originalRequiresReview"], 2736)
        self.assertEqual(counts["displayedEarlier"] + counts["expressClause"], 2298)
        self.assertEqual(row["proof_sha256"], digest(extent.OUTPUT / "Checked.lean"))

    def test_repeal_at_end_of_olympic_period_preserves_last_day(self):
        row = assessment.read(olympic.OUTPUT / "coverage.json")
        self.assertEqual(row["preceding_start"], "2012-02-14")
        self.assertEqual(row["last_day"], "2012-09-14")
        self.assertEqual(row["first_repealed_day"], "2012-09-15")
        self.assertEqual(row["roots"], [f"{olympic.ACT}/section/{i}" for i in range(4, 10)])
        self.assertEqual(row["proof_sha256"], digest(olympic.OUTPUT / "Checked.lean"))


class Annual2011Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.summary = assessment.read(assessment.OUTPUT / "coverage.json")
        cls.acts = {row["act"]: row for row in cls.summary["acts"]}

    def test_proof_inventory_and_denominator(self):
        assessment.annual.validate_bundle(assessment.OUTPUT / "coverage.json")
        self.assertEqual(len(self.acts), 80)
        self.assertEqual(self.summary["welsh_pairs"], 7)
        self.assertIsNone(self.summary["in_force_denominator"])
        pairs = self.summary["counts"]["distinct_provisions"] * 4
        for key in ("lifecycle_counts", "ordinary_counts"):
            self.assertEqual(sum(self.summary[key].values()), pairs)
        for family in ("lifecycle", "editions", "authority_evidence"):
            self.assertEqual(self.summary["case_counts"][family]["rows"], pairs)
        self.assertEqual(sum(p["rows"] for p in self.summary["proofs"] if p["file"].startswith("AuthorityEvidence")), pairs)

    def test_changed_orders_reconciled_without_automatic_acceptance(self):
        orders = [o for row in self.acts.values() for o in row["orders"]]
        self.assertEqual(len(orders), 168)
        self.assertEqual(len({o["item"] for o in orders}), 168)
        self.assertTrue(all(o["order_change_feed"]["complete"] for o in orders))
        changed = {o["item"]: o for o in orders if o["later_order_effects"]}
        self.assertEqual(len(changed), 9)
        self.assertTrue(all(o["reviewed_authorities_after_changes"] for o in changed.values()))
        self.assertEqual(len(changed["uksi/2012/1087"]["reviewed_authorities_after_changes"]), 5)
        self.assertEqual(len(changed["ssi/2012/21"]["reviewed_authorities_after_changes"]), 2)

    def test_real_boundaries_under_competing_readings(self):
        for owner, path, area, expected in (
            ("ukpga/2011/20", "part/8/chapter/2", "england", set()),
            ("ukpga/2011/13", "section/82/1", "england", {"2011-12-15"}),
            ("ukpga/2011/13", "section/82/2", "wales", {"2012-01-16"}),
            ("nia/2011/24", "schedule/6/paragraph/5", "northernIreland", {"2011-05-05"}),
            ("nia/2011/24", "section/54", "northernIreland", {"2011-07-05"}),
            ("asp/2011/12", "schedule", "scotland", {"2012-02-24"}),
            ("ukpga/2011/24", "section/30/1", "england", set()),
        ):
            rules = support.original_rules(self.acts[owner])
            days = {r.day for r in rules if r.quality == "whole" and life.scope_covers(r, f"{owner}/{path}", area)}
            self.assertEqual(days, expected, (owner, path))
