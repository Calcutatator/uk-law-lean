import json
from hashlib import sha256
from unittest import TestCase

from audit.bulk_inputs import digest
from audit.wording_register import OUTPUT, ROOT, financial_reference, transplant_quotes, validate


class WordingRegisterTests(TestCase):
    def setUp(self):
        self.rows = json.loads((OUTPUT / "occurrences.json").read_bytes())

    def test_receipts_and_totals(self):
        coverage = json.loads((OUTPUT / "coverage.json").read_bytes())
        validate(self.rows)
        self.assertEqual(len(self.rows), coverage["occurrences"])
        self.assertEqual(len({"/".join(r["address"].split("/")[:3]) for r in self.rows}), coverage["instruments"])
        self.assertEqual(coverage["register_sha256"], digest(OUTPUT / "occurrences.json"))
        self.assertEqual(coverage["proof_sha256"], digest(OUTPUT / "Checked.lean"))
        self.assertEqual(coverage["report_sha256"], digest(OUTPUT / "REPORT.md"))
        for path, checksum in coverage["source_sha256"].items():
            self.assertEqual(digest(ROOT / path), checksum, path)

    def test_title_references_preserve_the_first_61_sites(self):
        baseline = (json.dumps(self.rows[:61], indent=2, ensure_ascii=False) + "\n").encode()
        self.assertEqual(sha256(baseline).hexdigest(),
                         "b3ab7ebbac98c19b09df19c44863bf652c2b3bdce635b403ccc879b7a4fbe437")
        observed = [r for r in self.rows if r["group"] == "digitalMarketsTitle"]
        self.assertEqual(observed, self.rows[61:63])
        self.assertEqual([r["address"] for r in observed],
                         ["ukpga/2024/13/section/116/6/a", "ukpga/2024/13/section/317"])
        for r, page in zip(observed, [90, 237], strict=True):
            proof = json.loads((ROOT / r["receipt"]).read_bytes())
            hit = proof["wording"][r["address"]]
            self.assertEqual(r["url"], hit["pdf"] + f"#page={page}")
            self.assertEqual(hit["pdf_page"], page)
            self.assertEqual(hit["commenced"], "2025-01-01")
            self.assertEqual(hit["phrase"].replace("Consumer Act", "Consumers Act"), hit["correct_title"])
            self.assertEqual(r["occurrence"], 1)
            self.assertNotIn(hit["receiving_path"], {e["address"] for e in self.rows})

    def test_repeated_site_is_rejected(self):
        with self.assertRaises(ValueError):
            validate([*self.rows, self.rows[0]])
        with self.assertRaises(ValueError):
            validate([{**self.rows[0], "occurrence": 2}])

    def test_financial_reference_preserves_prior_sites_and_rejects_an_altered_target(self):
        baseline = (json.dumps(self.rows[:63], indent=2, ensure_ascii=False) + "\n").encode()
        self.assertEqual(sha256(baseline).hexdigest(),
                         "612d63e96f7c0ddf1b11f68b41e05a2129ff2e01488499a9889f11441a31de94")
        hit, = [r for r in self.rows if r["group"] == "financialServicesReference"]
        record = json.loads((ROOT / hit["receipt"]).read_bytes())
        self.assertEqual(hit, self.rows[63])
        self.assertTrue(hit["url"].endswith("uksi_20231382_en.pdf#page=7"))
        self.assertEqual(hit["address"], "uksi/2023/1382/regulation/15/2")
        record["wording"]["regulation_15_2"]["target"]["url"] = hit["url"]
        with self.assertRaisesRegex(ValueError, "printed regulation"):
            financial_reference(record)

    def test_xml_and_headings_do_not_enter_the_occurrence_total(self):
        sites = {r["address"] for r in self.rows}
        self.assertNotIn("anaw/2016/3/section/43/7", sites)
        self.assertNotIn("nisr/2025/97/schedule/3", sites)
        self.assertEqual(sum(r["address"].startswith("nisr/2025/97/article/12/") for r in self.rows), 3)

    def test_2009_printed_duplicates_count_once_per_parent(self):
        labels = [r for r in self.rows if r["group"] == "duplicateLabels2009"]
        self.assertCountEqual([r["address"] for r in labels], [
            "ukpga/2009/1/section/26/3", "nia/2009/1/schedule/6/paragraph/3"])
        for r in labels:
            data = json.loads((ROOT / r["receipt"]).read_bytes())
            self.assertEqual(r["address"], data["address"])
            self.assertEqual(r["url"], data["print"]["url"] + "#page=" + str(data["print"]["pdf_page"]))
            self.assertEqual(data["dated"]["labels"], data.get("enacted", data.get("original"))["labels"])
            self.assertEqual(len(set(data["dated"]["labels"])), 1)

    def test_bilingual_quotations_count_once_per_site(self):
        record = json.loads((ROOT / "primary-2013/welsh-consent/sources.json").read_bytes())
        sites = list(transplant_quotes(record))
        self.assertEqual([x[0] for x in sites], ["anaw/2013/5/section/15/3/a", "anaw/2013/5/section/15/3/c"])
        self.assertIn("sections … and", sites[1][1])
        self.assertNotIn("sections … and", sites[0][1])
        record["wording"]["section/15/3/c"]["cy_dated"] = ""
        with self.assertRaises(ValueError):
            list(transplant_quotes(record))

    def test_spent_wording_is_distinct_from_an_operative_definition(self):
        insert, = [r for r in self.rows if r["group"] == "spentInsertion"]
        record = json.loads((ROOT / insert["receipt"]).read_bytes())
        self.assertIn(record["phrase"], record["dated"]["wording"])
        self.assertFalse(record["receiving"]["425A_7"][-1]["contains_phrase"])
        payment, = [r for r in self.rows if r["group"] == "historicalPaymentWindow"]
        item = json.loads((ROOT / payment["receipt"]).read_bytes())["wording"]
        self.assertIn("link to the Northern Ireland,", item["after"])
        self.assertLess(item["last_receipt"], item["dated_day"])
        self.assertEqual(item["timing_status"], "reservedInterpretation")
        self.assertEqual(payment["address"], item["address"])

    def test_amending_quote_does_not_match_section_27_4(self):
        record = json.loads((ROOT / "primary-2013/welsh-consent/sources.json").read_bytes())
        row = record["wording"]["section/15/3/c"]
        row["target_before"] = row["quoted_target"]
        with self.assertRaises(ValueError):
            list(transplant_quotes(record))

    def test_reservoirs_and_education_have_distinct_commencement_evidence(self):
        from audit.wording_register import education_wording, reservoirs_wording
        for group, check, changed in (
            ("scottishAppointment", reservoirs_wording, {"effects_identified_for_s116": 1}),
            ("educationTitle", education_wording, {"later_revocation": {"article": 1}}),
        ):
            entry, = [r for r in self.rows if r["group"] == group]
            record = json.loads((ROOT / entry["receipt"]).read_bytes())
            self.assertEqual(check(record), (entry["address"], entry["observation"], entry["url"]))
            with self.assertRaises(ValueError):
                check(record | changed)
