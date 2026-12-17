import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase
from unittest.mock import patch

from audit.bulk_inputs import digest
from audit.primary_span import (
    AS_OF,
    LEDGERS,
    TERRITORIES,
    catalogue,
    check_artifacts,
    check_ledgers,
    partition,
    proof,
    report,
    source_capture,
)

ACT = "ukpga/2014/1"
PATH = ACT + "/section/1"


def sample():
    entries = [
        ["wholeStarted", "2026-12-11"],
        ["fullyStartedBy", "2026-12-11"],
        ["remainderScheduled", "2026-12-12"],
        ["outsidePublishedExtent"],
    ]
    rows = [{"act": ACT, "path": PATH, "territory": t, "start": s}
            for t, s in zip(TERRITORIES, entries, strict=True)]
    counts = {s[0]: 1 for s in entries}
    return rows, {ACT: {"lifecycle_counts": counts, "counts": {"distinct_provisions": 1}}}


class PrimarySpanTests(TestCase):
    def test_partition_separates_future_from_earlier_remainder_bounds(self):
        rows, roster = sample()
        addresses, counts = check_ledgers(rows, rows, roster, AS_OF)
        self.assertEqual(addresses, 1)
        self.assertEqual(partition(counts), {"whole_started": 1, "started_by": 1, "future": 1,
                                             "outside_extent": 1, "unresolved": 0})
        self.assertEqual(partition({"wholeStartScheduled": 3, "remainderScheduled": 2})["future"], 5)
        self.assertEqual(partition({"conflictingWholeDates": 1, "conflictingWholeAndRemainderDates": 1,
                                    "noWholeAuthorityLocated": 2, "extentUnresolved": 3})["unresolved"], 7)
        for invalid in ({"newState": 42}, {"wholeStarted": -1}):
            with self.assertRaises(ValueError):
                partition(invalid)

    def test_addresses_must_have_every_territory_once_in_both_ledgers(self):
        rows, roster = sample()
        duplicate = [*rows[:-1], rows[0]]
        for left, right in ((duplicate, duplicate), (rows[:-1], rows[:-1]), (rows, rows[:-1]),
                            (rows, list(reversed(rows)))):
            with self.subTest(left=left, right=right), self.assertRaises(ValueError):
                check_ledgers(left, right, roster, AS_OF)
        for change in ({"territory": "GB"}, {"path": "ukpga/2014/2/section/1"}, {"act": "ukpga/2014/2"}):
            malformed = [rows[0] | change, *rows[1:]]
            with self.assertRaises(ValueError):
                check_ledgers(malformed, malformed, roster, AS_OF)

    def test_unseen_registration_or_incorrect_per_act_totals_fail(self):
        rows, roster = sample()
        with self.assertRaises(ValueError):
            check_ledgers(rows, rows, roster | {"ukpga/2014/2": roster[ACT]}, AS_OF)
        roster[ACT]["lifecycle_counts"]["wholeStarted"] = 2
        with self.assertRaises(ValueError):
            check_ledgers(rows, rows, roster, AS_OF)

    def test_cutoff_checked_in_both_directions(self):
        for index, wrong_day in ((0, "2026-12-12"), (2, "2026-12-11")):
            rows, roster = sample()
            rows[index]["start"][1] = wrong_day
            with self.assertRaisesRegex(ValueError, "cutoff"):
                check_ledgers(rows, rows, roster, AS_OF)

    def test_catalogue_rejects_duplicate_primary_and_ignores_secondary(self):
        with TemporaryDirectory() as temp:
            path = Path(temp) / "catalogue.jsonl"
            lines = [json.dumps({"year": 2014, "series": series, "act": f"{series}/2014/1"})
                     for series in ("ukpga", "uksi")]
            with patch("audit.primary_span.CATALOGUE", path):
                path.write_text("\n".join(lines), encoding="utf-8")
                self.assertEqual(catalogue([2014]), {2014: {ACT}})
                path.write_text("\n".join([*lines, lines[0]]), encoding="utf-8")
                with self.assertRaises(ValueError):
                    catalogue([2014])

    def test_annual_proof_and_ledger_inventory_checks(self):
        with TemporaryDirectory() as temp:
            folder = Path(temp)
            proof_dir = folder / "proofs"
            proof_dir.mkdir()
            for ledger in LEDGERS:
                (folder / ledger).write_bytes(b"fixture")
            proofs = []
            for name in ("Timeline0000.lean", "Editions000.lean"):
                path = proof_dir / name
                path.write_bytes(b"example : True := by trivial")
                proofs.append({"file": name, "rows": 4, "sha256": digest(path)})
            receipt = {"proofs": proofs, "counts": {"distinct_provisions": 1},
                       "ledger_hashes": {name: digest(folder / name) for name in LEDGERS}}
            self.assertEqual(check_artifacts(folder, receipt), 2)
            with self.assertRaises(ValueError):
                check_artifacts(folder, receipt | {"proofs": proofs * 2})
            extra = proof_dir / "Unlisted.lean"
            extra.touch()
            with self.assertRaises(ValueError):
                check_artifacts(folder, receipt)
            extra.unlink()
            path.write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "proof changed"):
                check_artifacts(folder, receipt)
            (folder / "lifecycle.jsonl.gz").write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "ledger changed"):
                check_artifacts(folder, receipt)

    def test_2013_capture_uses_new_schema(self):
        with TemporaryDirectory() as temp:
            folder = Path(temp)
            path = folder / "sources.json"
            path.write_text("{}", encoding="utf-8")
            sha = digest(path)
            receipt = {"capture_hashes": {path.name: sha}}
            self.assertEqual(source_capture(folder, 2013, receipt), (path, sha))
            path.write_text("changed", encoding="utf-8")
            with self.assertRaises(ValueError):
                source_capture(folder, 2013, receipt)

    def test_proof_depends_on_raw_annual_statuses(self):
        rows, roster = sample()
        addresses, counts = check_ledgers(rows, rows, roster, AS_OF)
        totals = {"addresses": addresses, "registrations": 1, "territory_rows": 4,
                  "proof_files": 2, **partition(counts)}
        result = {"annual": [{**totals, "classifications": counts, "year": 2014, "receipt": "annual.json"}],
                  "totals": totals, "classifications": counts}
        self.assertNotIn("%", report(result))
        original = proof(result)
        counts["wholeStarted"] += 1
        self.assertNotEqual(proof(result), original)
