import unittest
from datetime import date

from audit.instrument_dates import interpret, parse_opening


class InstrumentOpeningTests(unittest.TestCase):
    def clauses(self, text):
        return parse_opening(text)

    def test_calendar_date_in_own_citation_clause(self):
        rules = self.clauses("This Order may be cited as the Sample Order 2026 and comes into force on 6th April 2026.")
        self.assertEqual([(r.kind, r.day) for r in rules], [("namedDay", "2026-04-06")])

    def test_day_after_making_requires_making_evidence(self):
        rules = self.clauses("These Regulations come into force on the day after the day on which they are made.")
        self.assertEqual(len(rules), 1)
        self.assertEqual(interpret(rules[0], None, date(2026, 12, 11))["kind"], "requiresMakingDay")
        checked = interpret(rules[0], date(2024, 2, 28), date(2024, 2, 29))
        self.assertEqual((checked["kind"], checked["day"], checked["position"]),
                         ("calendarDay", "2024-02-29", "onAuditDay"))

    def test_appointment_for_another_act_is_outside_the_self_start_grammar(self):
        self.assertEqual(self.clauses("Sections 12 and 13 come into force on 1 January 2027, "
                                      "the day after this Order comes into force."), [])

    def test_scope_and_calendar_conflict_are_kept_distinct(self):
        for wording in ("Subject to regulation 2, these Regulations come into force on 20 May 2026.",
                        "These Regulations come into force on 20 May 2026 except Part 2."):
            self.assertEqual(self.clauses(wording)[0].kind, "unresolved")
        self.assertEqual(self.clauses("This Order comes into force on 31 November 2026.")[0].kind,
                         "invalidDay")

    def test_cutoff_day_does_not_assert_current_force(self):
        r, = self.clauses("These Regulations come into force at 11.00 p.m. on 27 March 2026.")
        self.assertEqual(r.time, "11.00 p.m.")
        self.assertEqual(interpret(r, None, date(2026, 3, 26))["position"], "afterAuditDay")

    def test_qualified_regulation_does_not_override_an_own_date(self):
        r, = self.clauses("(1) This Order and article 2 come into force on 1 April 2026.\n"
                          "(2) Article 3 comes into force for the specified purpose on 2 April 2026.")
        self.assertEqual(r.kind, "unresolved")

    def test_longer_citation_line_does_not_swallow_conditions(self):
        r, = self.clauses("This Order may be cited as the Sample Order and is to have effect "
                          "if approved by the House of Commons and come into force on 1 May 2026.")
        self.assertEqual(r.kind, "unresolved")

    def test_relative_later_of_dates(self):
        r, = self.clauses("These Regulations come into operation on 2 May 2023 or, if later, "
                          "the day after the day on which they are made.")
        self.assertEqual((r.kind, r.day, r.offset), ("laterOf", "2023-05-02", 1))
        self.assertEqual(interpret(r, date(2023, 6, 1), date(2026, 12, 11))["day"], "2023-06-02")

    def test_expiry_statement_is_separate(self):
        r, = self.clauses("This Order comes into force on 22 July 2017 and ceases to have effect on 23 July 2017.")
        self.assertEqual((r.kind, r.day, r.end_day), ("namedDay", "2017-07-22", "2017-07-23"))

    def test_explicit_citation_cannot_supply_a_day_for_a_different_instrument(self):
        r, = parse_opening("This Order may be cited as the Sample Order (No. 2), 1949.\n\n"
                           "This Order comes into force on the 31st day of December, 1949.",
                           "The Sample Order 1949")
        self.assertEqual((r.kind, r.attribution_issue),
                         ("unresolved", "citation_title_disagrees_with_catalogue"))
        match, = parse_opening("This Order may be cited as the Sample Order, 1949, and shall come into force "
                               "on the 26th day of April, 1949.", "The Sample Order 1949")
        self.assertEqual((match.kind, match.day), ("namedDay", "1949-04-26"))
