import unittest
from datetime import date

from audit.event_commencement import (
    Appointment, Scope, Trigger, apply_year_change, first_thursday, read_schedule,
    read_start, scan_bulk_opening, timing,
)


class EventCommencementTests(unittest.TestCase):
    start = 'the day after the day on which this Order is made'
    purpose = 'for the purpose of proceedings preliminary or relating to the election of councillors, '
    later = 'for all other purposes, on the ordinary day of election of councillors in England in '

    def wiltshire(self):
        return {
            'article/1/1': ['This Order may be cited as the Wiltshire (Electoral Changes) Order 2024.'],
            'article/1/2': [f'This article and article 2 come into force on {self.start}.'],
            'article/1/3': ['Articles 3 and 4 come into force—'],
            'article/1/3/a': [self.purpose + 'on ' + self.start + ';'],
            'article/1/3/b': [self.later + '2025.'],
            'article/1/4': ['This Order extends to England and Wales but applies in relation to England only.'],
        }

    def test_calendar_reduces_first_thursday_only_when_supplied(self):
        day = timing('on the ordinary day of election of councillors in England in 2025')
        self.assertEqual(day, Trigger('ordinary', year=2025, area='england'))
        self.assertEqual(first_thursday(2025), date(2025, 5, 1))
        self.assertEqual(first_thursday(2026), date(2026, 5, 7))
        self.assertEqual(first_thursday(2027), date(2027, 5, 6))
        self.assertEqual(read_start([Appointment(Scope('all'), day)], '1', 'other', None, None, {}),
                         ('needs_ordinary_day', ''))

    def test_proceedings_purpose_scope_and_other_purposes_use_separate_dates(self):
        apps, open_cases = read_schedule(self.wiltshire(), english=True)
        self.assertEqual(open_cases, [])
        self.assertEqual([app.scope.articles for app in apps], [('1', '2'), ('3', '4')])
        made = date(2024, 4, 3)
        calendar = {2025: date(2025, 5, 1)}
        self.assertEqual(read_start(apps, '4', 'qualifies', made, None, calendar), ('day', '2024-04-04'))
        self.assertEqual(read_start(apps, '4', 'other', made, None, calendar), ('day', '2025-05-01'))
        self.assertEqual(read_start(apps, '4', 'unknown', made, None, calendar), ('needs_purpose', ''))
        self.assertEqual(read_start(apps, '2', 'unknown', made, None, calendar), ('day', '2024-04-04'))
        self.assertEqual(read_start(apps, '5', 'unknown', made, None, calendar), ('no_clause', ''))

    def test_year_substitution_depends_on_exact_locator_and_old_year(self):
        apps, _ = read_schedule(self.wiltshire(), english=True)
        self.assertIsNone(apply_year_change(apps, 'article/1/3/a', 2025, 2026))
        self.assertIsNone(apply_year_change(apps, 'article/1/3/b', 2024, 2026))
        result = apply_year_change(apps, 'article/1/3/b', 2025, 2026)
        self.assertIsNotNone(result)
        self.assertEqual(result[1].earlier, apps[1].earlier)
        self.assertEqual(result[1].trigger.year, 2026)

    def test_missing_laying_date_and_making_are_distinct(self):
        t = timing('the day after the day on which it is laid before Parliament')
        apps = [Appointment(Scope('all'), t)]
        self.assertEqual(read_start(apps, '1', 'other', date(2026, 2, 16), None, {}), ('needs_laying_day', ''))
        self.assertEqual(read_start(apps, '1', 'other', date(2026, 2, 16), date(2026, 2, 17), {}),
                         ('day', '2026-02-18'))

    def test_only_actually_listed_staged_paragraphs_can_be_assigned_days(self):
        doc = self.wiltshire()
        doc['article/1/3/c'] = ['for another case, the day the court specifies.']
        apps, open_cases = read_schedule(doc, english=True)
        self.assertEqual(len(apps), 1)
        self.assertEqual(open_cases[0]['path'], 'article/1/3')

    def test_unqualified_election_day_needs_evidence_for_territory(self):
        t = timing('on the ordinary day of election of councillors in 2014')
        qualified = timing('on the ordinary day of election of councillors in 2014', english=True)
        self.assertEqual(t.area, 'unspecified')
        self.assertEqual(qualified.area, 'england')
        calendar = {2014: date(2014, 5, 22)}
        self.assertEqual(read_start([Appointment(Scope('all'), t)], '1', 'other', None, None, calendar),
                         ('needs_territory', ''))
        self.assertEqual(read_start([Appointment(Scope('all'), qualified)], '1', 'other', None, None, calendar),
                         ('day', '2014-05-22'))

    def test_scope_accepts_numeric_ranges_and_exceptions(self):
        doc = {
            'article/1/2': ['This Order, with the exception of articles 5, 6 and 7, shall come into force —'],
            'article/1/2/a': [self.purpose + 'on 15 October 2023;'],
            'article/1/2/b': [self.later + '2024.'],
            'article/1/3': ['Articles 5 to 7 come into force on 7 May 2026.'],
        }
        apps, opened = read_schedule(doc, english=True)
        self.assertFalse(opened)
        self.assertEqual(apps[0].scope, Scope('except', ('5', '6', '7')))
        self.assertEqual(apps[1].scope, Scope('only', ('5', '6', '7')))

    def test_paragraph_timing_preserves_a_split_article(self):
        doc = {
            'article/1/2': ['This article and paragraphs (1) and (2) of article 2 (amendment of an Order) come into force on ' + self.start + '.'],
            'article/1/3': ['Paragraphs (3) and (4) of article 2 come into force—'],
            'article/1/3/a': [self.purpose.rstrip(', ') + ' on 15 October 2024;'],
            'article/1/3/b': [self.later + '2025.'],
        }
        apps, issues = read_schedule(doc, english=True)
        self.assertEqual(issues, [])
        dates = {2025: date(2025, 5, 1)}
        made = date(2024, 4, 9)
        self.assertEqual(read_start(apps, '2', 'other', made, None, dates), ('needs_subdivision', ''))
        self.assertEqual(read_start(apps, '2/2', 'other', made, None, dates), ('day', '2024-04-10'))
        self.assertEqual(read_start(apps, '2/3', 'qualifies', made, None, dates), ('day', '2024-10-15'))
        self.assertEqual(read_start(apps, '2/3', 'other', made, None, dates), ('day', '2025-05-01'))
        self.assertEqual(read_start(apps, '2/4/a', 'other', made, None, dates), ('day', '2025-05-01'))
        self.assertEqual(read_start(apps, '2/40', 'other', made, None, dates), ('no_clause', ''))

    def test_overlap_is_not_resolved_by_clause_order(self):
        apps = [Appointment(Scope('all'), Trigger('named', '2024-01-01')),
                Appointment(Scope('only', ('1',)), Trigger('named', '2024-01-02'))]
        for order in (apps, list(reversed(apps))):
            self.assertEqual(read_start(order, '1', 'qualifies', None, None, {}), ('overlap', ''))

    def test_bulk_stage_preserves_qualification_and_event_year(self):
        text = '(3) Article 4 comes into force—\n- (a) ' + self.purpose + 'on 15 October 2024;\n' + \
               '- (b) for all other purposes, on the ordinary day of election of councillors in England[^f00003] in 2025.'
        app, = scan_bulk_opening(text, 'article/1')[0]
        self.assertEqual(app.scope, Scope('only', ('4',)))
        self.assertEqual(app.earlier, Trigger('named', '2024-10-15'))
        self.assertEqual(app.trigger.year, 2025)

    def test_bulk_does_not_promote_office_term_to_commencement(self):
        text = 'These Regulations come into force on 3 June 2020. Councillors retire on the fourth day after ' + \
               'the ordinary day of election of councillors in England in 2025.'
        self.assertEqual(scan_bulk_opening(text, 'article/1')[0], [])

    def test_explicit_clock_preserved_without_turning_into_a_day_only_rule(self):
        t = timing('at 11.30 p.m. on 16 April 2025')
        self.assertEqual(t.kind, 'unknown')


if __name__ == '__main__':
    unittest.main()
