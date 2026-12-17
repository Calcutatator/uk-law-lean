import json
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase
from unittest.mock import patch
from xml.etree import ElementTree as ET

from audit import welsh_measures as w
from audit.sources import Capture


class WelshMeasuresTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.root = w.published(2011)
        cls.result = json.loads((cls.root / "coverage.json").read_bytes())
        cls.rows = cls.result["measures"]
        cls.capture = json.loads((cls.root / "sources.json").read_bytes())

    def test_roster_and_receipts(self):
        keys = {f"mwa/2011/{n}" for n in range(1, 8)}
        self.assertEqual(keys, self.rows.keys())
        self.assertEqual(keys, self.capture["measures"].keys())
        self.assertEqual(keys, w.catalogue(2011).keys())
        self.assertEqual(w.digest(w.CATALOGUE), self.capture["catalogue_sha256"])
        self.assertEqual(self.result["counts"]["editions"], 28)
        self.assertEqual(self.result["counts"]["missing_editions"], 0)
        self.assertEqual(self.result["counts"]["bilingual_original_dates"], 7)
        self.assertIsNone(self.result["in_force_denominator"])
        for name, sha in self.result["artifact_hashes"].items():
            self.assertEqual(w.digest(self.root / name), sha)
        for file in w.DEPENDENCIES:
            self.assertEqual(w.digest(file), self.result["reader_hashes"][str(file)])
        self.assertEqual((self.root / "Checked.lean").read_text(), w.proof(self.rows))
        self.assertEqual((self.root / "README.md").read_text(), w.report(self.result))

    def test_feed_and_document_identities(self):
        total = pages = 0
        sources = self.result["official_source_hashes"]
        for item, capture in self.capture["measures"].items():
            for key, version in w.VERSIONS.items():
                url = w.xml_url(item, version)
                self.assertEqual(capture[key], {"url": url, "sha256": sources[url]})
            feed = capture["effects"]
            self.assertEqual(feed["path"], f"/changes/affected/{item}/data.feed")
            self.assertTrue(feed["complete"])
            self.assertEqual(feed["unique_entries"], feed["total_reported"])
            for page in feed["pages"]:
                self.assertEqual(page["sha256"], sources[page["url"]])
                pages += 1
            total += feed["unique_entries"]
            self.assertEqual(self.rows[item]["effects"]["entries"], feed["unique_entries"])
        self.assertEqual(total, self.result["counts"]["effect_entries"])
        self.assertEqual(pages, self.result["counts"]["effects_pages"])

    def test_passage_approval_and_publication_are_separate(self):
        row = self.rows["mwa/2011/1"]
        self.assertEqual(row["original_dates"], {"passed": "2010-12-07", "approved_in_council": "2011-02-09"})
        self.assertEqual(row["catalogue_creation_date"], "2011-02-21")
        self.assertTrue(row["catalogue_differs_from_approval"])
        self.assertIn("original_cy", row["metadata_dates_differing_from_approval"])
        for item, record in self.rows.items():
            for edition in record["editions"].values():
                if not edition["preamble_omitted"]:
                    dates = w.preamble_dates(edition["preamble"], edition["language"], item)
                    self.assertEqual(dates, record["original_dates"])
        self.assertEqual(self.rows["mwa/2011/3"]["dated_preambles"], {"dated": "omitted", "dated_cy": "omitted"})

    def test_malformed_and_reversed_dates_do_not_supply_approval(self):
        text = self.rows["mwa/2011/1"]["editions"]["original"]["preamble"]
        for change in ("31 February 2011", "9 February 2010", "9 Chwefror 2011", "[9 February 2011"):
            with self.assertRaises(ValueError):
                w.preamble_dates(text.replace("9 February 2011", change), "en")
        self.assertEqual(w.parse_day("[16 Mawrth 2011]", "cy"), "2011-03-16")
        with self.assertRaises(ValueError):
            w.preamble_dates(text.replace("approved", "recommended"), "en")

    def test_missing_or_conflicting_preamble_cannot_use_metadata_or_dated_copy(self):
        reg = w.catalogue(2011)["mwa/2011/1"]
        editions = deepcopy(self.rows[reg["act"]]["editions"])
        editions["original_cy"]["preamble_dates"]["approved_in_council"] = "2011-02-21"
        conflict = w.reconcile(reg, editions)
        self.assertEqual(conflict["original_preambles"], "conflict")
        self.assertIsNone(conflict["original_dates"])
        editions["original_cy"] = None
        missing = w.reconcile(reg, editions)
        self.assertEqual(missing["missing_editions"], ["original_cy"])
        self.assertIsNone(missing["original_dates"])
        self.assertIsNone(missing["catalogue_differs_from_approval"])

    def test_wrong_edition_or_language_is_rejected(self):
        reg = w.catalogue(2011)["mwa/2011/1"]
        item = reg["act"]
        version = "enacted/welsh"
        url = w.xml_url(item, version)
        root = ET.Element(w.LEG + "Legislation", {"IdURI": f"{w.TNA}/id/{item}", "DocumentURI": f"{w.TNA}/{item}/{version}"})
        metadata = ET.SubElement(root, w.META + "Metadata")
        ET.SubElement(metadata, w.DC + "identifier").text = root.get("DocumentURI")
        primary = ET.SubElement(metadata, w.META + "PrimaryMetadata")
        ET.SubElement(primary, w.META + "DocumentClassification")
        capture = Capture(url, "digest", root)
        with self.assertRaisesRegex(ValueError, "language"):
            w.inspect(capture, reg, "original_cy")
        root.set(w.LANG, "cy")
        root.set("DocumentURI", f"{w.TNA}/{item}/2026-12-11/welsh")
        with self.assertRaisesRegex(ValueError, "edition"):
            w.inspect(capture, reg, "original_cy")
        root.set("IdURI", f"{w.TNA}/id/mwa/2011/2")
        root.set("DocumentURI", f"{w.TNA}/{item}/{version}")
        with self.assertRaisesRegex(ValueError, "Measure"):
            w.inspect(capture, reg, "original_cy")

    def test_edition_absence_is_a_bounded_observation(self):
        reg = w.catalogue(2011)["mwa/2011/1"]
        sources = w.OfficialSources(self.root, offline=True)
        url = w.xml_url(reg["act"], w.VERSIONS["dated"])
        self.assertIsNone(w.edition(sources, reg, "dated", {"url": url, "http_status": 404}))
        with self.assertRaises(ValueError):
            w.edition(sources, reg, "dated", {"url": url, "http_status": 503})
        with patch.object(sources, "read", return_value=object()), self.assertRaisesRegex(ValueError, "contradicted"):
            w.edition(sources, reg, "dated", {"url": url, "http_status": 404})

    def test_unrelated_or_incomplete_feed_is_rejected(self):
        wrong = self.capture["measures"]["mwa/2011/1"]["effects"]
        with patch.object(w, "feed_for", return_value=wrong), self.assertRaisesRegex(ValueError, "changed"):
            w.effects(None, "mwa/2011/2", self.capture["measures"]["mwa/2011/2"]["effects"])
        with self.assertRaisesRegex(ValueError, "incomplete"):
            w.effects(None, "mwa/2011/1", dict(wrong, complete=False))

    def test_local_government_spelling_variation_is_source_specific(self):
        row = self.rows["mwa/2011/4"]["editions"]
        self.assertTrue(row["original"]["number_in_other_language"])
        self.assertFalse(row["dated"]["number_in_other_language"])
        for key in ("original_cy", "dated_cy"):
            self.assertTrue(row[key]["assembly_spelling_differs_from_long_title"])
            with self.assertRaises(ValueError):
                w.preamble_dates(row[key]["preamble"], "cy", "mwa/2011/2")

    def test_strict_replay_does_not_replace_a_changed_sibling(self):
        # Isolate the byte comparison. The CLI also re-reads XML and invokes Lean.
        with TemporaryDirectory() as folder:
            target = Path(folder)
            for name in ("sources.json", "coverage.json", "Checked.lean", "README.md"):
                (target / name).write_bytes((self.root / name).read_bytes())
            expected = target / "Checked.lean"
            expected.write_text("changed")
            with (patch.object(w, "analyse", return_value=deepcopy(self.result)),
                  patch.object(w.subprocess, "run") as check,
                  self.assertRaisesRegex(ValueError, "Checked.lean")):
                w.verify(2011, target / "sources.json", target, target)
            self.assertEqual(expected.read_text(), "changed")
            self.assertTrue(check.call_args.kwargs["check"])
