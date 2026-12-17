import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"172", "General …", true, ["- rev. 196…"]⟩,
  ⟨"173", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"174", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"176", "Royal Ul…", false, []⟩,
  ⟨"177", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"178", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"179", "National…", true, ["- rev. 197…"]⟩,
  ⟨"18", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"180", "National…", true, ["- rev. 197…"]⟩,
  ⟨"181", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"186", "Business…", false, ["Am. - 19…"]⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"190", "Skimmed …", true, ["- rev. 199…"]⟩,
  ⟨"191", "Milk Mar…", false, []⟩,
  ⟨"192", "Food Sta…", true, ["- rev. 196…"]⟩,
  ⟨"193", "Belfast …", true, ["- spent"]⟩,
  ⟨"194", "Local Au…", true, ["- spent"]⟩,
  ⟨"195", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Local", true, []⟩,
  ⟨"197", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"199", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"2", "National…", false, []⟩,
  ⟨"20", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"200", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"202", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"203", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"204", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"205", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"206", "Boot and…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

