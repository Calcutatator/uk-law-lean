"""Review specific removals and replacement appointments in the 2023 cohort."""

from dataclasses import dataclass
from datetime import date, timedelta
from pathlib import Path

from .bulk_inputs import digest
from .commencement_catalogue import (
    enabling_sources,
    order_extent,
    parent_title,
    read_appointments,
    source_words,
)
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_cohort_events import reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require

ENERGY = "uksi/2024/32"
FRAUD_OLD = "uksi/2024/1108"
FRAUD_REPLACEMENT = "uksi/2025/349"
FREE_SPEECH = "uksi/2024/566"
REUL = "uksi/2024/714"
FRAUD_TIMING = ("Sections 199 to 206 of, and Schedule 13 to, the Act (failure to prevent fraud) "
                "come into force on 1st September 2025, so far as not already in force.")


@dataclass(frozen=True)
class Removal:
    amender: str
    effect_location: str
    effect_type: str
    target_label: str
    removed_path: str | None
    original_date_paths: tuple[str, ...]
    amending_path: str
    amending_text: str
    following_day: bool = False


REMOVALS = {
    ENERGY: Removal("uksi/2024/98", "reg. 2", "omitted", "reg. 3(b)", "regulation/3/b", ("regulation/3",),
                    "regulation/2", "In the Energy Act 2023 (Commencement No. 1) Regulations 2024, omit regulation 3(b).", True),
    FRAUD_OLD: Removal(FRAUD_REPLACEMENT, "reg. 4", "revoked", "reg. 3", "regulation/3", ("regulation/3",),
                       "regulation/4", "Regulation 3 of the Economic Crime and Corporate Transparency Act 2023 "
                       "(Commencement No. 3) Regulations 2024 (commencement on 1st September 2025) is revoked."),
    FREE_SPEECH: Removal("uksi/2024/824", "reg. 2", "revoked", "Regulations", None, ("regulation/2", "regulation/3"),
                         "regulation/2", "The Higher Education (Freedom of Speech) Act 2023 (Commencement No. 2) "
                         "Regulations 2024 are revoked."),
    REUL: Removal("uksi/2024/976", "reg. 2", "revoked", "Regulations", None, ("regulation/2",),
                  "regulation/2", "The Retained EU Law (Revocation and Reform) Act 2023 (Commencement No. 2 and "
                  "Saving Provisions) Regulations 2024 are revoked.", True),
}


def review_removal(sources, item, original, changes):
    review = REMOVALS.get(item)
    if review is None or len(changes) != 1:
        return None
    change, = changes
    if (change["affecting_act"], change["affecting_label"], change["type"], change["affected_label"]) != (
            review.amender, review.effect_location, review.effect_type, review.target_label):
        return None
    before = source_words(original, item)
    amendment = sources.document(review.amender, "made")
    words = source_words(amendment, review.amender)
    require(words[review.amending_path] == (review.amending_text,), f"The removal wording changed at {amendment.url}")
    _, parent = enabling_sources(original)
    _, amended_parent = enabling_sources(amendment)
    require(len(parent) == 1 and parent[0] in amended_parent, f"The instruments' enabling Acts differ at {item}")
    _, anchors = official_evidence(sources, {amendment.url: amendment.digest}, AS_OF)
    made, basis = verified_making_day(anchors[review.amender], AS_OF)
    require(made is not None, f"Cannot date the instrument that removed the appointment at {item}: {basis}")
    openings = " ".join(block for path, blocks in words.items() if path == "regulation/1" or path.startswith("regulation/1/")
                        for block in blocks)
    if review.following_day:
        require("come into force on the day after" in openings, f"The amending instrument's start clause differs at {item}")
    else:
        require("come into force" not in openings, f"The amending instrument has an express start clause at {item}")
    day = made + timedelta(days=int(review.following_day))
    require([stage["day"] for stage in change["stages"] if not stage["prospective"]] == [day.isoformat()],
            f"The official feed dates the removal differently at {item}")
    earlier = [" ".join(before[path]) for path in review.original_date_paths]
    dates = [printed_date(words) for words in earlier]
    require(all(len(days) == 1 and date.fromisoformat(days[0]) > day for days in dates),
            f"The original appointment is no longer strictly later than the removal at {item}")
    revised_source = None
    if review.removed_path:
        revised = sources.document(item, str(AS_OF))
        revised_words = source_words(revised, item)
        retained = {path: v for path, v in before.items() if path != review.removed_path and not path.startswith(review.removed_path + "/")}
        require(revised_words == retained and len(retained) < len(before), f"The revised order contains other changes at {item}")
        revised_source = reference(revised)
    return {"amendment": reference(amendment), "amending_clause": review.amending_path, "affected": review.target_label,
            "amended_day": day.isoformat(), "making_day_basis": basis,
            "commencement_basis": "dayAfterMaking" if review.following_day else "makingWithoutExpressCommencement",
            "original_appointments": dict(zip(review.original_date_paths, (days[0] for days in dates), strict=True)),
            "revised": revised_source}


def fraud_appointments(order):
    date_clause = "regulation/3"
    if order.item == FRAUD_OLD:
        extent = "regulation/1/2"
        require(order.at(extent) == "These Regulations extend to England and Wales, Scotland and Northern Ireland "
                "except for regulation 2 which extends to Scotland.", "The Scotland-only cryptoassets appointment changed")
        clause = "regulation/2"
        require(order.at(clause) == "Section 180 of, and Schedule 9 to, the Act (cryptoassets: civil recovery) "
                "come into force on 7th November 2024, so far as not already in force.", "The cryptoassets appointment changed")
        rows = [order.appointment(clause, order.timing(clause), ["section 180", "Schedule 9"],
                                  territories=("scotland",), remainder=True, notes=[extent])]
        unresolved = []
        if date_clause not in order.words:
            return rows, unresolved
        area = ("england", "wales", "scotland", "northernIreland")
    else:
        rows, unresolved = read_appointments(order, parent_title(order.parent))
        unresolved = [note for note in unresolved if note["clause"] != date_clause]
        area = order_extent(order.words)
    require(order.at(date_clause) == FRAUD_TIMING, "The failure-to-prevent-fraud appointment changed")
    rows.append(order.appointment(date_clause, order.timing(date_clause), ["sections 199 to 206", "Schedule 13"],
                                  territories=area, remainder=True))
    return rows, unresolved


def removal_witnesses(rows, directory: Path):
    cases = {(row["item"], clause, day, review["amended_day"])
             for act in rows for row in act["orders"] if (review := row.get("appointment_removal"))
             for clause, day in review["original_appointments"].items()}
    if not cases:
        return []
    lines = ["import UKLaw.Interpretation.EventCommencement", "", "open UKLaw.Interpretation.EventCommencement", ""]
    for order, clause, start, removed in sorted(cases):
        lines += [f"-- {order}/{clause}",
                  f"example : activation {day_term(start)} (some {day_term(removed)}) {day_term(str(AS_OF))} =",
                  "    .revokedBeforeStart := by decide +kernel", ""]
    path = directory / "RemovedAppointments.lean"
    path.write_text("\n".join(lines), encoding="utf-8")
    return [(path, {"file": path.name, "rows": len(cases), "cases": len(cases), "sha256": digest(path)})]
