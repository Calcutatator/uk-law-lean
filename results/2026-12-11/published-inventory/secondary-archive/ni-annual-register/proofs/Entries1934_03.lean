import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"90", "Motor Ve…", false, ["- spent"]⟩,
  ⟨"91", "Road Veh…", false, ["- spent"]⟩,
  ⟨"92", "Slaughte…", false, ["- expired"]⟩,
  ⟨"93", "Pigs Mar…", false, ["- expired"]⟩,
  ⟨"94", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"95", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"96", "Weights …", true, ["- rev. 195…"]⟩,
  ⟨"97", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Motor Ve…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .spent, .spent, .expired, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .spent] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

