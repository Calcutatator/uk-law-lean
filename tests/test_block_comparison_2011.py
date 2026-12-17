import gzip
import json
from collections import Counter
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import block_comparison_2011 as blocks
from audit.bulk_inputs import digest


def node(body):
    return ET.fromstring(f'<P1 xmlns="{blocks.LEG[1:-1]}">{body}</P1>')


class BlockComparisonTests(TestCase):
    @classmethod
    def setUpClass(cls):
        cls.receipt = json.loads((blocks.OUTPUT / "coverage.json").read_bytes())
        with gzip.open(blocks.OUTPUT / "addresses.jsonl.gz") as ledger:
            cls.rows = list(map(json.loads, ledger))

    def test_exact_frozen_selection_and_counts(self):
        combined = {(r["path"], t): r for r in self.rows for t in r["territories"]}
        self.assertEqual(len(combined), 4912)
        self.assertEqual(len({r["path"] for r in self.rows}), 3699)
        self.assertEqual(len(self.rows), 3699)
        with gzip.open(blocks.PAIRS) as raw:
            for p in map(json.loads, raw):
                if p["finding"] in blocks.EXPECTED:
                    row = combined.pop((p["path"], p["territory"]))
                    for key in ("finding", "original_blocks_sha256", "dated_blocks_sha256"):
                        self.assertEqual(p[key], row[key])
        self.assertEqual(combined, {})
        for key, counts in blocks.EXPECTED.items():
            items = [r for r in self.rows if r["finding"] == key]
            self.assertEqual(Counter(r["diagnostic"] for r in items), {k: a for k, (a, _) in counts.items()})
            self.assertEqual(Counter(r["diagnostic"] for r in items for _ in r["territories"]),
                             {k: b for k, (_, b) in counts.items()})

    def test_original_and_descendant_comparisons_are_independent(self):
        for r in self.rows:
            matches = r["finding"] == blocks.MATCH
            differs = r["diagnostic"] in ("listNumbers", "tableHeading")
            self.assertEqual(r["original_blocks_sha256"] == r["dated_blocks_sha256"], matches)
            self.assertEqual(r["original_descendant_alnum_sha256"] != r["dated_descendant_alnum_sha256"], differs)
            self.assertFalse(differs and not matches)

    def test_proof_and_inputs_rebuild(self):
        self.assertEqual(self.receipt["reader_sha256"], digest(Path(blocks.__file__)))
        for path, pin in self.receipt["inputs"].items():
            self.assertEqual(digest(Path(path)), pin)
        path = blocks.OUTPUT / "Checked.lean"
        self.assertEqual(digest(path), self.receipt["proof_sha256"])
        self.assertEqual(blocks.proof(self.receipt), (path.read_text(), 11))
        self.assertEqual(digest(blocks.OUTPUT / "addresses.jsonl.gz"), self.receipt["addresses_sha256"])
        self.assertIsNone(self.receipt["in_force_denominator"])

    def test_changed_passage_refuses_actual_word_and_number_substitutions(self):
        for after in ("shall", "May", "may 2"):
            with self.assertRaisesRegex(ValueError, "descendant"):
                blocks.different("other", ("may",), (after,), node("may"), node(after))
        with self.assertRaisesRegex(ValueError, "token join"):
            blocks.different("other", ("un due",), ("undue",), node("un due"), node("undue"))

    def test_en_space_requires_encoded_space_at_known_address(self):
        x = node('<Text>whether by P<Character Name="EnSpace"/>or any</Text>')
        y = node("<Text>whether by P\u2002or any</Text>")
        args = ("ukpga/2011/3/section/10/2", ("whether by Por any",), ("whether by P or any",))
        self.assertEqual(blocks.different(*args, x, y), "enSpace")
        with self.assertRaisesRegex(ValueError, "token join"):
            blocks.different(*args, node("whether by Por any"), y)

    def test_extraction_of_amending_blocks(self):
        x = node("<Text>insert</Text><BlockAmendment>example</BlockAmendment>")
        y = node("<Text>insert <InlineAmendment>example</InlineAmendment></Text>")
        self.assertEqual(blocks.different("other", ("insert",), ("insert example",), x, y), "blockToInline")
        with self.assertRaisesRegex(ValueError, "changed wording"):
            blocks.different("other", ("insert",), ("insert wrong",), x, y)

    def test_list_numbering_checks_both_labels_and_other_words(self):
        old = node('<OrderedList Type="alpha"><ListItem>one</ListItem><ListItem>two</ListItem></OrderedList>')
        new = node("<BlockAmendment><Pnumber>a</Pnumber>one<Pnumber>b</Pnumber>two</BlockAmendment>")
        self.assertEqual(blocks.matching("other", old, new), "listNumbers")
        wrong = node("<BlockAmendment><Pnumber>a</Pnumber>one<Pnumber>b</Pnumber>three</BlockAmendment>")
        with self.assertRaisesRegex(ValueError, "different XML"):
            blocks.matching("other", old, wrong)

    def test_ambiguous_address_never_compares(self):
        path = "ukpga/2011/3/section/1"
        with self.assertRaisesRegex(ValueError, "Ambiguous"):
            blocks.compare("ukpga/2011/3", path, [], [{"section-1": [node("a"), node("a")]}], [])
