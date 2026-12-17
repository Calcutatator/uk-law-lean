import json
from copy import deepcopy
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import welsh_addresses_2010 as m


class WelshAddresses2010Tests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        cls.dated = cls.data["views"]["dated"]
        cls.details = cls.data["diagnostics"]

    def test_exact_address_partitions(self):
        self.assertIsNone(self.data["in_force_denominator"])
        self.assertEqual(self.data["totals"]["original"], {
            "en": 2070, "cy": 2070, "same_path": 2070, "only_en": 0, "only_cy": 0,
            "matched_heading": 0, "different_flags": 0})
        self.assertEqual(self.data["totals"]["dated"], {
            "en": 1820, "cy": 1818, "same_path": 1818, "only_en": 2, "only_cy": 0,
            "matched_heading": 0, "different_flags": 138})
        for phase, entries in self.data["views"].items():
            self.assertEqual(len(entries), 8)
            for row in entries.values():
                en, cy = [set(row["paths"][k]) for k in ("en", "cy")]
                self.assertEqual(len(en & cy), row["counts"]["same_path"])
                self.assertEqual(sorted(en - cy), row["only_en"])
                self.assertEqual(sorted(cy - en), row["only_cy"])
                self.assertEqual(row["counts"]["different_flags"], len(row["different_flags"]))
            for key, value in self.data["totals"][phase].items():
                self.assertEqual(sum(r["counts"][key] for r in entries.values()), value)

    def test_no_aliasing_or_foreign_paths(self):
        def index(path):
            return {path: [{"uri": f"{m.TNA}/id/{path}", "readings": []}]}

        a, b = [m.WASTE + "/section/9/3/b/" + i for i in ("i", "ii")]
        self.assertEqual(m.exact(m.WASTE, index(a), index(b))["counts"]["same_path"], 0)
        duplicate = index(a)
        duplicate[a] *= 2
        with self.assertRaises(ValueError):
            m.exact(m.WASTE, duplicate, index(a))
        with self.assertRaises(ValueError):
            m.exact(m.CHILD, index(a), index(b))

    def test_flags_are_retained_and_direction_matters(self):
        for owner, inactive, count in ((m.CHILD, "cy", 7), (m.MENTAL, "en", 131)):
            info = self.details[owner]
            self.assertEqual(info["match_false_language"], inactive)
            self.assertEqual(info["different_before"], count)
            self.assertEqual(info["different_after_group_and_block_flags_removed"], 0)
            for record in self.dated[owner]["different_flags"]:
                self.assertEqual(record["en"], record["cy"])
                for key in ("en", "cy"):
                    first = "inactive" if key == inactive else "displayedWording"
                    self.assertEqual(record[key + "_flags"], [[first, first, "outsideExtent", "outsideExtent"]])
        self.assertEqual(len(self.details[m.MENTAL]["remaining_after_group_flags_removed"]), 34)
        self.assertEqual(len(self.details[m.MENTAL]["groups"]), 17)

    def test_even_paired_paragraph_a_has_different_version_witnesses(self):
        self.assertEqual(self.dated[m.WASTE]["only_en"], m.EXTRA)
        self.assertEqual(self.details[m.WASTE]["published_section_start"], "2011-02-15")
        for lang, versions in self.details[m.WASTE]["versions"].items():
            self.assertIn(m.WASTE + "/section/9/3/a", self.dated[m.WASTE]["paths"][lang])
            dated = versions["dated"]
            old, new = versions["as_made_2019"], versions["as_made_2020"]
            self.assertEqual(versions["changes_feed_applied"], "true" if lang == "en" else "false")
            self.assertEqual(dated["paragraph_hashes"], (new if lang == "en" else old)["paragraph_hashes"])
            for p in ("a", "b"):
                self.assertNotEqual(old["paragraph_hashes"][p], new["paragraph_hashes"][p])
            self.assertEqual(new["b_subparagraphs"], ["i", "ii"])
            self.assertTrue(new["extractive_waste_in_b"])
            self.assertEqual(old["b_subparagraphs"], [])
            self.assertFalse(old["extractive_waste_in_b"])

    def test_signatures_retain_structural_and_wording_distinctions(self):
        node = ET.fromstring(f"""<P2para xmlns="{m.LEG[1:-1]}">
            <P3><Pnumber>a</Pnumber><Text>example</Text></P3>
            <P3><Pnumber>b</Pnumber><P4><Pnumber>i</Pnumber><Text>first</Text></P4></P3></P2para>""")
        revised = deepcopy(node)
        revised.find(f"{m.LEG}P3/{m.LEG}Text").text = "example."
        a, b = m.block_signature(node), m.block_signature(revised)
        self.assertNotEqual(a["paragraph_hashes"]["a"], b["paragraph_hashes"]["a"])
        self.assertEqual(a["paragraph_hashes"]["b"], b["paragraph_hashes"]["b"])
        revised.append(deepcopy(node[0]))
        with self.assertRaises(ValueError):
            m.block_signature(revised)

    def test_lean_path_equality_replay_inputs(self):
        record = self.data
        self.assertEqual(len(record["sources"]), 38)
        for file, sha in record["hashes"].items():
            self.assertEqual(m.digest(Path(file)), sha)
        for file, sha in m.PINS.items():
            self.assertEqual(record["hashes"][str(file)], sha)
        for item, pins in m.AMENDING.items():
            for language, sha in pins.items():
                self.assertEqual(record["sources"][m.xml_url(item, "made/welsh" if language == "cy" else "made")], sha)
        path = m.OUTPUT / "Checked.lean"
        self.assertEqual(record["proof_sha256"], m.digest(path))
        self.assertEqual(path.read_text(), m.proof(record["views"], record["totals"], record["diagnostics"]))
        self.assertEqual((m.OUTPUT / "README.md").read_text(), m.report(record))
