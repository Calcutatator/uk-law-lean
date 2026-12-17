import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.serious_harm_2013 import (
    ACT,
    ANCHORS,
    AUTHORITY,
    CACHE,
    CONSIDERATIONS,
    LACHAUX,
    MODEL,
    MUEEN,
    ORDER,
    OUTPUT,
    PINS,
    PRIMARY,
    case_facts,
    check_paragraph,
    check_quotation,
    check_replay,
    corroborate,
    paragraphs,
    proof_source,
)


class SeriousHarm2013(TestCase):
    def setUp(self):
        self.result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.law = self.result["legislation"]
        self.judgment = self.result["lachaux"]

    def test_scoped_commencement_requires_the_matching_order_date_and_extent(self):
        row = self.law["section1_effect"]
        order = self.law["order"]
        self.assertEqual(order["appointed"], "2014-01-01")
        corroborate(row, order["appointed"], order["article/2"])
        for changed in (
            {"affected_path": ACT + "/section/11"},
            {"affecting_path": ORDER + "/article/1"},
            {"attributes": {**row["attributes"], "AffectedExtent": "E+W+S"}},
            {"stages": [{**row["stages"][0], "qualification": "qualified"}]},
            {"stages": [{**row["stages"][0], "day": "2013-04-25"}]},
        ):
            with self.subTest(changed=changed), self.assertRaises(ValueError):
                corroborate({**row, **changed}, order["appointed"], order["article/2"])
        with self.assertRaises(ValueError):
            corroborate(row, order["appointed"], order["article/2"].replace("not already", "already"))

    def test_quotation_compares_both_subsections_and_normalizes_punctuation(self):
        clauses = self.law["same_ew_terms"]
        quotation = f'(1) {clauses["section/1/1"]} (2) {clauses["section/1/2"]}'.replace("“", "‘").replace("”", "’")
        check_quotation(quotation, clauses)
        for word in ("publication", "reputation", "trades for profit", "financial loss"):
            with self.subTest(word=word), self.assertRaises(ValueError):
                check_quotation(quotation.replace(word, ""), clauses)

    def test_parser_keeps_cross_page_continuations_with_the_correct_paragraph(self):
        pages = ["cover", "parties"]
        for page in range(3, 14):
            first = (page - 3) * 2 + 1
            last = 26 if page == 13 else first + 1
            lines = [f"{i}. Paragraph {i}" for i in range(first, last + 1)]
            if page == 4:
                lines.insert(0, "Continuation of paragraph two")
            pages.append("\n".join([*lines, f"Page {page - 1}"]))
        bodies, locations = paragraphs(pages)
        self.assertEqual(locations[2], [3, 4])
        self.assertIn("Continuation", bodies[2])
        self.assertNotIn("Continuation", bodies[3])
        self.assertNotIn("Page", bodies[2])
        with self.assertRaises(ValueError):
            paragraphs([*pages[:3], pages[3].replace("3. Paragraph", "4. Paragraph"), *pages[4:]])
        with self.assertRaises(ValueError):
            paragraphs([*pages[:-1], pages[-1].replace("Page 12", "Page 11")])

    def test_reasons_and_result_are_bound_to_separate_paragraphs(self):
        check_paragraph(" ".join(ANCHORS[26]), 26, ANCHORS[26])
        with self.assertRaises(ValueError):
            check_paragraph(" ".join(ANCHORS[21]), 26, ANCHORS[26])
        self.assertEqual(set(self.judgment["paragraphs"]), {str(n) for n in ANCHORS})
        self.assertEqual(self.judgment["paragraphs"]["21"]["pdf_pages"], [12])
        self.assertEqual(self.judgment["paragraphs"]["22"]["printed_pages"], [11, 12])
        self.assertEqual(self.judgment["paragraphs"]["26"]["pdf_pages"], [13])

    def test_recorded_basis_requires_all_four_reported_factors(self):
        body = {2: "In January and February 2014, a number of British newspapers",
                21: " ".join(CONSIDERATIONS.values())}
        self.assertEqual(case_facts(body), self.judgment["case"])
        for term in CONSIDERATIONS.values():
            with self.subTest(term=term), self.assertRaises(ValueError):
                case_facts({**body, 21: body[21].replace(term, "")})
        with self.assertRaises(ValueError):
            case_facts({**body, 2: "The actions were begun in December 2014."})

    def test_pinned_publications_and_editions(self):
        receipt = json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"]
        self.assertEqual(self.law["official_hashes"][receipt["url"]], receipt["sha256"])
        self.assertEqual(self.result["as_of"], "2026-12-11")
        self.assertIn(PINS["dated"], self.law["official_hashes"].values())
        self.assertEqual(self.law["incoming_feeds"][ACT]["unique_entries"], 32)
        self.assertEqual(self.law["incoming_feeds"][ORDER]["unique_entries"], 0)
        self.assertEqual(self.judgment["sha256"], PINS[LACHAUX])
        self.assertEqual(self.judgment["day"], "2019-06-12")
        self.assertEqual(self.result["later_discussion"]["sha256"], PINS[MUEEN])
        self.assertEqual(self.result["model_sha256"], digest(MODEL))
        self.assertEqual(self.result["authority_sha256"], digest(AUTHORITY))
        self.assertEqual((OUTPUT / "Checked.lean").read_text(), proof_source(self.result))
        self.assertEqual(self.result["proof_sha256"], digest(OUTPUT / "Checked.lean"))

    def test_replay_rejects_even_inconsequential_byte_differences(self):
        work = CACHE / "serious-harm-2013"
        work.mkdir(parents=True, exist_ok=True)
        with TemporaryDirectory(dir=work) as directory:
            generated = Path(directory)
            for name in ("sources.json", "Checked.lean"):
                (generated / name).write_bytes((OUTPUT / name).read_bytes())
            expected = OUTPUT / "sources.json"
            check_replay(expected, generated)
            for name in ("sources.json", "Checked.lean"):
                raw = (OUTPUT / name).read_bytes()
                (generated / name).write_bytes(raw + b"\n")
                with self.subTest(name=name), self.assertRaises(ValueError):
                    check_replay(expected, generated)
                (generated / name).write_bytes(raw)
