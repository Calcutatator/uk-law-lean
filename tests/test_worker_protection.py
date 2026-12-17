import json
from unittest import TestCase

from audit import worker_protection as worker


class JudgmentPins(TestCase):
    def test_only_the_requested_paragraph_including_continuations(self):
        pages = ["34. earlier\n35. A worker’s", "contract\n36. later", "37. Other page"]
        worker.check_pin(pages, 1, 35, "a WORKER's contract")
        worker.check_pin(pages, 3, 37, "other page")
        for page, number, phrase in ((0, 37, "Other"), (4, 37, "Other"), (1, 0, "earlier"),
                                     (1, 35, "later"), (1, 35, "earlier"), (2, 35, "contract"),
                                     (1, 35, "  "), (1, 35, "Other page")):
            with self.subTest(page=page, number=number, phrase=phrase), self.assertRaises(ValueError):
                worker.check_pin(pages, page, number, phrase)

    def test_wrong_judgment_identity_is_rejected(self):
        cases = json.loads(worker.MANIFEST.read_bytes())["cases"]
        with self.assertRaises(ValueError):
            worker.authorities({k: v for k, v in cases.items() if k != "rice"})
        cases["autoclenz"]["citation"] = cases["uber"]["citation"]
        with self.assertRaises(ValueError):
            worker.authorities(cases)


class WorkerEvidence(TestCase):
    def test_anchors_and_effective_dates_replay(self):
        expected = json.loads((worker.OUTPUT / "coverage.json").read_bytes())
        outputs = expected.pop("outputs")
        self.assertEqual(worker.study(), expected)
        self.assertIsNone(expected["in_force_denominator"])
        self.assertEqual(expected["dates"], {"change": "2026-04-06", "previous": "2026-04-05",
                                             "snapshot": "2026-12-11"})
        self.assertEqual(len(expected["sources"]), 29)
        judgments = expected["judgments"]
        self.assertEqual(len(judgments), 8)
        self.assertEqual(sum(len(x["locations"]) for x in judgments.values()), 20)
        self.assertEqual(judgments["rice"]["day"], "2026-12-02")
        self.assertEqual([x["paragraph"] for x in judgments["rice"]["locations"]], [103, 104, 111, 112])
        for file, render in (("Checked.lean", worker.proof), ("REPORT.md", worker.report)):
            self.assertEqual(render(expected), (worker.OUTPUT / file).read_text())
            self.assertEqual(worker.digest(worker.OUTPUT / file), outputs[file])
