import gzip
import json
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase
from unittest.mock import patch

from audit import extended_series as series


def hypothetical_year():
    # Keep the fixed identity counts. The start data here is purely for arithmetic tests.
    return {"year": 2011, "registrations": 80, "addresses": 58176, "territory_rows": 232704,
            "proof_files": 1, "resolved": 0, "receipt": "primary-2011/provision-assessment/coverage.json",
            "whole_started": 232700, "future": 0, "started_by": 0, "outside_extent": 0, "unresolved": 4,
            "classifications": {"wholeStarted": 232700, "noWholeAuthorityLocated": 4}}


def inventory():
    keys = [f"ukpga/2011/{n}" for n in range(1, 74)]
    extras = [f"mwa/2011/{n}" for n in range(1, 8)]
    all_keys = keys + extras
    regular = {k: {"original": k} for k in keys}
    paired = {k: {"original": k, "original_cy": k + "cy", "dated_cy": k + "date"} for k in extras}
    acts = [{"act": k, "counts": {"distinct_provisions": 1}} for k in all_keys]
    day = str(series.AS_OF)
    dates = {"as_of": day, "language_for_totals": "en", "in_force_denominator": None,
             "by_act": {k: {"url": k, "sha256": k + "hash"} for k in all_keys},
             "address_counts": {k: {"distinct": 1} for k in all_keys}}
    summary = {"as_of": day, "year": 2011, "acts": acts, "catalogue_registrations": 80,
               "language_for_totals": "en", "in_force_denominator": None, "welsh_pairs": 7}
    manifest = {"audit_date": day, "year": 2011, "catalogue_sha256": "test",
                "acts": {k: {"original": k, "dated": dates["by_act"][k],
                             "effects": {"complete": True}} for k in all_keys}}
    bilingual = {"as_of": day, "acts": {k: {"original": k + "cy", "dated": k + "date"} for k in extras}}
    return (manifest, summary, dates, bilingual), (regular, dict.fromkeys(extras), paired, {})


class ExtendedSeriesTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.base = series.check_bundle(series.BASE)
        cls.decisions = series.check_bundle(series.REVIEW)["conflicts"]
        cls.rows = [hypothetical_year(), *cls.base["annual"]]

    def test_scoped_roster_and_two_welsh_versions(self):
        data, baseline = inventory()
        with patch.object(series, "digest", return_value="test"), patch.object(
            series.timing, "inventory", return_value=baseline
        ):
            self.assertEqual(len(series.roster_2011(*data, None)), 80)
            for i, key, wrong in ((1, "welsh_pairs", 0), (1, "acts", data[1]["acts"][:-1]),
                                  (1, "language_for_totals", "cy"), (2, "as_of", "2025-01-01"),
                                  (3, "acts", {})):
                altered = deepcopy(data)
                altered[i][key] = wrong
                with self.assertRaises(ValueError):
                    series.roster_2011(*altered, None)
            data[3]["acts"]["mwa/2011/1"]["original"] = "English only"
            with self.assertRaisesRegex(ValueError, "Welsh counterparts"):
                series.roster_2011(*data, None)

    def test_pinned_series_and_partitions(self):
        self.assertEqual(series.digest(series.BASE), series.BASE_SHA)
        totals, classes = series.aggregate(self.rows)
        self.assertEqual(tuple(totals[k] for k in series.IDENTITIES), series.AFTER)
        self.assertEqual(classes["wholeStarted"], self.base["classifications"]["wholeStarted"] + 232700)
        self.assertEqual(totals["unresolved"], self.base["totals"]["unresolved"] + 4)
        for change in ({"year": 2012}, {"registrations": 73}, {"territory_rows": 232703},
                       {"addresses": 58177}, {"unresolved": 5}, {"classifications": {"other": 232704}}):
            with self.assertRaises(ValueError):
                series.aggregate([hypothetical_year() | change, *self.rows[1:]])

    def test_preserve_exact_conflict_review_once(self):
        original = deepcopy(self.base)
        outstanding, pending = series.remaining(self.base["annual"], self.decisions, [])
        self.assertEqual(len(pending), 4)
        self.assertEqual({r["territory"] for r in pending}, set(series.span.TERRITORIES))
        self.assertEqual({r["path"] for r in pending}, {"ukpga/2013/22/schedule/8/paragraph/13"})
        self.assertEqual(sum(sum(row.values()) for row in outstanding.values()), self.base["totals"]["unresolved"])
        self.assertEqual(self.base, original)
        for bad in (self.decisions[:-1], [self.decisions[0], *self.decisions]):
            with self.assertRaises(ValueError):
                series.remaining(self.base["annual"], bad, [])
        duplicate = [r | {"resolved": 0} for r in self.base["annual"]]
        with self.assertRaisesRegex(ValueError, "annual totals"):
            series.remaining(duplicate, self.decisions, [])

    def test_both_conflict_kinds_collected_during_ledger_check(self):
        act = "mwa/2011/1"
        statuses = [*series.CONFLICTS, "extentUnresolved", "noWholeAuthorityLocated"]
        rows = [{"act": act, "territory": t, "path": act + "/section/1", "start": [k],
                 "whole_days": ["2020-01-01"], "remainder_days": ["2019-01-01"]}
                for t, k in zip(series.span.TERRITORIES, statuses, strict=True)]
        acts = {act: {"lifecycle_counts": dict.fromkeys(statuses, 1), "counts": {"distinct_provisions": 1}}}
        with TemporaryDirectory() as temp:
            path = Path(temp)
            for name in ("provisions", "lifecycle"):
                with gzip.open(path / f"{name}.jsonl.gz", "wt") as file:
                    for row in rows:
                        print(json.dumps(row), file=file)
            addresses, _, pending = series.check_year_ledgers(path, acts)
            self.assertEqual(addresses, 1)
            self.assertEqual([r["start"][0] for r in pending], list(series.CONFLICTS))
            self.assertIn("England, Wales", series.conflict_table(pending))
            with gzip.open(path / "lifecycle.jsonl.gz", "at") as file:
                print(json.dumps(rows[0]), file=file)
            with self.assertRaises(ValueError):
                series.check_year_ledgers(path, acts)

    def test_orders_and_authority_row_hashes_must_be_complete(self):
        from audit import assessment_2011 as assessment

        with TemporaryDirectory() as temp:
            path = Path(temp)
            controls = {"as_of": str(series.AS_OF), "orders": {"uksi/2011/1": {"complete": True}}}
            capture = {"orders": {"uksi/2011/1": {"sha256": "made"}}}
            for name, row in (("sources.json", capture), ("order-changes.json", controls), ("welsh-editions.json", {})):
                (path / name).write_text(json.dumps(row))
            names = ("audit/assessment_2011.py", "audit/annual_timing_2011.py", "audit/annual_scope_2011.py",
                     "audit/annual_provisions.py", "audit/authority_evidence.py")
            summary = {
                "capture_hashes": {name: series.digest(path / name) for name in series.CAPTURES},
                "model_and_parser_hashes": {name: series.digest(Path(name)) for name in names},
                "prior_hashes": {str(src.relative_to(assessment.ROOT)): series.digest(src) for src in assessment.PRIOR},
                "instrument_searches_complete": 1, "instruments_received": 1,
                "counts": {"distinct_provisions": 1}, "proofs": [{"file": "AuthorityEvidence0000.lean", "rows": 4}],
                "case_counts": {"authority_evidence": {"rows": 4}},
            }
            with patch.object(series.span, "check_artifacts", return_value=3):
                self.assertEqual(series.annual_hashes(path, summary), 3)
                for key in ("capture_hashes", "model_and_parser_hashes", "prior_hashes"):
                    with self.assertRaises(ValueError):
                        series.annual_hashes(path, summary | {key: {}})
                with self.assertRaisesRegex(ValueError, "authority evidence"):
                    series.annual_hashes(path, summary | {"proofs": []})
                controls["orders"]["uksi/2011/1"]["complete"] = False
                (path / "order-changes.json").write_text(json.dumps(controls))
                with self.assertRaisesRegex(ValueError, "Changed annual input"):
                    series.annual_hashes(path, summary)
                summary["capture_hashes"]["order-changes.json"] = series.digest(path / "order-changes.json")
                with self.assertRaisesRegex(ValueError, "Incomplete"):
                    series.annual_hashes(path, summary)

    def test_replay_checks_all_three_outputs_before_writing(self):
        totals, classes = series.aggregate(self.rows)
        outstanding, pending = series.remaining(self.base["annual"], self.decisions, [])
        outstanding["mwa/2011/1"] = {"noWholeAuthorityLocated": 4}
        data = {"annual": self.rows, "totals": totals, "classifications": classes, "remaining_conflicts": pending,
                "prior_conflicts_resolved": 30, "unresolved_by_registration": outstanding}
        with (TemporaryDirectory() as temp, patch.object(series, "collect", side_effect=lambda _: deepcopy(data)),
              patch.object(series.subprocess, "run") as kernel):
            first, replay = Path(temp) / "one", Path(temp) / "two"
            expected = first / "coverage.json"
            series.run(first)
            series.run(replay, expected)
            self.assertEqual(kernel.call_count, 2)
            for name in ("REPORT.md", "coverage.json", "Checked.lean"):
                self.assertEqual((first / name).read_bytes(), (replay / name).read_bytes())
            proof = first / "Checked.lean"
            self.assertIn("extensionAndOpenRows", proof.read_text())
            self.assertNotIn("sorry", proof.read_text())
            self.assertIn("in force", (first / "REPORT.md").read_text())
            before = expected.read_bytes()
            for filename in ("Checked.lean", "REPORT.md"):
                file = first / filename
                saved = file.read_bytes()
                file.write_bytes(b"altered")
                with self.assertRaisesRegex(ValueError, "differs"):
                    series.run(first, expected)
                self.assertEqual(file.read_bytes(), b"altered")
                file.write_bytes(saved)
            expected.write_bytes(before + b"\n")
            with self.assertRaisesRegex(ValueError, "differs"):
                series.run(replay, expected)
            self.assertEqual((replay / "coverage.json").read_bytes(), before)

    def test_follow_up_must_cover_all_four_exact_territorial_rows_once(self):
        fresh = [{**r, "first_start": "2013-05-08"} for r in self.decisions if r["reviewed_start"] == "unresolved"]
        history, updated = series.courts_adjustment(self.base["annual"], self.decisions, fresh)
        outstanding, pending = series.remaining(history, updated, [], expected_resolved=34)
        self.assertEqual(pending, [])
        self.assertEqual(sum(sum(row.values()) for row in outstanding.values()), self.base["totals"]["unresolved"] - 4)
        self.assertEqual(sum(year["resolved"] for year in history), 34)
        self.assertEqual(sum(year["resolved"] for year in self.base["annual"]), 30)
        for changes in (fresh[:-1], [fresh[0], *fresh[:-1]], [r | {"first_start": "2013-10-07"} for r in fresh]):
            with self.assertRaises(ValueError):
                series.courts_adjustment(self.base["annual"], self.decisions, changes)
        with self.assertRaises(ValueError):
            series.courts_adjustment(history, self.decisions, fresh)
