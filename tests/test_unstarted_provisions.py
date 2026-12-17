import gzip
import json
import unittest

from audit import unstarted_provisions as up
from audit.bulk_inputs import digest


class UnstartedProvisions(unittest.TestCase):
    def test_published_results(self):
        inv = json.loads((up.OUTPUT / "coverage.json").read_bytes())
        for name, sha in inv["outputs"].items():
            self.assertEqual(digest(up.OUTPUT / name), sha)
        with gzip.open(up.OUTPUT / "resolutions.jsonl.gz") as stream:
            records = list(map(json.loads, stream))
        self.assertEqual((len(records), inv["resolved"]), (9161, 9161))
        self.assertEqual(len({(r["path"], r["territory"]) for r in records}), 9161)
        for r in records:
            self.assertEqual((r["prior"], r["start"]), (["noWholeAuthorityLocated"], ["startNotAppointed"]))
            self.assertTrue(r["basis"].startswith(r["act"] + "/"))
        self.assertEqual(inv["pair_readings"]["recorded"], 9161)
        self.assertEqual(inv["pair_readings"]["namedByInstrument"], 5507)
        self.assertEqual(inv["pair_readings"]["instrumentUnread"], 4392)
        kept = {(r["path"], r["territory"]) for r in records}
        # An instrument appoints a day defined by an event for section 5, and a future day for a limited purpose.
        self.assertNotIn(("ukpga/2016/13/section/5/4/b", "wales"), kept)
        self.assertNotIn(("asp/2025/15/section/2/3", "scotland"), kept)

    def test_instrument_scan_reads_titles(self):
        self.assertTrue(up.SECONDARY.search(b"<dc:identifier>http://www.legislation.gov.uk/ssi/2026/368</dc:identifier>"))
        self.assertFalse(up.SECONDARY.search(b"<dc:identifier>http://www.legislation.gov.uk/ukpga/2016/13</dc:identifier>"))


if __name__ == "__main__":
    unittest.main()
