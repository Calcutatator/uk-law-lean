from audit.financial_status import classify_effect, legal_reading


def effect(kind, **kwargs):
    return {
        "affected_act": "eur/2012/260", "affecting_act": "uksi/2018/1199", "affected_label": "Regulation",
        "affecting_label": "reg. 15", "type": kind, "stages": [{"day": "2020-12-31", "prospective": False}],
        **kwargs,
    }


def test_effective_power_requires_an_exercise_before_the_regulation_is_revoked():
    actual = classify_effect(effect("power to revoke conferred"), set())
    assert actual == "confersPower"
    assert legal_reading({"day": ""}, True, {actual}) == "needsStartAuthority"


def test_operative_amendment_can_remove_a_proposed_revocation():
    row = effect("revoked")
    key = row["affected_act"], row["affecting_act"], row["affecting_label"]
    assert classify_effect(row, set()) == "possibleWholeEnding"
    assert classify_effect(row, {key}) == "omittedBeforeStart"


def test_publisher_whole_instrument_effect_without_appointment_stays_prospective():
    assert classify_effect(effect("revoked", stages=[{"day": "", "prospective": True}]), set()) == "futureOrProspectiveEnding"
