from audit.financial_repeal import detailed_crr_paths, printed_fragments
from audit.financial_scope import known_identity, paths_within, target_prefix


def test_takes_the_number_of_the_revoked_eu_act():
    title = "Commission Delegated Regulation (EU) 528/2014 supplementing Regulation (EU) No 575/2013"
    assert known_identity(title) == "eur/2014/528"


def test_article_range_is_not_confused_with_the_instrument_title():
    scope, title = target_prefix("Articles 84 to 89 of Commission Delegated Regulation (EU) 2017/565")
    assert known_identity(title) == "eur/2017/565"
    assert paths_within(scope) == [("article", str(n)) for n in range(84, 90)]


def test_uses_order_of_existing_articles_in_range():
    existing = [("article", suffix) for suffix in ("464a", "464b", "465")]
    assert paths_within("Articles 464A (regulations: general provisions) to 465 (own funds requirements)",
                        source_order=existing) == existing


def test_nested_paragraph_and_article_caption():
    assert paths_within("paragraph 19 of Schedule 3") == [("schedule", "3", "paragraph", "19")]
    assert paths_within("Articles 520 (amendment of Regulation (EU) No 648/2012) and 522 (savings provisions).") == [
        ("article", "520"), ("article", "522"),
    ]


def test_provision_and_intervening_words_have_separate_selectors():
    paths, fragments = printed_fragments(
        "in paragraph (4), points (a), (c), (d) and the words after point (d)", ("article", "382")
    )
    assert paths == [("article", "382", "4", point) for point in ("a", "c", "d")]
    assert fragments == [{"path": ("article", "382", "4"), "after_point": "(d)"}]


def test_roman_endpoint_includes_the_inserted_points():
    paths = detailed_crr_paths("paragraph 1(a)(i) to (iic), (b) and (c)", ("article", "81"))
    assert ("article", "81", "1", "a", "iib") in paths
    assert ("article", "81", "1", "a", "iii") not in paths
