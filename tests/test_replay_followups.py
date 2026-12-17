from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit import replay_followups as replay


class FollowupReplayTests(TestCase):
    def test_follow_up_resolutions_are_cumulative_and_distinct(self):
        first = {"before": {"unresolved": 10}, "totals": {"unresolved": 8}, "resolved": 2}
        series = {"before": {"unresolved": 8}, "totals": {"unresolved": 3},
                  "resolved": 5, "earlier_resolved": 2}
        self.assertEqual(replay.cumulative_answers(first, series), 7)
        for problem in ({"earlier_resolved": 1}, {"resolved": 4}, {"before": {"unresolved": 9}}):
            with self.subTest(problem=problem), self.assertRaises(ValueError):
                replay.cumulative_answers(first, series | problem)
        with self.assertRaises(ValueError):
            replay.cumulative_answers(first | {"before": {"unresolved": 11}}, series)

    def test_supplements_require_scope_and_input_and_output_hashes(self):
        with TemporaryDirectory() as work:
            folder = Path(work)
            path = folder / "Checked.lean"
            source = folder / "input.txt"
            path.write_text("example : True := by trivial\n")
            source.write_text("input")
            for key in ("inputs", "dependencies"):
                record = {"as_of": str(replay.AS_OF), key: {str(source): replay.digest(source)},
                          "outputs": {path.name: replay.digest(path)}}
                replay.verify_supplement(folder, record)
                for problem in ({key: {}}, {key: {str(source): "stale"}}, {"outputs": {}},
                                {"outputs": {path.name: "stale"}}, {"as_of": "2009-01-01"}):
                    with self.subTest(key=key, problem=problem), self.assertRaises(ValueError):
                        replay.verify_supplement(folder, record | problem)

    def test_hash_changes_require_review(self):
        with TemporaryDirectory() as work:
            folder = Path(work)
            path = folder / "test.lean"
            path.write_text("example : True := by trivial\n")
            files = {path.name: replay.digest(path)}
            replay.verify_files(folder, files)
            path.write_text("example : 2 + 2 = 4 := by decide\n")
            with self.assertRaises(ValueError):
                replay.verify_files(folder, files)

    def test_batch_requires_new_open_pairs_and_matching_history(self):
        batch = replay.territory_extensions.ORIGINAL
        folders = (batch.base.name, batch.output.name, *(folder for folder, *_ in batch.studies.values()))
        receipts = {name: replay.ROOT / name / "coverage.json" for name in folders}
        records = {name: replay.read(path) for name, path in receipts.items()}
        key = batch.output.name
        row = records[key]
        self.assertEqual(replay.verify_extension(batch, records, receipts, 273897), 336374)
        movement, *others = row["movements"]
        for problem in ({"earlier_resolved": 273896}, {"resolved": row["resolved"] - 1},
                        {"dependencies": {}}, {"changed_ordinary": {}},
                        {"provenance": row["provenance"] | {"first": 0}},
                        {"movements": [movement | {"old": "wholeStarted"}, *others]},
                        {"movements": [movement | {"study": "other"}, *others]}):
            with self.subTest(problem=problem), self.assertRaises(ValueError):
                replay.verify_extension(batch, records | {key: row | problem}, receipts, 273897)

    def test_reopened_dates_never_count_as_answers(self):
        previous = replay.read(replay.ROOT / replay.REVIEWS / "coverage.json")
        current = replay.read(replay.ROOT / replay.REOPENED / "coverage.json")
        receipt = replay.ROOT / replay.REVIEWS / "coverage.json"
        self.assertEqual(replay.verify_reopening(previous, current, receipt, 398228), 86952)
        movement, *others = current["movements"]
        for problem in ({"resolved": 1}, {"earlier_resolved": 398227}, {"reopened": 755}, {"dependencies": {}},
                        {"reopened_ordinary": {}}, {"provenance": current["provenance"] | {"reopened": 0}},
                        {"movements": [movement | {"old": "noWholeAuthorityLocated"}, *others]},
                        {"movements": [movement | {"new": "wholeStarted"}, *others]},
                        {"movements": [movement | {"study": "other"}, *others]}):
            with self.subTest(problem=problem), self.assertRaises(ValueError):
                replay.verify_reopening(previous, current | problem, receipt, 398228)

    def test_worker_examples_require_their_own_sources(self):
        worker = replay.read(replay.ROOT / replay.WORKERS / "coverage.json")
        replay.verify_workers(worker)
        self.assertIn("WorkerCases", replay.EXAMPLES)
        self.assertIn(replay.WORKERS, replay.SCOPE)
        self.assertEqual(worker["judgments"].keys(), replay.worker_protection.ANCHORS.keys())
        judgments = worker["judgments"]
        for problem in ({"dependencies": worker["dependencies"] | {"audit/WorkerCases.lean": "changed"}},
                        {"dates": {"snapshot": "2009-01-01"}}, {"judgments": {}},
                        {"judgments": judgments | {"rice": judgments["rice"] | {"locations": []}}}):
            with self.subTest(problem=problem), self.assertRaises(ValueError):
                replay.verify_workers(worker | problem)

    def test_scope_keeps_both_batches(self):
        self.assertEqual(replay.BATCHES, (replay.territory_extensions.ORIGINAL,
                                          replay.territory_extensions.FOLLOWING,
                                          replay.territory_reviews.BATCH))
        self.assertEqual(len(replay.NEW_STUDIES), 10)
        self.assertEqual(len(replay.SCOPE), len(set(replay.SCOPE)))
        for name in ("territory-extensions", "territory-decisions", "primary-2013/enterprise-reform",
                     "primary-2017/finance-no2", "primary-2023/financial-markets", "territory-reviews", "territory-reopenings",
                     "primary-2016/investigatory-powers", "primary-2023/national-security",
                     "primary-2023/online-safety"):
            self.assertIn(name, replay.SCOPE)

    def test_receipt_reconciles_every_checked_file(self):
        expected = replay.read(replay.OUTPUT / "coverage.json")
        sources, counts = replay.evidence()
        self.assertEqual(len(sources), sum(counts.values()))
        series = replay.read(replay.additional.OUTPUT / "coverage.json")
        updated = replay.read(replay.ROOT / replay.PROFILES / "coverage.json")
        extended = replay.read(replay.ROOT / replay.EXTENDED / "coverage.json")
        decided = replay.read(replay.ROOT / replay.DECISIONS / "coverage.json")
        final = replay.read(replay.ROOT / replay.REVIEWS / "coverage.json")
        reopened = replay.read(replay.ROOT / replay.REOPENED / "coverage.json")
        orders = replay.read(replay.ROOT / replay.ORDERS / "coverage.json")
        self.assertEqual(expected["2010_to_2025"], orders["totals"])
        self.assertEqual(expected["address_findings"], orders["addresses_by_finding"])
        self.assertEqual(reopened["totals"], orders["before_final"])
        self.assertEqual(final["totals"], reopened["before_final"])
        self.assertEqual(reopened["totals"]["unresolved"], final["totals"]["unresolved"] + reopened["reopened"])
        self.assertEqual(reopened["earlier_resolved"] + orders["resolved"], expected["follow_up_answers"])
        self.assertEqual(updated["totals"], extended["before_final"])
        self.assertEqual(extended["totals"], decided["before_final"])
        self.assertEqual(decided["totals"], final["before_final"])
        for batch in (extended, decided, final, orders):
            self.assertEqual(sum(batch["changes"].values()), batch["resolved"])
        self.assertEqual(series["totals"], updated["before_final"])
        self.assertEqual(expected["follow_up_answers"], series["resolved"] + series["earlier_resolved"]
                         + 246 + extended["resolved"] + decided["resolved"] + final["resolved"] + orders["resolved"])
        self.assertEqual(decided["earlier_resolved"], extended["earlier_resolved"] + extended["resolved"])
        self.assertEqual(final["earlier_resolved"], decided["earlier_resolved"] + decided["resolved"])
        self.assertIn("audit/TaxPartCases.lean", sources)
        self.assertIn("audit/WorkerCases.lean", sources)
        for study in replay.additional.STUDIES:
            self.assertIn(str(study.OUTPUT.relative_to(replay.ROOT)), counts)
        for folder in (*replay.SUPPLEMENTS, "primary-followups-2"):
            self.assertIn(str(replay.ROOT / folder / "coverage.json"), expected["inputs"])
            self.assertGreater(counts[folder], 0)
        self.assertEqual(expected, replay.receipt() | {"sources": sources, "file_counts": counts,
                                                         "proof_sources_checked": len(sources)})
