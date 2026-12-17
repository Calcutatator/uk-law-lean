from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from audit.judgment_sources import printed_date, verify_judgment


class JudgmentSourceTests(TestCase):
    def test_printed_dates(self):
        self.assertEqual(printed_date("8th December 2014", 2014), date(2014, 12, 8))
        self.assertEqual(printed_date("17/5/06", 2006), date(2006, 5, 17))
        with self.assertRaises(ValueError):
            printed_date("31 November 2014", 2014)

    def test_source_receipt_requires_same_bytes_and_visible_writing(self):
        with TemporaryDirectory() as directory:
            folder = Path(directory)
            path = folder / "example.html"
            raw = b"<p>[2025] UKSC 42</p><p>20 November 2025</p><p>17. Discussed</p><script>hidden</script>"
            path.write_bytes(raw)
            row = {"file": path.name, "sha256": sha256(raw).hexdigest(), "date": "2025-11-20",
                   "printed_date": "20 November 2025", "citation": "[2025] UKSC 42",
                   "url": "https://example.org/case", "pins": [{"location": "para 17", "phrase": "Discussed"}]}
            self.assertEqual(verify_judgment(row, folder), date(2025, 11, 20))
            with self.assertRaisesRegex(ValueError, "date differs"):
                verify_judgment({**row, "date": "2025-11-21"}, folder)
            with self.assertRaisesRegex(ValueError, "Missing judgment header"):
                verify_judgment({**row, "citation": "[2025] UKSC 99"}, folder)
            with self.assertRaisesRegex(ValueError, "Missing text"):
                verify_judgment({**row, "pins": [{"location": "para 17", "phrase": "hidden"}]}, folder)
            path.write_bytes(raw + b"\n")
            with self.assertRaisesRegex(ValueError, "fingerprint differs"):
                verify_judgment(row, folder)
