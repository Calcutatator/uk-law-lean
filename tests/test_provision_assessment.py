from audit.appointed_commencement import ProvisionIndex
from audit.provision_assessment import (
    Authority,
    Stage,
    agreement,
    compact_stage_cases,
    compare_edition,
    geography,
    range_targets,
    sibling_targets,
)


def test_territorial_application_narrows_the_recorded_extent():
    extent = {"AffectedExtent": "E+W"}
    assert geography(extent, {"AffectedTerritorialApplication": "W"}) == ("wales",)
    assert geography(extent, {"AffectingTerritorialApplication": "N.I."}) == ()
    assert geography(extent, {"AffectedTerritorialApplication": "Wales and elsewhere"}) is None


def test_exclusion_blocks_agreement_for_a_parent_with_a_reserved_child():
    act = "ukpga/2026/28"
    clause, target = f"{act}/section/4/2", f"{act}/section/1"
    candidate = Authority(clause, "2027-04-01", (act,), (f"{target}/2",), None, "whole")
    assert agreement(Stage(target, clause, "2027-04-01", ("wales",), "whole"), (candidate,)) == "scopeUnresolved"
    assert agreement(Stage(f"{target}/1", clause, "2027-04-01", ("wales",), "whole"),
                     (candidate,)) == "wholeStartAgrees"
    assert agreement(Stage(f"{target}/1", clause, "2026-11-02", ("wales",), "qualified"),
                     (candidate,)) == "scopeUnresolved"


def test_compact_stage_paths_keep_nested_exceptions_and_distinct_citations():
    owner = "ukpga/2023/14"
    clause = "uksi/2024/25/regulation/2"
    start = "2024-02-01"
    authority = Authority(clause, start, (f"{owner}/section/1",), (f"{owner}/section/1/5",), ("wales",), "whole")
    claims = [(f"{owner}/section/1/2", clause, "wholeStartAgrees"),
              (f"{owner}/section/1/5", clause, "scopeUnresolved"),
              (f"{owner}/section/10", clause, "scopeUnresolved"),
              (f"{owner}/section/1/2", f"{clause}0", "authorityUnreviewed")]
    cases = {(Stage(path, citation, start, ("wales",), "whole"), (authority,), result,
              (start,) if result == "wholeStartAgrees" else ()): n for n, (path, citation, result) in enumerate(claims, 1)}
    compact, labels = compact_stage_cases(cases)

    def decode(address):
        return "/".join(labels[int(part)] for part in address.split("/"))

    assert len(compact) == len(cases)
    for (record, readings, result, reviewed), count in compact.items():
        assert agreement(record, readings) == result
        assert (decode(record.path), decode(record.clause), result) == claims[count - 1]
        assert reviewed == ((start,) if result == "wholeStartAgrees" else ())
        assert tuple(decode(path) for path in readings[0].excluded) == authority.excluded


def test_range_requires_the_tagged_sibling_endpoints():
    act = "asc/2026/10"
    paths = ("section/25/3", "section/25/4", "section/25/4A", "section/25/5")
    index = ProvisionIndex(paths, {})
    ids = tuple(f"{act}/{p}" for p in paths)
    refs = [{"tag": "SectionRange", "path": ids[0], "up_to": ids[-1]}]
    assert range_targets(act, "s. 25(3)–(5)", refs, index) == ids
    assert range_targets(act, "s. 25(3)–(4)", refs, index) == ()


def test_display_with_an_explicit_future_annotation_preserves_the_date():
    assert compare_edition(("2027-04-01",), "displayedWithFutureAnnotation", False) == "dateAndFutureAnnotationAgree"
    assert compare_edition(("2027-04-01",), "displayed", False) == "dateAndWordingDiffer"
    assert compare_edition(("2027-04-01",), "displayedWithFutureAnnotation", True) == "laterEffectNeedsReview"


def test_sibling_list_can_have_a_shared_nested_parent():
    act = "ukpga/2026/11"
    paths = tuple(f"{act}/schedule/20/paragraph/1/1/{letter}" for letter in ("ea", "eb"))
    refs = [{"tag": "Section", "path": path, "up_to": ""} for path in (f"{act}/schedule/20", *paths)]
    assert sibling_targets(act, "Sch. 20 para. 1(1)(ea)(eb)", refs, set(paths)) == paths
    assert sibling_targets(act, "Sch. 20 para. 1(1)(ea)(ec)", refs, set(paths)) == ()
