import json
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.local_penalties_2013 import (
    ACTS,
    MODEL,
    OUTPUT,
    ROOT,
    passages,
    proof,
    scheme,
    spacing,
)


class LocalPenalties2013Tests(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.acts = self.result["acts"]

    def test_all_four_enacted_sources_bound_to_the_manifest(self):
        manifest = json.loads((ROOT / "primary-sources.json").read_bytes())
        self.assertEqual(self.result["scope"], "enacted_only")
        self.assertEqual(set(self.acts), set(ACTS))
        for item, act in self.acts.items():
            entry = manifest["acts"][item]
            self.assertEqual({key: act[key] for key in ("url", "sha256")}, entry["original"])
            self.assertEqual(act["title"], entry["title"])
            self.assertEqual(act["scheme"], scheme(item, act["words"]))
            checks = passages(item, act["title"])
            self.assertEqual(set(act["words"]), set(checks))
            for path, fragments in checks.items():
                self.assertTrue(all(x in act["words"][path] for x in fragments))

    def test_resolution_commencement_payment_and_expiry_are_all_required(self):
        for item, act in self.acts.items():
            rules = act["scheme"]
            self.assertEqual(rules["following_days"], 14)
            self.assertEqual(rules["further_setting_months"], 12)
            _, notices, _, reserve, _, _ = rules["sections"]
            paths = passages(item, act["title"])
            self.assertIn("section/2", paths)
            self.assertIn("section/3", paths)
            for paragraph in ("2/a", "2/b", "3/a", "3/b", "3/c", "4", "5", "6/a", "6/b"):
                self.assertIn(f"section/{notices}/{paragraph}", paths)
            for paragraph in ("1", "2/a", "2/b", "3", "4", "5", "6"):
                self.assertIn(f"section/{reserve}/{paragraph}", paths)

    def test_officer_list_change_rejected(self):
        for item, act in self.acts.items():
            words = act["words"].copy()
            key = f"section/{ACTS[item][1]}/1"
            words[key] = words[key].replace("constable", "other") if ACTS[item][3] else words[key] + " constable"
            with self.subTest(item=item), self.assertRaisesRegex(ValueError, "Issuer list"):
                scheme(item, words)

    def test_touting_is_an_additional_offer_only_in_reading(self):
        self.assertEqual([i for i, a in self.acts.items() if a["scheme"]["touting_offer"]], ["ukla/2013/4"])
        item = "ukla/2013/4"
        for key in ("section/2", "section/8/1", "section/8/2"):
            words = self.acts[item]["words"].copy()
            words[key] += " or an offence under section 6"
            with self.subTest(key=key), self.assertRaisesRegex(ValueError, "distinction"):
                scheme(item, words)

    def test_spacing_comparison_requires_two_typical_gaps(self):
        labels = ["A", "relevant", "offence", "(within", "the", "meaning"]
        nodes = [f'<word xMin="{10*i}" xMax="{10*i+8}" yMin="5">{word}</word>'
                 for i, word in enumerate(labels)]
        glyphs = "<page>" + "".join(nodes) + "</page>"
        self.assertEqual(spacing(glyphs), [2.0, 2.0])
        for bad in (glyphs.replace('xMax="8"', 'xMax="10"'), glyphs.replace('yMin="5"', 'yMin="8"', 1),
                    glyphs.replace(">A<", ">Arelevant<")):
            with self.assertRaises(ValueError):
                spacing(bad)

    def test_spacing_is_separate_from_the_statutory_rules(self):
        prints = self.result["print_checks"]
        self.assertEqual({item: r["clause"] for item, r in prints.items()},
                         {"ukla/2013/1": "section/13/2", "ukla/2013/4": "section/15/2"})
        for item, record in prints.items():
            self.assertEqual(record["classification"], "xml_spacing_only")
            self.assertTrue(self.acts[item]["words"][record["clause"]].startswith(record["xml"]))
            self.assertEqual(record["print"], "A relevant offence")

    def test_kernel_examples_depend_on_verified_terms(self):
        path = OUTPUT / "Checked.lean"
        self.assertEqual(self.result["proof_sha256"], digest(path))
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        generated = proof(self.result)
        self.assertEqual(generated, path.read_text(encoding="utf-8"))
        self.acts["ukla/2013/1"]["scheme"]["following_days"] = 13
        self.assertNotEqual(proof(self.result), generated)
