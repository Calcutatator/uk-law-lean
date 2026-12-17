import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
private def catalogueNumbers : List String := ["8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
