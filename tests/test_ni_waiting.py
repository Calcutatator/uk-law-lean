import json
from unittest import TestCase

from audit.ni_waiting import (
    AMENDERS,
    BAYS,
    BELFAST,
    CITY,
    DUNGANNON,
    GLENGALL,
    MIDDLEPATH,
    MODEL,
    OUTPUT,
    digest,
    links,
    proof,
    revocation_headings,
    timetable,
)


def sample(paragraphs=(1, 2, 3)):
    return [
        "11. Save as provided in Article 13, a person shall not cause or permit a vehicle to wait— "
        "Exceptions to prohibition of waiting 12.—"
        + " ".join(f"({p}) Nothing in Article 12 shall render it unlawful to cause or permit a vehicle to wait"
                   for p in paragraphs)
        + " Revocations 13. The provisions specified in column (1) of Schedule 3 "
        "SCHEDULE 3 Article 14 REVOCATIONS",
    ]


class NorthernIrelandWaitingTests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())

    def test_links_attach_backward_references_to_the_exception_paragraphs(self):
        self.assertEqual(links(sample()), [11, 12, 13, 13, [12, 12, 12], 14])
        self.assertEqual(links(sample()), self.result["replacement_links"])
        self.assertEqual(self.result["first_edition_links"], [12, 13, 14, 13, [12, 12, 12], 14])

    def test_missing_duplicate_or_reordered_paragraph_fails(self):
        for paragraphs in ((1, 2), (1, 2, 2), (1, 3, 2), (1, 2, 3, 4)):
            with self.subTest(paragraphs=paragraphs), self.assertRaises(ValueError):
                links(sample(paragraphs))

    def test_distinct_printed_schedules_not_individual_table_rows(self):
        rows = self.result["schedule_rows"]
        self.assertEqual(len(rows), 9)
        self.assertEqual(revocation_headings(rows + rows), self.result["revocation_headings"])
        self.assertEqual([(h["item"], h["printed"], h["governing"]) for h in revocation_headings(rows)],
                         [(BAYS, 5, 7), (BELFAST, 14, 13), (DUNGANNON, 15, 16)])
        self.assertEqual([r["subject"] for r in rows if not r["authority"]["title_agrees"]], ["nisr/2024/9"])
        self.assertEqual(self.result["dungannon_heading"],
                         {"item": DUNGANNON, "schedule": "schedule/3", "page": 10, "printed": 13, "governing": 14})

    def test_conflicting_readings_of_the_same_heading_fail(self):
        rows = self.result["schedule_rows"]
        conflict = rows[0] | {"authority": rows[0]["authority"] | {"governing_clause": "article/999"}}
        with self.assertRaisesRegex(ValueError, "Conflicting readings"):
            revocation_headings([*rows, conflict])

    def test_complete_timetable_with_invalid_variants(self):
        hours = self.result["belfast_hours"]
        clauses = {r["clause"]: r["wording"] for r in hours.values()}
        words = " ".join(f"({letter}) {clauses[letter]};" for letter in sorted(clauses))
        self.assertEqual(timetable(words), hours)
        for altered in (words.replace("Part 8 of", "Part 9 of"), words.replace("3.30 p.m.", "1.30 p.m."),
                        words.replace("8.30 a.m.", "8.60 a.m."), words.replace("31st August", "1st August"),
                        words + " (q) at any time on the roads specified in Part 24 of Schedule 2.",
                        words.replace("Friday inclusive", "Friday inclusive except holidays")):
            with self.subTest(altered=altered), self.assertRaises(ValueError):
                timetable(altered)

    def test_amendments_checked_independently_of_original_orders(self):
        changes = self.result["later_changes"]
        self.assertEqual({key: len(rows) for key, rows in changes.items()}, {BELFAST: 11, BAYS: 7, DUNGANNON: 0})
        self.assertEqual({r["authority"] for rows in changes.values() for r in rows}, set(AMENDERS))
        self.assertEqual(set(self.result["resources"]), {BELFAST, BAYS, DUNGANNON, CITY, GLENGALL, MIDDLEPATH})
        review = self.result["amendment_review"]
        self.assertEqual(review["target_sides"], {BELFAST: "north", CITY: "south", GLENGALL: "north"})
        self.assertEqual(review["loading_bays_schedule_2"], {"parts": [], "items": list(range(1, 25)),
                                                             "amending_part": 1})

    def test_title_errors_omitted_schedules_and_notes_counted_separately(self):
        refs = self.result["code_references"]
        self.assertEqual([(r["item"], r["article"]) for r in refs if r["expected"] == "actMistitled"],
                         [(BELFAST, "5(1)(d)(vi)"), (DUNGANNON, "15(1)(d)(vi)")])
        self.assertEqual(sum(r["expected"] == "omittedSchedule" for r in refs), 3)
        self.assertEqual(sum(r["expected"] == "currentDefinition" for r in refs), 4)
        self.assertEqual([r["digital_economy_chapter"] for r in self.result["chapter_notes"]], [20] * 3)
        self.assertEqual(self.result["authorities"]["ukpga/2017/30"]["number"], 30)

    def test_source_pins_and_kernel_input_are_reproducible(self):
        path = OUTPUT / "Checked.lean"
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        self.assertEqual(self.result["proof_sha256"], digest(path))
        self.assertEqual(self.result["prints"], json.loads((OUTPUT / "capture.json").read_bytes()))
        expected = path.read_text(encoding="utf-8")
        self.assertEqual(proof(self.result), expected)
        self.result["replacement_links"][4][0] = 11
        self.assertNotEqual(proof(self.result), expected)
