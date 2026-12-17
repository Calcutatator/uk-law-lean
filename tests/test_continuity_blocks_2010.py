import gzip
import json
from pathlib import Path
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit import continuity_blocks_2010 as m

PATH = "ukpga/2010/28/section/1"
URI = f"http://www.legislation.gov.uk/id/{PATH}"


def root(content, *, extra="", wrapper="", node_id='id="section-1"'):
    return ET.fromstring(
        f'<Legislation xmlns="{m.LEG[1:-1]}" xmlns:h="{m.clml.HTML[1:-1]}">'
        f'<Primary><Body {wrapper}><P1 IdURI="{URI}" {node_id}>{content}</P1>{extra}</Body></Primary></Legislation>'
    )


def endpoint(content, **kwargs):
    return m.side(m.document_index(root(content, **kwargs)), PATH, URI)


class ContinuityBlocks2010Tests(TestCase):
    def test_amendment_descendants_and_nested_provisions(self):
        intro = "<Pnumber>1</Pnumber><P1para><Text>Insert—</Text>"
        suffix = "</P1para>"
        block = "<BlockAmendment><P1><Pnumber>425B</Pnumber><Text>Inserted.</Text></P1></BlockAmendment>"
        full = endpoint(intro + block + suffix)
        omitted = endpoint(intro + suffix)
        self.assertEqual(full[0]["amendments"], 1)
        self.assertEqual(m.compare(full, omitted)["status"], "different")
        self.assertEqual(m.compare(full, endpoint(intro + block.replace("425B", "425A") + suffix))["status"],
                         "different")

    def test_keep_inline_boundaries_punctuation_and_child_tails(self):
        marked = endpoint("<Text>abc<Term>d</Term>e.</Text>")
        plain = endpoint("<Text>abcde.</Text>")
        changed = endpoint("<Text>abc<Term>d</Term>e!</Text>")
        self.assertEqual(m.compare(marked, plain)["diagnostic"], "boundaries")
        self.assertEqual(m.compare(marked, changed)["diagnostic"], "otherCharacters")
        self.assertEqual(m.compare(endpoint("<Text>a</Text><Text>bc</Text>"),
                                   endpoint("<Text>ab</Text><Text>c</Text>"))["status"], "different")
        numbered = endpoint('<Pnumber PuncAfter=".">1</Pnumber>')
        self.assertEqual(m.compare(numbered, endpoint('<Pnumber PuncAfter="">1</Pnumber>'))["diagnostic"],
                         "structureOrAttributes")

    def test_table_cells_and_titles_participate(self):
        table = "<Tabular><h:table><h:tr><h:td>1</h:td><h:td>23</h:td></h:tr></h:table></Tabular>"
        a = endpoint(table)
        b = endpoint(table.replace(">1<", ">12<").replace(">23<", ">3<"))
        self.assertEqual(a[0]["cells"], 2)
        self.assertEqual(m.compare(a, b)["diagnostic"], "boundaries")
        self.assertEqual(m.compare(a, endpoint(table.replace("<h:td>", '<h:td colspan="2">')))["status"],
                         "different")
        self.assertEqual(m.compare(a, endpoint("<Title>Note</Title>" + table))["status"], "different")

    def test_structural_newlines_separate_from_literal_and_inline_spaces(self):
        compact = endpoint("<Text>Some words</Text>")
        pretty = endpoint("\n  <Text>Some words</Text>\n")
        result = m.compare(compact, pretty)
        self.assertEqual(result["status"], "matching")
        self.assertFalse(result["literal_equal"])
        preserved = endpoint("\n  <Text>Some words</Text>\n", wrapper='xml:space="preserve"')
        self.assertEqual(m.compare(compact, preserved)["status"], "different")
        for value in ("Some  words", "Some\nwords", "Some words "):
            self.assertEqual(m.compare(compact, endpoint(f"<Text>{value}</Text>"))["status"], "different")
        self.assertEqual(m.compare(endpoint("<Text>‘test’</Text>"), endpoint("<Text>'test'</Text>"))["diagnostic"],
                         "quoteStyleAndPossibleSpacing")

    def test_alt_partial_and_unresolved_identifiers_block_equality(self):
        body = "<Text>Alpha</Text>"
        for endpoint_data, reason in [
            (endpoint(body, wrapper='AltVersionRefs="v1"'), "alternateVersion"),
            (endpoint('<Formula AltVersionRefs="v1">' + body + "</Formula>"), "alternateVersion"),
            (endpoint('<BlockAmendment PartialRefs="p1">' + body + "</BlockAmendment>"), "partialReference"),
            (endpoint(body, node_id=""), "absentIdentifier"),
            (endpoint(body, extra=f'<P1 IdURI="{URI}" id="x">{body}</P1>'), "multipleDefinitions"),
            (endpoint(body, extra='<P1 id="section-1"/>'), "multipleIdentifiers"),
            (endpoint("<Text/>"), "emptyText"),
        ]:
            with self.subTest(reason=reason):
                row = m.compare(endpoint_data, endpoint_data)
                self.assertEqual(row["status"], "review")
                self.assertIn(reason, row["issues"])
        ref = endpoint(body, extra=f'<InternalLink IdURI="{URI}" id="i1">1</InternalLink>')
        self.assertEqual(m.compare(ref, ref)["status"], "matching")
        index = m.document_index(root(body))
        self.assertEqual(m.side(index, PATH + "/a", URI)[0]["issues"], ["absentIdentifier"])

    def test_rebuild_ledger_totals_and_checked_examples(self):
        data = json.loads((m.OUTPUT / "coverage.json").read_bytes())
        _, _, selected, pins = m.inputs()
        self.assertEqual(pins, data["input_hashes"])
        for name, fingerprint in data["dependencies"].items():
            self.assertEqual(m.digest(Path(name)), fingerprint)
        for name, fingerprint in data["output_hashes"].items():
            self.assertEqual(m.digest(m.OUTPUT / name), fingerprint)
        ledger = m.OUTPUT / "addresses.jsonl.gz"
        cases, counts = m.summarize(ledger, selected)
        self.assertTrue(all(data[k] == v for k, v in counts.items()))
        self.assertEqual(counts["counts"], {"matching": 3938, "different": 3046, "review": 72})
        self.assertEqual(counts["addresses"], {"matching": 1440, "different": 997, "review": 20})
        trace = json.loads((m.OUTPUT / "trace.json").read_bytes())
        self.assertEqual(trace["original"]["inserted_sections"], ["425A", "425B"])
        self.assertEqual(trace["dated"]["inserted_sections"], ["425A"])
        self.assertEqual(trace["comparison"]["status"], "different")
        self.assertEqual(m.proof(cases, data, trace, ledger), (m.OUTPUT / "Checked.lean").read_text())
        self.assertEqual(m.report(data), (m.OUTPUT / "REPORT.md").read_text())

    def test_duplicate_address_rejected_and_previous_results_protected(self):
        with m.TemporaryDirectory() as temp:
            path = Path(temp) / "addresses.jsonl.gz"
            with gzip.open(m.OUTPUT / "addresses.jsonl.gz") as stream:
                record = json.loads(next(stream))
            with m.audit.json_lines(path) as write:
                write(record)
                write(record)
            with self.assertRaisesRegex(ValueError, "Wrong address"):
                m.summarize(path, m.inputs()[2])
        for directory in (m.prior.OUTPUT, m.prior.ANNUAL):
            with self.assertRaisesRegex(ValueError, "separate output"):
                m.run(directory)
