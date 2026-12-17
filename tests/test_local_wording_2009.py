from unittest import TestCase

from audit import local_wording_2009 as w


class LocalWording(TestCase):
    def test_exact_print(self):
        heading = "51 67 Consequential and supplementary provision (1) text (4) "
        self.assertEqual(w.print_check(heading + w.SENTENCE, 67, 51)["printed_page"], 51)
        for sample in (
            heading + w.SENTENCE.replace("A order", "An order"),
            heading.replace(" 67 ", " 85 ") + w.SENTENCE,
            heading + w.SENTENCE + " (4) " + w.SENTENCE,
        ):
            with self.assertRaises(ValueError):
                w.print_check(sample, 67, 51)

    def test_distinct_lifetimes(self):
        receipt = w.read(w.OUTPUT / "sources.json")
        a, b = [receipt["cases"][n] for n in ("67", "85")]
        self.assertEqual(a["original_text"], b["original_text"])
        self.assertEqual(a["day_text"], a["original_text"])
        self.assertNotIn("order", b["day_text"])
        self.assertEqual((a["start"], b["start"]), ("2010-04-01",) * 2)
        self.assertEqual((a["repeal"], b["repeal"]), (None, "2011-11-15"))
        self.assertEqual((len(a["effect_ids"]), len(b["effect_ids"])), (1, 3))
        self.assertEqual(a["extent"], "E+W+S+N.I.")
        self.assertEqual(a["dated_extent_metadata"][0]["extent"], "E+W")
        self.assertEqual(receipt["slip"]["section"], "29(7)")
        self.assertEqual(w.report(receipt), (w.OUTPUT / "REPORT.md").read_text())
