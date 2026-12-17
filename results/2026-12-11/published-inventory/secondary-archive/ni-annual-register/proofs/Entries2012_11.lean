import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"8", "Local Go…", false, []⟩,
  ⟨"80", "Parking …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"81", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"82", "Police S…", false, []⟩,
  ⟨"83", "Mesothel…", false, []⟩,
  ⟨"84", "Pneumoco…", false, []⟩,
  ⟨"85", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"86", "Police A…", false, []⟩,
  ⟨"87", "Social S…", false, []⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "Social S…", false, []⟩,
  ⟨"9", "Licensin…", false, []⟩,
  ⟨"90", "Sunbeds …", false, []⟩,
  ⟨"91", "Sunbeds …", false, []⟩,
  ⟨"92", "Sunbeds …", false, []⟩,
  ⟨"93", "Sunbeds …", false, []⟩,
  ⟨"94", "Belfast …", false, []⟩,
  ⟨"95", "Foyle Ar…", false, []⟩,
  ⟨"96", "Fair Emp…", true, ["- rev. 201…"]⟩,
  ⟨"97", "Guarante…", false, []⟩,
  ⟨"98", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"99", "Pension …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "79" "8" = .lt := by decide +kernel

