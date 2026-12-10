import csv
import unittest
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

import duckdb

from audit.bulk import materialize
from audit.bulk_inputs import ACT_ID, canonical
from audit.bulk_text import numbered_references, text_anomalies
from audit.references import Titles


class BulkAuditTests(unittest.TestCase):
    def test_calendar_flags_recorded_deadlines_without_treating_may_as_a_month(self):
        body = "Article 32 may apply. By 31 April 2021 or no later than 29 February 2020."
        matches = [(kind, token) for kind, token, *_ in text_anomalies(body, date(2021, 5, 1))]
        self.assertEqual(matches, [
            ("impossible_date", "31 April 2021"),
            ("deadline_before_recorded_date", "29 February 2020"),
        ])

    def test_unknown_ocr_identifier_can_still_supply_explicit_external_citations(self):
        target = "ukpga/2004/34"
        titles = Titles([(target, "Housing Act 2004")])
        body = "Section 99 and section 2 of the Housing Act 2004."
        refs = list(numbered_references("unlinked", "", body, titles))
        self.assertEqual([ref[0] for ref in refs], ["", f"{target}/section/2"])
        self.assertTrue(ACT_ID.fullmatch(canonical("https://www.legislation.gov.uk/id/ukpga/Vict/18-19/117")))
        self.assertIsNone(ACT_ID.fullmatch(f"{target}/section/2"))

    def test_import_quotes_empty_targets_and_scope_outcomes(self):
        act = "ukpga/2004/34"
        with TemporaryDirectory() as temp, duckdb.connect() as con:
            path = Path(temp)
            for idx, target in enumerate((f"{act}/section/1", f"{act}/section/2", "")):
                with (path / f"references-{idx}.csv").open("w", newline="", encoding="utf-8") as handle:
                    csv.writer(handle).writerow((f"{act}/section/1", act, "lex", target, "title",
                                                 "ordinary", '"quoted" text', "excerpt"))
            con.execute(f"""
                create macro parent_act(x) as '{act}';
                create macro supported_top(x) as x;
                create macro scope_name(x) as 'section';
                create macro canonical(x) as x;
                create table inventory(path varchar, status int);
                insert into inventory values ('{act}/section/1', 1);
                create table scopes(act varchar, kind varchar);
                insert into scopes values ('{act}', 'section');
                create table catalogue(act varchar);
                insert into catalogue values ('{act}');
                create table amendment(changed_provision_url varchar, type_of_effect varchar,
                                       affecting_url varchar, affecting_provision_url varchar,
                                       changed_provision varchar);
            """)
            result = materialize(con, path, [3, 3, 0])
            self.assertEqual(result["unresolved_occurrences"], 1)
            self.assertEqual({r["outcome"] for r in result["classified_targets"]}, {"indexed", "absent_in_index"})
            self.assertEqual(con.execute("select distinct phrase from references_raw").fetchall(), [('"quoted" text',)])


if __name__ == "__main__":
    unittest.main()
