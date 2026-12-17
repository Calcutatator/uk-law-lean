import unittest

from audit import primary_span_conflicts as audit


class ConflictReviewTests(unittest.TestCase):
    def setUp(self):
        self.result = audit.span.read(audit.OUTPUT / "coverage.json")
        self.ni = audit.span.read(audit.justice.OUTPUT / "sources.json")["justice"]
        self.finance = audit.span.read(audit.finance.OUTPUT / "sources.json")
        self.rows = [{k: v for k, v in row.items() if k != "reviewed_start"} for row in self.result["conflicts"]]

    def review(self):
        return audit.reconcile(self.rows, self.ni, self.finance)

    def test_partition(self):
        decisions, outcomes = self.review()
        self.assertEqual(decisions, self.result["conflicts"])
        self.assertEqual(outcomes, {"unresolved": 4, "2015-07-25": 5, "2017-10-31": 19, "2021-06-28": 6})
        pending = [row for row in decisions if row["reviewed_start"] == "unresolved"]
        self.assertEqual({row["territory"] for row in pending}, set(audit.span.TERRITORIES))
        before, after = self.result["baseline"], self.result["after_conflict_review"]
        self.assertEqual(after["whole_started"] - before["whole_started"], 30)
        self.assertEqual(before["unresolved"] - after["unresolved"], 30)
        self.assertEqual(sum(after[k] for k in audit.span.GROUPS), before["territory_rows"])
        self.assertIsNone(self.result["in_force_denominator"])

    def test_duplicate_territory(self):
        self.rows[1] = self.rows[0]
        with self.assertRaises(ValueError):
            self.review()

    def test_missing_territory(self):
        self.rows.pop()
        with self.assertRaises(ValueError):
            self.review()

    def test_wrong_date(self):
        self.rows[0]["whole_days"][0] = "2013-05-09"
        with self.assertRaises(ValueError):
            self.review()

    def test_changed_review_row(self):
        self.finance["reviewed_ledger_rows"][0]["extra"] = True
        with self.assertRaises(ValueError):
            self.review()

    def test_published_proof(self):
        proof = audit.OUTPUT / "Checked.lean"
        self.assertEqual(audit.proof(self.result), proof.read_text())
        self.assertEqual(audit.digest(proof), self.result["proof_sha256"])
