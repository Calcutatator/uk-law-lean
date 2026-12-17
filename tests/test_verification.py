import csv
import io
import subprocess
import tarfile
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from xml.etree import ElementTree as ET

from audit.bulk_inputs import ACT_ID
from audit.bulk_proofs import LEAN_ROOT, VERSION, render_indexed
from audit.clml import read_document
from audit.dated import endpoints, expected, pointer
from audit.lawcodex import read_editions
from audit.reviewed import direct_labels
from audit.sources import LEG, Capture
from audit.text_proofs import encoded_check

ACT = "ukpga/2025/8"
AS_OF = "2026-12-11"
URI = f"https://www.legislation.gov.uk/{ACT}"


def fixture(body: str) -> Capture:
    xml = ET.fromstring(f'<Legislation xmlns="{LEG[1:-1]}" IdURI="{URI}"><Primary><Body>{body}'
                        '</Body></Primary></Legislation>')
    return Capture(f"{URI}/{AS_OF}/data.xml", "fixture", xml)


class VerificationTests(unittest.TestCase):
    def test_fragment_can_confirm_presence_but_cannot_establish_absence_elsewhere(self):
        found = {f"{ACT}/section/12": "present"}
        target = f"{ACT}/section/13/2"
        mode, owner, keys = pointer(f"https://www.legislation.gov.uk/{target}", target, AS_OF, found)
        self.assertEqual(keys, [target, f"{ACT}/section/13", ACT])
        self.assertEqual(expected(mode, keys, found, complete=False), "snapshotMissing")
        self.assertEqual(expected(mode, keys, found, complete=True), "absentInEdition")
        self.assertEqual(expected(mode, keys, {f"{owner}/section/13": "omitted"}, complete=False), "omitted")

    def test_alternate_edition_does_not_count_as_a_missing_target(self):
        target = f"{ACT}/section/12"
        mode, _, _ = pointer(f"https://www.legislation.gov.uk/{target}/enacted", target + "/enacted", AS_OF, {})
        self.assertEqual(mode, "otherEdition")
        mode, _, _ = pointer(f"https://www.legislation.gov.uk/{ACT}/contents", ACT + "/contents", AS_OF, {})
        self.assertEqual(mode, "unsupported")

    def test_xml_keeps_unresolved_and_prospective_citations_separate(self):
        capture = fixture(
            f'<P1 IdURI="{URI}/section/1" id="section-1" Status="Prospective"><Pnumber>1</Pnumber>'
            '<P1para><Text><InternalLink Ref="">that section</InternalLink> and '
            '<InternalLink Ref="section-1">section 1</InternalLink>.</Text></P1para></P1>',
        )
        doc = read_document(capture, AS_OF, include_prospective=True, retain_unresolved_citations=True)
        rows = [row for row, *_ in endpoints([doc], {ACT + "/section/1": "prospective"}, {ACT}, AS_OF)]
        self.assertEqual([(row.source_status, row.disposition) for row in rows],
                         [("prospective", "noTarget"), ("prospective", "prospective")])

    def test_sibling_labels_exclude_quoted_and_lower_level_designations(self):
        capture = fixture(
            f'<P1 IdURI="{URI}/section/33"><P1para><P2 IdURI="{URI}/section/33/1"><P2para>'
            '<P3><Pnumber>k</Pnumber><P3para><P4><Pnumber>k</Pnumber></P4></P3para></P3>'
            '<Addition><P3><Pnumber>k</Pnumber></P3></Addition>'
            '<BlockAmendment><P3><Pnumber>k</Pnumber></P3></BlockAmendment>'
            '</P2para></P2></P1para></P1>',
        )
        self.assertEqual(direct_labels(capture, ACT + "/section/33/1", 2), ["k", "k"])

    def test_mirror_keeps_historical_and_welsh_editions_separate(self):
        self.assertIsNotNone(ACT_ID.fullmatch("aosp/1540/SessDec3/10"))
        self.assertIsNotNone(ACT_ID.fullmatch("apni/Edw8&1Geo6/1/4"))
        with TemporaryDirectory() as tmp:
            archive = Path(tmp) / "fixture.tar.gz"
            with tarfile.open(archive, "w:gz") as handle:
                for lang, suffix in [("en", ""), ("cy", "/welsh")]:
                    payload = (f'---\nidentifier: "{ACT}"\ntitle: "Example"\nsource: "{URI}{suffix}"\n'
                               f'language: {lang}\nversion: revised\nstatus: in_force\nretrieved: 2026-10-11\n'
                               '---\n\n## Text\nA provision.\n\n---\n\n[^F1]: editorial note.\n').encode()
                    member = tarfile.TarInfo(f"{lang}/example.md")
                    member.size = len(payload)
                    handle.addfile(member, io.BytesIO(payload))
            items = list(read_editions(archive))
        self.assertEqual([(row["act"], row["language"], row["text"]) for row in items],
                         [(ACT, "en", "## Text\nA provision."), (ACT, "cy", "## Text\nA provision.")])

    def test_february_and_repeated_phrase_are_encoded_from_the_words(self):
        self.assertEqual(encoded_check("impossible_date", "29 February 1900", "1900-02-29", ""),
                         ".calendar 29 2 (some 1900)")
        self.assertEqual(encoded_check("repeated_pair", "Relation to relation to", "relation", "to"),
                         '.repeatedPair ["relation", "to", "relation", "to"]')
        with self.assertRaises(ValueError):
            encoded_check("impossible_date", "29 February 1900", "1900-02-28", "")

    def test_lean_rejects_an_index_claim_disagreeing_with_the_underlying_inventory(self):
        prefix = (LEAN_ROOT / "PackedRules.lean").read_text(encoding="utf-8") + "\nopen UKAudit\n"
        target = ACT + "/section/1"
        source = (target, ACT, target, "section", 5)
        ledger = csv.writer(io.StringIO())
        with TemporaryDirectory() as tmp:
            path = Path(tmp) / "Control.lean"
            for value, should_pass in (("indexed", True), ("absent_in_index", False)):
                body = render_indexed([(*source, value)], {target: 1}, {(ACT, "section")}, ledger, 0)
                path.write_text(prefix + body, encoding="utf-8")
                result = subprocess.run(["lean", VERSION, str(path)], capture_output=True, text=True, check=False)
                self.assertEqual(result.returncode == 0, should_pass, result.stdout + result.stderr)


if __name__ == "__main__":
    unittest.main()
