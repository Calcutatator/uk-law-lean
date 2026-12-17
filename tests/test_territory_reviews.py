import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import territory_reviews as reviews

ext, tp = reviews.ext, reviews.tp


class ReviewBatch(TestCase):
    def test_three_reviews_change_only_open_results(self):
        batch = reviews.BATCH
        inv = tp.span.read(batch.output / "coverage.json")
        old = tp.span.read(batch.base / "coverage.json")
        self.assertEqual(batch.base, ext.FOLLOWING.output)
        self.assertEqual(inv["before_final"], old["totals"])
        self.assertEqual(inv["changes"], {"powers": 10088, "security": 9608, "safety": 7404})
        self.assertEqual(inv["totals"]["unresolved"], 762476)
        self.assertEqual(inv["resolved"], old["totals"]["unresolved"] - inv["totals"]["unresolved"])
        self.assertEqual(inv["earlier_resolved"], old["resolved"] + old["earlier_resolved"])
        self.assertEqual(inv["changed_ordinary"], {"laterEffectNeedsReview": 27100})
        self.assertFalse(any(m["new"] == tp.OUTSIDE for m in inv["movements"]))
        self.assertIsNone(inv["in_force_denominator"])
        self.assertEqual(inv["dependencies"][str(reviews.SELF)], reviews.digest(reviews.SELF))
        for name, sha in inv["outputs"].items():
            self.assertEqual(reviews.digest(batch.output / name), sha)
        with gzip.open(batch.output / "profiles.json.gz") as stream:
            data = json.load(stream)
        counts = Counter(i for _, i in data["rows"])
        shapes = Counter()
        for i, cells in enumerate(data["profiles"]):
            shapes[tuple(tp.project(data["results"][k]) for k in cells)] += counts[i]
        self.assertEqual(ext.proof(inv, shapes), (batch.output / "Checked.lean").read_text())
        self.assertEqual(reviews.render(tp.packed(data)), (batch.output / "index.html").read_text())
        self.assertEqual(reviews.report(inv), (batch.output / "REPORT.md").read_text())
        with gzip.open(batch.base / "profiles.json.gz") as stream:
            previous = json.load(stream)
        transitions = Counter()
        pairs = Counter((i, j) for (a, i), (b, j) in zip(previous["rows"], data["rows"], strict=True) if a == b)
        self.assertEqual(sum(pairs.values()), old["addresses"])
        for (i, j), n in pairs.items():
            for a, b in zip(previous["profiles"][i], data["profiles"][j], strict=True):
                prior, current = previous["results"][a], data["results"][b]
                if prior != current:
                    self.assertIn(prior[0], tp.OPEN)
                    self.assertNotIn(current[0], tp.OPEN)
                    transitions[current[-1]] += n
        self.assertEqual(transitions, inv["changes"])

    def test_lookup_names_every_study_and_pins_match(self):
        page = (reviews.OUTPUT / "index.html").read_text()
        for key in (*ext.STUDIES, *ext.FOLLOWING.studies, *reviews.BATCH.studies):
            self.assertEqual(page.count(f"\n  {key}:["), 1)
        pins = json.loads(reviews.BATCH.pins.read_bytes())
        for folder, sha in pins.items():
            self.assertEqual(reviews.digest(Path(ext.ROOT) / folder / "coverage.json"), sha)
