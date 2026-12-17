from audit.primary_lifecycle import Ending, read_ordinary, read_start, scoped_authority
from audit.provision_assessment import Authority


def test_remainder_does_not_replace_a_known_earlier_whole_start():
    extent = "insidePublishedExtent"
    assert read_start(extent, (), ("2026-07-22",)) == ("fullyStartedBy", "2026-07-22")
    assert read_start(extent, ("2026-07-21",), ("2026-07-22",)) == ("wholeStarted", "2026-07-21")
    assert read_start(extent, ("2026-07-22",), ("2026-07-21",)) == ("conflictingWholeAndRemainderDates",)


def test_a_known_date_does_not_supply_missing_extent():
    assert read_start("unresolvedExtent", ("2026-07-21",), ()) == ("extentUnresolved",)


def test_most_specific_recorded_application_controls_the_scope():
    act = "asc/2026/4"
    path = f"{act}/section/1/1"
    parent, clause = f"{act}/section/1", f"{act}/section/46/2"
    source = Authority(clause, "2026-06-27", (parent,), (), None, "whole")
    application = {(parent, clause): {("england", "wales")}, (path, clause): {("wales",)}}
    assert scoped_authority(source, (path, parent, act), application).territories == ("wales",)
    application[path, clause] = {None}
    assert scoped_authority(source, (path, parent, act), application).territories == ()


def test_named_repeal_day_is_distinct_from_end_of_day():
    started = ("wholeStarted", "2026-04-29")
    same_day = Ending("onDay", "2026-12-11")
    end_of_day = Ending("endsDay", "2026-12-11")
    assert read_ordinary(started, same_day, False) == ("endingBoundaryNeedsReview",)
    assert read_ordinary(started, end_of_day, False) == ("scheduledEnding", end_of_day)
    assert read_ordinary(started, end_of_day, True) == ("laterEffectNeedsReview",)
