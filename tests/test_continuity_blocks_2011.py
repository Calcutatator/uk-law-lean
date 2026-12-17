import gzip
import json
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit import continuity_blocks_2011 as m


class ContinuityBlocks2011Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        cls.trace = json.loads((m.OUTPUT / "trace.json").read_bytes())
        cls.old, cls.roster, cls.selected, cls.pins = m.inputs()

    def test_partition_and_prior_binding(self):
        self.assertEqual(self.data["input_hashes"], self.pins)
        self.assertEqual(len(self.data["source_hashes"]), 66)
        self.assertEqual(len(self.selected), 33)
        self.assertEqual(sum(map(len, self.selected.values())), 3188)
        self.assertEqual(self.old["counts"]["matchingPassages"], 4193)
        self.assertEqual(self.data["counts"], {"matching": 2658, "different": 1464, "review": 71})
        self.assertEqual(self.data["addresses"], {"matching": 2111, "different": 1027, "review": 50})
        self.assertEqual(self.data["issues"], {"partialReference": 71})
        self.assertEqual(self.data["features"], {"amendments": 681, "cells": 21, "literal_equal": 0})
        self.assertEqual(sum(self.data["diagnostics"].values()), 4193)
        self.assertIsNone(self.data["in_force_denominator"])

    def test_generated_lean_and_ledger_reconcile(self):
        for path, digest in self.data["dependencies"].items():
            self.assertEqual(m.digest(Path(path)), digest)
        for file, digest in self.data["output_hashes"].items():
            self.assertEqual(m.digest(m.OUTPUT / file), digest)
        ledger = m.OUTPUT / "addresses.jsonl.gz"
        groups, counts = m.summarize(ledger, self.selected)
        for key, value in counts.items():
            self.assertEqual(self.data[key], value)
        self.assertEqual(m.proof(groups, self.data, self.trace, ledger), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(self.data), (m.OUTPUT / "REPORT.md").read_text())

    def test_worked_table_is_from_the_captured_amendment(self):
        owner = "nia/2011/15"
        sources = m.OfficialSources(m.CACHE / "official", offline=True)
        rows = []
        trace = m.compare_owner(owner, {m.TRACE: self.selected[owner][m.TRACE]}, self.roster[owner],
                                self.old, sources, rows.append)
        self.assertEqual(trace, self.trace)
        self.assertEqual(rows[0]["status"], "different")
        self.assertEqual(rows[0]["territories"], ["northernIreland"])
        a, b = trace["original"]["rows"], trace["dated"]["rows"]
        self.assertNotEqual(a, b)
        self.assertEqual(a[:2], b[:2][::-1])
        self.assertEqual(a[2:], b[2:])
        self.assertEqual(len(a[2:]), 6)
        broken = deepcopy(trace)
        broken["dated"]["rows"][2][1] = "Different species"
        with self.assertRaises(ValueError):
            m.check_trace(broken)

    def test_changed_direct_digest_cannot_pass(self):
        owner = "nia/2011/15"
        records = deepcopy(self.selected[owner][m.TRACE])
        records[0]["dated_blocks_sha256"] = "0" * 64
        sources = m.OfficialSources(m.CACHE / "official", offline=True)
        with self.assertRaisesRegex(ValueError, "direct match"):
            m.compare_owner(owner, {m.TRACE: records}, self.roster[owner], self.old, sources, self.fail)

    def test_reject_ledger_reclassification_and_duplicate(self):
        row = self.trace["comparison"]
        altered = {**row, "status": "matching"}
        with TemporaryDirectory() as temp:
            path = Path(temp) / "addresses.jsonl.gz"
            for entries, message in [([row, row], "Wrong address"), ([altered], "Inconsistent evidence")]:
                with m.audit.json_lines(path) as write:
                    for entry in entries:
                        write(entry)
                with self.assertRaisesRegex(ValueError, message):
                    m.summarize(path, self.selected)

    def test_review_group_receives_no_match(self):
        with gzip.open(m.OUTPUT / "addresses.jsonl.gz") as stream:
            withheld = [row for row in map(json.loads, stream) if row["issues"]]
        self.assertEqual(len(withheld), 50)
        self.assertTrue(all(r["issues"] == ["partialReference"] and r["status"] == "review" for r in withheld))
        self.assertEqual(sum(len(r["territories"]) for r in withheld), 71)

    def test_previous_outputs_protected(self):
        for directory in (m.prior.OUTPUT, m.ANNUAL, m.full.OUTPUT):
            with self.assertRaisesRegex(ValueError, "separate output"):
                m.run(directory)
