"""Small input guards and independent checks of the published four-territory matrix."""

import gzip
import json
import re
from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import territory_profiles as profiles

ROOT = Path("results/2026-12-11")
PROFILES = ROOT / "territory-profiles/profiles.json.gz"
AREAS = ("england", "wales", "scotland", "northernIreland")
CRIME = "ukpga/2013/22/schedule/8/paragraph/13"
FINANCES = "ukpga/2017/22/schedule/1/paragraph/14"
LATER = "laterEffectNeedsReview"
NO_END = "startedWithNoApplicableEndingLocated"
OUTSIDE = ("outsidePublishedExtent", "", "outsidePublishedExtent", "outsideExtent", "annual")


def decisions():
    prior = json.loads((ROOT / "primary-span-conflicts/coverage.json").read_bytes())["conflicts"]
    courts = json.loads((ROOT / "primary-2013/courts-repetition/coverage.json").read_bytes())["decisions"]
    rows = {(r["path"], r["territory"]): r for r in prior}
    for review in courts:
        key = review["path"], review["territory"]
        original = rows[key]
        if review != original | {"first_start": "2013-05-08"} or original["reviewed_start"] != "unresolved":
            raise ValueError("2013 decision did not preserve the original conflict")
        rows[key] = original | {"reviewed_start": review["first_start"]}
    return rows


def original(record):
    return {k: v for k, v in record.items() if k != "reviewed_start"}


class ApplyTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.corrections = decisions()

    def test_conflicts_keep_prior_flags_and_consume_once(self):
        corrections = self.corrections.copy()
        dates, ordinary = Counter(), Counter()
        for key, decision in self.corrections.items():
            row = original(decision)
            result = profiles.apply(row, {}, corrections)
            self.assertEqual(row, original(decision))
            self.assertNotIn(key, corrections)
            self.assertEqual(result, ("wholeStarted", decision["reviewed_start"],
                                      NO_END if row["act"] == "ukpga/2017/22" else LATER, "displayed", "conflict"))
            dates[result[1]] += 1
            ordinary[result[2]] += 1
        self.assertFalse(corrections)
        self.assertEqual(dates, {"2013-05-08": 4, "2015-07-25": 5, "2017-10-31": 19, "2021-06-28": 6})
        self.assertEqual(ordinary, {LATER: 9, NO_END: 25})

    def test_ni_order_is_not_one_of_the_two_annual_candidates(self):
        key = FINANCES, "northernIreland"
        row = original(self.corrections[key])
        self.assertEqual(row["whole_days"], ["2017-10-31", "2018-01-31"])
        self.assertNotIn("2021-06-28", row["whole_days"])
        self.assertEqual(profiles.apply(row, {}, {key: self.corrections[key]}),
                         ("wholeStarted", "2021-06-28", NO_END, "displayed", "conflict"))
        for path, territory, wrong_day in [(FINANCES, "england", "2021-06-28"),
                                           (FINANCES, "northernIreland", "2021-06-29"),
                                           (CRIME, "northernIreland", "2021-06-28")]:
            key = path, territory
            decision = self.corrections[key]
            with self.subTest(key=key):
                self.assertRaises(ValueError, profiles.apply, original(decision), {},
                                  {key: decision | {"reviewed_start": wrong_day}})

    def test_missing_and_mismatched_corrections(self):
        key = CRIME, "england"
        decision = self.corrections[key]
        row = original(decision)
        self.assertRaises(ValueError, profiles.apply, row, {}, {})
        self.assertRaises(ValueError, profiles.apply, row, {}, {(CRIME, "wales"): decision})
        for delta in [{"territory": "wales"}, {"reported_later_effects": False},
                      {"whole_days": ["2013-05-08"]}, {"reviewed_start": "unresolved"}]:
            with self.subTest(delta=delta):
                self.assertRaises(ValueError, profiles.apply, row, {}, {key: decision | delta})
        for delta in [{"start": ["noWholeAuthorityLocated"]}, {"ordinary": [LATER]},
                      {"remainder_days": ["2013-10-07"]}]:
            with self.subTest(delta=delta):
                self.assertRaises(ValueError, profiles.apply, row | delta, {}, {key: decision | delta})

    def test_conflicting_candidate_is_not_automatically_valid(self):
        for key, decision in self.corrections.items():
            for candidate in decision["whole_days"]:
                if candidate != decision["reviewed_start"]:
                    with self.subTest(key=key, candidate=candidate):
                        self.assertRaises(ValueError, profiles.apply, original(decision), {},
                                          {key: decision | {"reviewed_start": candidate}})

    def test_bad_annual_date_shape(self):
        row = original(self.corrections[CRIME, "england"])
        for start in (["wholeStarted"], ["fullyStartedBy", "2013-05-08", "2013-10-07"],
                      ["remainderScheduled"], ["extentUnresolved", "2013-05-08"]):
            with self.subTest(start=start):
                self.assertRaises(ValueError, profiles.apply, row | {"start": start}, {}, {})

    def test_review_requires_the_right_prior_and_ordinary(self):
        with gzip.open(ROOT / "primary-followups/resolutions.jsonl.gz") as stream:
            review = json.loads(next(stream))
        key = review["path"], review["territory"]
        row = {k: review[k] for k in ("path", "act", "territory", "reported_later_effects")}
        row.update(ordinary=["startNeedsReview"], start=["noWholeAuthorityLocated"], whole_days=[],
                   remainder_days=[], extent_reading="insidePublishedExtent", edition_reading="displayed")
        self.assertEqual(profiles.apply(row, {}, {}), ("noWholeAuthorityLocated", "", "startNeedsReview",
                                                       "displayed", "annual"))
        reviews = {key: ("first", review)}
        self.assertEqual(profiles.apply(row, reviews, {}), (*review["start"], LATER, "displayed", "first"))
        self.assertFalse(reviews)
        for delta in [{"start": ["extentUnresolved"]}, {"ordinary": [LATER]}, {"reported_later_effects": False},
                      {"whole_days": ["2010-04-01"]}, {"extent_reading": "unresolvedExtent"}]:
            with self.subTest(delta=delta):
                self.assertRaises(ValueError, profiles.apply, row | delta, {key: ("first", review)}, {})
        for delta in [{"ordinary": [NO_END]}, {"reported_later_effects": False}, {"prior": ["extentUnresolved"]}]:
            with self.subTest(delta=delta):
                self.assertRaises(ValueError, profiles.apply, row, {key: ("first", review | delta)}, {})

    def test_date_boundaries_and_pending_status(self):
        for code, day, status in [("wholeStarted", "2026-12-12", LATER),
                                  ("fullyStartedBy", "2026-12-12", LATER),
                                  ("wholeStartScheduled", "2026-12-11", "wholeStartScheduled"),
                                  ("remainderScheduled", "2026-12-11", "startNeedsReview"),
                                  ("extentUnresolved", "", LATER),
                                  ("noWholeAuthorityLocated", "2016-09-15", "startNeedsReview"),
                                  ("outsidePublishedExtent", "", "startNeedsReview")]:
            with self.subTest(code=code):
                self.assertRaises(ValueError, profiles.valid_result, (code, day, status, "displayed", "annual"))


class PublishedProfilesTests(TestCase):
    @classmethod
    def setUpClass(cls):
        # Keep the large address array packed. Only the small dictionaries and
        # requested examples need decoding into Python objects.
        raw = gzip.decompress(PROFILES.read_bytes())
        begin = raw.index(b',"rows":[')
        end = raw.index(b'],"profiles":', begin)
        cls.index = json.loads(raw[:begin] + raw[end + 1:])
        cls.rows = raw[begin + len(b',"rows":['):end]
        cls.addClassCleanup(delattr, cls, "rows")

    @classmethod
    def cells(cls, path):
        begin = cls.rows.index(b'["' + path.encode() + b'",')
        _, code = json.loads(cls.rows[begin:cls.rows.index(b']', begin) + 1])
        return tuple(tuple(cls.index["results"][n]) for n in cls.index["profiles"][code])

    def test_all_territories_and_provenance(self):
        self.assertEqual(self.index["as_of"], "2026-12-11")
        self.assertEqual(tuple(profiles.TERRITORIES), AREAS)
        self.assertEqual(len(self.index["acts"]), 1097)
        frequencies = Counter(int(m[1]) for m in re.finditer(rb',(\d+)\]', self.rows))
        self.assertEqual(frequencies.total(), 687110)
        self.assertEqual(set(frequencies), set(range(len(self.index["profiles"]))))
        starts, ordinary, sources = Counter(), Counter(), Counter()
        for number, count in frequencies.items():
            cells = self.index["profiles"][number]
            self.assertEqual(len(cells), 4)
            for cell in cells:
                start, _, status, _, source = self.index["results"][cell]
                starts[start] += count
                ordinary[status] += count
                sources[source] += count
        self.assertEqual(starts, {"wholeStarted": 770279, "fullyStartedBy": 179767, "wholeStartScheduled": 3875,
                                  "remainderScheduled": 1513, "outsidePublishedExtent": 906199,
                                  "noWholeAuthorityLocated": 808840, "extentUnresolved": 77967})
        self.assertEqual(ordinary, {LATER: 811576, NO_END: 136195, "startNeedsReview": 888320,
                                    "outsidePublishedExtent": 906199, "wholeStartScheduled": 3843,
                                    "endedUnderReviewedRule": 2307})
        self.assertEqual(sources, {"annual": 2474390, "conflict": 34, "first": 45310, "second": 228341,
                                   "localism": 1, "bags": 1, "waste": 198, "water": 165})

    def test_published_conflict_dates(self):
        decisions_by_area = decisions()
        for path in {p for p, _ in decisions_by_area}:
            for area, cell in zip(AREAS, self.cells(path), strict=True):
                decision = decisions_by_area.get((path, area))
                if decision is not None:
                    self.assertEqual(cell, ("wholeStarted", decision["reviewed_start"],
                                            LATER if decision["reported_later_effects"] else NO_END,
                                            "displayed", "conflict"), (path, area))

    def test_same_date_after_localism_review(self):
        self.assertEqual(self.cells("ukpga/2011/20/section/46"), (
            ("wholeStarted", "2012-04-01", LATER, "displayed", "localism"),
            ("wholeStarted", "2012-04-01", LATER, "displayed", "annual"), OUTSIDE, OUTSIDE))

    def test_separate_days_and_scotland_excluded(self):
        first = ("wholeStarted", "2022-01-09", LATER, "displayed", "annual")
        self.assertEqual(self.cells("ukpga/2021/30/section/56"), (
            first, first, ("outsidePublishedExtent", "", "outsidePublishedExtent", "displayed", "bags"),
            ("wholeStarted", "2022-02-28", LATER, "displayed", "annual")))

    def test_flood_dates_and_limits(self):
        self.assertEqual(self.cells("ukpga/2010/29/schedule/2/paragraph/1"), (
            ("wholeStarted", "2011-07-19", LATER, "displayed", "annual"),
            ("wholeStarted", "2011-10-01", LATER, "displayed", "annual"), OUTSIDE, OUTSIDE))

    def test_overlays_and_deemed_start(self):
        for path, day, source in [("ukpga/2010/4/section/188AA", "2017-11-16", "first"),
                                  ("ukpga/2010/4/section/188BE", "2017-11-16", "second"),
                                  ("ukpga/2013/29/section/86", "1993-03-20", "second"),
                                  ("ukpga/2016/24/section/179/1", "2017-04-01", "second")]:
            with self.subTest(path=path):
                code = "fullyStartedBy" if path.endswith("/179/1") else "wholeStarted"
                self.assertEqual(self.cells(path), ((code, day, LATER, "displayed", source),) * 4)


class ComparisonTests(TestCase):
    def test_classifier_matches_exhaustive_search_over_a_small_calendar(self):
        from itertools import product

        choices = [("upper", 1), ("upper", 2), ("exact", 1), ("exact", 2), ("outside",),
                   ("scheduled",), ("missingAuthority",), ("missingExtent",)]
        for row in product(choices, repeat=4):
            pending, positive, future, kinds, days, distinct = profiles.classify(row)
            exact = {v[1] for v in row if v[0] == "exact"}
            bounds = {v[1] for v in row if v[0] == "upper"}
            feasible = {x for x in (1, 2) if all(x == y for y in exact) and all(x <= y for y in bounds)}
            self.assertEqual(pending, row.count(("missingAuthority",)) + row.count(("missingExtent",)))
            self.assertEqual(positive, bool(exact or bounds))
            self.assertEqual(future, ("scheduled",) in row)
            self.assertEqual(kinds, len(exact) + len(bounds) > 1)
            self.assertEqual(days, len(exact | bounds) > 1)
            self.assertEqual(distinct, not feasible)

    def test_grouped_proof_and_browser_data_reproduce(self):
        folder = PROFILES.parent
        data = json.loads(gzip.decompress(PROFILES.read_bytes()))
        actual, groups = profiles.tally(data)
        expected = json.loads((folder / "coverage.json").read_bytes())
        for key in actual:
            self.assertEqual(actual[key], expected[key], key)
        self.assertEqual(profiles.proof(actual, groups), (folder / "Checked.lean").read_text())
        self.assertEqual(profiles.render(PROFILES.read_bytes()), (folder / "index.html").read_text())
        self.assertEqual(profiles.report(actual), (folder / "REPORT.md").read_text())
        self.assertEqual(actual["addresses_by_finding"]["different_starts_required"], 1101)
        self.assertEqual(actual["addresses_by_finding"]["different_days"], 1292)
        self.assertEqual(actual["addresses_by_unresolved_territories"], [334779, 110487, 86536, 17984, 137324])
