import unittest

from audit.secondary_effects import deduplicate_effects, path_for


class EffectsOverlapTests(unittest.TestCase):
    def test_single_year_uses_annual_changes_identifier(self):
        self.assertEqual(path_for("uksi", [2026]), "/changes/affected/uksi/2026/data.feed")
        self.assertEqual(path_for("uksi", [2024, 2025]), "/changes/affected/uksi/2024-2025/data.feed")

    def test_keep_both_source_locations_when_the_same_welsh_effect_is_listed_twice(self):
        atom = "http://www.legislation.gov.uk/changes/example"
        official = "http://www.legislation.gov.uk/id/effect/example"
        row = {
            "entry": atom, "attributes": {"URI": official, "Type": "revoked"},
            "affected_act": "wsi/2025/440", "feed": "/changes/affected/uksi/2024-2025/data.feed",
            "page": "page-one", "page_sha256": "first-hash", "page_row": 42,
        }
        same = dict(row, feed="/changes/affected/wsi/2024-2025/data.feed", page="page-two",
                    page_sha256="second-hash", page_row=17)
        result, conflicts = deduplicate_effects([row, same])
        self.assertEqual(len(result), 1)
        self.assertEqual(conflicts, 0)
        self.assertEqual(result[0]["also_captured"][0]["page"], "page-two")
        self.assertNotIn("also_captured", row)

    def test_preserve_conflicting_captures_with_the_same_effect_identity(self):
        row = {
            "entry": "http://www.legislation.gov.uk/changes/example",
            "attributes": {"URI": "http://www.legislation.gov.uk/id/effect/example", "Type": "revoked"},
            "affected_act": "wsi/2025/440", "feed": "a", "page": "a", "page_sha256": "a", "page_row": 1,
        }
        other = dict(row, attributes={"URI": row["attributes"]["URI"], "Type": "amended"})
        result, conflicts = deduplicate_effects([row, other])
        self.assertEqual(len(result), 2)
        self.assertEqual(conflicts, 1)
