import json
from types import SimpleNamespace
from unittest import TestCase
from xml.etree import ElementTree as ET

from audit.bulk_inputs import digest
from audit.numbering_2010 import LEG, OUTPUT, repeated
from audit.wording_register import OUTPUT as REGISTER


class Numbering2010Tests(TestCase):
    def test_occurrences_survive_a_shared_uri_and_markup(self):
        root = ET.fromstring(f"""<Body xmlns="{LEG[1:-1]}">
            <P3 IdURI="same"><Pnumber>a</Pnumber><P3para>first</P3para></P3>
            <P3 IdURI="same"><Pnumber><Addition>a</Addition></Pnumber><P3para>second</P3para></P3>
            <P2 IdURI="outer"><Pnumber>a</Pnumber></P2>
            <P3><Pnumber>a</Pnumber></P3>
            <P2para><P3 IdURI="elsewhere"><Pnumber>a</Pnumber></P3></P2para>
        </Body>""")
        row, = repeated(SimpleNamespace(root=root))
        self.assertEqual((row["label"], row["level"], row["adjacent"]), ("a", "P3", True))
        self.assertEqual([x["text"] for x in row["occurrences"]], ["a first", "a second"])

    def test_publication_screen_keeps_candidates_out_of_the_register(self):
        result = json.loads((OUTPUT / "sources.json").read_bytes())
        self.assertEqual(result["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual((result["documents"], result["groups"]), (193, 24))
        self.assertEqual(result["groups"], len(result["candidates"]))
        row = result["scottish_register"]
        self.assertEqual(row["dated"]["labels"], ["a", "a"])
        self.assertEqual(row["dated"]["wording"], row["original"]["wording"])
        self.assertEqual(row["references"], ["14(5)(b)", "14(6)"])
        self.assertEqual(row["appointment"]["day"], "2011-04-01")
        self.assertEqual(row["appointment"]["scope"], "whole")
        sites = {r["address"] for r in json.loads((REGISTER / "occurrences.json").read_bytes())}
        self.assertIn(row["address"], sites)
        self.assertIn("ukpga/2010/29/section/1/2", sites)
        self.assertNotIn("ukpga/2010/17/section/21", sites)
        self.assertNotIn("asp/2010/13/section/145/2/c", sites)
