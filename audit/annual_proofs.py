"""Keep a single Lean declaration per list of source authorities in each proof file."""

from itertools import batched

from . import primary_lifecycle as life
from . import provision_assessment as audit
from .bulk_inputs import digest
from .provision_commencement import day_term
from .provision_versions import lean_list


def authority_term(authority):
    subject = f"⟨{audit.lean_paths(authority.included)}, {audit.lean_paths(authority.excluded)}⟩"
    return (f"⟨{audit.lean_text(authority.clause)}, {day_term(authority.day)}, {subject}, "
            f"{audit.lean_optional(authority.territories, lean_list)}, .{authority.quality}⟩")


def example(stage, name, result, reviewed, count):
    fields = (audit.lean_optional(stage.path, audit.lean_text), audit.lean_optional(stage.clause, audit.lean_text),
              audit.lean_optional(stage.day or None, day_term), audit.lean_optional(stage.territories, lean_list),
              "." + stage.quality)
    return f"  (⟨{', '.join(fields)}⟩, {name}, .{result}, [{', '.join(map(day_term, reviewed))}], {count})"


def stage_proofs(cases, proofs):
    files = []
    for number, group in enumerate(batched(cases.items(), 96)):
        names = {lst: f"authorities{i}" for i, lst in enumerate(dict.fromkeys(key[1] for key, _ in group))}
        lines = ["import UKLaw.Interpretation.ProvisionAssessment",
                 "open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment",
                 "set_option maxRecDepth 8192", "set_option maxHeartbeats 0", ""]
        for lst, name in names.items():
            terms = ",\n  ".join(map(authority_term, lst))
            lines.append(f"private def {name} : List StartAuthority := [{terms}]")
        for i, batch in enumerate(batched(group, 12)):
            name = f"cases{i}"
            terms = ",\n".join(example(stage, names[lst], outcome, dates, n)
                               for (stage, lst, outcome, dates), n in batch)
            rows = sum(n for _, n in batch)
            lines += ["", (f"private def {name} : List (RecordedStart × List StartAuthority × Agreement × "
                      "List PlainDate × Nat) := ["), terms, "]",
                      (f"example : {name}.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && "
                      "reviewedWholeDays r a == dates) = true ∧"),
                      f"    ({name}.map (fun (_, _, _, _, n) => n)).sum = {rows} := by decide +kernel", ""]
        path = proofs / f"Stages{number:03d}.lean"
        path.write_text("\n".join(lines))
        files.append((path, {"file": path.name, "sha256": digest(path), "cases": len(group),
                             "rows": sum(n for _, n in group)}))
    return life.check_witnesses(files)
