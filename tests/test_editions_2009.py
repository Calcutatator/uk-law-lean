from collections import Counter
from pathlib import Path
from unittest import TestCase

from audit import editions_2009 as ed
from audit.bulk_inputs import digest


class Editions2009Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = ed.read(ed.OUTPUT / "dated-sources.json")

    def test_exact_address_and_identifier_partitions(self):
        data = self.data
        self.assertEqual(len(data["address_counts"]), 56)
        self.assertEqual(data["without_dated"], [])
        self.assertEqual(len(data["sources"]), 122)
        self.assertIsNone(data["in_force_denominator"])
        paths, ids = Counter(), Counter()
        for owner, row in data["details"].items():
            counts = data["address_counts"][owner]
            paths.update(counts)
            ids.update(row["identifier_counts"])
            for view in (counts, row["identifier_counts"]):
                self.assertEqual(view["no_comparison"], 0)
                self.assertEqual(view["shared"] + view["only_original"], view["original"])
                self.assertEqual(view["shared"] + view["only_dated"], view["dated"])
                self.assertEqual(view["original"] + view["only_dated"], view["distinct"])
            for lang in ("original", "dated"):
                indexed = row[lang]
                self.assertEqual(indexed["paths"], counts[lang])
                self.assertEqual(indexed["source_ids"], row["identifier_counts"][lang])
                self.assertEqual(indexed["paths"] + indexed["extra_variants"], indexed["variants"])
                self.assertEqual(indexed["source_ids"] + indexed["repeated_ids"] + indexed["without_id"],
                                 indexed["variants"])
        self.assertEqual(paths, data["totals"])
        self.assertEqual(ids, data["identifier_totals"])
        self.assertEqual((paths["distinct"], ids["distinct"]), (66295, 66572))
        self.assertEqual(data["shared_with_different_identifiers"], 31)
        self.assertEqual(data["proof_sha256"], digest(ed.OUTPUT / "EditionCoverage.lean"))
        for file, sha in data["dependencies"].items():
            self.assertEqual(digest(Path(file)), sha, file)

    def test_language_selector_and_metadata_must_agree(self):
        owner = "mwa/2009/1"
        url = self.data["editions"][owner]["dated_cy"]["url"]
        info = self.data["details"][owner]["edition_cy"]
        ed.check_identity(info, url, owner, "cy", ["cy", None])
        for key in ("document_uri", "self_uri"):
            swapped = dict(info, **{key: info[key].replace("/welsh", "")})
            with self.assertRaises(ValueError):
                ed.check_identity(swapped, url, owner, "cy", ["cy"])
        with self.assertRaises(ValueError):
            ed.check_identity(info, url, owner, "cy", ["cy", "en"])
        local = self.data["by_act"]["ukla/2009/1"]
        self.assertEqual(local["edition"]["language"], "")
        with self.assertRaises(ValueError):
            ed.check_identity(local["edition"] | {"language_witness": ""}, local["url"], "ukla/2009/1", "en", [])

    def test_bilingual_disagreement_preserved(self):
        pair = self.data["details"]["mwa/2009/1"]["dated_pair"]
        self.assertEqual(pair["only_cy"], ["mwa/2009/1/schedule/paragraph/22/" + label for label in "abc"])
        self.assertEqual(self.data["bilingual_dated"],
                         {"shared": 1211, "only_en": 0, "only_cy": 3, "different_publication_flags": 28})
        self.assertEqual(sum(r["original_pair"]["shared"] for r in self.data["details"].values()
                             if "original_pair" in r), 1354)

    def test_index_preserves_collisions(self):
        owner = "nia/2009/1"
        path = owner + "/schedule/6/paragraph/3/9"
        row = self.data["details"][owner]
        for phase in ("original", "dated"):
            urls = row[phase]["multiple_or_unidentified"][path]
            self.assertEqual([u.split("/")[-1] for u in urls], ["9n1", "9n2"])
        with self.assertRaises(ValueError):
            ed.index_summary(owner, {path: [{"uri": "https://www.legislation.gov.uk/id/nia/2009/2/section/1"}]})
