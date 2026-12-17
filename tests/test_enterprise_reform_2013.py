import gzip
import json
from collections import Counter
from unittest import TestCase

from audit import enterprise_reform_2013 as e


def read(key, area="england"):
    value = e.original(e.ACT + "/" + key, area)
    return value[:2] if value else None


class EnterpriseReform(TestCase):
    def test_partial_and_later(self):
        self.assertEqual(read("section/19/2/a"), (e.EXACT, e.JUNE))
        self.assertEqual(read("section/19", "northernIreland"), (e.OUT, None))
        self.assertEqual(read("section/90/7"), (e.BOUND, e.OCT))
        for path in ("section/11", "section/90", "section/90/6", "section/86",
                     "section/72/4", "schedule/20/paragraph/2"):
            self.assertIsNone(read(path))
        self.assertEqual(read("section/74/2"), (e.EXACT, e.COPY))
        self.assertEqual(read("schedule/1/paragraph/2"), (e.BOUND, e.MARCH))
        self.assertEqual(read("schedule/1/paragraph/11", "northernIreland"), (e.BOUND, e.APR))
        self.assertEqual(read("schedule/2/paragraph/36", "northernIreland"), (e.BOUND, e.APR))
        self.assertEqual(read("schedule/2/paragraph/35", "northernIreland"), (e.OUT, None))

    def test_competition_remainder(self):
        for ref in ("18", "29/1", "61/4", "65"):
            self.assertEqual(read("schedule/4/paragraph/" + ref), (e.BOUND, e.OCT))
        for ref in ("19", "29", "29/2", "51", "52", "53", "61/5"):
            self.assertEqual(read("schedule/4/paragraph/" + ref), (e.BOUND, e.CMA))
        for n in (20, 21, 22):
            p = f"schedule/14/paragraph/{n}"
            self.assertIsNone(read(p))
            self.assertEqual(read(p, "scotland"), (e.OUT, None))
        for p in ("section/51", "section/51/5", "schedule/14"):
            self.assertIsNone(read(p, "wales"))
            self.assertEqual(read(p, "northernIreland"), (e.BOUND, e.CMA))
        self.assertEqual(read("schedule/14/paragraph/23", "northernIreland"), (e.BOUND, e.CMA))

    def test_territory_boundaries(self):
        for paragraph, areas in ((8, e.UK), (9, e.SC), (14, e.SC), (15, e.GB), (44, e.GB), (45, e.SC),
                                 (52, e.EW), (95, e.UK), (96, e.EW), (97, e.UK), (148, e.UK), (149, e.NI),
                                 (170, e.NI), (171, e.SC), (181, e.NI), (191, e.NI), (192, e.SC), (209, e.SC)):
            path = f"schedule/6/paragraph/{paragraph}"
            self.assertEqual(tuple(a for a in e.UK if read(path, a)[0] != e.OUT), areas)
        for path in ("section/72/1", "section/72/2", "section/72/3", "schedule/20/paragraph/1"):
            self.assertEqual(read(path, "scotland"), (e.OUT, None))
        self.assertEqual(read("schedule/19/paragraph/22/1", "wales"), (e.BOUND, e.BANK))
        self.assertEqual(read("schedule/19/paragraph/22/1", "scotland"), (e.OUT, None))
        self.assertEqual(read("schedule/19/paragraph/66", "scotland"), (e.BOUND, e.BANK))
        self.assertEqual(read("section/73", "scotland"), (e.BOUND, e.JUNE))
        self.assertEqual(read("section/73", "wales"), (e.BOUND, e.OCT))

    def test_all_ledger_rows(self):
        prior = e.profiles()
        inv = json.loads((e.OUTPUT / "coverage.json").read_bytes())
        self.assertEqual(inv["as_of"], e.tp.DAY)
        self.assertIsNone(inv["in_force_denominator"])
        for name, value in inv["outputs"].items():
            self.assertEqual(e.digest(e.OUTPUT / name), value)
        counts, lookup = Counter(), {}
        with gzip.open(e.OUTPUT / "resolutions.jsonl.gz") as stream:
            for row in map(json.loads, stream):
                path, area = e.tp.latest.validate(row, (e.ACT,))
                prior_cell = prior[path].pop(area)
                self.assertIn(prior_cell[0], e.tp.OPEN)
                self.assertEqual(row["prior"], [prior_cell[0]])
                self.assertEqual(prior_cell[1:3], ["", "startNeedsReview"])
                counts[row["start"][0]] += 1
                lookup[path[len(e.ACT) + 1:], area] = row["start"]
        self.assertEqual(counts, {e.EXACT: 589, e.BOUND: 11058, e.OUT: 14})
        self.assertEqual(counts.total(), inv["resolved"])
        self.assertEqual(sum(v[0] in e.tp.OPEN for cs in prior.values() for v in cs.values()), 491)
        for paragraph in range(1, 12):
            day = e.CONSUMER if 7 <= paragraph <= 10 else e.DIGITAL
            self.assertEqual(lookup[f"schedule/4A/paragraph/{paragraph}", "wales"], [e.EXACT, day])
        self.assertEqual(lookup["schedule/4A", "england"], [e.BOUND, e.CONSUMER])
        self.assertEqual(lookup["section/25/5", "scotland"], [e.EXACT, e.DIGITAL])
        self.assertEqual(lookup["schedule/4/paragraph/9/c", "england"], [e.EXACT, "2020-12-31"])
        self.assertEqual(lookup["schedule/4/paragraph/29/2/g", "england"], [e.BOUND, e.DIGITAL])
        self.assertNotIn(("section/51/5", "england"), lookup)
        self.assertNotIn(("section/15/10", "england"), lookup)
