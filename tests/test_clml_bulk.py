import json
import unittest
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from xml.etree import ElementTree as ET
from zipfile import ZipFile

from audit.clml import read_document
from audit.clml_bulk import document_record, preflight, view
from audit.sources import ATOM, LEG, META, Capture

AS_OF = date(2026, 12, 10)
ACT = "https://www.legislation.gov.uk/eur/2016/679"
DATE_URI = f"{ACT}/{AS_OF}"
DOC_START = (f'<Legislation xmlns="{LEG[1:-1]}" xmlns:ukm="{META[1:-1]}" '
             f'xmlns:atom="{ATOM[1:-1]}" IdURI="{ACT}" DocumentURI="{DATE_URI}">')
EU_BODY = f'<EUBody><P1 IdURI="{ACT}/article/1"><Pnumber>1</Pnumber><P1para><Text>Scope.</Text></P1para></P1></EUBody>'
EFFECT = (f'<ukm:Effect xmlns:ukm="{META[1:-1]}" EffectId="example" Applied="true">'
          '<ukm:Savings>Article 2</ukm:Savings><ukm:InForceDates>'
          '<ukm:InForce Date="2027-01-01" Qualification="for certain purposes" Applied="false"/>'
          '</ukm:InForceDates></ukm:Effect>')


class ClmlBulkTests(unittest.TestCase):
    def test_view_preserves_the_extent_of_whole_documents_and_fragments(self):
        act = "https://www.legislation.gov.uk/ukpga/1985/67"
        self.assertEqual(view(f"{act}/england/{AS_OF}/data.xml"), ("ukpga/1985/67", str(AS_OF), "england"))
        self.assertEqual(view(f"{act}/section/6/%3Dengland%2Bwales/{AS_OF}/data.xml"),
                         ("ukpga/1985/67/section/6", str(AS_OF), "=england+wales"))
        self.assertEqual(view("https://www.legislation.gov.uk/ukci/2016/2/created/data.xml"),
                         ("ukci/2016/2", "created", ""))

    def test_agreeing_view_uris_can_identify_a_treaty_without_id_uri(self):
        act = "https://www.legislation.gov.uk/eut/teu"
        root = ET.fromstring(
            f'<Legislation xmlns="{LEG[1:-1]}" xmlns:ukm="{META[1:-1]}" xmlns:atom="{ATOM[1:-1]}" '
            f'DocumentURI="{act}"><ukm:Metadata><atom:link rel="self" href="{act}/data.xml"/>'
            f'</ukm:Metadata><EURetained>{EU_BODY}</EURetained></Legislation>',
        )
        self.assertEqual(document_record(root, AS_OF)["act"], "eut/teu")
        root.set("DocumentURI", act + "another")
        self.assertEqual(document_record(root, AS_OF)["scope"], "identity_mismatch")

    def test_fragment_and_pdf_rows_stay_out_of_whole_document_count(self):
        def doc(path: str, language: str, primary: str, media: str = "") -> str:
            return (f'{DOC_START}<ukm:Metadata><atom:link rel="self" href="{path}/data.xml"/>'
                    f'<dc:language xmlns:dc="http://purl.org/dc/elements/1.1/">{language}</dc:language>'
                    f'{media}</ukm:Metadata>{primary}</Legislation>')

        whole = doc(DATE_URI, "en", f"<EURetained><EUPrelims/>{EU_BODY}</EURetained>")
        fragment = doc(f"{ACT}/article/1/{AS_OF}", "en", f"<EURetained>{EU_BODY}</EURetained>")
        pdf = doc(DATE_URI, "en", "", '<atom:link type="application/pdf" href="https://example.com/act.pdf"/>')
        welsh = doc(DATE_URI + "/welsh", "cy", f"<EURetained><EUPrelims/>{EU_BODY}</EURetained>")
        with TemporaryDirectory() as temp:
            path = Path(temp)
            bundle = path / "official.zip"
            with ZipFile(bundle, "w") as archive:
                for name, body in [("act", whole), ("fragment", fragment), ("pdf", pdf), ("cy", welsh)]:
                    archive.writestr(f"{name}.xml", body)
            output = path / "intake"
            summary = preflight([bundle], output, AS_OF)
            self.assertEqual(summary["clml_scopes"], {"whole": 2, "fragment": 1, "pdf_link_only": 1})
            self.assertEqual(summary["items_with_whole_clml"], 1)
            self.assertEqual(summary["items_with_audit_date_uri"], 1)
            self.assertIsNone(summary["in_force_denominator"])
            rows = [json.loads(line) for line in (output / "files.jsonl").read_text().splitlines()]
            self.assertEqual(rows[1]["sha256"], sha256(fragment.encode()).hexdigest())
            self.assertEqual(rows[3]["language"], "cy")

    def test_effect_dates_savings_and_feed_coverage_survive_intake(self):
        with TemporaryDirectory() as temp:
            path = Path(temp)
            valid = path / "effects.feed"
            valid.write_text(
                f'<feed xmlns="{ATOM[1:-1]}"><link rel="next" href="{ACT}?page=2"/>'
                f'<entry><content>{EFFECT}</content></entry></feed>', encoding="utf-8",
            )
            broken = path / "partial.xml"
            broken.write_text(f"<Effects>{EFFECT}<broken>", encoding="utf-8")
            catalogue = path / "catalogue.feed"
            catalogue.write_text(
                f'<feed xmlns="{ATOM[1:-1]}"><entry><id>{DATE_URI}</id><title>Law</title></entry></feed>',
                encoding="utf-8",
            )
            output = path / "intake"
            summary = preflight([valid, broken, catalogue], output, AS_OF)
            self.assertEqual(summary["effects_records"], 1)
            self.assertEqual(summary["catalogue_records"], 1)
            self.assertEqual(summary["observed_catalogue_items_without_whole_clml"], 1)
            self.assertEqual(summary["file_kinds"]["invalid_xml"], 1)
            row = json.loads((output / "effects.jsonl").read_text())
            self.assertEqual(row["in_force_dates"], [{"Date": "2027-01-01", "Qualification": "for certain purposes",
                                                       "Applied": "false"}])
            self.assertEqual(row["attributes"]["Applied"], "true")
            self.assertIn("Article 2", row["xml"])
            ledger, *_ = (output / "files.jsonl").read_text().splitlines()
            self.assertEqual(json.loads(ledger)["next"], f"{ACT}?page=2")

    def test_eu_body_reaches_existing_provision_scanner(self):
        root = ET.fromstring(f"{DOC_START}<EURetained>{EU_BODY}</EURetained></Legislation>")
        document = read_document(Capture(DATE_URI, "fixture", root), str(AS_OF))
        self.assertIn("eur/2016/679/article/1", document.targets)
        self.assertEqual([passage.text for passage in document.passages], ["Scope."])


if __name__ == "__main__":
    unittest.main()
