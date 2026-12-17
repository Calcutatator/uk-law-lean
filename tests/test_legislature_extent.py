import gzip
import json
import unittest
from collections import Counter

from audit import legislature_extent as le


class LegislatureExtent(unittest.TestCase):
    def test_limits_follow_the_enacting_legislature(self):
        self.assertEqual(le.LIMITS["asp"][0], {"scotland"})
        self.assertEqual(le.LIMITS["nia"][0], {"northernIreland"})
        self.assertEqual(le.basis("anaw", "2016-03-21"), "ukpga/2006/32/section/108/6/b")
        self.assertEqual(le.basis("asc", "2021-01-20"), "ukpga/2006/32/section/108A/2/a")
        self.assertEqual(le.basis("anaw", "2018-04-01"), "ukpga/2006/32/section/108A/2/a")
        self.assertEqual(le.basis("mwa", "2011-02-10"), "ukpga/2006/32/section/94/6/b")
        self.assertNotIn("ukpga", le.LIMITS)
        self.assertNotIn("ukcm", le.LIMITS)

    def test_published_results(self):
        inv = json.loads((le.OUTPUT / "coverage.json").read_bytes())
        for name, sha in inv["outputs"].items():
            self.assertEqual(le.digest(le.OUTPUT / name), sha)
        with gzip.open(le.OUTPUT / le.LEDGER) as stream:
            records = list(map(json.loads, stream))
        self.assertEqual((len(records), inv["resolved"]), (17803, 17803))
        self.assertEqual(len({(r["path"], r["territory"]) for r in records}), 17803)
        self.assertEqual(Counter(r["basis"] for r in records), Counter(inv["by_basis"]))
        for r in records:
            kind = r["path"].split("/")[0]
            self.assertNotIn(r["territory"], le.LIMITS[kind][0])
            self.assertEqual((r["prior"], r["start"]), (["extentUnresolved"], ["outsidePublishedExtent"]))
        # A Welsh enactment is never excluded from England or Wales here, nor a Scottish one from Scotland.
        self.assertFalse(any(r["territory"] in ("england", "wales") for r in records if r["path"].split("/")[0] in ("anaw", "asc", "mwa")))
        self.assertEqual(inv["left_open"]["asp"], 3518)


if __name__ == "__main__":
    unittest.main()
