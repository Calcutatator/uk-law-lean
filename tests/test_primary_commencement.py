from audit.appointed_commencement import ProvisionIndex
from audit.primary_cohort import checked_timing, exact_members
from audit.primary_commencement import Rule, clause_rules, expected_day, reviewed_rules


def test_list_member_excludes_a_section_and_keeps_an_express_schedule():
    # Nuclear Energy (Financing) Act 2022 s. 44(2)(b) and (d).
    clauses = {
        "section/44/2/b": "Part 2 (other than section 16);",
        "section/44/2/d": "section 42 (including the Schedule).",
    }
    index = ProvisionIndex(("part/2", "section/15", "section/16", "section/17", "section/42", "schedule"),
                           {"part/2": ("section/15", "section/16", "section/17")})
    assert exact_members("section/44/2", clauses, index) == {
        "section/44/2/b": ("section/15", "section/17"),
        "section/44/2/d": ("section/42", "schedule"),
    }


def test_retroactive_appropriation_has_an_application_date():
    wording = "The adjustments made by virtue of this section are to be treated as having had effect from the beginning of 1 April 2020."
    assert tuple(checked_timing(wording)) == (Rule("temporalApplication", "namedDay", "2020-04-01"),)


def test_automatic_fallback_uses_its_own_role_and_relative_date():
    wording = ("If the provisions mentioned in subsection (6) have not come into force by the end of the period "
               "of 24 months beginning with the day on which this Act receives Royal Assent, "
               "they come into force at the end of that period.")
    [rule] = clause_rules(wording, "")
    assert rule == Rule("fallback", "monthsFromAssent", 24)
    assert expected_day("welshAct", "2026-04-27", rule) == ("dated", "fallback", "2028-04-27")


def test_assent_selects_only_the_applicable_pension_alternative():
    clauses = {"section/133/11/d/i": "comes into force on 1 April 2026, or,",
               "section/133/11/d/ii": "if this Act is passed after that date, is treated as having come into force on that date;"}
    [first] = reviewed_rules("ukpga/2026/22", "section/133/11/d/i", clauses["section/133/11/d/i"], clauses)
    [second] = reviewed_rules("ukpga/2026/22", "section/133/11/d/ii", clauses["section/133/11/d/ii"], clauses)
    assert expected_day("parliamentAct", "2026-04-29", first) == ("assentConditionNotMet",)
    assert expected_day("parliamentAct", "2026-04-29", second) == ("dated", "deemedCommencement", "2026-04-01")


def test_making_deadline_and_application_are_different_roles():
    [deadline] = clause_rules("The Scottish Ministers must make regulations no later than 30 September 2027.", "")
    [application] = clause_rules("This Part has effect in relation to goods imported on or after 1 January 2027.", "")
    assert deadline == Rule("deadlineToMakeInstrument", "namedDay", "2027-09-30")
    assert application == Rule("temporalApplication", "namedDay", "2027-01-01")


def test_months_and_days_use_the_stated_inclusive_start():
    # Edinburgh Bakers' Widows' Fund Act 2018, s. 5(2) and (3).
    for extra, end in (("one day", "2018-02-14"), ("two days", "2018-02-15")):
        [rule] = checked_timing(f"Section 2 comes into force at the end of the period of one month and {extra} "
                                "beginning with the day after Royal Assent.")
        assert expected_day("scottishParliamentAct", "2018-01-12", rule) == ("dated", "commencement", end)


def test_inclusive_mixed_period_without_a_corresponding_day():
    [rule] = checked_timing("This Act comes into force at the end of one month and one day "
                            "beginning with the day of Royal Assent.")
    assert expected_day("parliamentAct", "2024-01-31", rule) == ("dated", "commencement", "2024-03-02")
