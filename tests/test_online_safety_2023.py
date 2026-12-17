import gzip
import json
import unittest

from audit import online_safety_2023 as osa
from audit.additional_followups import validate

ACT = osa.ACT


def read(path):
    reading, _ = osa.classify(f"{ACT}/{path}")
    return None if reading is None else reading[:2]


class OnlineSafety2023Test(unittest.TestCase):
    def test_assent_chapters_and_split_sections(self):
        self.assertEqual(read("section/6/1"), ("wholeStarted", osa.ASSENT))
        self.assertEqual(read("section/59/2"), ("wholeStarted", osa.ASSENT))
        self.assertEqual(read("section/98/1"), ("wholeStarted", osa.ASSENT))
        self.assertEqual(read("section/41/1"), ("wholeStarted", osa.ASSENT))
        self.assertEqual(read("section/41/4"), ("wholeStarted", osa.JAN))
        self.assertEqual(read("section/193/2/a"), ("wholeStarted", osa.ASSENT))

    def test_staged_provisions_are_upper_bounds(self):
        self.assertEqual(read("section/41"), ("fullyStartedBy", osa.JAN))
        self.assertEqual(read("section/154/1"), ("fullyStartedBy", osa.JAN))
        self.assertEqual(read("section/102/1"), ("fullyStartedBy", osa.APR))
        self.assertEqual(read("section/136"), ("fullyStartedBy", osa.JAN25))
        self.assertEqual(read("section/138/2"), ("fullyStartedBy", osa.JAN25))
        self.assertEqual(read("section/138/2/c"), ("wholeStarted", osa.JAN25))
        self.assertEqual(read("section/114"), ("fullyStartedBy", osa.JAN))
        self.assertEqual(read("section/114/7"), ("wholeStarted", osa.NOV23))

    def test_excepted_limbs_follow_their_own_appointment(self):
        self.assertEqual(read("section/7/5/a"), ("wholeStarted", osa.JAN))
        self.assertIsNone(read("section/7/5/f"))
        self.assertIsNone(read("section/7/5"))
        self.assertIsNone(read("section/7"))
        self.assertEqual(read("section/100/6/a/vii"), ("wholeStarted", osa.JAN25))
        self.assertEqual(read("section/104/13/a/xiv"), ("wholeStarted", osa.NOV26))
        self.assertIsNone(read("section/104/13/a/xi"))
        self.assertIsNone(read("section/162/7"))
        self.assertIsNone(read("section/160/1"))
        self.assertIsNone(read("section/193/2/b"))

    def test_purpose_limited_appointments_stay_open(self):
        self.assertEqual(read("section/66/1"), ("wholeStarted", osa.APR26))
        self.assertIsNone(read("section/66/7"))
        self.assertIsNone(read("section/66"))
        self.assertIsNone(read("section/69/1"))
        self.assertIsNone(read("section/199/1"))
        self.assertIsNone(read("section/205"))
        self.assertIsNone(read("section/100/6/a/iii"))
        self.assertIsNone(read("section/120/2/a"))
        self.assertEqual(read("schedule/8/paragraph/12"), ("wholeStarted", osa.APR26))
        self.assertIsNone(read("schedule/8/paragraph/13"))
        self.assertIsNone(read("schedule/8"))

    def test_later_insertions_are_not_back_dated(self):
        self.assertEqual(read("section/20A/1"), ("wholeStarted", osa.CPA2))
        self.assertEqual(read("section/10/3A"), ("wholeStarted", osa.CPA2))
        self.assertEqual(read("section/59/10A"), ("wholeStarted", osa.CPA2))
        self.assertEqual(read("section/80/6A"), ("wholeStarted", osa.MEDIA))
        self.assertEqual(read("section/214A/1"), ("wholeStarted", osa.CPA))
        self.assertEqual(read("section/216A"), ("wholeStarted", osa.CPA))
        self.assertEqual(read("section/154A/1"), ("fullyStartedBy", osa.DUA1))
        self.assertEqual(read("section/101/A1"), ("fullyStartedBy", osa.DUA2))
        self.assertEqual(read("schedule/7/paragraph/2A"), ("wholeStarted", osa.PRIO))
        self.assertEqual(read("schedule/7/paragraph/29/c"), ("wholeStarted", osa.NOV6))
        self.assertEqual(read("schedule/7/paragraph/1"), ("wholeStarted", osa.ASSENT))
        self.assertIsNone(read("schedule/7/paragraph/28A"))
        self.assertIsNone(read("section/10/5/a"))
        self.assertIsNone(read("section/18A"))

    def test_doubtful_extent_and_unappointed_schedules_stay_open(self):
        self.assertIsNone(read("schedule/14/paragraph/2"))
        self.assertIsNone(read("schedule/1/paragraph/36/a"))
        self.assertIsNone(read("schedule/2/paragraph/1"))
        self.assertIsNone(read("schedule/16/paragraph/2/a"))
        self.assertIsNone(read("section/18/1"))
        self.assertIsNone(read("section/64/1"))

    def test_output_records_pass_validation(self):
        with gzip.open(osa.OUTPUT / "resolutions.jsonl.gz", "rt") as stream:
            rows = [json.loads(line) for line in stream]
        self.assertEqual(len(rows), 7404)
        for row in rows:
            validate(row, (ACT,))
            self.assertEqual(row["prior"], ["noWholeAuthorityLocated"])
            self.assertEqual(list(osa.classify(row["path"])[0][:2]), row["start"])
        coverage = json.loads((osa.OUTPUT / "coverage.json").read_text())
        self.assertEqual(coverage["as_of"], "2026-12-11")
        self.assertIsNone(coverage["in_force_denominator"])
        self.assertEqual(coverage["resolved"] + sum(coverage["reserved"].values()), 9468)


if __name__ == "__main__":
    unittest.main()
