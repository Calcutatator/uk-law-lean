import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import library_axioms as library
from audit.bulk_inputs import digest


class LibraryAxiomTests(TestCase):
    def test_inventory_and_totals(self):
        record = json.loads((library.OUTPUT / "coverage.json").read_bytes())
        files = library.modules()
        self.assertEqual(record["modules"].keys(), files.keys())
        self.assertEqual(record["module_count"], len(files))
        self.assertEqual(record["allowed_axioms"], ["propext", "Classical.choice", "Quot.sound"])
        self.assertEqual(record["unexpected_axioms"], [])
        self.assertEqual(record["unsafe_declarations"], 0)
        totals = Counter()
        for name, info in record["modules"].items():
            self.assertEqual(info["path"], str(files[name]))
            self.assertEqual(info["source_sha256"], digest(files[name]), name)
            totals.update({field: info[field] for field in library.FIELDS})
        self.assertEqual(record["totals"], totals)
        for file, sha in record["inputs"].items():
            self.assertEqual(digest(Path(file)), sha, file)
        self.assertEqual((library.OUTPUT / "REPORT.md").read_text(), library.report(record))

    def test_partial_or_ambiguous_report_fails(self):
        expected = {"UKLaw": None}
        line = "UKLAW UKLaw 1 1 0 0 0"
        self.assertEqual(library.parse([line], expected)["UKLaw"]["theorems"], 1)
        for invalid in ([], [line, line], [line, "warning"], [line + " 1"],
                        ["UKLAW UKLaw 1 2 0 0 1"], ["UKLAW Other 1 1 0 0 0"]):
            with self.assertRaises(ValueError):
                library.parse(invalid, expected)
