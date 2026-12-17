from copy import deepcopy
from unittest import TestCase

from audit import measure_omission_2011 as review
from audit.bulk_inputs import digest


class MeasureOmissionTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.row = review.read(review.OUTPUT / "coverage.json")
        cls.effect = cls.row["effect"]

    def test_exact_address_scope(self):
        for p in review.ROOTS:
            self.assertTrue(review.target(p))
            self.assertTrue(review.target(p + "/2/a"))
            self.assertFalse(review.target(p + "0"))
        self.assertFalse(review.target("mwa/2011/7/section/31"))
        self.assertFalse(review.target("mwa/2011/6/section/26"))
        self.assertEqual(len(set(self.row["english_paths"])), 38)
        self.assertEqual(self.row["section_counts"], {"26": 8, "27": 9, "28": 6, "29": 9, "30": 6})

    def test_wrong_order_or_territory_cannot_certify_omission(self):
        review.check_effect(self.effect)
        for key in (*review.FIELDS, "AffectedTerritorialApplication"):
            altered = deepcopy(self.effect)
            altered["attributes"][key] = "E"
            with self.assertRaises(ValueError):
                review.check_effect(altered)
        altered = deepcopy(self.effect)
        altered["stages"][1]["commencing_refs"][0]["path"] = review.ORDER + "/article/3/i"
        with self.assertRaises(ValueError):
            review.check_effect(altered)

    def test_ledger_requires_every_territory_once_and_preserves_flags(self):
        def selected(file):
            return [r for r in review.ledger(file) if r["path"] == review.ROOTS[0]]
        pairs = list(zip(selected("provisions.jsonl.gz"), selected("lifecycle.jsonl.gz"), strict=True))

        def check(values):
            return review.check_pairs(values, review.ROOTS[:1], self.effect["attributes"]["URI"])

        self.assertEqual(check(pairs), review.ROOTS[:1])
        for damaged in (pairs[:-1], [*pairs[:-1], pairs[0]], pairs[::-1][:2] + pairs[2:]):
            with self.assertRaises(ValueError):
                check(damaged)
        changed = deepcopy(pairs)
        changed[0][1]["reported_later_effects"] = True
        with self.assertRaises(ValueError):
            check(changed)

    def test_published_proof_and_report_reproduce(self):
        for path, key, build in (("Checked.lean", "proof_sha256", review.proof),
                                 ("REPORT.md", "report_sha256", review.report)):
            self.assertEqual(digest(review.OUTPUT / path), self.row[key])
            self.assertEqual((review.OUTPUT / path).read_text(), build(self.row))
