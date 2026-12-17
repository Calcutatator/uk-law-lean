from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import originals_2009 as stage
from audit.sources import Capture


class OriginalEvidenceTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.coverage = stage.read(stage.OUTPUT / "coverage.json")
        cls.acts = cls.coverage["acts"]
        cls.captures = stage.read(stage.OUTPUT / "sources.json")

    def test_receipt_reconstruction(self):
        for name, value in stage.totals(self.acts).items():
            self.assertEqual(value, self.coverage[name])
        self.assertEqual(self.coverage["source_sha256"], stage.digest(stage.OUTPUT / "sources.json"))
        self.assertEqual(self.coverage["proof_sha256"], stage.digest(stage.OUTPUT / "Checked.lean"))
        self.assertEqual(stage.proof(self.acts), (stage.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(stage.report(self.coverage), (stage.OUTPUT / "README.md").read_text())
        self.assertIsNone(self.coverage["in_force_denominator"])

    def test_full_catalogue_and_edition_slots(self):
        self.assertEqual(self.coverage["registrations"], 56)
        self.assertEqual(self.coverage["editions"], 61)
        self.assertEqual(Counter(k.split("/")[0] for k in self.acts), stage.COUNTS)
        self.assertEqual(self.acts.keys(), self.captures["originals"].keys())
        self.assertEqual(len(self.captures["prints"]), 7)
        seen = {}
        for item, capture in self.captures["originals"].items():
            expected = stage.selectors(item)
            self.assertEqual(capture.keys(), expected.keys())
            for key, version in expected.items():
                ref = capture[key]
                self.assertEqual(ref["url"], stage.xml_url(item, version))
                seen[ref["url"]] = ref["sha256"]
        self.assertEqual(len(seen), 61)
        hashes = self.coverage["official_source_hashes"]
        dated = self.captures["dated_excerpt"]
        self.assertEqual({**seen, **self.captures["prints"], stage.FEED: hashes[stage.FEED],
                          dated["url"]: dated["sha256"]}, hashes)

    def test_appropriation_parts_not_merged_at_source(self):
        act = self.acts["ukpga/2009/9"]
        grouped = act["repeated_address_uris"]
        self.assertEqual(stage.part_labels(grouped), [*range(1, 55), 56, 57])
        self.assertEqual(len({uri for uris in grouped.values() for uri in uris}), 168)
        self.assertEqual(self.coverage["original_english_addresses"], 52076)
        self.assertEqual(self.coverage["english_source_identifiers"], 52250)
        with self.assertRaisesRegex(ValueError, "Schedule 2"):
            stage.part_labels({key: value[:-1] for key, value in grouped.items()})

    def test_banking_and_xml_only_repeats_are_distinct(self):
        bank = self.acts["ukpga/2009/1"]
        self.assertEqual(bank["duplicate_label"]["paragraph_labels"], ["a", "a"])
        self.assertEqual(bank["repeated_addresses"], {stage.BANK: 2})
        self.assertNotIn("xml_only_repeats", bank)
        xml = {k: v for act in self.acts.values() for k, v in act.get("xml_only_repeats", {}).items()}
        self.assertEqual(len(xml), 4)
        for pair in xml.values():
            first, second = pair
            self.assertEqual(first["print"], first["xml"])
            self.assertEqual(first["xml"], second["xml"])
            self.assertEqual(second["print"], first["print"] + 1)
        excerpt = self.captures["dated_excerpt"]
        self.assertEqual(excerpt["labels"], [3, 3])
        self.assertTrue(excerpt["same_word_and_punctuation_tokens"])
        self.assertFalse(excerpt["commencement_assessed"])

    def test_assent_dates(self):
        ordinary = [r for r in self.acts.values() if "welsh" not in r]
        self.assertEqual(len(ordinary), 51)
        for act in ordinary:
            self.assertEqual(act["printed_dates"], [act["day"]])
            self.assertEqual(act["day"], act["catalogue_date"])
            self.assertEqual(act["day"], act["metadata_enactment_date"])

    def test_two_nines_keep_distinct_source_ids(self):
        act = self.acts["nia/2009/1"]
        row = act["duplicate_label"]
        self.assertIsNone(row["unique_target"])
        self.assertEqual(row["address"], stage.DOUBLE)
        self.assertEqual(act["repeated_addresses"], {stage.DOUBLE: 2})
        self.assertEqual(row["paragraph_labels"], [*range(1, 10), *range(9, 51)])
        self.assertEqual([x["uri"].split("/")[-1] for x in row["entries"]], ["9n1", "9n2"])
        self.assertEqual([x["label"] for x in row["entries"]], [9, 9])
        self.assertEqual(act["print"]["pdf_page"], 48)
        self.assertEqual(act["print"]["sha256"], self.captures["prints"][act["print"]["url"]])
        with self.assertRaisesRegex(ValueError, "printed numbering"):
            stage.repeated_nine(None, stage.PRINTS["nia/2009/1", "en"][2] + " SCH. 6 (9) In Article 18 46")

    def test_bilingual_approval_evidence(self):
        approvals = ["2009-05-13", "2009-06-10", "2009-10-15", "2009-12-09", "2009-12-09"]
        self.assertEqual(self.coverage["catalogue_differences"], [f"mwa/2009/{n}" for n in range(1, 6)])
        self.assertEqual(self.coverage["shared_addresses"], 1354)
        for number, day in enumerate(approvals, 1):
            act = self.acts[f"mwa/2009/{number}"]
            self.assertEqual(act["day"], day)
            self.assertLess(day, act["catalogue_date"])
            versions = act["welsh"]["editions"]
            en, cy = versions["original"], versions["original_cy"]
            self.assertEqual(en["address_sha256"], cy["address_sha256"])
            self.assertEqual(act["welsh"]["shared_addresses"], act["address_count"])
            for edition in (en, cy):
                self.assertEqual(edition["metadata_enactment_date"], act["catalogue_date"])
                reading = stage.measure_dates(f"mwa/2009/{number}", edition["language"], edition["preamble"])
                self.assertEqual(reading, edition["preamble_dates"])
                self.assertEqual(reading["approved_in_council"], day if number < 5 else None)

    def test_missing_approval_year_needs_both_original_prints(self):
        item = "mwa/2009/5"
        act = self.acts[item]
        self.assertEqual(act["approval_source"], "bilingual_print")
        self.assertEqual(act["catalogue_date"], "2010-03-08")
        for edition in act["welsh"]["editions"].values():
            lang = edition["language"]
            dates = edition["preamble_dates"]
            self.assertEqual(dates["month_day"], [12, 9])
            printed = edition["print"]
            self.assertEqual(self.captures["prints"][printed["url"]], printed["sha256"])
            self.assertEqual(printed["dates"], {"passed": "2009-11-03", "approved_in_council": "2009-12-09"})
            fragment = dates["approval_fragment"]
            for substituted in (fragment + " 2009", fragment.replace("9", "8"), fragment + " 2010"):
                with self.assertRaises(ValueError):
                    stage.measure_dates(item, lang, edition["preamble"].replace(fragment, substituted))
            paper = edition["preamble"].replace(fragment, fragment + " 2009")
            header = stage.PRINTS[item, lang][2]
            self.assertEqual(stage.printed_preamble(header + " " + paper, item, lang), printed["dates"])
            for wrong in (paper, header + " " + edition["preamble"], header + " " + paper + " " + paper):
                with self.assertRaises(ValueError):
                    stage.printed_preamble(wrong, item, lang)

    def test_bracketed_date_exception_is_local(self):
        item = "mwa/2009/2"
        act = self.acts[item]
        self.assertEqual(act["print"]["dates"], act["preamble_dates"])
        raw = act["preamble"]
        self.assertIn("[10 June 2009]:,", raw)
        for changed in ("[10 June 2009],", "[11 June 2009]:,", "[10 June 2009]::,"):
            with self.assertRaises(ValueError):
                stage.measure_dates(item, "en", raw.replace("[10 June 2009]:,", changed))
        with self.assertRaises(ValueError):
            stage.measure_dates("mwa/2009/1", "en", raw)

    def test_wrong_edition_or_hash_stops_the_reader(self):
        item = "mwa/2009/5"
        en = self.captures["originals"][item]["original"]
        doc = Capture(en["url"], en["sha256"], ET.Element(stage.LEG + "Legislation"))
        with self.assertRaisesRegex(ValueError, "selector"):
            stage.identity(doc, {"act": item}, "enacted/welsh")
        with self.assertRaisesRegex(ValueError, "originals"):
            stage.original(None, {"act": item}, {"original": en})

        class Source:
            def document(self, *args):
                return doc

        with self.assertRaisesRegex(ValueError, "Changed source"):
            stage.edition(Source(), {"act": item}, "enacted", dict(en, sha256="0" * 64))

    def test_different_replay_bytes_fail(self):
        with TemporaryDirectory() as work:
            folder = Path(work)
            (folder / "coverage.json").write_text("{}\n")
            with self.assertRaisesRegex(ValueError, "coverage.json"):
                stage.verify_files(folder, stage.OUTPUT)
