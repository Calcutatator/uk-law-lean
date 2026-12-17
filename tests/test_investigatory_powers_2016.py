import gzip
import json
from collections import Counter
from functools import lru_cache
from pathlib import Path
from unittest import TestCase

from audit import additional_followups as af
from audit import investigatory_powers_2016 as ip
from audit import territory_extensions as te

OUT = ip.OUTPUT
MAY, JUNE = "2018-05-31", "2018-06-27"


@lru_cache(maxsize=1)
def ledger():
    with gzip.open(OUT / "resolutions.jsonl.gz") as stream:
        return [json.loads(line) for line in stream]


@lru_cache(maxsize=1)
def starts():
    """One reading per address; every territory must agree."""
    seen = {}
    for r in ledger():
        key = r["path"][len(ip.ACT) + 1:]
        start = tuple(r["start"])
        if seen.setdefault(key, start) != start:
            raise AssertionError(f"Territories disagree at {key}")
    return seen


@lru_cache(maxsize=1)
def inventory():
    return ip.inventory()


def start(path):
    return starts().get(path)


class InvestigatoryPowersAct(TestCase):
    def test_staged_provisions_take_a_bound(self):
        # Section 15(6) was appointed in part by SI 2017/859 and completed by SI 2018/652.
        self.assertEqual(start("section/15/6"), (ip.BOUND, MAY))
        self.assertEqual(start("section/15"), (ip.BOUND, MAY))
        for path in ("section/15/1", "section/15/5/a/ii", "section/15/7"):
            self.assertEqual(start(path), (ip.EXACT, MAY))
        # Section 19(1)-(3) start first for deciding to issue a warrant, then for all purposes.
        for path in ("section/19", "section/19/1", "section/19/3/d"):
            self.assertEqual(start(path), (ip.BOUND, JUNE))
        # A later remainder clause on the section does not disturb a subsection already whole.
        for path in ("section/19/4", "section/19/4/b", "section/19/5"):
            self.assertEqual(start(path), (ip.EXACT, MAY))
        # Bulk interception: section 138 limited on 31 May, Chapter 1 remainder on 27 June.
        for path in ("section/138", "section/138/1/a/i", "section/138/5"):
            self.assertEqual(start(path), (ip.BOUND, JUNE))
        self.assertEqual(start("section/60/1"), (ip.BOUND, MAY))
        self.assertEqual(start("section/60/2"), (ip.EXACT, MAY))

    def test_whole_appointments(self):
        self.assertEqual(start("section/3"), (ip.EXACT, JUNE))
        self.assertEqual(start("section/133/3/b"), (ip.EXACT, JUNE))
        self.assertEqual(start("schedule/9/paragraph/4/1"), (ip.EXACT, "2016-12-30"))

    def test_purpose_limited_without_remainder_stays_open(self):
        readings = inventory()["readings"]
        for spec in ip.ABSENT_REMAINDER:
            path = ip.path_of(spec)
            self.assertIsNone(readings[path][0], path)
            self.assertIsNone(start(path[len(ip.ACT) + 1:]), path)
        for path in ("section/231", "section/231/9", "section/243/2/b", "section/271/1", "schedule/10",
                     "schedule/10/paragraph/55", "schedule/10/paragraph/6/4"):
            self.assertIsNone(start(path), path)

    def test_later_insertions_and_substitutions_not_backdated(self):
        inv = inventory()
        for path in ("section/60A", "section/61A", "section/94A", "section/226A", "section/154A",
                     "section/195A", "schedule/2A", "section/227/8A", "section/90/4A"):
            self.assertNotIn(f"{ip.ACT}/{path}", inv["before"], path)
            self.assertIsNone(start(path), path)
        # Containers of later insertions and substituted addresses stay open.
        for path in ("section/102", "section/133", "section/154", "section/195", "section/90/4",
                     "section/73/3", "section/70/6/b", "section/227/8", "schedule/3", "schedule/9"):
            self.assertIsNone(start(path), path)

    def test_extent_and_baseline(self):
        rows, _, _ = ip.prior_rows()
        unresolved = {(r["path"], r["territory"]) for r in rows if r["start"][0] == "extentUnresolved"}
        self.assertEqual(len(unresolved), 200)
        done = {(r["path"], r["territory"]) for r in ledger()}
        self.assertFalse(done & unresolved)
        self.assertTrue(all(r["start"][0] in (ip.EXACT, ip.BOUND) for r in ledger()))
        self.assertEqual(Counter(r["territory"] for r in ledger()),
                         Counter({t: len(ledger()) // 4 for t in ip.TERRITORIES}))

    def test_records_validate_and_match_open_rows(self):
        rows, _, _ = ip.prior_rows()
        open_rows = {(r["path"], r["territory"]): r for r in rows}
        seen = set()
        for record in ledger():
            key = af.validate(record, (ip.ACT,))
            self.assertNotIn(key, seen)
            seen.add(key)
            self.assertEqual(te.match(record, open_rows[key]), te.tp.latest.ORDINARY[True])
            self.assertLessEqual(record["start"][1], ip.DAY)

    def test_amending_provisions_stay_open_everywhere(self):
        """Section 272(5): amendments take the extent of the enactment amended."""
        inv = inventory()
        held = ip.amending(inv["before"])
        dated = {r["path"] for r in ledger()}
        self.assertFalse(dated & held)
        for path in ("section/233", "section/233/5", "section/233/5/a", "section/233/5/g", "section/233/2/h",
                     "section/233/4", "section/233/4/d", "section/242/1", "section/251/1", "section/259/7/b",
                     "schedule/10", "schedule/10/paragraph/8", "schedule/10/paragraph/27",
                     "schedule/10/paragraph/39", "schedule/10/paragraph/63"):
            self.assertIn(f"{ip.ACT}/{path}", held, path)
            self.assertIsNone(start(path), path)
        self.assertFalse({p for p in dated if p.startswith(ip.WHOLE_AMENDING_SCHEDULE)})
        # A non-amending sibling keeps its date.
        self.assertNotIn(f"{ip.ACT}/section/233/1", held)
        self.assertIsNotNone(start("section/233/1"))
        data = json.loads((OUT / "coverage.json").read_text())
        block = data["amending_provisions_open"]
        self.assertIn("272(5)", block["reason"])
        self.assertIn("not verified", block["reason"])
        self.assertEqual(data["still_open"]["amendsOtherEnactment"], 4 * len(block["addresses"]))
        self.assertIn("section/233", block["top_level"])
        self.assertIn("schedule/10", block["top_level"])

    def test_omitted_appointment_is_not_used(self):
        inv = inventory()
        refs = {ref for _, _, _, ref in inv["schedule"]}
        self.assertFalse(refs & ip.OMITTED)
        self.assertEqual({tuple(x[:3]) for x in inv["feed_stale"]}, {("s. 228", "uksi/2017/137", "reg. 2(c)")})
        self.assertFalse(inv["feed_unexplained"])
        self.assertFalse(inv["differ"])

    def test_receipt(self):
        data = json.loads((OUT / "coverage.json").read_text())
        self.assertEqual(data["as_of"], "2026-12-11")
        self.assertIsNone(data["in_force_denominator"])
        self.assertEqual(data["act"], ip.ACT)
        self.assertEqual(data["resolved"], len(ledger()))
        self.assertEqual(data["resolved"] + sum(data["still_open"].values()), 14980)
        for path, sha in data["dependencies"].items():
            self.assertEqual(ip.digest(Path(path)), sha, path)
        for name, sha in data["outputs"].items():
            self.assertEqual(ip.digest(OUT / name), sha, name)
