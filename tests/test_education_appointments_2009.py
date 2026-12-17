import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import education_appointments_2009 as a


class EducationTests(TestCase):
    def result(self, path):
        return a.lookup(path, a.routes())[:2]

    def test_removed_appointments(self):
        for path in ("section/40/1", "schedule/1/paragraph/4", "section/155", "section/249/1",
                     "section/246", "section/250", "schedule/3/paragraph/13/2"):
            self.assertEqual(self.result(path), ("open", None))
        self.assertEqual(self.result("section/249/3"), ("exact", a.SEP))
        self.assertEqual(self.result("schedule/3/paragraph/13/3/a"), ("exact", a.APR))

    def test_different_start_for_subsection(self):
        self.assertEqual(self.result("section/202"), ("by", "2011-02-28"))
        self.assertEqual(self.result("section/202/2"), ("exact", a.JAN))
        self.assertEqual(self.result("section/202/3"), ("exact", "2011-02-28"))
        self.assertEqual(self.result("section/193/2/a/ii"), ("exact", a.JAN))
        self.assertEqual(self.result("section/193/2/b"), ("exact", a.APR))
        self.assertEqual(self.result("section/193/2"), ("by", a.APR))

    def test_territory_and_appointment_powers(self):
        for path in ("section/11", "section/12", "section/39", "schedule/6/paragraph/54",
                     "schedule/12/paragraph/15", "schedule/12/paragraph/29"):
            self.assertEqual(self.result(path), ("open", None))
        self.assertEqual(self.result("section/33"), ("by", "2011-08-01"))
        self.assertEqual(self.result("schedule/6/paragraph/53"), ("exact", a.APR))

    def test_identifies_only_relevant_labels(self):
        self.assertEqual(a.subject("section/148/1/b/i"), ("body", 148, 1, "b"))
        self.assertEqual(a.subject("schedule/3/paragraph/13/2"), ("schedule", 3, 13, 2))
        with self.assertRaises(ValueError):
            a.subject("article/40")

    def test_agreement_with_ledger_and_receipt(self):
        data = a.read(a.OUTPUT / "coverage.json")
        with gzip.open(a.OUTPUT / "timing.jsonl.gz") as stream:
            rows = list(map(json.loads, stream))
        self.assertEqual(len(rows), len({r["path"] for r in rows}))
        self.assertEqual(Counter(r["kind"] for r in rows), {"exact": 2433, "by": 133})
        self.assertEqual(len(rows) + data["remaining"], 3243)
        self.assertEqual(len({r["id"] for r in data["withdrawn_expansion"]}), 17)
        self.assertIn("section 63D application", data["training"]["uksi/2010/155"]["postal"])
        self.assertEqual(a.proof(data), (a.OUTPUT / "Checked.lean").read_text())
        for p, sha in data["inputs"].items():
            self.assertEqual(a.digest(Path(p)), sha)
        for p, sha in data["outputs"].items():
            self.assertEqual(a.digest(a.OUTPUT / p), sha)
